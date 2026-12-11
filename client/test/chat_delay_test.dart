import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:casama/core/analytics.dart';
import 'package:casama/features/chat/widgets/chat_delay.dart';

void main() {
  final since = DateTime.utc(2026, 12, 11, 4, 34);

  test(
    'stages: normal, then slow after 30 s, then delayed after 3 minutes',
    () {
      expect(chatDelayStage(since, since.add(const Duration(seconds: 29))), 0);
      expect(chatDelayStage(since, since.add(const Duration(seconds: 30))), 1);
      expect(chatDelayStage(since, since.add(const Duration(minutes: 3))), 2);
    },
  );

  testWidgets(
    'a silent run turns into the slow and delayed notices, each logged once',
    (tester) async {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);
      var now = since;
      await tester.pumpWidget(
        MaterialApp(
          home: ChatDelayWatch(
            since: since,
            clock: () => now,
            builder: (context, stage) => Text('stage $stage'),
          ),
        ),
      );
      expect(find.text('stage 0'), findsOneWidget);
      expect(events, isEmpty);

      now = since.add(const Duration(seconds: 31));
      await tester.pump(const Duration(seconds: 31));
      expect(find.text('stage 1'), findsOneWidget);
      expect(events.single.$1, 'chat_delay_notice_shown');
      expect(events.single.$2, containsPair('stage', 'slow'));

      now = since.add(const Duration(minutes: 3, seconds: 1));
      await tester.pump(const Duration(minutes: 3));
      expect(find.text('stage 2'), findsOneWidget);
      expect(events.map((e) => e.$2?['stage']), ['slow', 'delayed']);

      await tester.pump(const Duration(minutes: 5));
      expect(events, hasLength(2));
    },
  );
}
