import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:geolocator/geolocator.dart';
import 'package:maplibre/maplibre.dart';

import 'l10n/app_localizations.dart';
import 'navigation/gps.dart';

/// The phone's position on a map, if the app may already use the location;
/// never asks. In [MapLibreMap.children]. Looked up every few seconds, not
/// the GPS stream of a hike: geolocator has one stream for the whole app,
/// and the first listener's settings would hold for the hike too.
class MyLocationDot extends StatefulWidget {
  const MyLocationDot({super.key});

  @override
  State<MyLocationDot> createState() => _MyLocationDotState();
}

class _MyLocationDotState extends State<MyLocationDot> {
  final _at = StreamController<UserLocation>();
  late final Timer _timer;
  bool _looking = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => _look());
    _look();
  }

  @override
  void dispose() {
    _timer.cancel();
    _at.close();
    super.dispose();
  }

  Future<void> _look() async {
    // Not under another screen, nor with the app in the background.
    final app = WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed;
    if (_looking || app != AppLifecycleState.resumed || !TickerMode.getValuesNotifier(context).value.enabled) return;
    _looking = true;
    final p = await knownFix(maxAge: const Duration(seconds: 10));
    _looking = false;
    if (p == null || !mounted) return;
    _at.add(
      UserLocation(
        position: Geographic(lon: p.longitude, lat: p.latitude),
        accuracy: p.accuracy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => UserLocationLayer(
    locations: _at.stream,
    style: const UserLocationStyle(color: Color(0xff2563eb)), // as the dot of a hike
  );
}

/// «Mein Standort» as in Apple's and Google's maps: moves the map to the
/// phone's position; asks for the location first, or opens the settings
/// where only they can help.
class MyLocationButton extends StatefulWidget {
  const MyLocationButton({super.key, required this.map});

  /// The map, once created.
  final MapController? Function() map;

  @override
  State<MyLocationButton> createState() => _MyLocationButtonState();
}

class _MyLocationButtonState extends State<MyLocationButton> {
  bool _finding = false;

  Future<void> _locate() async {
    setState(() => _finding = true);
    final ({double lon, double lat})? at;
    try {
      if (!await _allowed()) return;
      at = await knownPosition(maxAge: const Duration(minutes: 1));
    } on Object {
      return; // a question already open
    } finally {
      if (mounted) setState(() => _finding = false);
    }
    if (!mounted) return;
    final map = widget.map();
    if (at == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).discoverNearbyUnknown)));
      return;
    }
    if (map == null) return;
    try {
      await map.animateCamera(
        .position(
          center: Geographic(lon: at.lon, lat: at.lat),
          zoom: max(map.getCamera().zoom, 15),
        ),
        animation: .ease(duration: const Duration(milliseconds: 600)),
      );
    } on Object {
      // cut short by a gesture
    }
  }

  /// Whether the location may be used now; asks, or opens the settings.
  Future<bool> _allowed() async {
    switch (await locationAccess()) {
      case LocationAccess.off:
        await Geolocator.openLocationSettings();
        return false;
      case LocationAccess.settings:
        await Geolocator.openAppSettings();
        return false;
      case LocationAccess.ask:
        final p = await Geolocator.requestPermission();
        return p == LocationPermission.whileInUse || p == LocationPermission.always;
      case LocationAccess.allowed:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) => FloatingActionButton.small(
    key: const Key('map-my-location'),
    heroTag: null, // several on a stack of screens
    tooltip: AppLocalizations.of(context).mapMyLocation,
    onPressed: _finding ? null : _locate,
    child: _finding
        ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
        : const Icon(Icons.my_location),
  );
}
