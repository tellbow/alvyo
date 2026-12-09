package httpapi

import (
	"context"
	"errors"
	"log/slog"
	"net/http"
	"slices"

	"github.com/danielgtaylor/huma/v2"

	"github.com/tellbow/alvyo/api/internal/places"
	"github.com/tellbow/alvyo/api/internal/routing"
	"github.com/tellbow/alvyo/swiss/geo"
)

// Point is a WGS84 position inside the covered area (the box around
// Switzerland, Liechtenstein and the 15 km around them).
type Point struct {
	Lon float64 `json:"lon" minimum:"5.7" maximum:"10.7"`
	Lat float64 `json:"lat" minimum:"45.65" maximum:"47.95"`
}

func (p Point) geo() geo.Point { return geo.Point{Lon: p.Lon, Lat: p.Lat} }

type legInput struct {
	Body struct {
		From     Point  `json:"from"`
		To       Point  `json:"to"`
		Profile  string `json:"profile,omitempty" enum:"hike,alpine" default:"hike" doc:"hike: up to SAC T3; alpine: up to T6"`
		Straight bool   `json:"straight,omitempty" doc:"Draw a straight line instead of following paths"`
		Through  *Point `json:"through,omitempty" doc:"Where the line was dragged onto another path: the leg takes the path closest to it"`
	}
}

type legOutput struct{ Body routing.Leg }

type alternativesInput struct {
	Body struct {
		From    Point  `json:"from"`
		To      Point  `json:"to"`
		Profile string `json:"profile,omitempty" enum:"hike,alpine" default:"hike"`
	}
}

type alternativesOutput struct {
	Body struct {
		Ways [][][2]float64 `json:"ways" doc:"The ways between the two points, the shortest first; [lon, lat] per point"`
	}
}

type reachInput struct {
	Body struct {
		From    Point  `json:"from"`
		Profile string `json:"profile,omitempty" enum:"hike,alpine" default:"hike"`
		Back    bool   `json:"back,omitempty" doc:"Back at the start within the hours: out and back timed each in its own direction"`
		To      bool   `json:"to,omitempty" doc:"Towards the point instead: the areas from which it is reached, and the stops and huts to start from"`
	}
}

func (in *reachInput) Resolve(huma.Context) []error {
	if in.Body.Back && in.Body.To {
		return []error{&huma.ErrorDetail{Location: "body.to", Message: "not with back", Value: true}}
	}
	return nil
}

type reachOutput struct {
	Body struct {
		Areas  []routing.ReachArea `json:"areas" doc:"Reached within 2, 4 and 8 hours at the user's pace, the smallest first"`
		Starts []reachStart        `json:"starts,omitempty" doc:"With to: the stops and huts from which the point is reached within 8 hours, the quickest first"`
	}
}

// reachStart is a stop or hut from which to reach the point.
type reachStart struct {
	Name      string     `json:"name"`
	Kind      string     `json:"kind" enum:"pt_stop,hut"`
	Detail    string     `json:"detail" doc:"As a place's"`
	At        [2]float64 `json:"at" doc:"lon, lat"`
	DurationS int        `json:"duration_s" doc:"To the point at the user's pace, timed by slope like the Swiss hiking time (approximate)"`
	SACGrade  int        `json:"sac_grade" doc:"Hardest on the way, 1–6, 0 unknown"`
}

// startCandidates bounds the stops and huts looked at, the nearest first.
const startCandidates = 3000

// reachSlots: isochrones search GraphHopper for seconds; two at a time
// leave it free for planning.
var reachSlots = make(chan struct{}, 2)

type profile struct {
	ID     string `json:"id"`
	MaxSAC int    `json:"max_sac" doc:"Hardest SAC grade the profile routes over"`
}

type profilesOutput struct {
	Body struct {
		Profiles []profile `json:"profiles"`
	}
}

func registerRouting(api huma.API, d Deps) {
	tags := []string{"routing"}

	huma.Register(api, huma.Operation{
		OperationID: "get-routing-profiles", Method: http.MethodGet, Path: "/routing/profiles",
		Summary: "Available routing profiles", Tags: tags,
	}, func(context.Context, *struct{}) (*profilesOutput, error) {
		out := &profilesOutput{}
		out.Body.Profiles = []profile{{ID: "hike", MaxSAC: 3}, {ID: "alpine", MaxSAC: 6}}
		return out, nil
	})

	huma.Register(api, huma.Operation{
		OperationID: "route-leg", Method: http.MethodPost, Path: "/routing/leg",
		Summary:     "Compute the leg between two anchors",
		Description: "Follows hiking paths (or a straight line) and returns the geometry with swissALTI3D elevation, Swiss hiking time, SAC grade and breakdowns.",
		Tags:        tags,
	}, func(ctx context.Context, in *legInput) (*legOutput, error) {
		u, err := requireUser(ctx)
		if err != nil {
			return nil, err
		}
		if !d.Limits.LegUser.Allow(u.ID.String()) {
			return nil, errTooMany
		}
		req := routing.LegRequest{
			From: in.Body.From.geo(), To: in.Body.To.geo(), Profile: in.Body.Profile, Straight: in.Body.Straight,
		}
		if in.Body.Through != nil {
			p := in.Body.Through.geo()
			req.Through = &p
		}
		leg, err := d.Router.Leg(ctx, req)
		if (errors.Is(err, routing.ErrPointNotFound) || errors.Is(err, routing.ErrNoConnection)) &&
			req.Profile == "hike" && !req.Straight && req.Through == nil {
			// A summit reached only over T4: say so, so the client can offer «Alpinwandern».
			if a := d.Router.Alpine(ctx, req); a != nil {
				return nil, huma.Error422UnprocessableEntity("no path with hike, but with alpine",
					&huma.ErrorDetail{Location: "body.profile", Message: alpineOnlyMessage, Value: a.SACGrade})
			}
		}
		if err := legError(ctx, err); err != nil {
			return nil, err
		}
		return &legOutput{Body: leg}, nil
	})

	huma.Register(api, huma.Operation{
		OperationID: "route-reach", Method: http.MethodPost, Path: "/routing/reach",
		Summary:     "How far one gets from a point",
		Description: "The areas reached on foot within 2, 4 and 8 hours at the user's pace, the ways timed by their slope like the Swiss hiking time. Approximate: an area is the outline around what is reached.",
		Tags:        tags,
	}, func(ctx context.Context, in *reachInput) (*reachOutput, error) {
		u, err := requireUser(ctx)
		if err != nil {
			return nil, err
		}
		if !d.Limits.ReachUser.Allow(u.ID.String()) {
			return nil, errTooMany
		}
		select {
		case reachSlots <- struct{}{}:
			defer func() { <-reachSlots }()
		case <-ctx.Done():
			return nil, ctx.Err()
		}
		var areas []routing.ReachArea
		if in.Body.To {
			out := &reachOutput{}
			out.Body.Areas, out.Body.Starts, err = reachTo(ctx, d, in.Body.From.geo(), in.Body.Profile, float64(u.SpeedFactor))
			if err := legError(ctx, err); err != nil {
				return nil, err
			}
			return out, nil
		}
		if in.Body.Back {
			areas, err = d.Router.ReachBack(ctx, in.Body.From.geo(), in.Body.Profile, float64(u.SpeedFactor))
		} else {
			areas, err = d.Router.Reach(ctx, in.Body.From.geo(), in.Body.Profile, float64(u.SpeedFactor))
		}
		if err := legError(ctx, err); err != nil {
			return nil, err
		}
		out := &reachOutput{}
		out.Body.Areas = areas
		return out, nil
	})

	huma.Register(api, huma.Operation{
		OperationID: "route-alternatives", Method: http.MethodPost, Path: "/routing/alternatives",
		Summary:     "The ways between two anchors",
		Description: "What a leg can be dragged onto: the paths GraphHopper offers, the shortest first. A leg with `through` on one of them takes that one.",
		Tags:        tags,
	}, func(ctx context.Context, in *alternativesInput) (*alternativesOutput, error) {
		u, err := requireUser(ctx)
		if err != nil {
			return nil, err
		}
		if !d.Limits.LegUser.Allow(u.ID.String()) {
			return nil, errTooMany
		}
		ways, err := d.Router.Alternatives(ctx, in.Body.From.geo(), in.Body.To.geo(), in.Body.Profile)
		if err := legError(ctx, err); err != nil {
			return nil, err
		}
		out := &alternativesOutput{}
		out.Body.Ways = make([][][2]float64, len(ways))
		for i, w := range ways {
			out.Body.Ways[i] = make([][2]float64, len(w))
			for j, p := range w {
				out.Body.Ways[i][j] = [2]float64{p.Lon, p.Lat}
			}
		}
		return out, nil
	})
}

// alpineOnlyMessage tells the clients a hike leg has a way only with the
// alpine profile; the error's value is its SAC grade (1–6, 0 unknown).
const alpineOnlyMessage = "alpine only"

// legError is how a routing error is answered; nil without one.
func legError(ctx context.Context, err error) error {
	switch {
	case errors.Is(err, routing.ErrPointNotFound), errors.Is(err, routing.ErrOutOfBounds):
		return huma.Error422UnprocessableEntity("no path near this point")
	case errors.Is(err, routing.ErrNoConnection):
		return huma.Error422UnprocessableEntity("no connection between these points with this profile")
	case errors.Is(err, routing.ErrElevation):
		slog.WarnContext(ctx, "leg elevation failed", "err", err)
		return huma.Error503ServiceUnavailable("elevation service unavailable, please retry")
	}
	return err
}

// reachTo gives the areas from which p is reached and the stops and huts in
// them, each with its time and grade.
func reachTo(ctx context.Context, d Deps, p geo.Point, profile string, pace float64) ([]routing.ReachArea, []reachStart, error) {
	areas, way, err := d.Router.ReachTo(ctx, p, profile, pace)
	if err != nil || len(areas) == 0 || d.Places == nil {
		return areas, []reachStart{}, err
	}
	// As far as the largest area reaches.
	radius := 0.0
	for _, c := range areas[len(areas)-1].Outline[0] {
		radius = max(radius, geo.Distance(p, geo.Point{Lon: c[0], Lat: c[1]}))
	}
	places, err := d.Places.Around(ctx, places.Query{Lon: p.Lon, Lat: p.Lat, Kinds: []string{"pt_stop", "hut"},
		RadiusM: int(radius) + 1}, startCandidates)
	if err != nil {
		return nil, nil, err
	}
	starts := []reachStart{}
	for _, pl := range places {
		s, grade, ok := way.Way(geo.Point{Lon: pl.At[0], Lat: pl.At[1]})
		if !ok {
			continue
		}
		starts = append(starts, reachStart{Name: pl.Name, Kind: pl.Kind, Detail: pl.Detail, At: pl.At, DurationS: s, SACGrade: grade})
	}
	slices.SortStableFunc(starts, func(a, b reachStart) int { return a.DurationS - b.DurationS })
	return areas, starts, nil
}
