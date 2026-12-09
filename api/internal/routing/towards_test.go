package routing

import (
	"context"
	"fmt"
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"

	"github.com/tellbow/alvyo/api/internal/testdb"
	"github.com/tellbow/alvyo/swiss/geo"
)

// To a summit: a path from the east, a node every 0.005° (about 380 m), 10
// minutes a node; T4 below the summit, so every way to it is T4 (the tree
// carries the hardest grade along).
func TestReachTo(t *testing.T) {
	var asked *http.Request
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		asked = r
		var b strings.Builder
		b.WriteString("from_node,to_node,time,geometry,grade\n-1,0,0,9.4 47.0,0\n")
		for i := 1; i <= 60; i++ {
			fmt.Fprintf(&b, "%d,%d,%d,%.3f 47.0;%.3f 47.0,4\n", i-1, i, i*10*60000, 9.4+float64(i-1)*0.005, 9.4+float64(i)*0.005)
		}
		_, _ = w.Write([]byte(b.String()))
	}))
	defer srv.Close()
	r := &Router{GraphHopper: &GraphHopper{URL: srv.URL}, Outlines: &Outliner{DB: testdb.New(t)}}

	areas, way, err := r.ReachTo(context.Background(), geo.Point{Lon: 9.4, Lat: 47.0}, "alpine", 1.2)
	if err != nil {
		t.Fatal(err)
	}
	if q := asked.URL.Query(); q.Get("reverse_flow") != "true" || q.Get("profile") != "alpine_time" {
		t.Errorf("asked %v", asked.URL)
	}
	if len(areas) != 3 {
		t.Fatalf("areas %+v", areas)
	}
	// Node 6, 100 m off the path: an hour at pace 1, 72 min at 1.2.
	if s, g, ok := way.Way(geo.Point{Lon: 9.43, Lat: 47.0009}); !ok || s != 72*60 || g != 4 {
		t.Errorf("node 6: %d s, T%d, %v", s, g, ok)
	}
	// 500 m off the path, or beyond eight hours at pace 1.2 (node 41): none.
	if _, _, ok := way.Way(geo.Point{Lon: 9.43, Lat: 47.0045}); ok {
		t.Error("500 m off the path")
	}
	if _, _, ok := way.Way(geo.Point{Lon: 9.605, Lat: 47.0}); ok {
		t.Error("beyond eight hours")
	}
}

// An image from before the grade sends four columns: grade unknown.
func TestSptWithoutGrade(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, _ *http.Request) {
		_, _ = w.Write([]byte("from_node,to_node,time,geometry\n-1,0,0,9.4 47.0\n0,1,600000,9.4 47.0;9.405 47.0\n"))
	}))
	defer srv.Close()
	edges, err := (&GraphHopper{URL: srv.URL}).spt(context.Background(), geo.Point{Lon: 9.4, Lat: 47.0}, "hike", 600, true)
	if err != nil || len(edges) != 2 || edges[1].grade != 0 {
		t.Fatalf("%+v %v", edges, err)
	}
}
