import 'package:casama/features/routines/edit_routine_sheet.dart';
import 'package:casama/features/routines/routines_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'NewRoutineSheet creates app_event routine with account + config, and shows cron-to-event nudge',
    (tester) async {
      await setSize(tester, const Size(600, 1400));
      final b = FakeBackend();
      b.appTriggerList = [
        AvailableAppTrigger(
          integrationId: 'i-comp',
          toolkit: 'github',
          appId: 'github',
          appName: 'GitHub',
          slug: 'GITHUB_PULL_REQUEST_EVENT',
          label: 'Pull request opened or updated',
          description: 'Fires on PR open',
          defaultUsesComputer: true,
          configFields: [
            AvailableAppTriggerConfigFieldsInner(
              name: 'owner',
              label: 'Repository owner',
              required_: true,
            ),
          ],
          accounts: [
            AvailableAppTriggerAccountsInner(
              id: 'acc-1',
              label: 'Work',
              accountIdentifier: 'me@work.dev',
              isDefault: true,
            ),
            AvailableAppTriggerAccountsInner(
              id: 'acc-2',
              label: 'Personal',
              accountIdentifier: 'me@home.dev',
              isDefault: false,
            ),
          ],
        ),
      ];

      await tester.pumpWidget(harness(b, const RoutinesScreen(botId: botId)));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('newRoutine')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('routineName')),
        'Review PRs',
      );
      await tester.enterText(
        find.byKey(const Key('routineInstructions')),
        'Check PR diff on GitHub',
      );

      // Switch to Schedule -> reactive keyword triggers cron-to-event nudge
      await tester.tap(find.text('Repeats'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('cronToEventNudge')), findsOneWidget);

      // Accept nudge -> switches to app_event with multi-account picker and required config field
      await tester.tap(find.byKey(const Key('acceptEventNudge')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('routineAppTrigger')), findsOneWidget);
      expect(find.byKey(const Key('routineAppAccount')), findsOneWidget);
      expect(find.byKey(const Key('appConfig-owner')), findsOneWidget);

      await tester.enterText(find.byKey(const Key('appConfig-owner')), 'acme');
      await tester.enterText(
        find.byKey(const Key('routineCondition')),
        'Only PRs touching billing',
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('createRoutine')));
      await tester.tap(find.byKey(const Key('createRoutine')));
      await tester.pumpAndSettle();

      expect(b.createdAppEventTrigger?.toolkit, 'github');
      expect(
        b.createdAppEventTrigger?.triggerSlug,
        'GITHUB_PULL_REQUEST_EVENT',
      );
      expect(b.createdAppEventTrigger?.accountId, 'acc-1');
      expect(b.createdAppEventTrigger?.triggerConfig?['owner'], 'acme');
    },
  );

  testWidgets(
    'EditRoutineSheet shows deliveries, Test trigger, and webhook Reveal/Rotate buttons',
    (tester) async {
      await setSize(tester, const Size(600, 1400));
      final b = FakeBackend();
      b.routineDeliveryList = [
        RoutineDelivery(
          id: 'd1',
          routineId: 'r-wh',
          triggerType: 'webhook',
          eventName: 'issue.created',
          status: RoutineDeliveryStatus.filtered,
          reason: 'rule_mismatch:priority',
          runId: null,
          createdAt: DateTime.now(),
        ),
      ];
      final webhookRoutine = Routine(
        id: 'r-wh',
        botId: botId,
        name: 'Sentry triage',
        instructionsMd: 'Triage crash',
        scheduleCron: null,
        timezone: 'UTC',
        trigger: RoutineTrigger.webhook,
        webhook: WebhookTriggerConfig(provider: WebhookProvider.sentry),
        conditionMd: 'Only fatal errors',
        cooldownSeconds: 300,
        notify: true,
        enabled: true,
        nextRunAt: null,
        lastRunAt: null,
        conversationId: null,
        createdAt: DateTime.now(),
      );

      await tester.pumpWidget(
        harness(b, Scaffold(body: EditRoutineSheet(routine: webhookRoutine))),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('editRoutineCondition')), findsOneWidget);
      expect(find.byKey(const Key('testTriggerButton')), findsOneWidget);
      expect(find.byKey(const Key('claimWebhookSecretButton')), findsOneWidget);
      expect(
        find.byKey(const Key('rotateWebhookSecretButton')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('routineDeliveries')), findsOneWidget);
      expect(find.text('issue.created'), findsOneWidget);

      await tester.tap(find.byKey(const Key('testTriggerButton')));
      await tester.pumpAndSettle();
      expect(find.textContaining('Test event matched'), findsOneWidget);
    },
  );
}
