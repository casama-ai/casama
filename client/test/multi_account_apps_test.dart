import 'package:casama/features/integrations/app_detail_screen.dart';
import 'package:casama/features/integrations/integrations_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  FakeBackend setupTwoGmails() {
    final backend = FakeBackend();
    backend.catalog.add(
      CatalogApp(
        id: 'gmail',
        name: 'Gmail',
        description: 'Read and send email',
        category: CatalogAppCategoryEnum.google,
        color: 'EA4335',
        homepage: 'https://mail.google.com',
        url: 'https://mail.google.com',
        auth: const [CatalogAppAuthEnum.managed],
        capabilities: const ['Read email', 'Send email'],
        popular: true,
        oauthAvailable: false,
        composio: 'gmail',
      ),
    );
    backend.integrationList.add(
      Integration(
        id: 'hub-1',
        orgId: orgId,
        kind: IntegrationKind.composio,
        name: 'apps',
        status: IntegrationStatusEnum.ok,
        error: null,
        tools: [
          IntegrationToolsInner(
            name: 'gmail_fetch_emails',
            description: 'List Gmail messages',
          ),
          IntegrationToolsInner(
            name: 'slack_post_message',
            description: 'Post to Slack',
          ),
        ],
        toolsCachedAt: DateTime.now(),
        createdAt: DateTime.now(),
        botIds: const [botId],
      ),
    );
    backend.providerAccountList.addAll([
      ProviderAccount(
        app: 'gmail',
        status: ProviderAccountStatusEnum.connected,
        id: 'acct-work',
        providerAccountId: 'ca_work',
        label: 'Work',
        accountIdentifier: 'oliver@casama.ai',
        accountKey: 'work',
        isDefault: true,
        authMode: ProviderAccountAuthModeEnum.custom,
        botIds: const [botId],
      ),
      ProviderAccount(
        app: 'gmail',
        status: ProviderAccountStatusEnum.connected,
        id: 'acct-personal',
        providerAccountId: 'ca_personal',
        label: 'Personal',
        accountIdentifier: 'oliver@gmail.com',
        accountKey: 'personal',
        isDefault: false,
        authMode: ProviderAccountAuthModeEnum.managed,
        botIds: const [],
      ),
    ]);
    return backend;
  }

  testWidgets('Connected tab groups 2 Gmail accounts under one card', (tester) async {
    await setSize(tester, const Size(700, 1100));
    final backend = setupTwoGmails();
    await tester.pumpWidget(harness(backend, const IntegrationsScreen()));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('appGroup-gmail')), findsOneWidget);
    expect(find.text('Gmail'), findsWidgets);
    expect(find.text('2 accounts'), findsOneWidget);
    expect(find.text('Work · oliver@casama.ai'), findsOneWidget);
    expect(find.text('Personal · oliver@gmail.com'), findsOneWidget);
  });

  testWidgets('AppDetailScreen shows both accounts, filters hub tools, renames and disconnects one', (tester) async {
    await setSize(tester, const Size(700, 1200));
    final backend = setupTwoGmails();
    await tester.pumpWidget(harness(backend, const AppDetailScreen(appKey: 'gmail')));
    await tester.pumpAndSettle();

    expect(find.text('Work'), findsOneWidget);
    expect(find.text('oliver@casama.ai'), findsOneWidget);
    expect(find.text('Default'), findsOneWidget);
    expect(find.text('Personal'), findsOneWidget);
    expect(find.text('oliver@gmail.com'), findsOneWidget);
    expect(find.byKey(const Key('addAnotherAccount')), findsOneWidget);
    // Hub tool permissions must filter strictly to Gmail (1 tool, not Slack)
    expect(find.text('Tool permissions (1)'), findsOneWidget);
    // Bot access summary shows "Work only"
    expect(find.text('Work only'), findsOneWidget);

    // Rename Personal -> Home
    await tester.tap(find.byKey(const Key('accountMenu_acct-personal')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rename'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('renameAccountField')), 'Home');
    await tester.tap(find.byKey(const Key('saveAccountLabel')));
    await tester.pumpAndSettle();

    expect(backend.updatedAccounts['acct-personal']?.label, 'Home');

    // Disconnect acct-personal without removing acct-work
    await tester.tap(find.byKey(const Key('accountMenu_acct-personal')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Disconnect').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirmDisconnectAccount')));
    await tester.pumpAndSettle();

    expect(backend.deletedAccounts, contains('acct-personal'));
    expect(backend.providerAccountList.map((a) => a.id), ['acct-work']);
  });
}
