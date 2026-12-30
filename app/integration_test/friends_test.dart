import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:integration_test/integration_test.dart';
import 'package:alvyo/api.dart';
import 'package:alvyo/main.dart';

import 'login.dart';

/// Against a local dev server with the demo account (see README.md): a
/// friend's invite link opened in the app, the friend found by the search;
/// a route marked as hiked, on «Übersicht» with its trail conditions, then
/// on one's map with «Hiked». Everything changed is put back.
///   `flutter test integration_test/friends_test.dart -d SIMULATOR_ID`
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const server = 'http://localhost:5173';

  Future<void> waitFor(WidgetTester tester, Finder f, {Duration timeout = const Duration(seconds: 60)}) async {
    final end = DateTime.now().add(timeout);
    while (f.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) throw TestFailure('timed out waiting for $f');
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> settle(WidgetTester tester) => tester.pump(const Duration(seconds: 1));

  // Once: the server limits logins.
  Future<Api>? session;
  Future<Api> login() => session ??= () async {
    final api = Api(server);
    await api.login('appdemo', 'sehr-geheim-123');
    return api;
  }();

  Future<void> start(WidgetTester tester) async {
    await tester.pumpWidget(AlvyoApp(key: UniqueKey()));
    await settle(tester);
    await logInIfAsked(tester, server: server);
    await waitFor(tester, find.byKey(const Key('tab-profile')));
  }

  testWidgets('a friend\'s invite link opens in the app; the friend is found', (tester) async {
    final me = await login();
    // Someone new, with a public profile, to be friends with.
    final name = 'beat${DateTime.now().millisecondsSinceEpoch % 1000000000}';
    const password = 'sehr-geheim-456';
    final challenge = jsonDecode(
      (await http.post(Uri.parse('$server/api/v1/challenge'), headers: {'Origin': server})).body,
    );
    await Future<void>.delayed(Duration(milliseconds: challenge['wait_ms'] as int));
    final signup = await http.post(
      Uri.parse('$server/api/v1/auth/signup'),
      headers: {'Content-Type': 'application/json', 'Origin': server},
      body: jsonEncode({
        'challenge': challenge['challenge'],
        'nonce': await solveChallenge(challenge['challenge'] as String, challenge['bits'] as int),
        'email': '$name@example.ch',
        'username': name,
        'display_name': 'Beat Test',
        'password': password,
        'locale': 'de',
      }),
    );
    expect(signup.statusCode, 202, reason: signup.body);
    // Logging in needs the address confirmed: the link from Mailpit.
    final found = jsonDecode(
      (await http.get(Uri.parse('http://localhost:8025/api/v1/search?query=to:$name@example.ch'))).body,
    );
    final mail = jsonDecode(
      (await http.get(Uri.parse('http://localhost:8025/api/v1/message/${found['messages'][0]['ID']}'))).body,
    );
    final verify = RegExp(r'token=([\w-]+)').firstMatch(mail['Text'] as String)![1];
    final confirmed = await http.post(
      Uri.parse('$server/api/v1/auth/verify-email'),
      headers: {'Content-Type': 'application/json', 'Origin': server},
      body: jsonEncode({'token': verify}),
    );
    expect(confirmed.statusCode, 200, reason: confirmed.body);
    final beat = Api(server);
    await beat.login(name, password);
    try {
      final token = await beat.friendLink();

      await start(tester);
      // As iOS hands over alvyo://open/friends/invite/{token}.
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'flutter/navigation',
        const JSONMethodCodec().encodeMethodCall(
          MethodCall('pushRouteInformation', {'location': '/friends/invite/$token', 'state': null}),
        ),
        (_) {},
      );
      await waitFor(tester, find.byKey(const Key('friend-invite-accept')));
      await settle(tester);
      expect(find.text('Beat Test would like to be friends'), findsOneWidget);
      await tester.tap(find.byKey(const Key('friend-invite-accept')));
      await waitFor(tester, find.byKey(const Key('friend-invite-done')));
      expect([for (final f in (await me.friends()).friends) f.username], contains(name));

      // The friend, found by the search, as a friend.
      await tester.pageBack();
      await settle(tester);
      await tester.tap(find.byKey(const Key('tab-profile')));
      await settle(tester);
      await tester.scrollUntilVisible(find.byKey(const Key('friends')), 200, scrollable: find.byType(Scrollable).last);
      await tester.tap(find.byKey(const Key('friends')));
      await waitFor(tester, find.byKey(const Key('friends-search')));
      await tester.enterText(find.byKey(const Key('friends-search')), name);
      await waitFor(tester, find.byKey(Key('friend-of-$name-friends')));
    } finally {
      await beat.deleteMe(password: password);
    }
  });

  testWidgets('a route hiked: marked, its trail conditions, on my map', (tester) async {
    final api = await login();
    final route = (await api.routes()).firstWhere((r) => r.title == 'Sargans–Weisstannen');
    try {
      await api.setDone(route.id, journey: false, on: false);
    } on ApiException {
      // not marked
    }

    await start(tester);
    await waitFor(tester, find.byKey(const Key('tab-tours')));
    await tester.tap(find.byKey(const Key('tab-tours')));
    await waitFor(tester, find.text('Sargans–Weisstannen'));
    await settle(tester);
    await tapAboveBar(tester, find.text('Sargans–Weisstannen'));
    await waitFor(tester, find.byKey(const Key('item-menu')));
    await settle(tester);
    try {
      await tester.tap(find.byKey(const Key('item-menu')));
      await settle(tester);
      await tester.tap(find.byKey(const Key('item-done')));
      await settle(tester);
      await tester.tap(find.text('OK')); // today
      await waitFor(tester, find.byKey(const Key('done-on')));
      expect((await api.myMap((west: 9.2, south: 46.9, east: 9.6, north: 47.1), done: 'done')).items, isNotEmpty);

      // «Übersicht»: the trail conditions, the photos counted on their tab.
      await tester.scrollUntilVisible(
        find.byKey(const Key('trail-conditions')),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.textContaining('Photos '), findsWidgets);

      // «Along the way»: a line tapped shows its point on the map.
      await tester.tap(find.byKey(const Key('tab-along')));
      await settle(tester);
      await tester.ensureVisible(find.byKey(const Key('poi-0')));
      await settle(tester);
      await tester.tap(find.byKey(const Key('poi-0')));
      await settle(tester);

      // My map, hiked only: the route is there.
      await tester.pageBack();
      await settle(tester);
      // Touren › Karte (once Profil › Karte meiner Touren).
      await tester.tap(find.byKey(const Key('tab-tours')));
      await settle(tester);
      await tester.tap(find.byKey(const Key('tours-map')));
      await waitFor(tester, find.byKey(const Key('discover-done')));
      await tester.ensureVisible(find.byKey(const Key('discover-done')));
      await settle(tester);
      await tester.tap(find.byKey(const Key('discover-done')));
      await settle(tester);
      await tester.tap(find.text('Hiked').last);
      await waitFor(tester, find.text('Sargans–Weisstannen'));
    } finally {
      await api.setDone(route.id, journey: false, on: false);
    }
  });
}

/// Taps [f] in a list that runs under the floating bar: scrolled only when
/// it is not clear of the bar (a short list scrolled anyway bounces back).
Future<void> tapAboveBar(WidgetTester tester, Finder f) async {
  final view = tester.view;
  final clear = view.physicalSize.height / view.devicePixelRatio - 160;
  if (tester.getCenter(f).dy > clear) {
    final list = find.ancestor(of: f, matching: find.byType(Scrollable)).first;
    await tester.ensureVisible(f);
    await tester.pump(const Duration(seconds: 1));
    final y = tester.getCenter(f).dy;
    if (y > clear) await tester.drag(list, Offset(0, clear - y));
    await tester.pump(const Duration(seconds: 1));
  }
  await tester.tap(f);
}
