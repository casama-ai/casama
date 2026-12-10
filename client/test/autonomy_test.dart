import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:go_router/go_router.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama/ui/tool_words.dart' show approvalFailureReason, approvalPlainAction;
import 'package:casama/core/backend.dart';
import 'package:casama/features/bots/bots_screen.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:casama/features/inbox/inbox_screen.dart';
import 'package:casama/features/integrations/integration_detail_screen.dart';
import 'package:casama/features/integrations/integrations_screen.dart';
import 'package:casama/features/routines/routines_screen.dart';
import 'package:casama/features/settings/secrets_screen.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';
import 'package:casama/l10n/delegates.dart';

void main() {
  testWidgets('approvals inbox approves, denies and always-allows', (
    tester,
  ) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(backend, const InboxScreen(initialFilter: InboxFilter.needsYou)),
    );
    await tester.pumpAndSettle();
    // The approval and the suggestion from the fake backend.
    expect(find.text('Needs you (2)'), findsOneWidget);
    expect(
      find.textContaining('Run a destructive shell command'),
      findsOneWidget,
    );
    expect(find.text('High risk'), findsOneWidget);

    await tester.tap(find.byKey(const Key('alwaysAllow')));
    await tester.pumpAndSettle();
    expect(backend.decisions, {'appr1': 'always'});
    expect(find.byKey(const Key('approval-appr1')), findsNothing);
    expect(find.text('Needs you (1)'), findsOneWidget);
  });

  testWidgets(
    'the approval deep link shows one request and handles already-decided ones',
    (tester) async {
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const ApprovalScreen(approvalId: 'appr1')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('deny')));
      await tester.pumpAndSettle();
      expect(backend.decisions, {'appr1': 'denied'});
      expect(
        find.text('This request was already decided or has expired.'),
        findsOneWidget,
      );
      // Opened from a push there is no page under it, so the back arrow must still show.
      expect(find.byTooltip('Back'), findsOneWidget);
    },
  );

  testWidgets('notifications arrive live and can be marked read', (
    tester,
  ) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const InboxScreen()));
    await tester.pumpAndSettle();
    // Its approval waits in Needs you above, so the request isn't listed twice.
    expect(find.byKey(const Key('approval-appr1')), findsOneWidget);
    expect(find.text('Ada needs approval'), findsNothing);

    backend.notificationsController.add(
      NotificationView(
        id: 'n2',
        kind: 'routine',
        title: 'Morning summary is ready',
        body: 'Three things changed',
        createdAt: DateTime.now(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Morning summary is ready'), findsOneWidget);

    await tester.tap(find.text('Mark All as Read'));
    await tester.pumpAndSettle();
    expect(backend.notificationsRead, isTrue);
    expect(find.text('Mark All as Read'), findsNothing);
  });

  testWidgets(
    'opening a notification marks it read and lowers the inbox badge',
    (tester) async {
      await setSize(tester, const Size(900, 2400));
      final backend = FakeBackend()
        ..storedNotifications = [
          NotificationView(
            id: 'n3',
            kind: 'routine',
            title: 'Morning summary is ready',
            body: 'Three things changed',
            createdAt: DateTime.now(),
          ),
          NotificationView(
            id: 'n4',
            kind: 'budget',
            title: 'Budget at 80%',
            body: 'Ada used most of today',
            createdAt: DateTime.now(),
          ),
        ];
      late WidgetRef refOut;
      await tester.pumpWidget(
        harness(
          backend,
          Consumer(
            builder: (context, ref, _) {
              refOut = ref;
              return const InboxScreen();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      final before = refOut.read(inboxBadgeProvider);
      await tester.tap(find.byKey(const Key('notification-n3')));
      await tester.pumpAndSettle();
      expect(backend.readNotifications, ['n3']);
      expect(refOut.read(inboxBadgeProvider), before - 1);
      // Already read: tapping again doesn't call the server.
      await tester.tap(find.byKey(const Key('notification-n3')));
      await tester.pumpAndSettle();
      expect(backend.readNotifications, ['n3']);
    },
  );

  testWidgets(
    'routines: a one-time routine is the default, and routines can be deleted',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const RoutinesScreen(botId: botId)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newRoutine')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('routineName')), 'Water');
      await tester.enterText(
        find.byKey(const Key('routineInstructions')),
        'Remind me to drink water',
      );
      await tester.tap(find.text('In 15 min'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();
      final r = backend.routineList.single;
      expect(r.trigger, RoutineTrigger.once);
      expect(r.scheduleCron, isNull);
      expect(
        r.nextRunAt!.difference(DateTime.now()).inMinutes,
        inInclusiveRange(13, 15),
      );

      await tester.tap(find.byKey(Key('routineMenu-${r.id}')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key('deleteRoutine-${r.id}')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();
      expect(backend.deletedRoutines, [r.id]);
    },
  );

  testWidgets(
    'routines: create a schedule in a timezone, run now, and webhook secrets show once',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = FakeBackend();
      await tester.pumpWidget(
        harness(backend, const RoutinesScreen(botId: botId)),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('No routines yet'), findsOneWidget);

      await tester.tap(find.byKey(const Key('newRoutine')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('routineName')),
        'Morning summary',
      );
      await tester.enterText(
        find.byKey(const Key('routineInstructions')),
        'Prepare the morning summary',
      );
      await tester.tap(find.text('Repeats'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('repeat-weekdays')));
      await tester.pumpAndSettle();
      // The timezone waits under Advanced (D-182).
      await tester.ensureVisible(
        find.byKey(const Key('advanced-routine.editor')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('advanced-routine.editor')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('routineTimezone')),
        'America/Chicago',
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();
      expect(backend.routineList.single.scheduleCron, '0 9 * * 1-5');
      expect(backend.routineList.single.timezone, 'America/Chicago');
      expect(
        find.textContaining('Weekdays at 9:00 AM (America/Chicago)'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('routineMenu-r1')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('runRoutine-r1')));
      await tester.pump();
      expect(backend.routinesRun, ['r1']);
      await tester.pumpAndSettle();

      // Webhook trigger: the signing secret is shown once.
      await tester.pumpWidget(
        harness(backend, const RoutinesScreen(botId: botId)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newRoutine')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('routineName')),
        'Deploy hook',
      );
      await tester.enterText(
        find.byKey(const Key('routineInstructions')),
        'Check the deploy',
      );
      // Webhooks are under Advanced, which stays open once opened above.
      if (find.text('Webhook').evaluate().isEmpty) {
        await tester.ensureVisible(
          find.byKey(const Key('advanced-routine.editor')),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('advanced-routine.editor')));
        await tester.pumpAndSettle();
      }
      await tester.ensureVisible(find.text('Webhook'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Webhook'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();
      expect(find.text('Webhook Created'), findsOneWidget);
      expect(find.textContaining('whsec_test'), findsOneWidget);
    },
  );

  testWidgets(
    'integrations: add an MCP server, test it and attach it to a bot',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = FakeBackend();
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      // Custom servers are under Advanced at the end of the page (D-182).
      final page = find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first;
      await tester.scrollUntilVisible(
        find.byKey(const Key('advanced-integrations')),
        300,
        scrollable: page,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('advanced-integrations')));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('addIntegration')),
        300,
        scrollable: page,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('addIntegration')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('integrationName')), 'calc');
      await tester.enterText(
        find.byKey(const Key('integrationPrimary')),
        'https://mcp.example.com/mcp',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('saveIntegration')));
      await tester.pumpAndSettle();
      expect(backend.integrationList.single.name, 'calc');
      expect(find.text('calc'), findsOneWidget);

      await tester.pumpWidget(
        harness(backend, const IntegrationDetailScreen(integrationId: 'i1')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('testIntegration-i1')));
      await tester.pumpAndSettle();
      expect(find.text('Connected, 2 tools'), findsOneWidget);

      await tester.pumpWidget(
        harness(backend, const BotIntegrationsScreen(botId: botId)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('attach-i1')));
      await tester.pumpAndSettle();
      expect(backend.attached, {'i1'});
    },
  );

  testWidgets('apps: catalog rows fit cleanly on phones', (tester) async {
    await setSize(tester, const Size(390, 1400));
    await tester.pumpWidget(harness(FakeBackend(), const IntegrationsScreen()));
    await tester.pumpAndSettle();
    final row = find.byKey(const Key('app-stripe'));
    expect(row, findsOneWidget);
    expect(tester.getSize(row).height, lessThanOrEqualTo(140));
    expect(tester.takeException(), isNull);
  });

  testWidgets('apps: connect Stripe with an API key and give it to a bot', (
    tester,
  ) async {
    await setSize(tester, const Size(700, 1400));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
    await tester.pumpAndSettle();
    // No connections yet, so the catalog shows first.
    expect(find.byKey(const Key('app-stripe')), findsOneWidget);
    await tester.tap(find.byKey(const Key('app-stripe')));
    await tester.pumpAndSettle();
    expect(find.text('What your bots can do'), findsOneWidget);
    await tester.tap(find.text('API key'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('appApiKey')),
      'rk_test_1234567890',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('connectAppSubmit')));
    await tester.pumpAndSettle();
    expect(backend.connectCalls.single, (
      'stripe',
      'api_key',
      'rk_test_1234567890',
    ));
    expect(find.byKey(const Key('appConnected')), findsOneWidget);
    expect(find.text('2 tools are ready for your bots.'), findsOneWidget);
    // Every bot is offered it; Done gives it to the chosen ones.
    await tester.tap(find.byKey(const Key('connectDone')));
    await tester.pumpAndSettle();
    expect(backend.attached, contains('app-stripe'));
    expect(find.text('Stripe'), findsWidgets);
  });

  testWidgets(
    'apps: one-click sign-in waits for the browser, then finishes by itself',
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend();
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app-notion')));
      await tester.pumpAndSettle();
      expect(find.text('Continue with Notion'), findsOneWidget);
      await tester.tap(find.byKey(const Key('connectAppSubmit')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Finish signing in to Notion'), findsOneWidget);
      expect(backend.connectCalls.single.$2, 'oauth');
      // First poll: still signing in. Second: connected.
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.byKey(const Key('appConnected')), findsOneWidget);
    },
  );

  testWidgets(
    "apps: a Composio sign-in isn't called connected until it finishes in the browser",
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend();
      backend.catalog.add(
        FakeBackend.catalogApp('gmail', 'Gmail', [
          CatalogAppAuthEnum.managed,
        ]).copyWith(composio: 'gmail'),
      );
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app-gmail')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('connectAppSubmit')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(backend.connectCalls.single.$2, 'managed');
      // Waiting for the browser, not "connected".
      expect(find.text('Finish signing in to Gmail'), findsOneWidget);
      expect(find.byKey(const Key('appConnected')), findsNothing);
      // Composio still lists the sign-in as waiting: nothing changes.
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Finish signing in to Gmail'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      // Approved in the browser: the next check picks it up and says so.
      backend.providerAccountList
        ..clear()
        ..add(
          ProviderAccount(
            app: 'gmail',
            status: ProviderAccountStatusEnum.connected,
          ),
        );
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.byKey(const Key('appConnected')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(SnackBar),
          matching: find.text('Gmail is connected'),
        ),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));
    },
  );

  testWidgets(
    'apps: closing the sheet mid Composio sign-in still confirms it once it finishes',
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend();
      backend.catalog.add(
        FakeBackend.catalogApp('gmail', 'Gmail', [
          CatalogAppAuthEnum.managed,
        ]).copyWith(composio: 'gmail'),
      );
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app-gmail')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('connectAppSubmit')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Finish signing in to Gmail'), findsOneWidget);
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Finish signing in to Gmail'), findsNothing);
      await tester.pump(const Duration(seconds: 3));
      expect(find.byType(SnackBar), findsNothing);
      backend.providerAccountList
        ..clear()
        ..add(
          ProviderAccount(
            app: 'gmail',
            status: ProviderAccountStatusEnum.connected,
          ),
        );
      await tester.pump(const Duration(seconds: 3));
      await tester.pump(const Duration(milliseconds: 600));
      expect(
        find.descendant(
          of: find.byType(SnackBar),
          matching: find.text('Gmail is connected'),
        ),
        findsOneWidget,
      );
      // The app now has its own row among the connections.
      await tester.pumpAndSettle();
      final hub = backend.integrationList.single;
      expect(find.byKey(Key('hubApp-${hub.id}-gmail')), findsOneWidget);
    },
  );

  testWidgets(
    'apps: an app that needs setup offers a hub like Composio instead',
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend();
      backend.catalog
        ..add(
          FakeBackend.catalogApp('slack', 'Slack', [
            CatalogAppAuthEnum.oauth,
          ], oauthAvailable: false),
        )
        ..add(
          FakeBackend.catalogApp('composio', 'Composio', [
            CatalogAppAuthEnum.oauth,
          ], popular: false),
        );
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app-slack')));
      await tester.pumpAndSettle();
      expect(find.textContaining('needs a one-time setup'), findsOneWidget);
      expect(
        find.textContaining('Or connect Slack through one of these'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('connectVia_composio')));
      await tester.pumpAndSettle();
      expect(find.text('Continue with Composio'), findsOneWidget);
      await tester.tap(find.byKey(const Key('connectAppSubmit')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(backend.connectCalls.single, ('composio', 'oauth', null));
      await tester.pump(const Duration(seconds: 5));
    },
  );

  testWidgets(
    'apps: on a plain-http server address, sign-in says it needs https',
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend()
        ..catalogRedirectUri = 'http://192.168.1.20:8787/oauth/callback';
      backend.catalog.add(
        FakeBackend.catalogApp('slack', 'Slack', [
          CatalogAppAuthEnum.oauth,
        ], oauthAvailable: false),
      );
      await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app-slack')));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('only signs in on a secure (https) address'),
        findsOneWidget,
      );
      expect(find.textContaining('http://192.168.1.20:8787'), findsOneWidget);
      expect(find.textContaining('needs a one-time setup'), findsNothing);
    },
  );

  testWidgets(
    'apps: a connection tools can be set to always ask, and it can be disconnected',
    (tester) async {
      await setSize(tester, const Size(700, 1400));
      final backend = FakeBackend();
      await backend.connectApp(
        orgId,
        appId: 'stripe',
        method: 'api_key',
        apiKey: 'k',
      );
      await tester.pumpWidget(
        harness(
          backend,
          const IntegrationDetailScreen(integrationId: 'app-stripe'),
        ),
      );
      await tester.pumpAndSettle();
      // Per-tool permissions are folded under "Tool permissions" (D-182).
      await tester.ensureVisible(
        find.byKey(const Key('advanced-integration.tools')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('advanced-integration.tools')));
      await tester.pumpAndSettle();
      expect(find.text('List customers'), findsOneWidget);
      expect(find.text('Read-only'), findsOneWidget);
      await tester.tap(find.byKey(const Key('toolRisk-list_customers')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Always asks').last);
      await tester.pumpAndSettle();
      expect(backend.toolRisks['app-stripe'], {'list_customers': 'high'});
      await tester.ensureVisible(
        find.byKey(const Key('disconnectIntegration')),
      );
      await tester.tap(find.byKey(const Key('disconnectIntegration')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirmDisconnect')));
      await tester.pumpAndSettle();
      expect(backend.deleted, ['app-stripe']);
    },
  );

  testWidgets('secrets are added with allowed hosts and never shown', (
    tester,
  ) async {
    await setSize(tester, const Size(700, 1100));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const SecretsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('No secrets yet'), findsOneWidget);
    await tester.tap(find.byKey(const Key('addSecret')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('secretName')), 'GITHUB_TOKEN');
    await tester.enterText(
      find.byKey(const Key('secretValue')),
      'ghp_supersecret',
    );
    await tester.enterText(
      find.byKey(const Key('secretHosts')),
      'api.github.com',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveSecret')));
    await tester.pumpAndSettle();
    expect(find.text('GITHUB_TOKEN'), findsOneWidget);
    expect(find.text('Only sent to api.github.com'), findsOneWidget);
    expect(find.textContaining('ghp_supersecret'), findsNothing);
  });

  testWidgets('sign-in code secrets are added as totp (D-102)', (tester) async {
    await setSize(tester, const Size(700, 1100));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const SecretsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('No secrets yet'), findsOneWidget);
    await tester.tap(find.byKey(const Key('addSecret')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign-in code'));
    await tester.pumpAndSettle();
    expect(
      find.text('Setup key, otpauth:// link, or the code you see now'),
      findsOneWidget,
    );
    await tester.enterText(find.byKey(const Key('secretName')), 'ACME_2FA');
    await tester.enterText(
      find.byKey(const Key('secretValue')),
      'otpauth://totp/Acme?secret=JBSWY3DPEHPK3PXP',
    );
    await tester.enterText(
      find.byKey(const Key('secretHosts')),
      'acme.example',
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveSecret')));
    await tester.pumpAndSettle();
    expect(backend.secretList.single.kind.value, 'totp');
    expect(
      find.text('Sign-in code · Only sent to acme.example'),
      findsOneWidget,
    );
  });

  testWidgets('creating a bot from a template sends the template id', (
    tester,
  ) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: Consumer(
              builder: (context, ref, _) => TextButton(
                onPressed: () => showCreateBot(context, ref),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/bots/:id/chat',
          builder: (_, _) => const Text('chat opened'),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [backendProvider.overrideWithValue(backend)],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('browsePersonas')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('template-daily-briefing')));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Includes routines: Morning summary.'),
      findsOneWidget,
    );
    // The persona's instructions fill in under Customize, ready to edit.
    await tester.tap(find.byKey(const Key('newBotCustomize')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('botInstructions')))
          .controller!
          .text,
      'You prepare short briefings.',
    );
    await tester.ensureVisible(find.byKey(const Key('createBotButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('createBotButton')));
    await tester.pumpAndSettle();
    expect(backend.createdBotTemplate, 'daily-briefing');
    expect(find.text('chat opened'), findsOneWidget);
  });

  testWidgets('a paused run shows an approval card in the chat', (
    tester,
  ) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(backend, const ChatScreen(botId: botId, conversationId: convId)),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('messageInput')),
      'clean the system folder',
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    backend.runEventsController
      ..add(
        ev(1, 'tool.started', {
          'call_id': 'c1',
          'tool': 'shell.exec',
          'args_redacted': {'cmd': 'rm -rf /data/old'},
        }),
      )
      ..add(
        ev(2, 'approval.requested', {
          'approval_id': 'appr1',
          'tool': 'shell.exec',
          'args_redacted': {'cmd': 'rm -rf /data/old'},
          'risk': 'high',
          'expires_at': '2026-11-11T09:00:00.000Z',
        }),
      );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Ada is asking first'), findsOneWidget);
    expect(find.textContaining('rm -rf /data/old'), findsOneWidget);
    // Only a high-risk request gets the warning; no risk labels.
    expect(find.text('Look closely before you allow this'), findsOneWidget);
    expect(find.text('High risk'), findsNothing);
    expect(find.textContaining('shell.exec'), findsNothing);
    await tester.tap(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(backend.decisions, {'appr1': 'approved'});
    backend.runEventsController.add(
      ev(3, 'approval.resolved', {
        'approval_id': 'appr1',
        'decision': 'approved',
        'decided_by': null,
      }),
    );
    await tester.pump(const Duration(milliseconds: 100));
    // Decided: the card folds into one line.
    expect(find.textContaining('Allowed: '), findsOneWidget);
    expect(find.byKey(const Key('chatApprove')), findsNothing);
  });

  testWidgets('an allowed send that fails says why, and the next request shows as its own card', (tester) async {
    await setSize(tester, const Size(500, 1400));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'email my landlord');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    const mail = {
      'to': ['landlord@example.com'],
      'subject': 'Rent for December',
      'text': 'Hi, the rent is on its way.',
    };
    backend.runEventsController
      ..add(ev(1, 'tool.started', {'call_id': 'c1', 'tool': 'mail.send', 'args_redacted': mail}))
      ..add(
        ev(2, 'approval.requested', {
          'approval_id': 'apprSend',
          'tool': 'mail.send',
          'args_redacted': mail,
          'risk': 'high',
          'expires_at': '2026-11-11T09:00:00.000Z',
        }),
      );
    await tester.pump(const Duration(milliseconds: 100));
    // Plain words on the card, never the tool's id.
    expect(find.text('Sending an email'), findsOneWidget);
    expect(find.textContaining('mail.send'), findsNothing);
    await tester.ensureVisible(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    backend.runEventsController
      ..add(ev(3, 'approval.resolved', {'approval_id': 'apprSend', 'decision': 'approved', 'decided_by': null}))
      ..add(
        ev(4, 'tool.failed', {
          'call_id': 'c1',
          'error_code': 'no_address',
          'message': 'You have no email address yet, so nothing was sent. Call mail.claim first (the person approves it), then send again.',
        }),
      );
    await tester.pump(const Duration(milliseconds: 100));
    // Not just "Allowed": what happened, in the tool's first sentence (the rest is for the bot).
    expect(find.text("Allowed, but it didn't work: Sending an email. You have no email address yet, so nothing was sent."), findsOneWidget);
    expect(find.textContaining('Allowed: '), findsNothing);
    expect(find.textContaining('mail.claim'), findsNothing);
    // The bot then asks for an address: a full card of its own, with the address to approve.
    backend.runEventsController
      ..add(ev(5, 'tool.started', {'call_id': 'c2', 'tool': 'mail.claim', 'args_redacted': {'name': 'ada'}}))
      ..add(
        ev(6, 'approval.requested', {
          'approval_id': 'apprClaim',
          'tool': 'mail.claim',
          'args_redacted': {'name': 'ada', 'address': 'ada@casama.email'},
          'risk': 'medium',
          'expires_at': '2026-11-11T09:00:00.000Z',
        }),
      );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Getting an email address'), findsOneWidget);
    expect(find.text('ada@casama.email'), findsOneWidget);
    expect(find.byKey(const Key('chatApprove')), findsOneWidget);
    // The failure line stays above it.
    expect(find.textContaining("Allowed, but it didn't work"), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(backend.decisions['apprClaim'], 'approved');
    backend.runEventsController
      ..add(ev(7, 'approval.resolved', {'approval_id': 'apprClaim', 'decision': 'approved', 'decided_by': null}))
      ..add(ev(8, 'tool.completed', {'call_id': 'c2', 'result_preview': 'ok', 'artifact_path': null, 'duration_ms': 40}));
    await tester.pump(const Duration(milliseconds: 100));
    // Allowed and done: the line says it happened.
    expect(find.text('Got an email address'), findsOneWidget);
    // The intro film's manifest read waits up to 2 s; let it finish before the test ends.
    await tester.pump(const Duration(seconds: 3));
  });

  test('an approval summary that names only the raw tool reads as plain words', () {
    final l10n = AppLocalizationsEn();
    expect(approvalPlainAction(l10n, 'Ada wants to run mail.send', 'mail.send', {'subject': 'Rent'}), 'Sending an email · “Rent”');
    expect(
      approvalPlainAction(l10n, 'Ada asks to run mail.claim: so people can write to me', 'mail.claim', {'name': 'ada', 'address': 'ada@casama.email'}),
      'Getting an email address · ada@casama.email',
    );
    // A summary that says what it runs stays as it is.
    expect(approvalPlainAction(l10n, 'Ada wants to run shell.exec: ls -la', 'shell.exec'), isNull);
    expect(approvalFailureReason('  '), isNull);
    expect(approvalFailureReason('No address. Call mail.claim first.'), 'No address.');
  });

  testWidgets('an approval leads with the bot\'s reason; the full command is under Details (D-541)', (tester) async {
    await setSize(tester, const Size(500, 1200));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'clone my repo');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    const command =
        'cd ~ && rm -f gh-login.log && nohup bash -c \'printf "Y\\n" | gh auth login --with-token < ~/.gh-token > ~/gh-login.log 2>&1\' &';
    backend.runEventsController.add(
      ev(1, 'approval.requested', {
        'approval_id': 'appr3',
        'tool': 'shell.exec',
        'args_redacted': {
          'command': command,
          '_casama': {
            'reason': 'Sign the GitHub tool on its computer in with the token you just saved, so it can clone your repo.',
            'runs': 'shell.exec: cd ~ && rm -f gh-login.log',
          },
        },
        'risk': 'high',
        'expires_at': '2026-11-11T09:00:00.000Z',
      }),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const Key('approvalReason')), findsOneWidget);
    expect(find.textContaining('Sign the GitHub tool'), findsOneWidget);
    // It keeps its warning (high, D-541). What it runs stays on the card under the reason,
    // shortened; all of it is under Details.
    expect(find.byKey(const Key('approvalRisk')), findsOneWidget);
    expect(find.byKey(const Key('approvalFocus')), findsOneWidget);
    expect(find.textContaining('cd ~ && rm -f gh-login.log'), findsOneWidget);
    expect(find.text(command), findsNothing);
    await tester.tap(find.byKey(const Key('approvalDetails')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(command), findsOneWidget);
    expect(find.textContaining('_casama'), findsNothing);
  });

  testWidgets('without a reason the card keeps the everyday words and the command (D-541)', (tester) async {
    await setSize(tester, const Size(500, 1200));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'list files');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    backend.runEventsController.add(
      ev(1, 'approval.requested', {
        'approval_id': 'appr6',
        'tool': 'shell.exec',
        'args_redacted': {'command': 'ls -la ~/workspace', '_note': 'sent to the tool'},
        'risk': 'low',
        'expires_at': '2026-11-11T09:00:00.000Z',
      }),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const Key('approvalReason')), findsNothing);
    expect(find.text('Working on its computer'), findsOneWidget);
    expect(find.textContaining('ls -la ~/workspace'), findsOneWidget);
    // Only the card's own fields are hidden: any other key goes to the tool and is shown.
    await tester.tap(find.byKey(const Key('approvalDetails')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('_note'), findsOneWidget);
  });

  testWidgets('attaching a connection names the app, not "attach" (D-541)', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'use github');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    backend.runEventsController.add(
      ev(1, 'approval.requested', {
        'approval_id': 'appr4',
        'tool': 'connections.attach',
        'args_redacted': {'name': 'github'},
        'risk': 'high',
        'expires_at': '2026-11-11T09:00:00.000Z',
      }),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Starting to use an app'), findsOneWidget);
    expect(find.text('Start using GitHub, already connected in this workspace'), findsOneWidget);
    expect(find.text('attach'), findsNothing);
  });

  testWidgets('ticking "don\'t ask again" turns Allow into Always Allow', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('messageInput')), 'tidy up');
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await tester.pump();
    backend.runEventsController.add(
      ev(1, 'approval.requested', {
        'approval_id': 'appr2',
        'tool': 'shell.exec',
        'args_redacted': {'cmd': 'ls'},
        'risk': 'medium',
        'expires_at': '2026-11-11T09:00:00.000Z',
      }),
    );
    await tester.pump(const Duration(milliseconds: 100));
    // Medium risk: no warning box. The opt-in names the bot and starts unticked.
    expect(find.byKey(const Key('approvalRisk')), findsNothing);
    expect(find.text('Let Ada do this without asking'), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('chatApprove')), matching: find.text('Allow')), findsOneWidget);
    await tester.tap(find.byKey(const Key('chatAlwaysAllow')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    expect(find.descendant(of: find.byKey(const Key('chatApprove')), matching: find.text('Always Allow')), findsOneWidget);
    // Ticking alone decides nothing.
    expect(backend.decisions, isEmpty);
    await tester.tap(find.byKey(const Key('chatApprove')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(backend.decisions, {'appr2': 'always'});
  });

  testWidgets(
    'blank bots start unnamed (Chief if left empty) and default to DeepSeek V4.1 Flash 1017; the model comes from a searchable picker',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = FakeBackend();
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              body: Consumer(
                builder: (context, ref, _) => TextButton(
                  onPressed: () => showCreateBot(context, ref),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/bots/:id/chat',
            builder: (_, _) => const Text('chat opened'),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [backendProvider.overrideWithValue(backend)],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newBotBlank')));
      await tester.pumpAndSettle();
      // Blank starts empty, with Chief as the placeholder.
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('newBotName')))
            .controller!
            .text,
        '',
      );
      expect(find.text('Chief'), findsOneWidget);
      // The key and model are picked for you and folded under Customize until asked for.
      expect(find.byKey(const Key('modelPicker')), findsNothing);
      expect(find.text('Model key'), findsNothing);
      expect(find.text('Instructions, model and key'), findsOneWidget);
      await tester.tap(find.byKey(const Key('newBotCustomize')));
      await tester.pumpAndSettle();
      expect(find.text('Model key'), findsOneWidget);
      // The picker shows the model's name only, not its raw id (D-182).
      expect(find.text('DeepSeek: DeepSeek V4.1 Flash 1017'), findsOneWidget);
      expect(find.text('deepseek/deepseek-v4.1-flash-1017'), findsNothing);

      // A template fills in its name; going back to Blank empties the field again.
      await tester.tap(find.byKey(const Key('newBotBack')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('browsePersonas')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('template-daily-briefing')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('newBotName')))
            .controller!
            .text,
        isNotEmpty,
      );
      await tester.tap(find.byKey(const Key('newBotBack')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('browsePersonas')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('template-blank')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextField>(find.byKey(const Key('newBotName')))
            .controller!
            .text,
        '',
      );

      await tester.ensureVisible(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      expect(find.text('Recommended'), findsOneWidget);
      expect(find.text('All models'), findsOneWidget);
      // Rows show only the model's name: no raw ids.
      expect(find.text('Anthropic: Claude Sonnet 5.5'), findsOneWidget);
      expect(find.text('anthropic/claude-sonnet-5.5'), findsNothing);
      await tester.enterText(find.byKey(const Key('modelSearch')), 'sonnet');
      await tester.pumpAndSettle();
      expect(find.text('Acme: Other'), findsNothing);
      await tester.tap(
        find.byKey(const Key('model-anthropic/claude-sonnet-5.5')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Anthropic: Claude Sonnet 5.5'), findsOneWidget);

      // Any model id can still be typed in.
      await tester.tap(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('modelSearch')),
        'acme/brand-new',
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('customModel')));
      await tester.pumpAndSettle();
      expect(find.text('acme/brand-new'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('createBotButton')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('createBotButton')));
      await tester.pumpAndSettle();
      expect(backend.createdBot, (name: 'Chief', model: 'acme/brand-new'));
      expect(find.text('chat opened'), findsOneWidget);
    },
  );

  testWidgets(
    'on Casama Cloud the new-bot sheet has no key or model to pick, and uses Casama\'s model',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = FakeBackend()..billingEnabled = true;
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              body: Consumer(
                builder: (context, ref, _) => TextButton(
                  onPressed: () => showCreateBot(context, ref),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/bots/:id/chat',
            builder: (_, _) => const Text('chat opened'),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [backendProvider.overrideWithValue(backend)],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newBotBlank')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newBotCustomize')));
      await tester.pumpAndSettle();
      // Customize holds only the instructions: no key or model on Cloud.
      expect(find.text('Model key'), findsNothing);
      expect(find.byKey(const Key('modelPicker')), findsNothing);
      final create = find.byKey(const Key('createBotButton'));
      expect(tester.widget<FilledButton>(create).onPressed, isNotNull);
      await tester.ensureVisible(create);
      await tester.pumpAndSettle();
      await tester.tap(create);
      await tester.pumpAndSettle();
      expect(backend.createdBot?.model, 'deepseek/deepseek-v4.1-flash-1017');
      expect(find.text('chat opened'), findsOneWidget);
    },
  );

  testWidgets('a persona card fills in the instructions, name and icon', (
    tester,
  ) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(backend, const Scaffold(body: CreateBotSheet())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('personaCard-daily-briefing')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotCustomize')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('botInstructions')))
          .controller!
          .text,
      'You prepare short briefings.',
    );
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('newBotName')))
          .controller!
          .text,
      'Daily briefing',
    );
    expect(find.textContaining('Includes routines: Morning summary.'), findsOneWidget);
    // Back, then Start blank, clears what the persona filled in.
    await tester.tap(find.byKey(const Key('newBotBack')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotBlank')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('botInstructions')))
          .controller!
          .text,
      '',
    );
  });

  testWidgets('without a model key the new-bot sheet offers to add one', (
    tester,
  ) async {
    await setSize(tester, const Size(600, 1000));
    final backend = FakeBackend()..noKeys = true;
    await tester.pumpWidget(
      harness(backend, const Scaffold(body: CreateBotSheet())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotBlank')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Add a model key first'), findsOneWidget);
    expect(find.byKey(const Key('apiKey')), findsOneWidget);
    expect(find.byKey(const Key('modelPicker')), findsNothing);
    // Nothing required is folded away.
    expect(find.text('Instructions, model and key'), findsNothing);
    expect(
      tester.widget<FilledButton>(find.byKey(const Key('createBotButton')))
          .onPressed,
      isNull,
    );
  });

  testWidgets(
    'when the key has no default model, the key and model stay in sight',
    (tester) async {
      await setSize(tester, const Size(600, 1000));
      final backend = _NoDefaultModel();
      await tester.pumpWidget(
        harness(backend, const Scaffold(body: CreateBotSheet())),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('newBotBlank')));
      await tester.pumpAndSettle();
      expect(find.text('Instructions, model and key'), findsNothing);
      expect(find.text('Model key'), findsOneWidget);
      expect(find.byKey(const Key('modelPicker')), findsOneWidget);
      // The first recommended model from the key's list is filled in, so Create works (the
      // customer's build 117 report: it stayed grey with no hint until a model was picked).
      expect(find.text('DeepSeek: DeepSeek V4.1 Flash 1017'), findsOneWidget);
      expect(
        tester.widget<FilledButton>(find.byKey(const Key('createBotButton')))
            .onPressed,
        isNotNull,
      );
      // Picking another leaves them where they are.
      await tester.tap(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const Key('model-anthropic/claude-sonnet-5.5')),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('modelPicker')), findsOneWidget);
      expect(find.text('Instructions, model and key'), findsNothing);
      expect(
        tester.widget<FilledButton>(find.byKey(const Key('createBotButton')))
            .onPressed,
        isNotNull,
      );
    },
  );
}

/// A workspace whose key has no default model on the server.
class _NoDefaultModel extends FakeBackend {
  @override
  String? defaultModelFor(String provider) => null;
}
