import 'dart:convert';

import 'recording_style.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:alvyo/api.dart';
import 'package:alvyo/l10n/app_localizations.dart';
import 'package:alvyo/snow.dart';

Map<String, dynamic> _cover({String? date = '2026-10-18'}) => {
  'date': ?date,
  if (date != null) 'tiles': '/api/v1/weather/snow/$date/{z}/{x}/{y}/tile.png',
  'minzoom': 6,
  'maxzoom': 11,
  'bounds': {'west': 5.76, 'south': 45.68, 'east': 10.7, 'north': 47.95},
  'legend': [
    {'from': 15, 'color': '#c6dbef'},
    {'from': 50, 'color': '#6baed6'},
    {'from': 90, 'color': '#2171b5'},
  ],
  'attribution': "Generated using European Union's Copernicus Land Monitoring Service information",
};

SnowController _controller(ValueNotifier<Set<String>> overlays, Map<String, dynamic> cover) => SnowController(
  Api(
    'https://alvyo.test',
    client: MockClient(
      (req) async => http.Response(jsonEncode(cover), 200, headers: {'content-type': 'application/json'}),
    ),
  ),
  overlays,
);

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('de'),
  localizationsDelegates: [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  test('the day\'s tiles below the places while on; switched off, they go', () async {
    final overlays = ValueNotifier<Set<String>>({});
    final c = _controller(overlays, _cover());
    final style = RecordingStyle();
    c.attach(style, below: 'places');
    expect(style.calls, isEmpty);

    overlays.value = {'snow'};
    await pumpEventQueue();
    expect(style.calls, [
      'addSource snow https://alvyo.test/api/v1/weather/snow/2026-10-18/{z}/{x}/{y}/tile.png',
      'addLayer snow on snow below places',
    ]);

    style.calls.clear();
    overlays.value = {};
    await pumpEventQueue();
    expect(style.calls, ['removeLayer snow', 'removeSource snow']);
    c.dispose();
  });

  testWidgets('the bar: the day and the legend; nothing while off', (tester) async {
    final overlays = ValueNotifier<Set<String>>({});
    final c = _controller(overlays, _cover());
    await tester.pumpWidget(_app(SnowBar(controller: c)));
    expect(find.byKey(const Key('snow')), findsNothing);

    overlays.value = {'snow'};
    await tester.pumpAndSettle();
    expect(find.text('Schneebedeckung am 18. Oktober'), findsOneWidget);
    // Each colour is drawn beside its name (feedback issue 20: the names
    // showed without their colours).
    for (final name in ['Flecken', 'überwiegend', 'geschlossen']) {
      expect(find.text(name), findsOneWidget);
    }
    final swatches = find.descendant(of: find.byKey(const Key('snow')), matching: find.byType(ColoredBox));
    expect(swatches, findsNWidgets(3));
    for (final e in swatches.evaluate()) {
      expect(tester.getSize(find.byWidget(e.widget)).width, greaterThan(20));
    }
    // Small at first: what it does not show and the source behind a tap.
    expect(find.textContaining('Die BFU rät'), findsNothing);
    await tester.tap(find.byKey(const Key('snow-more')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Die BFU rät'), findsOneWidget);
    expect(find.textContaining('Copernicus (EU)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('snow-more')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Die BFU rät'), findsNothing);
    c.dispose();
  });

  testWidgets('no day yet: says so, draws nothing', (tester) async {
    final overlays = ValueNotifier<Set<String>>({'snow'});
    final c = _controller(overlays, _cover(date: null));
    final style = RecordingStyle();
    c.attach(style, below: 'places');
    await tester.pumpWidget(_app(SnowBar(controller: c)));
    await tester.pumpAndSettle();
    expect(find.text('Noch keine Schneedaten.'), findsOneWidget);
    expect(style.calls, isEmpty);
    c.dispose();
  });
}
