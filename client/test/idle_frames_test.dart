// Nothing keeps asking for frames once the desktop app is left alone (build 128 R1, N-W6): the
// customer's Mac crept to 41–62% CPU idle after a session of chat switches, the Windows Bot profile
// page idled at 25–31% and the empty "No bots yet" page at 12–17%. Opens the pages they measured,
// switches chats many times, then waits as an idle person would and checks no animation is left.
import 'package:casama/app.dart';
import 'package:casama/core/idle_frame_watch.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/ui/ambient_motion.dart';
import 'package:casama/ui/mascot.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show setSize;
import 'fake_backend.dart';

/// Waits [seconds] of idle time, then fails with where each animation still running was started.
Future<void> expectIdle(WidgetTester tester, String where, {int seconds = 25}) async {
  for (var i = 0; i < seconds; i++) {
    await tester.pump(const Duration(seconds: 1));
  }
  final n = tester.binding.transientCallbackCount;
  expect(n, 0, reason: '$where: $n animation(s) never stop:\n${IdleFrameWatch.registrationLines().join('\n')}');
}

Future<void> _openApp(WidgetTester tester, FakeBackend backend) async {
  // Looping art plays here as in the app (tests usually turn it off).
  ambientMotionEnabled = true;
  addTearDown(() => ambientMotionEnabled = false);
  SharedPreferences.setMockInitialValues({});
  await setSize(tester, const Size(1470, 868));
  // Mascot loops load off the test clock; loaded once, every screen finds them in Lottie's cache.
  await tester.runAsync(() async {
    for (final a in [...Mascot.values.map((m) => m.lottieAsset), BlankBotImage.lottieAsset]) {
      await AssetLottie(a).load();
    }
  });
  await tester.pumpWidget(
    ProviderScope(overrides: [backendProvider.overrideWithValue(backend)], child: const CasamaApp()),
  );
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  final mac = TargetPlatformVariant.only(TargetPlatform.macOS);

  testWidgets('chats, the bot profile and settings go still after many chat switches', (tester) async {
    final backend = FakeBackend()..botAvatar = 'mascot:giggly';
    const others = ['33333333-3333-4333-8333-333333333331', '33333333-3333-4333-8333-333333333332'];
    for (final (i, id) in others.indexed) {
      backend.extraBots.add(backend.bot(id: id, name: 'Bot $i'));
    }
    await _openApp(tester, backend);
    final router = GoRouter.of(tester.element(find.byType(Scaffold).first));
    // A session of switching between chats, as the customer did about 80 times, with a reply in
    // each: a message, a step on the computer, a streamed answer, and the run's end.
    var seq = 0;
    for (var i = 0; i < 12; i++) {
      router.go('/bots/${[botId, ...others][i % 3]}/chat');
      await tester.pump(const Duration(milliseconds: 300));
      if (i % 2 == 1) continue;
      final input = find.byKey(const Key('messageInput'));
      await tester.showKeyboard(input);
      await tester.enterText(input, 'hello $i');
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump(const Duration(milliseconds: 100));
      final call = 'c$i';
      final reply = 'a$i';
      backend.runEventsController
        ..add(ev(++seq, 'tool.started', {'call_id': call, 'tool': 'shell.exec', 'args_redacted': {'command': 'ls'}}))
        ..add(ev(++seq, 'tool.completed', {'call_id': call, 'result_preview': 'ok', 'artifact_path': null, 'duration_ms': 5}))
        ..add(ev(++seq, 'message.delta', {'message_id': reply, 'text': 'Done '}));
      await tester.pump(const Duration(milliseconds: 500));
      backend.runEventsController
        ..add(ev(++seq, 'message.completed', {'message_id': reply, 'content': [{'type': 'text', 'text': 'Done.'}]}))
        ..add(ev(++seq, 'run.completed', {'final_message_id': reply}));
      await tester.pump(const Duration(milliseconds: 500));
    }
    expect(backend.sent, hasLength(6), reason: 'a reply in every other chat');
    expect(find.text('Done.'), findsWidgets);
    router.go('/bots/$botId/chat');
    await expectIdle(tester, 'bot chat');
    router.go('/bots/$botId/settings');
    await expectIdle(tester, 'bot profile');
    router.go('/settings');
    await expectIdle(tester, 'settings');
    router.go('/bots/$botId/chat');
    await expectIdle(tester, 'bot chat again');
    await tester.pumpWidget(const SizedBox());
  }, variant: mac);

  testWidgets('the empty "No bots yet" page goes still', (tester) async {
    final backend = FakeBackend()..archived.add(botId);
    await _openApp(tester, backend);
    await expectIdle(tester, 'no bots yet');
    await tester.pumpWidget(const SizedBox());
  }, variant: mac);
}
