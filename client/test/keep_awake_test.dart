import 'package:casama/core/providers.dart';
import 'package:casama/core/user_activity.dart';
import 'package:casama/features/computer/live_view_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:material_ui/material_ui.dart';
import 'package:casama/core/live.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart' show setSize;
import 'fake_backend.dart';
import 'fake_live.dart';
import 'package:casama/l10n/delegates.dart';

/// Activity-based keep-awake (D-195): presence only while the person is here, "Still watching?"
/// after a long quiet spell, and no stream while nobody can see it.
void main() {
  Future<(FakeBackend, FakeLiveConnector)> open(WidgetTester tester, {OrganizationWithRole? org, FakeBackend? backend}) async {
    await setSize(tester, const Size(900, 900));
    final b = backend ?? FakeBackend();
    final live = FakeLiveConnector();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [backendProvider.overrideWithValue(b), liveConnectorProvider.overrideWithValue(live), if (org != null) currentOrgProvider.overrideWithValue(org)],
        child: MaterialApp(
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LiveViewScreen(computerId: computerId),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 1);
    return (b, live);
  }

  Future<void> lifecycle(WidgetTester tester, List<AppLifecycleState> states) async {
    for (final s in states) {
      tester.binding.handleAppLifecycleStateChanged(s);
      await tester.pump();
    }
  }

  testWidgets('presence goes out only while the person touched the app recently', (tester) async {
    final (_, live) = await open(tester);
    final conn = live.connection;
    await tester.pump(KeepAwake.presenceInterval);
    expect(conn.presences, 1);

    // Advance past recentInput (45s) and across the next presence tick (60s) before answerWindow
    // closes the stream: no new presence beat fires while quiet.
    await tester.pump(KeepAwake.presenceInterval);
    expect(conn.presences, 1);

    // A touch brings presence back.
    await tester.tap(find.byKey(const Key('liveStatus')));
    await tester.pump(KeepAwake.presenceInterval);
    expect(conn.presences, greaterThan(1));
  });

  testWidgets('hidden closes the stream with no presence; resumed reconnects', (tester) async {
    final backend = FakeBackend()..teamComputerState = ComputerState.running;
    final (_, live) = await open(tester, backend: backend);
    final conn = live.connection;
    await lifecycle(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
    expect(conn.closed, isTrue);
    final before = conn.presences;
    await tester.pump(KeepAwake.presenceInterval * 2);
    expect(conn.presences, before);

    await lifecycle(tester, [AppLifecycleState.inactive, AppLifecycleState.resumed]);
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 2);
    expect(conn.closed, isFalse);
  });

  testWidgets('resuming after the computer went to sleep pauses instead of waking it', (tester) async {
    final backend = FakeBackend();
    final org = (await backend.organizations()).first;
    final (_, live) = await open(tester, backend: backend, org: org);
    await lifecycle(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
    expect(live.connection.closed, isTrue);

    // Computer went to sleep while the app was in the background.
    backend.teamComputerState = ComputerState.sleeping;
    await lifecycle(tester, [AppLifecycleState.inactive, AppLifecycleState.resumed]);
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 1);
    expect(find.text('Paused to save power'), findsOneWidget);
  });

  testWidgets('a visible but unfocused window sends no presence', (tester) async {
    final (_, live) = await open(tester);
    await lifecycle(tester, [AppLifecycleState.inactive]);
    await tester.pump(KeepAwake.presenceInterval * 2);
    expect(live.connection.presences, 0);
    expect(live.connection.closed, isFalse);
    await lifecycle(tester, [AppLifecycleState.resumed]);
  });

  testWidgets('"Still watching?" after the quiet spell; unanswered, it pauses to save power and Resume reconnects', (tester) async {
    final (_, live) = await open(tester);
    await tester.pump(KeepAwake.stillWatchingAfter - const Duration(seconds: 5));
    expect(find.byKey(const Key('stillWatching')), findsNothing);
    await tester.pump(const Duration(seconds: 10));
    expect(find.text('Still watching?'), findsOneWidget);

    await tester.pump(KeepAwake.answerWindow);
    expect(find.byKey(const Key('stillWatching')), findsNothing);
    expect(find.text('Paused to save power'), findsOneWidget);
    expect(live.connection.closed, isTrue);
    // Coming back to the app doesn't reconnect by itself.
    await lifecycle(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]);
    expect(live.connects, 1);

    await tester.tap(find.byKey(const Key('liveResume')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(live.connects, 2);
    expect(live.connection.closed, isFalse);
    expect(find.text('Paused to save power'), findsNothing);
  });

  testWidgets('Keep watching keeps the stream and sends presence immediately', (tester) async {
    final (_, live) = await open(tester);
    await tester.pump(KeepAwake.stillWatchingAfter + const Duration(seconds: 1));
    expect(find.byKey(const Key('stillWatching')), findsOneWidget);
    final before = live.connection.presences;
    await tester.tap(find.byKey(const Key('keepWatching')));
    await tester.pump();
    expect(find.byKey(const Key('stillWatching')), findsNothing);
    expect(live.connection.presences, greaterThan(before));
    await tester.pump(KeepAwake.answerWindow * 2);
    expect(live.connection.closed, isFalse);
    expect(find.text('Paused to save power'), findsNothing);
  });

  test('KeepAwake.applyRemote updates timings from server config and resets on null', () {
    KeepAwake.applyRemote(
      PublicConfigComputerSleep(
        defaultIdleSleepMinutes: 5,
        idleSleepChoices: const [1, 5, 15],
        presenceIntervalSeconds: 20,
        recentInputSeconds: 40,
        stillWatchingSeconds: 90,
        answerWindowSeconds: 25,
        livePoolTtlSeconds: 15,
      ),
    );
    expect(KeepAwake.defaultIdleSleepMinutes, 5);
    expect(KeepAwake.idleSleepChoices, [1, 5, 15]);
    expect(KeepAwake.presenceInterval, const Duration(seconds: 20));
    expect(KeepAwake.recentInput, const Duration(seconds: 40));
    expect(KeepAwake.stillWatchingAfter, const Duration(seconds: 90));
    expect(KeepAwake.answerWindow, const Duration(seconds: 25));
    expect(KeepAwake.livePoolTtl, const Duration(seconds: 15));

    KeepAwake.applyRemote(null);
    expect(KeepAwake.defaultIdleSleepMinutes, 1);
    expect(KeepAwake.presenceInterval, const Duration(seconds: 30));
    expect(KeepAwake.stillWatchingAfter, const Duration(seconds: 60));
    expect(KeepAwake.livePoolTtl, const Duration(seconds: 45));
  });

  testWidgets('no "Still watching?" while a bot is working on this computer', (tester) async {
    final backend = FakeBackend()..defaultComputer = computerId;
    backend.extraBots.add(backend.bot(id: 'bot-working', name: 'Bo', status: BotStatusEnum.working));
    final org = (await backend.organizations()).first;
    final (_, live) = await open(tester, backend: backend, org: org);
    await tester.pump(KeepAwake.stillWatchingAfter + const Duration(seconds: 1));
    await tester.pump();
    expect(find.byKey(const Key('stillWatching')), findsNothing);
    await tester.pump(KeepAwake.answerWindow * 2);
    expect(live.connection.closed, isFalse);
  });
}
