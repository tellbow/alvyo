import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:maplibre/maplibre.dart';
// What a style's layers and sources call on the map; not exported.
// ignore: depend_on_referenced_packages, implementation_imports
import 'package:maplibre_platform_interface/maplibre_platform_interface.dart' show StyleBackend;

/// A map's style that records what is done to it, with the plugin's own
/// checks (a layer needs its source, …); it brings the hiking trails, and
/// the layer «places» unless the test adds it.
class RecordingStyle extends Fake implements StyleController {
  RecordingStyle({bool places = true}) {
    layers.load([
      {'type': 'background', 'id': 'wanderwege'},
      if (places) {'type': 'background', 'id': 'places'},
    ]);
  }

  /// The data of the GeoJSON sources, by id.
  final data = <String, String>{};
  final calls = <String>[];
  late final _backend = _Backend(this);
  @override
  late final sources = StyleSources(_backend, layers: () => layers);
  @override
  late final layers = StyleLayers(_backend, sources: sources);

  @override
  void setTerrain(StyleTerrain? terrain) => calls.add('setTerrain ${terrain?.sourceId}');

  @override
  Future<void> addImageFromCanvas({
    required String id,
    required void Function(Canvas canvas) painter,
    required double width,
    required double height,
    StyleImageOptions options = const StyleImageOptions(),
  }) async {}
}

class _Backend extends Fake implements StyleBackend {
  _Backend(this.style);
  final RecordingStyle style;

  @override
  Future<void> addSource(Source source) async {
    if (source is GeoJsonSourceData) style.data[source.id] = source.data.toText();
    final tiles = switch (source) {
      RasterSourceTiles(:final tiles) || RasterDemSourceTiles(:final tiles) => ' ${tiles.single}',
      _ => '',
    };
    style.calls.add('addSource ${source.id}$tiles');
  }

  @override
  Future<void> setGeoJsonData(String id, GeoJsonData data) async => style.data[id] = data.toText();

  @override
  Future<void> removeSource(String id) async => style.calls.add('removeSource $id');

  @override
  Future<void> addLayer(Map<String, Object?> json, {String? belowLayerId}) async =>
      style.calls.add('addLayer ${json['id']} on ${json['source']} below $belowLayerId');

  @override
  Future<void> removeLayer(String id) async => style.calls.add('removeLayer $id');
}
