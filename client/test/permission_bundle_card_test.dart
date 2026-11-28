import 'package:casama/features/bots/action_rules_screen.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/chat/widgets/bundle_summary_card.dart';
import 'package:casama/features/chat/widgets/permission_bundle_card.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets(
    'PermissionBundleCard shows checklist, readiness, no Always allow, and sends edited items',
    (tester) async {
      await setSize(tester, const Size(900, 1200));
      final backend = FakeBackend();
      final approval = Approval(
        id: 'apr-bundle-1',
        botId: botId,
        runId: 'run-1',
        toolName: 'permissions.request',
        argsRedacted: const {},
        summary: 'Pia wants permission until 8:00 AM',
        risk: Risk.high,
        status: ApprovalStatusEnum.pending,
        decidedAt: null,
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
        createdAt: DateTime.now(),
      );
      backend.pendingApprovals.add(approval);

      String? decided;
      await tester.pumpWidget(
        harness(
          backend,
          Scaffold(
            body: SingleChildScrollView(
              child: PermissionBundleCard(
                approvalId: approval.id,
                botId: botId,
                botName: 'Pia',
                surface: ApprovalDecisionRequestSurfaceEnum.card,
                bundle: {
                  'task': 'Sort the client files and email Anna',
                  'until': DateTime.now()
                      .add(const Duration(hours: 8))
                      .toUtc()
                      .toIso8601String(),
                  'items': [
                    {
                      'match_kind': 'tool',
                      'match_value': 'shell.exec',
                      'why': 'Run commands on its own computer',
                      'label': 'Runs shell.exec without asking',
                      'target': null,
                    },
                    {
                      'match_kind': 'category',
                      'match_value': 'send',
                      'why': 'Email the report',
                      'label': 'Sends messages to anna@acme.com without asking',
                      'target': {
                        'recipients': ['anna@acme.com'],
                      },
                    },
                  ],
                  'cannot_allow': [
                    {
                      'item': 'payments.request',
                      'reason': 'payment',
                      'message': 'Payments always ask for approval',
                    },
                  ],
                  'readiness': [
                    {
                      'kind': 'connect',
                      'app': 'googledrive',
                      'message': "googledrive isn't connected to this bot yet",
                    },
                  ],
                },
                onDecided: (d) => decided = d,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text("Pia's plan"), findsOneWidget);
      expect(find.text('Run commands on its own computer'), findsOneWidget);
      expect(find.text('Email the report'), findsOneWidget);
      expect(find.text('only to anna@acme.com'), findsOneWidget);
      expect(find.text('Payments always ask for approval'), findsOneWidget);
      expect(find.byKey(const Key('alwaysAllow')), findsNothing);
      expect(find.text('Allow all & start'), findsOneWidget);

      // Untick shell.exec -> button changes to "Allow 1 & start".
      await tester.tap(find.byKey(const Key('bundleItem-shell.exec')));
      await tester.pumpAndSettle();
      expect(find.text('Allow 1 & start'), findsOneWidget);

      await tester.tap(find.byKey(const Key('bundleApprove')));
      await tester.pumpAndSettle();

      expect(decided, 'approved');
      expect(backend.decisions[approval.id], 'approved');
      expect(backend.lastBundleDecision?.items?.length, 1);
      expect(backend.lastBundleDecision?.items?.single.matchValue, 'send');
    },
  );

  testWidgets(
    'ActionRulesScreen shows active temporary permission bundle with End now button',
    (tester) async {
      await setSize(tester, const Size(900, 1200));
      final backend = FakeBackend();
      backend.rules.add(
        ActionRule(
          id: 'rule-tmp-1',
          orgId: orgId,
          botId: botId,
          matchKind: ActionRuleMatchKindEnum.tool,
          matchValue: 'shell.exec',
          target: null,
          rule: ActionRuleRuleEnum.allow,
          preview: 'Runs shell.exec without asking',
          expiresAt: DateTime.now().add(const Duration(hours: 6)),
          bundleId: 'bundle-123',
          createdAt: DateTime.now(),
        ),
      );

      await tester.pumpWidget(
        harness(backend, const ActionRulesScreen(botId: botId)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Temporary permissions'), findsOneWidget);
      expect(find.text('Runs shell.exec without asking'), findsOneWidget);
      expect(find.byKey(const Key('endBundle-bundle-123')), findsOneWidget);

      await tester.tap(find.byKey(const Key('endBundle-bundle-123')));
      await tester.pumpAndSettle();

      expect(backend.rules, isEmpty);
    },
  );

  testWidgets('a folder limit shows on the item and is sent with the decision', (tester) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    backend.pendingApprovals.add(
      Approval(
        id: 'apr-bundle-2',
        botId: botId,
        runId: 'run-2',
        toolName: 'permissions.request',
        argsRedacted: const {},
        summary: 'Pia wants permission until 8:00 AM',
        risk: Risk.high,
        status: ApprovalStatusEnum.pending,
        decidedAt: null,
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
        createdAt: DateTime.now(),
      ),
    );
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(
          body: SingleChildScrollView(
            child: PermissionBundleCard(
              approvalId: 'apr-bundle-2',
              botId: botId,
              botName: 'Pia',
              surface: ApprovalDecisionRequestSurfaceEnum.card,
              bundle: {
                'task': 'Sort the client files',
                'until': DateTime.now().add(const Duration(hours: 8)).toUtc().toIso8601String(),
                'items': [
                  {
                    'match_kind': 'tool',
                    'match_value': 'files.write',
                    'why': 'Write files',
                    'label': 'Runs files.write without asking',
                    'target': {
                      'paths': ['/home/casama/Clients'],
                    },
                  },
                ],
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('only in /home/casama/Clients'), findsOneWidget);
    await tester.tap(find.byKey(const Key('editLimits-files.write')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('bundleFoldersField')), '/home/casama/Clients/2026, 1AbC, /');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('only in /home/casama/Clients/2026, 1AbC'), findsOneWidget);
    await tester.tap(find.byKey(const Key('bundleApprove')));
    await tester.pumpAndSettle();
    // Folder ids keep their case; "/" (everything) is dropped.
    expect(backend.lastBundleDecision?.items?.single.target?.paths, ['/home/casama/Clients/2026', '1AbC']);
  });

  testWidgets('the morning summary lists what was done and approves a waited step', (tester) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    backend.pendingApprovals.add(
      Approval(
        id: 'apr-waited-1',
        botId: botId,
        runId: 'run-3',
        toolName: 'files.delete',
        argsRedacted: const {},
        summary: 'Delete Old invoices',
        risk: Risk.high,
        status: ApprovalStatusEnum.pending,
        decidedAt: null,
        expiresAt: DateTime.now().add(const Duration(hours: 24)),
        createdAt: DateTime.now(),
      ),
    );
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(
          body: SingleChildScrollView(
            child: BundleSummaryCard(
              entry: BundleSummaryEntry(
                runId: 'run-3',
                stepsDone: 7,
                doneItems: [for (var i = 1; i <= 7; i++) 'Step $i'],
                waited: const [('apr-waited-1', 'Delete Old invoices')],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Done on its own: 7 of 8 steps'), findsOneWidget);
    expect(find.text('Step 5'), findsOneWidget);
    expect(find.text('Step 6'), findsNothing);
    await tester.tap(find.byKey(const Key('bundleSummaryShowAll')));
    await tester.pumpAndSettle();
    expect(find.text('Step 7'), findsOneWidget);
    expect(find.text('Delete Old invoices'), findsOneWidget);
    await tester.tap(find.byKey(const Key('bundleApproveFinish-apr-waited-1')));
    await tester.pumpAndSettle();
    expect(backend.decisions['apr-waited-1'], 'approved');
    expect(find.text('Approved. Finishing it now.'), findsOneWidget);
  });

  testWidgets('a summary with nothing waiting says so', (tester) async {
    await setSize(tester, const Size(900, 1200));
    await tester.pumpWidget(
      harness(
        FakeBackend(),
        const Scaffold(
          body: BundleSummaryCard(
            entry: BundleSummaryEntry(runId: 'run-4', stepsDone: 2, doneItems: ['A', 'B'], waited: []),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Done on its own: 2 of 2 steps'), findsOneWidget);
    expect(find.text('Nothing had to wait for you.'), findsOneWidget);
  });
}
