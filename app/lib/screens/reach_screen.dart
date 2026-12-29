import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart';

import '../analytics.dart';
import '../api.dart';
import '../camera.dart';
import '../format.dart';
import '../l10n/app_localizations.dart';
import '../map_credit.dart';
import '../map_style.dart';
import '../my_location.dart';
import '../navigation/gps.dart';
import '../north_button.dart';
import '../place_layer.dart';
import '../place_search.dart';
import '../terrain.dart';

import 'plan_sheet.dart';
import 'planner_screen.dart';
import 'wide.dart';

/// «Wie weit komme ich?»: from a point on the map, a place or where one is,
/// the areas reached on foot within 2, 4 and 8 hours at one's pace, as on
/// the website's «Reichweite». «Hierher» turns it round: from where the
/// point (a summit) is reached, and the stops and huts to start from.
class ReachScreen extends StatefulWidget {
  const ReachScreen({super.key, required this.api, @visibleForTesting this.map, this.embedded = false, this.onSaved});
  final Api api;

  /// A route planned from here was saved.
  final VoidCallback? onSaved;

  /// Inside Planen (requirement 69): without its app bar.
  final bool embedded;

  /// Instead of the map, in widget tests (MapLibre cannot render there).
  @visibleForTesting
  final Widget? map;

  @override
  State<ReachScreen> createState() => ReachScreenState();
}

/// The colours of the hours, as on the website.
const reachColors = {2: Color(0xff16a34a), 4: Color(0xffeab308), 8: Color(0xffdc2626)};

/// The fewest hours whose area holds [at] (inside an odd number of an
/// area's rings), or null outside all.
int? reachedWithin(List<ReachArea> areas, LonLat at) {
  int? best;
  for (final a in areas) {
    var inside = false;
    for (final ring in a.outline) {
      for (var i = 0, j = ring.length - 1; i < ring.length; j = i++) {
        final (xi, yi, xj, yj) = (ring[i][0], ring[i][1], ring[j][0], ring[j][1]);
        if ((yi > at.lat) != (yj > at.lat) && at.lon < (xj - xi) * (at.lat - yi) / (yj - yi) + xi) inside = !inside;
      }
    }
    if (inside && (best == null || a.hours < best)) best = a.hours;
  }
  return best;
}

/// The hours of the area a start's time falls into, for its colour.
int startBand(ReachStart s) => s.durationS <= 2 * 3600
    ? 2
    : s.durationS <= 4 * 3600
    ? 4
    : 8;

/// The starts within [hours], up to [grade] and of [kind] (null: all), in
/// their order.
List<ReachStart> filterStarts(List<ReachStart> starts, {required int hours, required int grade, String? kind}) => [
  for (final s in starts)
    if (s.durationS <= hours * 3600 && s.sacGrade <= grade && (kind == null || s.kind == kind)) s,
];

/// The list shows the quickest; the map all that pass the filter.
const _listed = 30;

String _hex(Color c) => '#${(c.toARGB32() & 0xffffff).toRadixString(16).padLeft(6, '0')}';

class ReachScreenState extends State<ReachScreen> {
  late final _places = PlaceLayer(widget.api, onTap: (p) => showPlace(context, p));
  MapController? _map;
  StyleController? _style;
  String _profile = 'hike';

  /// Back at the start within the hours (requirement 69); one way unless
  /// chosen.
  bool _back = false;

  /// «Hierher»: [_start] is the destination. Without the way back.
  bool _towards = false;
  bool get _return => _back && !_towards;
  List<ReachStart> _starts = const [];
  int _maxHours = 8, _maxGrade = 6;
  String? _kind;
  List<ReachStart> get _shownStarts => filterStarts(_starts, hours: _maxHours, grade: _maxGrade, kind: _kind);

  /// [found]: [name] is a place found by search, not «Punkt auf der Karte».
  ({LonLat at, String name, bool found})? _start;
  List<ReachArea> _areas = const [];
  bool _busy = false;
  String? _error;
  double _pace = 1;
  int _asked = 0;

  @override
  void initState() {
    super.initState();
    Analytics.instance.screen('reach');
    widget.api.me().then((me) {
      if (mounted) setState(() => _pace = me.speedFactor);
    }, onError: (Object _) {});
  }

  Future<void> _reach() async {
    final start = _start;
    if (start == null) return;
    final t = AppLocalizations.of(context);
    final mine = ++_asked;
    setState(() {
      _busy = true;
      _error = null;
    });
    List<ReachArea> areas = const [];
    List<ReachStart> starts = const [];
    String? error;
    try {
      (:areas, :starts) = await widget.api.reach(start.at, profile: _profile, back: _return, to: _towards);
    } on ApiException catch (e) {
      error = switch (e.status) {
        422 => t.reachErrorNoPath,
        429 => t.reachErrorBusy,
        _ => t.reachErrorOther,
      };
    } on Object {
      error = t.reachErrorOther;
    }
    if (!mounted || mine != _asked) return;
    setState(() {
      _busy = false;
      _areas = areas;
      _starts = starts;
      _error = error;
    });
    _draw();
    if (areas.isNotEmpty) _show(areas.last);
  }

  /// The map on [area] (the largest), in its part above the panel.
  void _show(ReachArea area) {
    final map = _map;
    final size = context.size;
    if (map == null || size == null || area.outline.isEmpty) return;
    // On a wide screen the panel is beside the map, not over it.
    final width = isWide(context) ? size.width - panelWidth : size.width;
    final above = size.height * (1 - PlanSheet.cover(context));
    final view = fitLine(area.outline.first, width, above, padding: 24, maxZoom: 13);
    // The centre moves down by half the panel, so the area sits above it.
    double y(double lat) {
      final s = sin(lat * pi / 180);
      return 0.5 - log((1 + s) / (1 - s)) / (4 * pi);
    }

    final cy = y(view.lat) + (size.height - above) / 2 / (512 * pow(2, view.zoom));
    final lat = 180 / pi * atan(_sinh(pi * (1 - 2 * cy)));
    map
        .animateCamera(
          .position(
            center: Geographic(lon: view.lon, lat: lat),
            zoom: view.zoom,
          ),
          animation: const .fly(),
        )
        .ignore();
  }

  static double _sinh(double x) => (exp(x) - exp(-x)) / 2;

  void _startAt(LonLat at, String name, {bool found = false}) {
    setState(() => _start = (at: at, name: name, found: found));
    _draw();
    _reach();
  }

  void _pick(FoundPlace p) {
    _startAt((lon: p.lon, lat: p.lat), p.name, found: true);
    _moveTo(p.lon, p.lat);
  }

  Future<void> _here() async {
    final t = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final at = await locationAllowed() ? await knownPosition() : null;
    if (!mounted) return;
    if (at == null) {
      messenger.showSnackBar(SnackBar(content: Text(t.reachNoPosition)));
      return;
    }
    _startAt(at, t.reachHere);
    _moveTo(at.lon, at.lat);
  }

  void _moveTo(double lon, double lat) {
    final map = _map;
    if (map == null) return;
    map
        .animateCamera(
          .position(
            center: Geographic(lon: lon, lat: lat),
            zoom: min(map.getCamera().zoom, 10),
          ),
          animation: const .fly(),
        )
        .ignore();
  }

  /// A tap inside the areas: a route there from the start, with the same
  /// profile (and back with «Zurück zum Start»), or start from there; with
  /// «Hierher» from there to the destination.
  /// Called by tests too: their taps do not reach the native map.
  @visibleForTesting
  Future<void> tapped(LonLat at) async {
    final t = AppLocalizations.of(context);
    final start = _start;
    final hours = start == null ? null : reachedWithin(_areas, at);
    if (start == null || hours == null) return _startAt(at, t.reachMapPoint);
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                _return ? t.reachWithinBack(hours) : t.reachWithin(hours),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            ListTile(
              key: const Key('reach-plan-here'),
              leading: const Icon(Icons.route_outlined),
              title: Text(_towards ? t.reachPlanFrom : t.reachPlanHere),
              subtitle: _return ? Text(t.plannerRoundTrip) : null,
              onTap: () => Navigator.pop(context, 'plan'),
            ),
            ListTile(
              key: const Key('reach-start-here'),
              leading: const Icon(Icons.radar),
              title: Text(_towards ? t.reachTargetHere : t.reachStartHere),
              onTap: () => Navigator.pop(context, 'start'),
            ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    if (choice == 'start') _startAt(at, t.reachMapPoint);
    if (choice != 'plan') return;
    await (_towards ? _plan(at, null, start.at) : _plan(start.at, start.found ? start.name : null, at));
  }

  /// The planner with a route from [from], called [name], to [to].
  Future<void> _plan(LonLat from, String? name, LonLat to) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => PlannerScreen(
        api: widget.api,
        plan: (from: from, name: name, to: to, profile: _profile, roundTrip: _return),
        onSaved: widget.onSaved,
        map: widget.map,
      ),
    ),
  );

  void _planFrom(ReachStart s) {
    if (_start case final target?) _plan(s.at, s.name, target.at);
  }

  /// «Hütte · ≈ 2 h 10 min · T4»; the time is at one's pace already.
  String _startDetail(AppLocalizations t, ReachStart s) => [
    placeKindText(t, s.kind, s.detail),
    '≈ ${formatDuration(s.durationS)}',
    if (s.sacGrade > 0) 'T${s.sacGrade}',
  ].join(' · ');

  /// A tap on a starting point's dot: what it is, and planning from it.
  Future<void> _offerStart(ReachStart s) async {
    final t = AppLocalizations.of(context);
    final plan = await showModalBottomSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(s.name, style: Theme.of(context).textTheme.titleMedium),
              subtitle: Text(_startDetail(t, s)),
            ),
            ListTile(
              leading: const Icon(Icons.route_outlined),
              title: Text(t.reachPlanFrom),
              onTap: () => Navigator.pop(context, true),
            ),
          ],
        ),
      ),
    );
    if (plan == true && mounted) _planFrom(s);
  }

  LonLat? _near() {
    final c = _map?.getCamera().center;
    return c == null ? null : (lon: c.lon, lat: c.lat);
  }

  /// One source per hour: the iOS map takes them as they are.
  String _areaJson(int hours) => jsonEncode({
    'type': 'FeatureCollection',
    'features': [
      for (final a in _areas)
        if (a.hours == hours)
          {
            'type': 'Feature',
            'geometry': {'type': 'Polygon', 'coordinates': a.outline},
            'properties': <String, Object>{},
          },
    ],
  });

  String _startJson() => jsonEncode({
    'type': 'FeatureCollection',
    'features': [
      if (_start case final s?)
        {
          'type': 'Feature',
          'geometry': {
            'type': 'Point',
            'coordinates': [s.at.lon, s.at.lat],
          },
          'properties': <String, Object>{},
        },
    ],
  });

  String _startsJson() => jsonEncode({
    'type': 'FeatureCollection',
    'features': [
      for (final (i, s) in _shownStarts.indexed)
        {
          'type': 'Feature',
          'geometry': {
            'type': 'Point',
            'coordinates': [s.at.lon, s.at.lat],
          },
          'properties': {'id': '$i', 'color': _hex(reachColors[startBand(s)]!)},
        },
    ],
  });

  void _draw() {
    final style = _style;
    if (style == null) return;
    for (final h in reachColors.keys) {
      style.sources.updateGeoJsonData('reach-$h', .text(_areaJson(h))).catchError((_) {});
    }
    style.sources.updateGeoJsonData('reach-starts', .text(_startsJson())).catchError((_) {});
    style.sources.updateGeoJsonData('reach-start', .text(_startJson())).catchError((_) {});
  }

  @override
  void dispose() {
    _places.dispose();
    super.dispose();
  }

  Future<void> _addLayers(StyleController style) async {
    await _places.addTo(style);
    // The largest underneath; a white edge under each outline, as the
    // trails are yellow and red too.
    for (final h in [8, 4, 2]) {
      final color = _hex(reachColors[h]!);
      await style.sources.add(GeoJsonSource.data(id: 'reach-$h', data: .text(_areaJson(h))));
      await style.layers.add(
        StyleLayer.fromJson({
          'type': 'fill',
          'id': 'reach-$h-fill',
          'source': 'reach-$h',
          'paint': {'fill-color': color, 'fill-opacity': 0.35},
        }),
      );
      await style.layers.add(
        StyleLayer.fromJson({
          'type': 'line',
          'id': 'reach-$h-edge',
          'source': 'reach-$h',
          'paint': {'line-color': '#ffffff', 'line-width': 5},
        }),
      );
      await style.layers.add(
        StyleLayer.fromJson({
          'type': 'line',
          'id': 'reach-$h-line',
          'source': 'reach-$h',
          'paint': {'line-color': color, 'line-width': 2.5},
        }),
      );
    }
    // The starting points, coloured by their time to the destination.
    await style.sources.add(GeoJsonSource.data(id: 'reach-starts', data: .text(_startsJson())));
    await style.layers.add(
      StyleLayer.fromJson(const {
        'type': 'circle',
        'id': 'reach-starts',
        'source': 'reach-starts',
        'paint': {
          'circle-radius': 6,
          'circle-color': ['get', 'color'],
          'circle-stroke-color': '#1c1917',
          'circle-stroke-width': 1.5,
        },
      }),
    );
    await style.sources.add(GeoJsonSource.data(id: 'reach-start', data: .text(_startJson())));
    await style.layers.add(
      StyleLayer.fromJson(const {
        'type': 'circle',
        'id': 'reach-start',
        'source': 'reach-start',
        'paint': {
          'circle-radius': 7,
          'circle-color': '#1c1917',
          'circle-stroke-color': '#ffffff',
          'circle-stroke-width': 2,
        },
      }),
    );
    _style = style;
  }

  /// A tap on a hut opens its sheet instead.
  Future<void> _tap(MapEventClick e) async {
    final map = _map;
    if (map == null || _style == null) return;
    if ((await underFinger(map, e.screenPoint, ['places'])).isNotEmpty) return;
    final dot = (await underFinger(map, e.screenPoint, ['reach-starts'])).firstOrNull;
    if (!mounted) return;
    final start = _shownStarts.elementAtOrNull(int.tryParse('${dot?.properties['id']}') ?? _starts.length);
    start != null ? _offerStart(start) : tapped((lon: e.point.lon, lat: e.point.lat));
  }

  Widget _mapLibre() => MapLibreMap(
    options: mapOptions(swisstopoStyle(widget.api.server), (lon: 8.23, lat: 46.8, zoom: 7)),
    onMapCreated: (c) => _places.map = _map = c,
    onCameraMoveEnd: _places.onEvent,
    onClick: (e) {
      _places.onEvent(e);
      _tap(e);
    },
    onStyleLoaded: _addLayers,
    children: const [
      MyLocationDot(),
      Positioned(top: 168, right: 12, child: NorthButton()),
    ],
  );

  late final Widget _mapView = widget.map ?? _mapLibre();

  /// The filters and the quickest starting points; a tap plans from one.
  List<Widget> _startList(AppLocalizations t, ThemeData theme, TextStyle? muted) {
    final shown = _shownStarts;
    Widget filter<T>(String key, String label, T value, Map<T, String> options, void Function(T) set) => Expanded(
      child: DropdownButtonFormField<T>(
        key: Key(key),
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [
          for (final e in options.entries)
            DropdownMenuItem(
              value: e.key,
              child: Text(e.value, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: (v) {
          setState(() => set(v as T));
          _draw();
        },
      ),
    );
    return [
      const SizedBox(height: 16),
      Text(t.reachStarts, style: theme.textTheme.titleSmall),
      const SizedBox(height: 16),
      Row(
        spacing: 8,
        children: [
          filter('reach-starts-hours', t.reachStartsHours, _maxHours, {
            for (final h in reachColors.keys) h: '$h h',
          }, (v) => _maxHours = v),
          filter('reach-starts-grade', t.reachStartsGrade, _maxGrade, {
            for (var g = 1; g <= 6; g++) g: 'T$g',
          }, (v) => _maxGrade = v),
          filter<String?>('reach-starts-kind', t.reachStartsKind, _kind, {
            null: t.reachStartsAll,
            'pt_stop': t.placePtStop,
            'hut': t.placeHut,
          }, (v) => _kind = v),
        ],
      ),
      const SizedBox(height: 8),
      if (shown.isEmpty)
        Text(t.reachStartsNone, style: muted)
      else
        for (final (i, s) in shown.take(_listed).indexed)
          ListTile(
            key: Key('reach-start-$i'),
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Icon(s.kind == 'hut' ? Icons.cabin : Icons.directions_bus, color: reachColors[startBand(s)]),
            title: Text(s.name),
            subtitle: Text(_startDetail(t, s)),
            onTap: () => _planFrom(s),
          ),
      if (shown.length > _listed) Text(t.reachStartsMore(shown.length - _listed), style: muted),
      const SizedBox(height: 8),
      Text(t.reachStartsNote, style: muted),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return Scaffold(
      appBar: widget.embedded ? null : AppBar(title: Text(t.reachTitle)),
      body: PlanSheet(
        map: Stack(
          children: [
            Positioned.fill(child: _mapView),
            Positioned(top: 12, left: 12, right: 64, child: MapCorner(places: _places)),
            const Positioned(top: 12, right: 12, child: PlaceLayerButton()),
            Positioned(top: 64, right: 12, child: MyLocationButton(map: () => _map)),
            Positioned(top: 116, right: 12, child: TerrainButton(terrain: _places.terrain)),
            if (_busy)
              Positioned(
                // Below the rain's bar.
                top: 64,
                left: 12,
                right: 12,
                child: Center(
                  child: Material(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      child: Text(_towards ? t.reachBusyTo : t.reachBusy, style: const TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ),
          ],
        ),
        panelKey: const Key('reach-panel'),
        children: [
          SegmentedButton<bool>(
            key: const Key('reach-direction'),
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: false, label: Text(t.reachDirFrom)),
              ButtonSegment(value: true, label: Text(t.reachDirTo)),
            ],
            selected: {_towards},
            onSelectionChanged: (s) {
              // The other way's areas are not this one's.
              setState(() {
                _towards = s.first;
                _areas = const [];
                _starts = const [];
              });
              _draw();
              _reach();
            },
          ),
          const SizedBox(height: 12),
          Text(_towards ? t.reachIntroTo : t.reachIntro, style: muted),
          const SizedBox(height: 12),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: PlaceSearch(
                  api: widget.api,
                  onPick: _pick,
                  near: _near,
                  label: _towards ? t.reachSearchTo : t.reachSearch,
                ),
              ),
              IconButton.filledTonal(
                key: const Key('reach-here'),
                tooltip: t.reachHere,
                icon: const Icon(Icons.my_location),
                onPressed: _here,
              ),
            ],
          ),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            key: const Key('reach-profile'),
            segments: [
              ButtonSegment(value: 'hike', label: Text(t.plannerProfileHike)),
              ButtonSegment(value: 'alpine', label: Text(t.plannerProfileAlpine)),
            ],
            selected: {_profile},
            onSelectionChanged: (s) {
              setState(() => _profile = s.first);
              _reach();
            },
          ),
          if (!_towards)
            CheckboxListTile(
              key: const Key('reach-back'),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(t.plannerReturn),
              subtitle: Text(t.reachBackHint),
              value: _back,
              onChanged: (v) {
                setState(() => _back = v ?? false);
                _reach();
              },
            ),
          if (_start case final s?) ...[
            const SizedBox(height: 12),
            Text(
              _towards ? t.reachTarget(s.name) : t.reachStart(s.name),
              key: const Key('reach-start'),
              style: theme.textTheme.titleSmall,
            ),
          ],
          if (_error case final e?) ...[
            const SizedBox(height: 8),
            Text(
              e,
              key: const Key('reach-error'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ] else if (_areas.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final a in _areas)
              Padding(
                key: Key('reach-legend-${a.hours}'),
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.square_rounded, size: 14, color: reachColors[a.hours]),
                    Expanded(child: Text(_return ? t.reachWithinBack(a.hours) : t.reachWithin(a.hours))),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Text(_towards ? t.reachPlanHintTo : t.reachPlanHint, key: const Key('reach-plan-hint')),
            if (_towards) ..._startList(t, theme, muted),
            const SizedBox(height: 8),
            Text(t.reachNote, style: muted),
            if (_pace != 1) Text(t.reachPace(_pace.toString()), style: muted),
          ],
        ],
      ),
    );
  }
}
