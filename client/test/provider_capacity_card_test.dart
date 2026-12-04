import 'package:casama/features/admin/admin_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'admin_test_helpers.dart';
import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

ProviderCapacity _instabox({int level = 0, int hourUsed = 186}) =>
    ProviderCapacity(
      provider: 'instabox',
      name: 'InstaBox',
      latest: ProviderCapacityLatest(
        at: '2026-12-02T10:00:00Z',
        tier: 'pro',
        running: 4,
        machines: 20,
        machinesMax: 500,
        startsHourUsed: hourUsed,
        startsHourMax: 200,
        startsDayUsed: 300,
        startsDayMax: 500,
        extraStartsAllowed: false,
        costUsd: 1.2,
        creditRemainingUsd: 18.8,
      ),
      alarm: ProviderAlarm(
        level: level,
        startedAt: null,
        lastPushAt: null,
        snoozedUntil: null,
        endedAt: null,
      ),
      refusals24h: [
        ProviderCapacityRefusals24hInner(
          reason: 'starts_per_hour',
          result: 'ready',
          count: 2,
        ),
      ],
      refusals7d: 3,
      startTimes7d: [
        ProviderCapacityStartTimes7dInner(
          provider: 'instabox',
          count: 40,
          p50Ms: 4200,
          p90Ms: 9100,
        ),
      ],
      days: const [],
    );

ServerCapacity _capacity(ProviderCapacity p) => ServerCapacity(
  budgetMb: 9216,
  latest: null,
  days: const [],
  refusals30d: 0,
  fullInWeeks: null,
  alerts: const [],
  providers: [p],
);

void main() {
  testWidgets(
    'the owner sees InstaBox quotas, credit, refusals and start times',
    (tester) async {
      await setSize(tester, const Size(900, 2400));
      final backend = FakeBackend()..capacity = _capacity(_instabox());
      await tester.pumpWidget(harness(backend, const AdminScreen()));
      await tester.pumpAndSettle();
      await unlockAdmin(tester);
      // Capacity and chat speed live in the Health section (Admin Console v2).
      await openAdminSection(tester, 'health');
      await tester.ensureVisible(
        find.byKey(const Key('providerCard-instabox')),
      );
      await tester.pumpAndSettle();
      expect(find.text('InstaBox computers'), findsOneWidget);
      expect(find.text('pro plan · 4 running'), findsOneWidget);
      expect(find.text('Starts this hour: 186 of 200'), findsOneWidget);
      expect(find.text('Starts today: 300 of 500'), findsOneWidget);
      expect(
        find.text('Credit left: \$18.80 · spent \$1.20 this period'),
        findsOneWidget,
      );
      expect(find.text('Refused starts: 2 today, 3 this week'), findsOneWidget);
      expect(find.text('starts_per_hour: 2 (ready)'), findsOneWidget);
      expect(
        find.text('InstaBox starts: 4.2s typical, 9.1s slow (40)'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('providerAlarm')), findsNothing);
    },
  );

  testWidgets('the InstaBox alarm shows its level and snoozes', (tester) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend()..capacity = _capacity(_instabox(level: 90));
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    // Capacity and chat speed live in the Health section (Admin Console v2).
    await openAdminSection(tester, 'health');
    await tester.ensureVisible(find.byKey(const Key('providerAlarm')));
    await tester.pumpAndSettle();
    expect(find.text('InstaBox at 90% of its limits'), findsOneWidget);
    await tester.tap(find.byKey(const Key('providerSnoozeTwoHours')));
    await tester.pumpAndSettle();
    expect(backend.providerSnoozes, ['instabox:120']);
  });
}
