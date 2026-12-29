import 'package:flutter_test/flutter_test.dart';
import 'package:maplibre/maplibre.dart';
import 'package:alvyo/map_credit.dart';
import 'package:alvyo/terrain.dart';

import 'recording_style.dart';

class _Map extends Fake implements MapController {
  final pitches = <double?>[];

  @override
  Future<CameraAnimationResult> animateCamera(
    CameraUpdate update, {
    CameraAnimation animation = const CameraAnimation.ease(),
  }) async {
    pitches.add((update as CameraUpdatePosition).pitch);
    return CameraAnimationResult.completed;
  }
}

void main() {
  test('3D from the side, flat from above again; a new style keeps it', () async {
    final map = _Map();
    final terrain = TerrainController('https://alvyo.test')..map = map;
    final style = RecordingStyle();
    terrain.attach(style);
    await pumpEventQueue();
    expect(style.calls, isEmpty, reason: 'flat at first');

    terrain.toggle();
    await pumpEventQueue();
    expect(style.calls, ['addSource terrain https://alvyo.test/tiles/terrain/{z}/{x}/{y}.webp', 'setTerrain terrain']);
    expect(map.pitches, [60]);

    final other = RecordingStyle();
    terrain.attach(other);
    await pumpEventQueue();
    expect(other.calls.last, 'setTerrain terrain');

    other.calls.clear();
    terrain.toggle();
    terrain.toggle();
    terrain.toggle();
    await pumpEventQueue();
    expect(other.calls.last, 'setTerrain null');
    expect(other.calls.where((c) => c.startsWith('addSource')), isEmpty, reason: 'the source stays');
    expect(map.pitches.last, 0);
  });

  test('the credit names the terrain in 3D', () {
    expect(MapCredit.text({}, terrain: true), '© swisstopo · © OpenStreetMap · © Mapterhorn');
  });
}
