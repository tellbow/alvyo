import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:alvyo/main.dart';
import 'package:material_ui/material_ui.dart';

import 'login.dart';
import 'offline_test.dart' show tapAboveBar;

/// Against a local dev server with the demo account: a route's map in 3D
/// and flat again.
///   `flutter test integration_test/terrain_test.dart -d SIMULATOR_ID`
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> waitFor(WidgetTester tester, Finder f) async {
    final end = DateTime.now().add(const Duration(seconds: 60));
    while (f.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) throw TestFailure('timed out waiting for $f');
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  testWidgets("a route's map in 3D and flat again", (tester) async {
    await tester.pumpWidget(const AlvyoApp());
    await tester.pump(const Duration(seconds: 1));
    await logInIfAsked(tester);
    await waitFor(tester, find.byKey(const Key('tab-tours')));
    await tester.tap(find.byKey(const Key('tab-tours')));
    await waitFor(tester, find.text('Sargans–Weisstannen'));
    await tapAboveBar(tester, find.text('Sargans–Weisstannen'));
    await waitFor(tester, find.byKey(const Key('map-3d')));
    await run(tester, const Duration(seconds: 4)); // the route draws itself

    await tester.tap(find.byKey(const Key('map-3d')));
    await run(tester, const Duration(seconds: 12)); // for a screenshot
    expect(find.textContaining('© Mapterhorn'), findsOneWidget);
    await tester.tap(find.byKey(const Key('map-3d')));
    await run(tester, const Duration(seconds: 4));
    expect(find.textContaining('© Mapterhorn'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
