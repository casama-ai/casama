import 'dart:async';

import 'package:casama/core/background_tickers.dart';
import 'package:casama/core/mac_bridge.dart';
import 'package:casama/features/companion/desktop_shell.dart';
import 'package:casama/features/island/island_feed.dart';
import 'package:casama/features/voice/call_glance.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

IslandItem _item(String id, IslandPhase phase) => IslandItem(
  id: id,
  phase: phase,
  botId: 'bot-1',
  bot: 'Ada',
  step: 'Working',
  link: '/bots/bot-1/chat',
  startedAt: DateTime(2026, 12, 4),
  runId: id,
);

const _activeCall = CallGlance(
  id: 'call-1',
  botId: 'bot-1',
  botName: 'Ada',
  link: '/bots/bot-1/chat',
);

final _testShellProvider = Provider<DesktopShell>((ref) => DesktopShell(ref));

void main() {
  group('hasActiveWorkForClose', () {
    test('false when idle or only finished/problem runs exist', () {
      expect(hasActiveWorkForClose(const [], null), isFalse);
      expect(
        hasActiveWorkForClose([
          _item('r1', IslandPhase.finished),
          _item('r2', IslandPhase.problem),
        ], null),
        isFalse,
      );
    });

    test('true when any bot is working, needs OK, or requests takeover', () {
      for (final phase in [
        IslandPhase.working,
        IslandPhase.needsOk,
        IslandPhase.takeOver,
      ]) {
        expect(hasActiveWorkForClose([_item('r1', phase)], null), isTrue);
      }
    });

    test('true when a live call is active even with empty feed', () {
      expect(hasActiveWorkForClose(const [], _activeCall), isTrue);
    });
  });

  group('Linux close-window handling', () {
    late List<String> nativeCalls;
    late int quitCalls;

    setUp(() {
      desktopWindowShown.value = true;
      nativeCalls = [];
      quitCalls = 0;
      debugQuitDesktopApp = () async => quitCalls++;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(DesktopShell.linuxWindowChannel, (call) async {
            nativeCalls.add(call.method);
            return null;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(DesktopShell.linuxWindowChannel, null);
      debugQuitDesktopApp = null;
      desktopWindowShown.value = true;
    });

    Future<(DesktopShell, BuildContext)> pumpHarness(
      WidgetTester tester, {
      List<IslandItem> feed = const [],
    }) async {
      late DesktopShell shell;
      late BuildContext capturedContext;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            islandFeedProvider.overrideWithValue(feed),
            islandL10nProvider.overrideWithValue(AppLocalizationsEn()),
          ],
          child: MaterialApp(
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Consumer(
              builder: (context, ref, _) {
                capturedContext = context;
                shell = ref.watch(_testShellProvider);
                return const Scaffold(body: Text('Casama'));
              },
            ),
          ),
        ),
      );
      await tester.pump();
      return (shell, capturedContext);
    }

    testWidgets(
      'hides to tray when a tray host is confirmed present',
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
      (tester) async {
      final (shell, ctx) = await pumpHarness(
        tester,
        feed: [_item('r1', IslandPhase.working)],
      );

      await shell.handleLinuxCloseRequest(
        hasTrayHost: true,
        trayReady: true,
        dialogContext: ctx,
      );
      await tester.pump();

      expect(nativeCalls, ['hideWindow']);
      expect(desktopWindowShown.value, isFalse);
      expect(quitCalls, 0);
      expect(find.byType(AlertDialog), findsNothing);

      shell.showWindow();
      await tester.pump();
      expect(nativeCalls, ['hideWindow', 'showWindow']);
      expect(desktopWindowShown.value, isTrue);
    });

    testWidgets(
      'quits immediately when no tray host is present and idle',
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
      (tester) async {
      final (shell, ctx) = await pumpHarness(tester);

      await shell.handleLinuxCloseRequest(
        hasTrayHost: false,
        trayReady: true,
        dialogContext: ctx,
      );
      await tester.pump();

      expect(nativeCalls, isEmpty);
      expect(quitCalls, 1);
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets(
      'quits immediately when tray failed to create even if host exists',
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
      (tester) async {
      final (shell, ctx) = await pumpHarness(tester);

      await shell.handleLinuxCloseRequest(
        hasTrayHost: true,
        trayReady: false,
        dialogContext: ctx,
      );
      await tester.pump();

      expect(nativeCalls, isEmpty);
      expect(quitCalls, 1);
    });

    testWidgets(
      'shows close warning when no tray host is present and bots are active',
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
      (tester) async {
      final l10n = AppLocalizationsEn();
      final (shell, ctx) = await pumpHarness(
        tester,
        feed: [_item('r1', IslandPhase.working)],
      );

      unawaited(
        shell.handleLinuxCloseRequest(
          hasTrayHost: false,
          trayReady: false,
          dialogContext: ctx,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(l10n.linuxCloseConfirmTitle), findsOneWidget);
      expect(find.text(l10n.linuxCloseConfirmBody), findsOneWidget);
      expect(quitCalls, 0);

      // Re-entrant close click while dialog is open does not stack another dialog.
      unawaited(
        shell.handleLinuxCloseRequest(
          hasTrayHost: false,
          trayReady: false,
          dialogContext: ctx,
        ),
      );
      await tester.pump();
      expect(find.byType(AlertDialog), findsOneWidget);

      // Cancel keeps Casama open.
      await tester.tap(find.text(l10n.linuxCloseConfirmCancel));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(quitCalls, 0);

      // Closing again and confirming quits Casama.
      unawaited(
        shell.handleLinuxCloseRequest(
          hasTrayHost: false,
          trayReady: false,
          dialogContext: ctx,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.islandQuit));
      await tester.pumpAndSettle();
      expect(quitCalls, 1);
    });
  });

  testWidgets(
    'BackgroundTickers listens to casama/window visibility on Linux',
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
    (tester) async {
      desktopWindowShown.value = true;
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(BackgroundTickers.windowChannel, null);
        desktopWindowShown.value = true;
      });

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(BackgroundTickers.windowChannel, (call) async {
          if (call.method == 'visible') return false;
          return null;
        });

    await tester.pumpWidget(
      const BackgroundTickers(
        desktop: true,
        keepRunningInDebug: false,
        child: SizedBox(),
      ),
    );
    await tester.pump();

    expect(desktopWindowShown.value, isFalse);
    final tickerMode = tester.widget<TickerMode>(find.byType(TickerMode));
    expect(tickerMode.enabled, isFalse);
  });
}
