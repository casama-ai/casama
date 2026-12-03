import 'package:casama/core/local_cache.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/core/router.dart' show routerProvider;
import 'package:casama/core/server_reachability.dart';
import 'package:casama/features/app_lock/app_lock.dart';
import 'package:casama/features/home/home_shell.dart';
import 'package:casama/features/selfhost/local_docker.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:casama/ui/server_reachability_bar.dart';
import 'package:casama/ui/shell_header.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;
import 'fake_backend.dart';
import 'fake_unlockers.dart';

void main() {
  var probeCalls = 0;

  setUp(() {
    probeCalls = 0;
    serverReachability.value = Reachability.ok;
    checkLocalDocker = (_) async => false;
    canOpenDocker = () => true;
    probeServer = (_) async {
      probeCalls++;
      return false;
    };
  });

  tearDown(() {
    checkLocalDocker = localDockerDown;
    probeServer = checkServer;
    serverReachability.value = Reachability.ok;
  });

  Future<GoRouter> mountApp(
    WidgetTester tester, {
    required Size size,
    String initialLocation = '/settings/privacy',
    bool withShellHeader = false,
  }) async {
    await setSize(tester, size);
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/settings/privacy',
          builder: (_, _) => HomeShell(
            location: '/settings/privacy',
            child: withShellHeader
                ? const Scaffold(
                    appBar: ShellHeader(title: 'Chats', subtitle: 'All caught up'),
                    body: Center(child: Text('shell-content', key: Key('shellContent'))),
                  )
                : const Center(child: Text('shell-content', key: Key('shellContent'))),
          ),
        ),
        GoRoute(
          path: '/signin',
          builder: (_, _) => const Scaffold(
            body: Center(child: Text('signin-screen', key: Key('signinScreen'))),
          ),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(FakeBackend()),
          localCacheProvider.overrideWithValue(const NoCache()),
          unlockersProvider.overrideWithValue(FakeUnlockers()),
          routerProvider.overrideWithValue(router),
        ],
        child: MaterialApp.router(
          theme: AppTheme.dark(),
          routerConfig: router,
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => ServerReachabilityBar(
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> waitPastGrace(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(ServerReachabilityBar.defaultGraceDuration);
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('brief blip inside the silent grace window retries quietly without showing UI or Back online flash', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(400, 800), withShellHeader: true);

    serverReachability.value = Reachability.unreachable;
    await tester.pump();
    // Inside grace window: silent probe runs at 1.2s, still no offline UI.
    await tester.pump(ServerReachabilityBar.silentProbeDelay);
    await tester.pump();
    expect(probeCalls, 1);
    expect(find.byKey(const Key('serverReachabilityHeaderStatus')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);

    // Recovers before the 3s grace window expires: zero UI, no "Back online" flash.
    serverReachability.value = Reachability.ok;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('serverReachabilityHeaderRecovered')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityRecoveredBar')), findsNothing);
    expect(find.text('Back online'), findsNothing);
    expect(find.text('All caught up'), findsOneWidget);
  });

  testWidgets('large screen docks status card in sidebar without shifting content, then shows Back online on recovery', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(1400, 900), withShellHeader: true);
    final contentTopBefore = tester.getTopLeft(find.byKey(const Key('shellContent'))).dy;

    // Go offline past grace window: sidebar card appears, header and fallback stay hidden.
    serverReachability.value = Reachability.unreachable;
    await waitPastGrace(tester);

    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityHeaderStatus')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);
    expect(find.text("Can't reach server"), findsOneWidget);
    expect(find.text('Retrying automatically'), findsOneWidget);
    expect(find.byKey(const Key('sidebarReachabilityRetry')), findsOneWidget);
    expect(tester.getTopLeft(find.byKey(const Key('shellContent'))).dy, contentTopBefore);

    // Docker down shows the Docker title and Open Docker button.
    checkLocalDocker = (_) async => true;
    serverReachability.value = Reachability.ok;
    await tester.pump();
    serverReachability.value = Reachability.unreachable;
    await waitPastGrace(tester);

    expect(find.text("Docker isn't running"), findsOneWidget);
    expect(find.byKey(const Key('sidebarReachabilityOpenDocker')), findsOneWidget);

    // Recover: brief green "Back online" confirmation, then smoothly collapses after 2s.
    serverReachability.value = Reachability.ok;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.text('Back online'), findsOneWidget);

    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);
  });

  testWidgets('medium screen shows compact rail indicator with tooltip and popover', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(760, 900));

    serverReachability.value = Reachability.unreachable;
    await waitPastGrace(tester);

    expect(find.byKey(const Key('serverReachabilityRailButton')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);

    final tooltip = tester.widget<Tooltip>(
      find.ancestor(
        of: find.byKey(const Key('serverReachabilityRailButton')),
        matching: find.byType(Tooltip),
      ),
    );
    expect(tooltip.message, "Can't reach server");

    // Tap opens popover with message and Retry button.
    await tester.tap(find.byKey(const Key('serverReachabilityRailButton')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('serverReachabilityRailPopover')), findsOneWidget);
    expect(find.text("Can't reach server"), findsOneWidget);
    expect(find.text('Retrying automatically'), findsOneWidget);
    expect(find.byKey(const Key('railReachabilityRetry')), findsOneWidget);

    // Leave popover open while recovering: it shows Back online and auto-closes after 2s.
    serverReachability.value = Reachability.ok;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byKey(const Key('serverReachabilityRailPopover')), findsOneWidget);
    expect(find.text('Back online'), findsOneWidget);

    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('serverReachabilityRailPopover')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityRailButton')), findsNothing);
  });

  testWidgets('mobile ShellHeader shows inline Telegram/WhatsApp status without shifting layout, opens sheet on tap', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(400, 800), withShellHeader: true);
    final headerTopBefore = tester.getTopLeft(find.byType(ShellHeader)).dy;
    final contentTopBefore = tester.getTopLeft(find.byKey(const Key('shellContent'))).dy;

    serverReachability.value = Reachability.unreachable;
    await waitPastGrace(tester);

    // Inline header status shows; no floating fallback pill; zero layout shift.
    expect(find.byKey(const Key('serverReachabilityHeaderStatus')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityRailButton')), findsNothing);
    expect(tester.getTopLeft(find.byType(ShellHeader)).dy, headerTopBefore);
    expect(tester.getTopLeft(find.byKey(const Key('shellContent'))).dy, contentTopBefore);

    // Tapping the inline header status opens the bottom sheet with details and Retry.
    await tester.tap(find.byKey(const Key('serverReachabilityHeaderStatus')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('serverReachabilityDetailsSheet')), findsOneWidget);
    expect(find.text('Retrying automatically'), findsOneWidget);
    expect(find.byKey(const Key('railReachabilityRetry')), findsOneWidget);

    // Recovery shows Back online inline and auto-closes the sheet after 2s.
    serverReachability.value = Reachability.ok;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byKey(const Key('serverReachabilityHeaderRecovered')), findsOneWidget);
    expect(find.text('Back online'), findsWidgets);

    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('serverReachabilityDetailsSheet')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityHeaderRecovered')), findsNothing);
    expect(find.text('All caught up'), findsOneWidget);
  });

  testWidgets('routes without a sidebar, rail, or ShellHeader fall back to a zero-shift floating overlay pill', (
    tester,
  ) async {
    final router = await mountApp(tester, size: const Size(1400, 900));

    serverReachability.value = Reachability.unreachable;
    await waitPastGrace(tester);

    // Hosted in sidebar on HomeShell.
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);

    // Navigate to a bare route (Sign-in): floating overlay pill takes over without shifting content.
    router.go('/signin');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('signinScreen')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityBar')), findsOneWidget);

    // Navigate back to HomeShell: sidebar hosts it again and floating pill hides.
    router.go('/settings/privacy');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);

    // Clean up timer before test ends.
    serverReachability.value = Reachability.ok;
    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pump(const Duration(milliseconds: 300));
  });

  testWidgets('polling uses exponential backoff instead of flat 10s intervals', (tester) async {
    await mountApp(tester, size: const Size(400, 800), withShellHeader: true);

    serverReachability.value = Reachability.unreachable;
    await tester.pump();

    // 1.2s silent probe
    await tester.pump(ServerReachabilityBar.silentProbeDelay);
    await tester.pump();
    expect(probeCalls, 1);

    // +2s backoff step 0
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(probeCalls, 2);

    // +4s backoff step 1
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    expect(probeCalls, 3);

    // Clean up timers.
    serverReachability.value = Reachability.ok;
    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pump(const Duration(milliseconds: 300));
  });
}
