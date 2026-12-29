import 'dart:convert';
import 'dart:ui';

import 'package:maplibre/maplibre.dart';

/// Switzerland and Liechtenstein with a margin; no tiles outside.
const chBounds = [5.7, 45.6, 10.8, 48.0];

/// How far the maps go: the map's centre stays around Switzerland, as on the
/// website, and zoomed out it still fills the screen. Without them a pinch
/// showed the world, black but for the tiles' edge (feedback issue 93).
/// iOS keeps the whole map view inside, also what lies under a sheet or a
/// button: room on every side, or the border regions could not be pushed
/// into view (issue 96).
const chMaxBounds = GeoBox(west: 3.5, east: 13.0, south: 43.0, north: 49.5);
const chMinZoom = 6.0;

/// The options of every map: [style], first showing [view].
MapOptions mapOptions(String style, ({double lon, double lat, double zoom}) view) => MapOptions(
  style: .json(style),
  initCamera: .position(
    center: Geographic(lon: view.lon, lat: view.lat),
    zoom: view.zoom,
  ),
  minZoom: chMinZoom,
  maxBounds: chMaxBounds,
  maxPitch: const .fixed(60), // the 3D view's, at every zoom
);

/// What [map] draws in [layerIds] under a finger at [at], which is wider
/// than a line or a dot.
Future<List<RenderedFeature>> underFinger(MapController map, Offset at, List<String> layerIds) =>
    map.queryRenderedFeatures(.rect(Rect.fromCircle(center: at, radius: 16)), layerIds: layerIds);

const _layers = [
  // Where there are no tiles, as beside an offline map: black on Android otherwise.
  {
    'id': 'background',
    'type': 'background',
    'paint': {'background-color': '#ffffff'},
  },
  {'id': 'landeskarte', 'type': 'raster', 'source': 'landeskarte'},
  {'id': 'wanderwege', 'type': 'raster', 'source': 'wanderwege'},
];

/// The swisstopo national map with the hiking trail overlay, through the
/// Alvyo tile cache of [server].
String swisstopoStyle(String server) {
  Map<String, Object> raster(String layer, String ext, int maxzoom) => {
    'type': 'raster',
    'tiles': ['$server/tiles/wmts/$layer/{z}/{x}/{y}.$ext'],
    'tileSize': 256,
    'maxzoom': maxzoom,
    'bounds': chBounds,
    'attribution': '© swisstopo',
  };
  return jsonEncode({
    'version': 8,
    'sources': {
      'landeskarte': raster('ch.swisstopo.pixelkarte-farbe', 'jpeg', 19),
      'wanderwege': raster('ch.swisstopo.swisstlm3d-wanderwege', 'png', 18),
    },
    'layers': _layers,
  });
}

/// A saved offline map: [files] are its PMTiles files by layer.
String offlineStyle(Map<String, String> files) => jsonEncode({
  'version': 8,
  'sources': {
    for (final e in files.entries) e.key: {'type': 'raster', 'url': 'pmtiles://${Uri.file(e.value)}', 'tileSize': 256},
  },
  'layers': _layers,
});
