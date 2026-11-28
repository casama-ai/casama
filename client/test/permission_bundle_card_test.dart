import 'package:casama/features/bots/action_rules_screen.dart';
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
}
