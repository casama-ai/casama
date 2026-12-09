import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:casama/features/bots/bots_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('the plus button opens the new-bot sheet', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await setSize(tester, const Size(400, 900));
    final backend = FakeBackend();
    backend.extraBots.add(backend.bot(id: 'bot-b', name: 'Bea'));
    await tester.pumpWidget(harness(backend, const BotsScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Import a bot'), findsNothing);
    expect(find.text('Import an Agent'), findsNothing);
    await tester.tap(find.byKey(const Key('createMenu')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('createMenuNewBot')), findsOneWidget);
    expect(find.byKey(const Key('createMenuNewGroup')), findsOneWidget);
    expect(find.byKey(const Key('createMenuConnectApps')), findsOneWidget);
    expect(find.byKey(const Key('create-importBot')), findsNothing);
    expect(find.byKey(const Key('create-importAgent')), findsNothing);
    await tester.tap(find.byKey(const Key('createMenuNewBot')));
    await tester.pumpAndSettle();
    expect(find.byType(CreateBotSheet), findsOneWidget);
  });

  testWidgets(
    'empty Chats tab has no import fold: imports live in the New bot sheet',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await setSize(tester, const Size(400, 900));
      final backend = FakeBackend()..archived.add(botId);
      await tester.pumpWidget(harness(backend, const BotsScreen()));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('archivedBots')), findsOneWidget);
      expect(find.byKey(const Key('advanced-chats.empty')), findsNothing);
    },
  );
}
