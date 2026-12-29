import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

import '../l10n/app_localizations.dart';
import 'tracker.dart';

/// Whether the app may use the location; asks the first time.
Future<bool> locationAllowed() async {
  if (!await Geolocator.isLocationServiceEnabled()) return false;
  var p = await Geolocator.checkPermission();
  if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
  return p == LocationPermission.whileInUse || p == LocationPermission.always;
}

/// What stands between the app and the phone's position: nothing, a
/// question still to ask, the phone's settings (asked before and refused
/// for good), or the location switched off.
enum LocationAccess { allowed, ask, settings, off }

/// The [LocationAccess] now; never asks.
Future<LocationAccess> locationAccess() async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) return LocationAccess.off;
    return switch (await Geolocator.checkPermission()) {
      LocationPermission.whileInUse || LocationPermission.always => LocationAccess.allowed,
      LocationPermission.deniedForever => LocationAccess.settings,
      _ => LocationAccess.ask,
    };
  } on Object {
    return LocationAccess.ask; // no plugin (tests)
  }
}

/// GPS positions for hiking: the best accuracy, every 5 m, also while the
/// phone is locked (iOS shows the location indicator, Android a
/// notification of the foreground service that keeps the app running).
Stream<Fix> gpsFixes(AppLocalizations t) {
  final settings = switch (defaultTargetPlatform) {
    TargetPlatform.iOS => AppleSettings(
      accuracy: LocationAccuracy.best,
      activityType: ActivityType.fitness,
      distanceFilter: 5,
      allowBackgroundLocationUpdates: true,
      showBackgroundLocationIndicator: true,
    ),
    TargetPlatform.android => AndroidSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 5,
      foregroundNotificationConfig: ForegroundNotificationConfig(
        notificationTitle: t.gpsServiceTitle,
        notificationText: t.gpsServiceText,
        notificationIcon: const AndroidResource(name: 'ic_notification'),
        enableWakeLock: true,
        setOngoing: true,
      ),
    ),
    _ => const LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 5),
  };
  return Geolocator.getPositionStream(
    locationSettings: settings,
  ).map((p) => Fix(lon: p.longitude, lat: p.latitude, ele: p.altitude, accuracyM: p.accuracy, time: p.timestamp));
}

/// Where the phone is, when the app may already use the location; never
/// asks. Null without permission or without a fix within a few seconds.
/// With [maxAge], a last known position older than that is not taken (it
/// may be where the train left from).
Future<({double lon, double lat})?> knownPosition({Duration? maxAge}) async {
  final at = await knownFix(maxAge: maxAge);
  return at == null ? null : (lon: at.longitude, lat: at.latitude);
}

/// [knownPosition] with its accuracy.
Future<Position?> knownFix({Duration? maxAge}) async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) return null;
    final p = await Geolocator.checkPermission();
    if (p != LocationPermission.whileInUse && p != LocationPermission.always) return null;
    final last = await Geolocator.getLastKnownPosition();
    final fresh = last != null && (maxAge == null || DateTime.now().difference(last.timestamp) <= maxAge);
    return fresh
        ? last
        : await Geolocator.getCurrentPosition(
            locationSettings: LocationSettings(
              accuracy: maxAge == null ? LocationAccuracy.low : LocationAccuracy.high,
              timeLimit: Duration(seconds: maxAge == null ? 5 : 15),
            ),
          );
  } on Object {
    return null; // no fix in time, or no plugin (tests)
  }
}

/// Why fixes stopped coming: waiting for the sky, the location taken away,
/// or switched off.
enum GpsProblem { lost, denied, off }

GpsProblem gpsProblem(Object error) => switch (error) {
  PermissionDeniedException() => GpsProblem.denied,
  LocationServiceDisabledException() => GpsProblem.off,
  _ => GpsProblem.lost,
};
