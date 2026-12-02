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
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;
import 'fake_backend.dart';
import 'fake_unlockers.dart';

void main() {
  setUp(() {
    serverReachability.value = Reachability.ok;
    checkLocalDocker = (_) async => false;
    canOpenDocker = () => true;
  });

  tearDown(() {
    checkLocalDocker = localDockerDown;
    serverReachability.value = Reachability.ok;
  });

  Future<GoRouter> mountApp(
    WidgetTester tester, {
    required Size size,
    String initialLocation = '/settings/privacy',
  }) async {
    await setSize(tester, size);
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/settings/privacy',
          builder: (_, _) => const HomeShell(
            location: '/settings/privacy',
            child: Center(child: Text('shell-content', key: Key('shellContent'))),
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

  testWidgets('large screen docks status card in sidebar without shifting content, then shows Back online on recovery', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(1400, 900));
    final contentTopBefore = tester.getTopLeft(find.byKey(const Key('shellContent'))).dy;

    // Go offline: sidebar card appears, top banner stays hidden, content does not shift.
    serverReachability.value = Reachability.unreachable;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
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
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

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
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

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

  testWidgets('mobile compact layout keeps the slim top ServerReachabilityBar', (
    tester,
  ) async {
    await mountApp(tester, size: const Size(400, 800));

    serverReachability.value = Reachability.unreachable;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const Key('serverReachabilityBar')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityRailButton')), findsNothing);

    // Recovery shows green "Back online" top bar briefly, then collapses.
    serverReachability.value = Reachability.ok;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byKey(const Key('serverReachabilityRecoveredBar')), findsOneWidget);
    expect(find.text('Back online'), findsOneWidget);

    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('serverReachabilityRecoveredBar')), findsNothing);
  });

  testWidgets('routes without a sidebar or rail automatically fall back to the top bar', (
    tester,
  ) async {
    final router = await mountApp(tester, size: const Size(1400, 900));

    serverReachability.value = Reachability.unreachable;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Hosted in sidebar on HomeShell.
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);

    // Navigate to a route without a sidebar/rail (e.g. Sign-in): top bar takes over.
    router.go('/signin');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('signinScreen')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsNothing);
    expect(find.byKey(const Key('serverReachabilityBar')), findsOneWidget);

    // Navigate back to HomeShell: sidebar hosts it again and top bar hides.
    router.go('/settings/privacy');
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('serverReachabilitySidebarCard')), findsOneWidget);
    expect(find.byKey(const Key('serverReachabilityBar')), findsNothing);

    // Clean up timer before test ends.
    serverReachability.value = Reachability.ok;
    await tester.pump(ServerReachabilityBar.recoveredDuration);
    await tester.pump(const Duration(milliseconds: 300));
  });
}
