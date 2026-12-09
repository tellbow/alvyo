package routing

import (
	"context"
	"math"

	"github.com/tellbow/alvyo/swiss/geo"
)

// startSnapM: a starting point (a stop, a hut) counts as on the tree's
// paths when one of its nodes is this close.
const startSnapM = 300

// ReachTo returns the areas from which p is reached within ReachHours at
// pace, the smallest first, and the way to p from the points in them. The
// same tree as Reach searched backwards, so a climb to p is timed as one.
func (r *Router) ReachTo(ctx context.Context, p geo.Point, profile string, pace float64) ([]ReachArea, *Towards, error) {
	if pace <= 0 {
		pace = 1
	}
	most := float64(ReachHours[len(ReachHours)-1]) * 3600 / pace
	edges, err := r.GraphHopper.spt(ctx, p, profile, most*overreach, true)
	if err != nil {
		return nil, nil, err
	}
	areas, err := r.areas(ctx, pace, edges, func(_ int64, ms float64) float64 { return ms })
	if err != nil {
		return nil, nil, err
	}
	return areas, towards(edges, most*1000, pace), nil
}

// Towards holds the tree's nodes within the longest time, by cell.
type Towards struct {
	pace  float64
	cells map[[2]int][]towardNode
}

type towardNode struct {
	at    geo.Point
	ms    float64
	grade int
}

func towards(edges []sptEdge, limitMS, pace float64) *Towards {
	best := map[int64]towardNode{}
	for _, e := range edges {
		if e.ms > limitMS || len(e.way) == 0 {
			continue
		}
		end := e.way[len(e.way)-1]
		if n, ok := best[e.to]; !ok || e.ms < n.ms {
			best[e.to] = towardNode{at: geo.Point{Lon: end[0], Lat: end[1]}, ms: e.ms, grade: e.grade}
		}
	}
	t := &Towards{pace: pace, cells: map[[2]int][]towardNode{}}
	for _, n := range best {
		c := cellOf(n.at)
		t.cells[c] = append(t.cells[c], n)
	}
	return t
}

func cellOf(p geo.Point) [2]int {
	return [2]int{int(math.Floor(p.Lon / cellLon)), int(math.Floor(p.Lat / cellLat))}
}

// Way returns the time from q to the point at pace, in seconds, and the
// hardest SAC grade on the way (1–6, 0 unknown), by the tree's node nearest
// to q within startSnapM; ok is false without one.
func (t *Towards) Way(q geo.Point) (seconds, grade int, ok bool) {
	c := cellOf(q)
	bestM := float64(startSnapM)
	var best towardNode
	// Cells are over 200 m: the ones around are enough for startSnapM.
	for i := c[0] - 2; i <= c[0]+2; i++ {
		for j := c[1] - 2; j <= c[1]+2; j++ {
			for _, n := range t.cells[[2]int{i, j}] {
				if d := geo.Distance(q, n.at); d <= bestM {
					bestM, best, ok = d, n, true
				}
			}
		}
	}
	if !ok {
		return 0, 0, false
	}
	return int(math.Round(best.ms * t.pace / 1000)), best.grade, true
}
