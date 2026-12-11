import 'package:casama/features/admin/admin_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'admin_test_helpers.dart';
import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

ModelSpeedWindow _window({
  required int calls,
  int? ttft50,
  int? ttft90,
  int? model50,
  int? model90,
  num? cache,
}) => ModelSpeedWindow(
  calls: calls,
  ttftP50Ms: ttft50,
  ttftP90Ms: ttft90,
  modelP50Ms: model50,
  modelP90Ms: model90,
  cacheHitRate: cache,
);

void main() {
  testWidgets(
    'the owner sees how fast chat replies start, per host, and which hosts are skipped (FAST-BOTS Phase 1)',
    (tester) async {
      await setSize(tester, const Size(900, 2400));
      final until = DateTime.now().add(const Duration(minutes: 25)).toUtc();
      final backend = FakeBackend()
        ..modelSpeed = ModelSpeed(
          slowMs: 4000,
          hour: _window(
            calls: 6,
            ttft50: 1300,
            ttft90: 6200,
            model50: 1700,
            model90: 7100,
            cache: 0.334,
          ),
          day: _window(calls: 8, ttft50: 2100, ttft90: 9000),
          providers: [
            ModelSpeedProvidersInner(
              provider: 'InferenceNet',
              slug: 'inference-net',
              calls1h: 4,
              ttftP501hMs: 1100,
              calls1d: 4,
              ttftP501dMs: 1100,
            ),
            ModelSpeedProvidersInner(
              provider: 'Sail Research',
              slug: 'sail-research',
              calls1h: 2,
              ttftP501hMs: 6500,
              calls1d: 4,
              ttftP501dMs: 8000,
            ),
          ],
          ignored: [
            ModelSpeedIgnoredInner(
              provider: 'sail-research',
              since: DateTime.now().toUtc().toIso8601String(),
              until: until.toIso8601String(),
              p50TtftMs: 6500,
              windowCalls: 22,
              strikes: 1,
            ),
            ModelSpeedIgnoredInner(
              provider: 'wafer',
              since: DateTime.now().toUtc().toIso8601String(),
              until: until.toIso8601String(),
              p50TtftMs: 5000,
              windowCalls: 20,
              strikes: 3,
            ),
          ],
        );
      await tester.pumpWidget(harness(backend, const AdminScreen()));
      await tester.pumpAndSettle();
      await unlockAdmin(tester);
      // Capacity and chat speed live in the Health section (Admin Console v2).
      await openAdminSection(tester, 'health');
      await tester.ensureVisible(find.byKey(const Key('modelSpeedCard')));
      await tester.pumpAndSettle();
      expect(find.text('Chat speed'), findsOneWidget);
      expect(find.text('First token: 1.3s p50 / 6.2s p90'), findsOneWidget);
      expect(find.text('Last hour, 6 calls'), findsOneWidget);
      expect(find.text('Model step: 1.7s p50 / 7.1s p90'), findsOneWidget);
      expect(find.text('Prompt cache: 33% of prompt tokens'), findsOneWidget);
      expect(find.text('Slow above 4.0s'), findsOneWidget);
      expect(
        find.text('24 hours: first token 2.1s p50 / 9.0s p90, 8 calls'),
        findsOneWidget,
      );
      expect(find.text('InferenceNet'), findsOneWidget);
      expect(
        find.text('1.1s last hour (4) · 1.1s 24 hours (4)'),
        findsOneWidget,
      );
      expect(
        find.text('6.5s last hour (2) · 8.0s 24 hours (4)'),
        findsOneWidget,
      );
      expect(find.text('Skipped as slow'), findsOneWidget);
      expect(
        find.textContaining('sail-research: 6.5s p50 over 22 calls, back at'),
        findsOneWidget,
      );
      expect(
        find.text(
          'wafer: 5.0s p50 over 20 calls, out until midnight UTC (third time today)',
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('with no chat calls in the hour, the card says so', (
    tester,
  ) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend()
      ..modelSpeed = ModelSpeed(
        slowMs: 4000,
        hour: _window(calls: 0),
        day: _window(calls: 0),
        providers: const [],
        ignored: const [],
      );
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    // Capacity and chat speed live in the Health section (Admin Console v2).
    await openAdminSection(tester, 'health');
    await tester.ensureVisible(find.byKey(const Key('modelSpeedCard')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('modelSpeedNoCalls')), findsOneWidget);
    expect(find.byKey(const Key('modelSpeedFirstToken')), findsNothing);
    expect(find.text('Hosts'), findsNothing);
    expect(find.text('Skipped as slow'), findsNothing);
  });

  testWidgets('an older server without the speed report shows no card', (
    tester,
  ) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    // Capacity and chat speed live in the Health section (Admin Console v2).
    await openAdminSection(tester, 'health');
    expect(find.byKey(const Key('capacityCard')), findsOneWidget);
    expect(find.byKey(const Key('modelSpeedCard')), findsNothing);
  });

  testWidgets('the speed card shows the day\'s model time and cache, and 30 days of first words', (tester) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend()
      ..modelSpeed = ModelSpeed(
        slowMs: 4000,
        hour: _window(calls: 6, ttft50: 1300, ttft90: 6200, model50: 1700, model90: 7100),
        day: _window(calls: 8, ttft50: 2100, ttft90: 9000, model50: 2500, model90: 9500, cache: 0.5),
        providers: const [],
        ignored: const [],
        byDay: [
          for (var i = 0; i < 5; i++)
            ModelSpeedDay(day: '2026-12-0${i + 1}', calls: 10, ttftP50Ms: 1000 + i * 100, ttftP90Ms: 3000, modelP50Ms: 2000, modelP90Ms: 5000, cacheHitRate: 0.4),
        ],
      );
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    await openAdminSection(tester, 'health');
    await tester.ensureVisible(find.byKey(const Key('modelSpeedCard')));
    await tester.pumpAndSettle();
    expect(find.text('24h: Model step: 2.5s p50 / 9.5s p90 · Prompt cache: 50% of prompt tokens'), findsOneWidget);
    expect(find.byKey(const Key('modelSpeedHistory')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
