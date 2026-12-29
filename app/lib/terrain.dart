import 'dart:async';

import 'package:maplibre/maplibre.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';

/// The terrain in 3D on a map, as on the website: seen from the side; flat
/// and from above again with the same button. Mapterhorn's open terrain
/// tiles, through the tile cache of [server].
class TerrainController {
  TerrainController(this.server);

  final String server;
  final on = ValueNotifier<bool>(false);
  MapController? map;

  static const _id = 'terrain';
  StyleController? _style;

  /// A map's style just loaded: 3D stays on over a new one.
  void attach(StyleController style) {
    _style = style;
    if (on.value) _show();
  }

  void toggle() {
    on.value = !on.value;
    _show();
  }

  Future<void> _show() async {
    final style = _style;
    if (style == null) return;
    try {
      if (on.value && !style.sources.any((s) => s.id == _id)) {
        await style.sources.add(
          RasterDemSource.tiles(
            id: _id,
            tiles: ['$server/tiles/terrain/{z}/{x}/{y}.webp'],
            encoding: const RasterDemTerrariumEncoding(),
            maxZoom: 14,
            attribution: '© Mapterhorn',
          ),
        );
      }
      style.setTerrain(on.value ? const StyleTerrain(sourceId: _id) : null);
      await map?.animateCamera(.position(pitch: on.value ? 60 : 0));
    } on Object {
      // the map went away meanwhile
    }
  }

  void dispose() {
    _style = null;
    map = null;
  }
}

/// Switches a map's terrain between 3D and flat.
class TerrainButton extends StatelessWidget {
  const TerrainButton({super.key, required this.terrain});
  final TerrainController terrain;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return ValueListenableBuilder(
      valueListenable: terrain.on,
      builder: (context, on, _) => FloatingActionButton.small(
        key: const Key('map-3d'),
        heroTag: null, // several on a stack of screens
        tooltip: on ? t.map3dOff : t.map3dOn,
        backgroundColor: on ? colors.primary : null,
        foregroundColor: on ? colors.onPrimary : null,
        onPressed: terrain.toggle,
        child: const Icon(Icons.terrain),
      ),
    );
  }
}
