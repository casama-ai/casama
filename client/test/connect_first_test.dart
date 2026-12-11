// Connecting apps first (D-204): a connection made from a welcome card reports back to the chat,
// and an empty chat offers one-tap tiles for the apps most people connect first.
import 'package:casama/core/local_cache.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/local_actions.dart';
import 'package:casama/features/chat/widgets/app_tiles.dart';
import 'package:casama/features/chat/widgets/bot_ui.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('connecting from a welcome card sends the card\'s next step to the chat', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    late WidgetRef ref0;
    late BuildContext ctx0;
    await tester.pumpWidget(
      harness(
        backend,
        Consumer(
          builder: (context, ref, _) {
            // The connect sheet connects to the current workspace.
            ref.watch(currentOrgProvider);
            ref0 = ref;
            ctx0 = context;
            return const Scaffold(body: Text('chat'));
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final sent = <BotUiAction>[];
    const card = BotUiAction(
      surfaceId: 's1',
      name: 'app:connect',
      context: {'app': 'cloudflare', 'after': 'welcome.connected'},
      sourceComponentId: 'cal',
    );
    final done = handleLocalUiAction(ctx0, ref0, card, send: (a) async => sent.add(a));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppSubmit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectDone')));
    await tester.pumpAndSettle();
    expect(await done, isTrue);
    expect(sent.single.name, 'welcome.connected');
    expect(sent.single.surfaceId, 's1');
    expect(sent.single.context, {'app': 'cloudflare'});
    expect(uiActionSummary(sent.single), 'Connected Cloudflare Docs');
  });

  testWidgets('connecting an app the workspace already has offers that one before signing in again', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    late WidgetRef ref0;
    late BuildContext ctx0;
    await tester.pumpWidget(
      harness(
        backend,
        Consumer(
          builder: (context, ref, _) {
            ref.watch(currentOrgProvider);
            ref0 = ref;
            ctx0 = context;
            return const Scaffold(body: Text('chat'));
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    const card = BotUiAction(surfaceId: 's1', name: 'app:connect', context: {'app': 'cloudflare'}, sourceComponentId: 'c');
    // First time: the usual sign-in.
    var done = handleLocalUiAction(ctx0, ref0, card, send: (_) async {});
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppSubmit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectDone')));
    await tester.pumpAndSettle();
    await done;
    expect(backend.connectCalls, hasLength(1));

    // Tapping Connect again: the existing connection comes first, and using it signs in nowhere.
    done = handleLocalUiAction(ctx0, ref0, card, send: (_) async {});
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('connectAppExisting')), findsOneWidget);
    expect(find.byKey(const Key('connectAppSubmit')), findsNothing);
    await tester.tap(find.byKey(const Key('connectAppUseExisting')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectDone')));
    await tester.pumpAndSettle();
    await done;
    expect(backend.connectCalls, hasLength(1));
    expect(backend.integrationList, hasLength(1));

    // A second account is still possible, on purpose.
    done = handleLocalUiAction(ctx0, ref0, card, send: (_) async {});
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppAnother')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('connectAppSubmit')), findsOneWidget);
  });

  testWidgets('closing the connect sheet without connecting sends nothing', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    late WidgetRef ref0;
    late BuildContext ctx0;
    await tester.pumpWidget(
      harness(
        backend,
        Consumer(
          builder: (context, ref, _) {
            // The connect sheet connects to the current workspace.
            ref.watch(currentOrgProvider);
            ref0 = ref;
            ctx0 = context;
            return const Scaffold(body: Text('chat'));
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final sent = <BotUiAction>[];
    final done = handleLocalUiAction(
      ctx0,
      ref0,
      const BotUiAction(
        surfaceId: 's1',
        name: 'app:connect',
        context: {'app': 'cloudflare', 'after': 'welcome.connected'},
        sourceComponentId: 'cal',
      ),
      send: (a) async => sent.add(a),
    );
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.byKey(const Key('connectAppSubmit')))).pop();
    await tester.pumpAndSettle();
    expect(await done, isTrue);
    expect(sent, isEmpty);
  });

  testWidgets('an empty chat shows a compact connect-apps pill until this bot has apps, then a connected pill', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const Scaffold(body: ConnectAppTiles(botId: botId, botName: 'Ada'))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('connectAppTiles')), findsOneWidget);
    expect(find.byKey(const Key('botConnectedAppsPill')), findsNothing);
    expect(find.text('Connect your apps'), findsOneWidget);

    // Connecting an app to the workspace without attaching it to this bot surfaces a 1-tap attach chip alongside the CTA.
    final notion = (await backend.connectApp(orgId, appId: 'notion', method: 'none')).integration!;
    await tester.pumpWidget(harness(backend, const Scaffold(body: ConnectAppTiles(key: ValueKey(2), botId: botId, botName: 'Ada'))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('connectAppTiles')), findsOneWidget);
    expect(find.byKey(const Key('quickAttachApp-notion')), findsOneWidget);

    // Tapping the 1-tap attach chip attaches Notion to this bot and swaps to the quiet connected apps pill.
    await tester.tap(find.byKey(const Key('quickAttachApp-notion')));
    await tester.pumpAndSettle();
    expect(backend.attached, contains(notion.id));
    expect(find.byKey(const Key('connectAppTiles')), findsNothing);
    expect(find.byKey(const Key('botConnectedAppsPill')), findsOneWidget);
    expect(find.text('Notion'), findsOneWidget);
  });

  testWidgets('tapping the pill opens the quick bot-apps sheet when the workspace already has apps', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    await backend.connectApp(orgId, appId: 'notion', method: 'none');
    await tester.pumpWidget(harness(backend, const Scaffold(body: ConnectAppTiles(botId: botId, botName: 'Ada'))));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppTiles')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('botAppsSheet')), findsOneWidget);
    expect(find.byKey(const Key('botAppsConnectMore')), findsOneWidget);
  });

  testWidgets('an optional multi-app connect card continues as soon as any single app connects', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    late WidgetRef ref0;
    late BuildContext ctx0;
    await tester.pumpWidget(
      harness(
        backend,
        Consumer(
          builder: (context, ref, _) {
            ref.watch(currentOrgProvider);
            ref0 = ref;
            ctx0 = context;
            return const Scaffold(body: Text('chat'));
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    final sent = <BotUiAction>[];
    final done = handleLocalUiAction(
      ctx0,
      ref0,
      const BotUiAction(
        surfaceId: 's-opt',
        name: 'app:connect',
        context: {'app': 'cloudflare', 'optional': true},
        sourceComponentId: 'c_cloudflare',
        connectApps: {'cloudflare', 'notion'},
      ),
      send: (a) async => sent.add(a),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppSubmit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectDone')));
    await tester.pumpAndSettle();
    expect(await done, isTrue);
    expect(sent, hasLength(1));
    expect(sent.single.name, 'connected');
    expect(sent.single.context['app'], 'cloudflare');
  });

  testWidgets('tapping the connect-apps row opens the integrations screen', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = FakeBackend();
    var openedIntegrations = false;
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: ConnectAppTiles(botId: botId, botName: 'Ada')),
        ),
        GoRoute(
          path: '/settings/integrations',
          builder: (_, _) {
            openedIntegrations = true;
            return const Scaffold(body: Text('integrations'));
          },
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          localCacheProvider.overrideWithValue(const NoCache()),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppTiles')));
    await tester.pumpAndSettle();
    expect(openedIntegrations, isTrue);
  });

  testWidgets('empty-chat app pills stay horizontally centered inside the hero column', (tester) async {
    await setSize(tester, const Size(390, 844));
    final backend = FakeBackend();
    Widget hero(Key key) => Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ConnectAppTiles(key: key, botId: botId, botName: 'Kelly'),
            ],
          ),
        ],
      ),
    );

    // Solo connect pill (0 workspace apps) is centered.
    await tester.pumpWidget(harness(backend, hero(const ValueKey('solo'))));
    await tester.pumpAndSettle();
    expect(tester.getCenter(find.byKey(const Key('connectAppTiles'))).dx, closeTo(195, 1.0));

    // With 2 unattached workspace apps, every row in the wrap stays horizontally centered.
    await backend.connectApp(orgId, appId: 'cloudflare', method: 'none');
    await backend.connectApp(orgId, appId: 'notion', method: 'none');
    await tester.pumpWidget(harness(backend, hero(const ValueKey('wrapped'))));
    await tester.pumpAndSettle();
    final rects = [
      tester.getRect(find.byKey(const Key('quickAttachApp-cloudflare'))),
      tester.getRect(find.byKey(const Key('quickAttachApp-notion'))),
      tester.getRect(find.byKey(const Key('connectAppTiles'))),
    ];
    final rows = <List<Rect>>[];
    for (final rect in rects) {
      final row = rows.where((r) => (r.first.center.dy - rect.center.dy).abs() < 4).firstOrNull;
      if (row != null) {
        row.add(rect);
      } else {
        rows.add([rect]);
      }
    }
    expect(rows.length, greaterThanOrEqualTo(2));
    for (final row in rows) {
      final left = row.map((r) => r.left).reduce((a, b) => a < b ? a : b);
      final right = row.map((r) => r.right).reduce((a, b) => a > b ? a : b);
      expect((left + right) / 2, closeTo(195, 1.0));
    }
  });
}
