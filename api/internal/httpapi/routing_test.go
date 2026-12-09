package httpapi

import (
	"context"
	"encoding/json"
	"math"
	"net/http"
	"net/http/httptest"
	"net/url"
	"os"
	"strings"
	"sync/atomic"
	"testing"

	"github.com/danielgtaylor/huma/v2"

	"github.com/tellbow/alvyo/api/internal/auth"
	"github.com/tellbow/alvyo/api/internal/mailer"
	"github.com/tellbow/alvyo/api/internal/places"
	"github.com/tellbow/alvyo/api/internal/routing"
	"github.com/tellbow/alvyo/api/internal/spam"
	"github.com/tellbow/alvyo/api/internal/testdb"
	"github.com/tellbow/alvyo/swiss/geo"
)

type flatSampler struct{}

func (flatSampler) Sample(_ context.Context, pts []geo.Point) ([]float64, error) {
	return make([]float64, len(pts)), nil
}

// newRoutingServer serves the recorded First → Bachalpsee GraphHopper
// response for every route request, or a PointNotFound error if broken.
func newRoutingServer(t *testing.T) *testServer {
	t.Helper()
	fixture, err := os.ReadFile("../routing/testdata/gh_first_bachalpsee.json")
	if err != nil {
		t.Fatal(err)
	}
	gh := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		var req struct {
			Points  [][2]float64
			Profile string
		}
		_ = json.NewDecoder(r.Body).Decode(&req)
		// "far away" test point; 8.1: only on an alpine route
		if req.Points[0][0] < 7 || req.Points[0][0] == 8.1 && req.Profile == "hike" {
			w.WriteHeader(http.StatusBadRequest)
			_, _ = w.Write([]byte(`{"message":"Cannot find point 0","hints":[{"details":"com.graphhopper.util.exceptions.PointNotFoundException"}]}`))
			return
		}
		_, _ = w.Write(fixture)
	}))
	t.Cleanup(gh.Close)

	pool := testdb.New(t)
	rec := &mailer.Recorder{}
	h, _ := New(Deps{
		Spam: spam.Off(),
		DB:   pool,
		Auth: &auth.Service{DB: pool, Mail: rec, PublicURL: origin},
		Router: &routing.Router{
			GraphHopper: &routing.GraphHopper{URL: gh.URL},
			Elevation:   flatSampler{},
			Trails:      &routing.TrailMatcher{DB: pool},
		},
		PublicURL: origin,
	})
	srv := httptest.NewServer(h)
	t.Cleanup(srv.Close)
	return &testServer{Server: srv, mail: rec, db: pool}
}

func legBody(fromLon float64) map[string]any {
	return map[string]any{
		"from": map[string]any{"lon": fromLon, "lat": 46.6597},
		"to":   map[string]any{"lon": 8.0247, "lat": 46.6703},
	}
}

func TestRouteLeg(t *testing.T) {
	s := newRoutingServer(t)
	c := s.client(t)

	if code, _ := c.do("POST", "/api/v1/routing/leg", legBody(8.0535)); code != http.StatusUnauthorized {
		t.Errorf("anonymous leg: %d, want 401", code)
	}
	s.signup(c, "fiona@example.ch", "fiona")
	code, body := c.do("POST", "/api/v1/routing/leg", legBody(8.0535))
	if code != http.StatusOK {
		t.Fatalf("leg: %d %s", code, body)
	}
	var leg routing.Leg
	if err := json.Unmarshal(body, &leg); err != nil {
		t.Fatal(err)
	}
	if leg.DistanceM < 2800 || len(leg.Coordinates) < 100 || leg.SAC.Grade != 2 || leg.Warnings == nil {
		t.Errorf("leg: %.0f m, %d vertices, T%d, warnings %v", leg.DistanceM, len(leg.Coordinates), leg.SAC.Grade, leg.Warnings)
	}

	// Outside Switzerland → validation error; unroutable point → 422 message.
	if code, _ := c.do("POST", "/api/v1/routing/leg", legBody(2.35)); code != http.StatusUnprocessableEntity {
		t.Errorf("out of bounds: %d", code)
	}
	code, body = c.do("POST", "/api/v1/routing/leg", legBody(6.5))
	if code != http.StatusUnprocessableEntity || !json.Valid(body) {
		t.Errorf("no path: %d %s", code, body)
	}

	// Reached only with the alpine profile: 422 naming its grade.
	code, body = c.do("POST", "/api/v1/routing/leg", legBody(8.1))
	var e huma.ErrorModel
	if err := json.Unmarshal(body, &e); code != http.StatusUnprocessableEntity || err != nil ||
		len(e.Errors) != 1 || e.Errors[0].Message != alpineOnlyMessage || e.Errors[0].Value != 2.0 {
		t.Errorf("alpine only: %d %s", code, body)
	}
	if code, body := c.do("GET", "/api/v1/routing/profiles", nil); code != http.StatusOK {
		t.Errorf("profiles: %d %s", code, body)
	}

	// The ways a leg can be dragged onto, as lines; a point without a path: 422.
	code, body = c.do("POST", "/api/v1/routing/alternatives", legBody(8.0535))
	var alts struct{ Ways [][][2]float64 }
	if err := json.Unmarshal(body, &alts); code != http.StatusOK || err != nil || len(alts.Ways) == 0 || len(alts.Ways[0]) < 100 {
		t.Errorf("alternatives: %d %.200s", code, body)
	}
	if code, _ := c.do("POST", "/api/v1/routing/alternatives", legBody(6.5)); code != http.StatusUnprocessableEntity {
		t.Errorf("alternatives without a path: %d", code)
	}
}

func TestRouteTurns(t *testing.T) {
	// GraphHopper matches the line of newRouteBody (8.0 → 8.004 at 46.5° N)
	// onto itself, turning right at 8.002.
	var failing atomic.Bool
	gh := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.URL.Path != "/match" || failing.Load() {
			w.WriteHeader(http.StatusInternalServerError)
			return
		}
		_, _ = w.Write([]byte(`{"paths":[{"points":{"coordinates":[[8.0,46.5],[8.002,46.5],[8.004,46.5]]},
			"instructions":[{"sign":0,"interval":[0,1]},{"sign":2,"interval":[1,2]},{"sign":4,"interval":[2,2]}]}]}`))
	}))
	t.Cleanup(gh.Close)
	s := newTestServerWith(t, func(d *Deps) {
		d.Router = &routing.Router{GraphHopper: &routing.GraphHopper{URL: gh.URL}}
	})
	owner, other, anon := s.client(t), s.client(t), s.client(t)
	s.signup(owner, "owner@example.ch", "owner")
	s.signup(other, "other@example.ch", "other")
	_, body := owner.do("POST", "/api/v1/routes", newRouteBody("Gratweg", "private"))
	var r savedRoute
	_ = json.Unmarshal(body, &r)
	path := "/api/v1/routes/" + r.ID + "/turns"

	code, body := owner.do("GET", path, nil)
	var out struct{ Turns []routing.Turn }
	if err := json.Unmarshal(body, &out); code != http.StatusOK || err != nil {
		t.Fatalf("turns: %d %s", code, body)
	}
	if len(out.Turns) != 1 || out.Turns[0].Kind != "right" || math.Abs(out.Turns[0].AlongM-153) > 2 {
		t.Errorf("turns: %s", body)
	}
	if code, _ := anon.do("GET", path, nil); code != http.StatusUnauthorized {
		t.Errorf("anonymous: %d", code)
	}
	if code, _ := other.do("GET", path, nil); code != http.StatusNotFound {
		t.Errorf("someone else's private route: %d", code)
	}
	failing.Store(true)
	if code, _ := owner.do("GET", path, nil); code != http.StatusServiceUnavailable {
		t.Errorf("GraphHopper down: %d", code)
	}
}

func TestInternalErrorsHidden(t *testing.T) {
	// GraphHopper fails with a message of its own: the client sees only that
	// something went wrong.
	gh := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusInternalServerError)
		_, _ = w.Write([]byte(`{"message":"java.lang.OutOfMemoryError at /opt/graphhopper/secret"}`))
	}))
	t.Cleanup(gh.Close)
	s := newTestServerWith(t, func(d *Deps) {
		d.Router = &routing.Router{GraphHopper: &routing.GraphHopper{URL: gh.URL}, Elevation: flatSampler{}}
	})
	c := s.client(t)
	s.signup(c, "fiona@example.ch", "fiona")
	code, body := c.do("POST", "/api/v1/routing/leg", legBody(8.0535))
	if code != http.StatusInternalServerError || strings.Contains(string(body), "secret") || strings.Contains(string(body), "graphhopper") {
		t.Errorf("leg: %d %s", code, body)
	}
}

func TestRouteReach(t *testing.T) {
	var asked atomic.Value
	gh := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		asked.Store(r.URL.Query())
		if r.URL.Query().Get("point") == "47.100000,9.200000" { // in a lake
			w.WriteHeader(http.StatusBadRequest)
			_, _ = w.Write([]byte(`{"message":"Point not found","hints":[{"details":"com.graphhopper.util.exceptions.PointNotFoundException"}]}`))
			return
		}
		// The shortest path tree (both ways for there and back).
		_, _ = w.Write([]byte("from_node,to_node,time,geometry,grade\n-1,0,0,9.4466 47.0446,0\n0,1,600000,9.4466 47.0446;9.46 47.05,3\n"))
	}))
	t.Cleanup(gh.Close)
	pool := testdb.New(t)
	rec := &mailer.Recorder{}
	h, _ := New(Deps{
		Spam:      spam.Off(),
		DB:        pool,
		Auth:      &auth.Service{DB: pool, Mail: rec, PublicURL: origin},
		Router:    &routing.Router{GraphHopper: &routing.GraphHopper{URL: gh.URL}, Outlines: &routing.Outliner{DB: pool}},
		Places:    &places.Store{DB: pool},
		PublicURL: origin,
	})
	srv := httptest.NewServer(h)
	t.Cleanup(srv.Close)
	s := &testServer{Server: srv, mail: rec, db: pool}
	c := s.client(t)
	from := func(lon, lat float64) map[string]any {
		return map[string]any{"from": map[string]any{"lon": lon, "lat": lat}, "profile": "alpine"}
	}

	if code, _ := c.do("POST", "/api/v1/routing/reach", from(9.4466, 47.0446)); code != http.StatusUnauthorized {
		t.Errorf("anonymous: %d, want 401", code)
	}
	s.signup(c, "rea@example.ch", "rea")
	if _, err := pool.Exec(context.Background(), `UPDATE users SET speed_factor = 2 WHERE username = 'rea'`); err != nil {
		t.Fatal(err)
	}

	code, body := c.do("POST", "/api/v1/routing/reach", from(9.4466, 47.0446))
	if code != http.StatusOK {
		t.Fatalf("reach: %d %s", code, body)
	}
	var out struct {
		Areas []routing.ReachArea `json:"areas"`
	}
	_ = json.Unmarshal(body, &out)
	if len(out.Areas) != 3 || out.Areas[0].Hours != 2 || out.Areas[2].Hours != 8 || len(out.Areas[2].Outline[0]) < 4 {
		t.Errorf("areas %s", body)
	}
	// The alpine ways, eight hours at half the signposts' pace: 4 h of Swiss time, and 15 % beyond.
	q := asked.Load().(url.Values)
	if q["profile"][0] != "alpine_time" || q["time_limit"][0] != "16560" || q["reverse_flow"][0] != "false" {
		t.Errorf("asked GraphHopper %v", q)
	}

	// Back at the start: from the shortest path trees, each way timed.
	back := from(9.4466, 47.0446)
	back["back"] = true
	code, body = c.do("POST", "/api/v1/routing/reach", back)
	_ = json.Unmarshal(body, &out)
	if code != http.StatusOK || len(out.Areas) != 3 || out.Areas[0].Hours != 2 {
		t.Errorf("there and back: %d %s", code, body)
	}
	if q := asked.Load().(url.Values); q["reverse_flow"] == nil {
		t.Errorf("there and back asked GraphHopper %v", q)
	}

	// Towards the point: the stops and huts on the tree's paths, timed at
	// the user's pace (2) with the hardest grade on the way.
	for _, p := range []struct {
		kind, name string
		lon, lat   float64
	}{{"hut", "Hütte am Weg", 9.4601, 47.0501}, {"pt_stop", "Weit weg", 9.6, 47.1}, {"hotel", "Hotel am Weg", 9.46, 47.05}} {
		if _, err := pool.Exec(context.Background(), `INSERT INTO places (kind, name, source, source_id, geom)
			VALUES ($1, $2, 'osm', $2, ST_SetSRID(ST_MakePoint($3, $4), 4326))`, p.kind, p.name, p.lon, p.lat); err != nil {
			t.Fatal(err)
		}
	}
	to := from(9.4466, 47.0446)
	to["to"] = true
	code, body = c.do("POST", "/api/v1/routing/reach", to)
	var towards struct {
		Areas  []routing.ReachArea `json:"areas"`
		Starts []reachStart        `json:"starts"`
	}
	_ = json.Unmarshal(body, &towards)
	if code != http.StatusOK || len(towards.Areas) != 3 || len(towards.Starts) != 1 ||
		towards.Starts[0].Name != "Hütte am Weg" || towards.Starts[0].DurationS != 1200 || towards.Starts[0].SACGrade != 3 {
		t.Errorf("towards: %d %s", code, body)
	}
	if q := asked.Load().(url.Values); q["reverse_flow"][0] != "true" {
		t.Errorf("towards asked GraphHopper %v", q)
	}
	to["back"] = true
	if code, _ := c.do("POST", "/api/v1/routing/reach", to); code != http.StatusUnprocessableEntity {
		t.Errorf("towards and back: %d, want 422", code)
	}

	if code, _ := c.do("POST", "/api/v1/routing/reach", from(9.2, 47.1)); code != http.StatusUnprocessableEntity {
		t.Errorf("no path near the point: %d, want 422", code)
	}
}
