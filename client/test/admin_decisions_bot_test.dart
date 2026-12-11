import 'package:casama/features/admin/admin_bot_card.dart';
import 'package:casama/features/admin/decisions_card.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

// Admin → Services → Decision models (D-454) and Admin → Security → Admin bot (D-435),
// ADMIN-VISIBILITY-PLAN §3 "No screen at all".
void main() {
  testWidgets(
    'decision models show each use\'s mode and the results, and save a mode change',
    (tester) async {
      await setSize(tester, const Size(900, 2400));
      final backend = FakeBackend()
        ..decisionResults = DecisionResults(
          days: 14,
          items: [
            DecisionSignalResult(
              use: 'scan_gate',
              signal: 'scan_gate',
              model: 'typesafe/jev-1.14',
              rows: 40,
              answered: 38,
              errors: 1,
              latencyP50Ms: 420,
              latencyP95Ms: 900,
              costUsd: 0.0123,
              labelled: 30,
              positives: 12,
              thresholds: [
                DecisionSignalResultThresholdsInner(
                  threshold: 0.2,
                  acted: 10,
                  actedPositive: 8,
                  actedNegative: 2,
                  actedSevere: 0,
                ),
              ],
            ),
          ],
        );
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: SingleChildScrollView(child: DecisionModelsCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('typesafe/jev-1.14'), findsWidgets);
      expect(find.text('Scan gate: Shadow'), findsOneWidget);
      expect(find.text('Reply check: Off'), findsOneWidget);
      expect(
        find.text('acts on 10 · 80% right · 8 right · 2 wrong'),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('adminDecisionsModel')));
      await tester.pumpAndSettle();
      final replyOn = find.descendant(
        of: find.byKey(const Key('decisionMode-reply_check')),
        matching: find.text('On'),
      );
      await tester.ensureVisible(replyOn);
      await tester.tap(replyOn);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('saveDecisions')));
      await tester.pumpAndSettle();
      expect(backend.decisionSettings.uses.replyCheck.mode.value, 'on');
      expect(backend.decisionSettings.uses.scanGate.mode.value, 'shadow');
      expect(find.text('Reply check: On'), findsOneWidget);
    },
  );

  testWidgets('the admin bot switch turns it on with the workspace\'s bot', (
    tester,
  ) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(
        backend,
        const Scaffold(body: SingleChildScrollView(child: AdminBotCard())),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminBotCard')), findsOneWidget);
    await tester.tap(find.byKey(const Key('adminBotSwitch')));
    await tester.pumpAndSettle();
    expect(backend.adminBotSetting.enabled, isTrue);
    expect(backend.adminBotSetting.botId, isNotNull);
  });

  testWidgets('the admin bot card stays hidden on a server without it', (
    tester,
  ) async {
    final backend = _NoAdminBot();
    await tester.pumpWidget(
      harness(backend, const Scaffold(body: AdminBotCard())),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminBotCard')), findsNothing);
  });
}

class _NoAdminBot extends FakeBackend {
  @override
  Future<AdminBotSetting> adminBot() async => throw Exception('404');
}
