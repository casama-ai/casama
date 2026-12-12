// The turns thread (D-686): what installs get by default. The other chat tests run on the classic
// list (test/flutter_test_config.dart); these cover the same paging, search and keyboard paths on
// TurnScrollView, plus the question pinned after a send and the admin switch.
import 'package:casama/core/analytics.dart';
import 'package:casama/core/backend.dart';
import 'package:casama/features/admin/chat_scroll_admin_tile.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:casama/features/chat/chat_scroll_style.dart';
import 'package:casama/features/chat/widgets/chat_widgets.dart';
import 'package:casama_sdk/casama_sdk.dart'
    show RunEventItem, RunError, RunStatus;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turns/scroll.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

List<ChatMessageView> _thread(int n) => [
  for (var i = 1; i <= n; i++)
    ChatMessageView(
      id: 'm-$i',
      role: i.isOdd ? 'user' : 'assistant',
      text: 'Message number $i',
      createdAt: DateTime(2026, 1, 1, 0, i),
    ),
];

List<String> _ids(ChatState s) => [
  for (final e in s.entries.whereType<MessageEntry>()) e.id,
];

final _thread_ = find.byType(TurnScrollView<Object>);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ChatScrollStyleSetting.defaultStyle = ChatScrollStyle.turns;
  });
  tearDown(() => ChatScrollStyleSetting.defaultStyle = ChatScrollStyle.classic);

  Future<FakeBackend> open(WidgetTester tester, int n, {String? focus}) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend()..storedMessages = _thread(n);
    await tester.pumpWidget(
      harness(
        backend,
        ChatScreen(botId: botId, conversationId: convId, focusMessageId: focus),
      ),
    );
    await tester.pumpAndSettle();
    return backend;
  }

  /// Unmounts the chat and lets turns' springs and the highlight timer finish.
  Future<void> close(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets(
    'a long chat opens on its newest message and builds only what is on screen',
    (tester) async {
      await open(tester, 150);
      expect(_thread_, findsOneWidget);
      expect(find.byKey(const Key('chatThread')), findsNothing);
      expect(find.text('Message number 150'), findsOneWidget);
      expect(find.text('Message number 91'), findsNothing);
      await close(tester);
    },
  );

  testWidgets('scrolling to the top of the thread loads earlier messages', (
    tester,
  ) async {
    final backend = await open(tester, 150);
    for (
      var i = 0;
      i < 40 && backend.messageRequests.every((r) => r.before == null);
      i++
    ) {
      await tester.drag(_thread_, const Offset(0, 800));
      await tester.pumpAndSettle();
    }
    expect(backend.messageRequests.last.before, 'm-91');
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ChatScreen)),
    );
    expect(_ids(container.read(chatControllerProvider(botId))).first, 'm-31');
    await close(tester);
  });

  testWidgets('opening a search hit from far back lands on that message', (
    tester,
  ) async {
    final backend = await open(tester, 300, focus: 'm-100');
    expect(backend.messageRequests.first.around, 'm-100');
    expect(find.byKey(const Key('focusedMessage')), findsOneWidget);
    expect(find.text('Message number 100'), findsOneWidget);
    await close(tester);
  });

  testWidgets(
    'a sent question pins near the top instead of sitting at the bottom',
    (tester) async {
      final backend = await open(tester, 150);
      final input = find.byKey(const Key('messageInput'));
      await tester.showKeyboard(input);
      await tester.enterText(input, 'Plan a trip to Kyoto');
      await tester.pump();
      await tester.tap(find.byKey(const Key('sendButton')));
      // The working status keeps animating while the bot works, so step frames instead of settling.
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(backend.sent, ['Plan a trip to Kyoto']);
      final question = find.text('Plan a trip to Kyoto');
      expect(question, findsOneWidget);
      final top = tester.getTopLeft(_thread_).dy;
      final bottom = tester.getBottomLeft(_thread_).dy;
      final y = tester.getTopLeft(question).dy;
      // The classic list puts it at the bottom; turns holds it in the top part of the thread.
      expect(y - top, lessThan((bottom - top) / 3));
      await close(tester);
    },
  );

  testWidgets(
    'the jump button goes back to the newest message and says which style was on',
    (tester) async {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);
      await open(tester, 150);
      await tester.drag(_thread_, const Offset(0, 1500));
      await tester.pumpAndSettle();
      expect(find.text('Message number 150'), findsNothing);
      await tester.tap(find.byTooltip('Jump to latest'));
      await tester.pumpAndSettle();
      expect(find.text('Message number 150'), findsOneWidget);
      final jump = events
          .where((e) => e.$1 == 'chat_jump_to_latest')
          .single
          .$2!;
      expect(jump['scroll_style'], 'turns');
      await close(tester);
    },
  );

  Future<void> frames(WidgetTester tester, [int n = 30]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  bool onScreen(WidgetTester tester, Finder f) {
    if (f.evaluate().isEmpty) return false;
    final r = tester.getRect(f.last);
    final v = tester.getRect(_thread_);
    return r.bottom > v.top && r.top < v.bottom;
  }

  Future<ChatController> sendQuestion(WidgetTester tester, String text) async {
    final input = find.byKey(const Key('messageInput'));
    await tester.showKeyboard(input);
    await tester.enterText(input, text);
    await tester.pump();
    await tester.tap(find.byKey(const Key('sendButton')));
    await frames(tester);
    return ProviderScope.containerOf(tester.element(find.byType(ChatScreen)))
        .read(chatControllerProvider(botId).notifier);
  }

  testWidgets(
    'a short chat shows every message from the top, even when the last one is the person\'s',
    (tester) async {
      await open(tester, 3);
      final top = tester.getTopLeft(_thread_).dy;
      for (final n in [1, 2, 3]) {
        final m = find.text('Message number $n');
        expect(onScreen(tester, m), isTrue, reason: 'message $n');
        expect(tester.getTopLeft(m).dy, greaterThan(top));
      }
      await close(tester);
    },
  );

  testWidgets(
    'a chat of a few long messages opens on its newest message, not its first',
    (tester) async {
      // Few rows, but taller than the screen: "short" is about height, not how many rows.
      await setSize(tester, const Size(500, 900));
      final long = 'A long reply that wraps across many lines of the thread. ' * 30;
      final backend = FakeBackend()
        ..storedMessages = [
          for (final m in _thread(8))
            ChatMessageView(id: m.id, role: m.role, text: '${m.text}. $long', createdAt: m.createdAt),
        ];
      await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId, conversationId: convId)));
      await tester.pumpAndSettle();
      expect(onScreen(tester, find.textContaining('Message number 8.')), isTrue);
      expect(onScreen(tester, find.textContaining('Message number 1.')), isFalse);
      await close(tester);
    },
  );

  testWidgets(
    'a long chat whose last message is the person\'s opens on it, not pinned at the top',
    (tester) async {
      await open(tester, 41);
      final v = tester.getRect(_thread_);
      expect(
        tester.getTopLeft(find.text('Message number 41')).dy,
        greaterThan(v.top + v.height / 2),
      );
      expect(onScreen(tester, find.text('Message number 40')), isTrue);
      await close(tester);
    },
  );

  testWidgets(
    'loading earlier messages does not pull the view back to a newest message that is the person\'s',
    (tester) async {
      // 151 messages: the newest one (m-151) is the person's. A page of older ones arriving at the
      // start made the list longer, which read as a new send and pinned that question again.
      final backend = await open(tester, 151);
      for (
        var i = 0;
        i < 40 && backend.messageRequests.every((r) => r.before == null);
        i++
      ) {
        await tester.drag(_thread_, const Offset(0, 800));
        await tester.pumpAndSettle();
      }
      expect(backend.messageRequests.last.before, isNotNull);
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Message number 151'), findsNothing);
      await close(tester);
    },
  );

  testWidgets(
    'a long reply keeps its question in place while it streams and when it ends',
    (tester) async {
      await open(tester, 40);
      final c = await sendQuestion(tester, 'Long question here');
      final q = find.text('Long question here');
      final y0 = tester.getTopLeft(q).dy;
      final long = List.generate(
        60,
        (i) => 'Line $i of a long streamed answer.',
      ).join('\n\n');
      var seq = 1;
      for (var n = 0; n < long.length; n += 120) {
        c.apply(
          ev(seq++, 'message.delta', {
            'message_id': 'r1',
            'text': long.substring(n, (n + 120).clamp(0, long.length)),
          }),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      await frames(tester);
      expect(tester.getTopLeft(q).dy, y0);
      expect(
        tester.getRect(find.byType(AssistantMessage).last).bottom,
        greaterThan(tester.getRect(_thread_).bottom),
      );
      c.apply(
        ev(seq++, 'message.completed', {
          'message_id': 'r1',
          'content': [
            {'type': 'text', 'text': long},
          ],
        }),
      );
      c.apply(ev(seq++, 'run.completed', {'final_message_id': 'r1'}));
      await frames(tester, 60);
      // The run ending doesn't pull the reader to the bottom.
      expect(q, findsOneWidget);
      expect(tester.getTopLeft(q).dy, y0);
      await close(tester);
    },
  );

  testWidgets(
    'Try Again on a run that failed on the server keeps the question in place',
    (tester) async {
      // The server kept the question but its run failed (enqueue_failed): Try Again reruns the
      // stored question instead of sending a new one, so the thread doesn't grow.
      await setSize(tester, const Size(500, 900));
      final backend = FakeBackend()
        ..runStatus = RunStatus.failed
        ..runError = RunError(
          code: 'enqueue_failed',
          message: 'The run could not be started.',
        )
        ..storedMessages = [
          ..._thread(38),
          ChatMessageView(
            id: 'm-ask',
            role: 'user',
            text: 'Question that failed',
            runId: 'r-failed',
            createdAt: DateTime(2026, 1, 1, 1),
          ),
        ];
      await tester.pumpWidget(
        harness(
          backend,
          const ChatScreen(botId: botId, conversationId: convId),
        ),
      );
      await tester.pumpAndSettle();
      final c = ProviderScope.containerOf(
        tester.element(find.byType(ChatScreen)),
      ).read(chatControllerProvider(botId).notifier);
      // What the server has after the rerun: the question again on a new branch, its run working.
      backend
        ..activeRunId = 'run-edit'
        ..runStatuses['run-edit'] = RunStatus.running
        ..storedMessages = [
          ..._thread(38),
          ChatMessageView(
            id: 'm-edit',
            role: 'user',
            text: 'Question that failed',
            runId: 'run-edit',
            createdAt: DateTime(2026, 1, 1, 2),
          ),
        ];
      await tester.tap(find.text('Try Again').last);
      await frames(tester);
      expect(backend.edits.single.$1, 'm-ask');
      RunEventItem ev(int seq, String type, Map<String, dynamic> p) =>
          RunEventItem.fromJson({
            ...eventJson(seq, type, p),
            'run_id': 'run-edit',
          });
      final q = find.text('Question that failed').last;
      final y0 = tester.getTopLeft(q).dy;
      expect(y0, lessThan(tester.getRect(_thread_).top + 120));
      final long = List.generate(
        60,
        (i) => 'Line $i of a long retried answer.',
      ).join('\n\n');
      var seq = 10;
      for (var n = 0; n < long.length; n += 120) {
        c.apply(
          ev(seq++, 'message.delta', {
            'message_id': 'r2',
            'text': long.substring(n, (n + 120).clamp(0, long.length)),
          }),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      c.apply(
        ev(seq++, 'message.completed', {
          'message_id': 'r2',
          'content': [
            {'type': 'text', 'text': long},
          ],
        }),
      );
      c.apply(ev(seq++, 'run.completed', {'final_message_id': 'r2'}));
      await frames(tester, 60);
      expect(q, findsOneWidget);
      expect(tester.getTopLeft(q).dy, y0);
      await close(tester);
    },
  );

  testWidgets(
    'regenerating the last reply brings its question to the top and keeps it there',
    (tester) async {
      final backend = await open(tester, 40);
      // What the server has after the rerun: the question, its new run working.
      backend
        ..activeRunId = 'run-edit'
        ..runStatuses['run-edit'] = RunStatus.running
        ..storedMessages = [
          ..._thread(38),
          ChatMessageView(
            id: 'm-39',
            role: 'user',
            text: 'Message number 39',
            runId: 'run-edit',
            createdAt: DateTime(2026, 1, 1, 0, 39),
          ),
        ];
      final c = ProviderScope.containerOf(
        tester.element(find.byType(ChatScreen)),
      ).read(chatControllerProvider(botId).notifier);
      tester
          .widgetList<AssistantMessage>(find.byType(AssistantMessage))
          .firstWhere((m) => m.entry.id == 'm-40')
          .onRegenerate!();
      await frames(tester);
      expect(backend.edits.single.$1, 'm-39');
      final q = find.text('Message number 39');
      final y0 = tester.getTopLeft(q).dy;
      expect(y0, lessThan(tester.getRect(_thread_).top + 120));
      RunEventItem ev(int seq, String type, Map<String, dynamic> p) =>
          RunEventItem.fromJson({
            ...eventJson(seq, type, p),
            'run_id': 'run-edit',
          });
      final long = List.generate(
        60,
        (i) => 'Line $i of a new version.',
      ).join('\n\n');
      var seq = 1;
      for (var n = 0; n < long.length; n += 120) {
        c.apply(
          ev(seq++, 'message.delta', {
            'message_id': 'r3',
            'text': long.substring(n, (n + 120).clamp(0, long.length)),
          }),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      c.apply(
        ev(seq++, 'message.completed', {
          'message_id': 'r3',
          'content': [
            {'type': 'text', 'text': long},
          ],
        }),
      );
      c.apply(ev(seq++, 'run.completed', {'final_message_id': 'r3'}));
      await frames(tester, 60);
      expect(q, findsOneWidget);
      expect(tester.getTopLeft(q).dy, y0);
      await close(tester);
    },
  );

  testWidgets(
    'after a reply, messages that arrive while resting at the bottom are followed',
    (tester) async {
      await open(tester, 40);
      final c = await sendQuestion(tester, 'Quick question');
      c.apply(
        ev(1, 'message.delta', {'message_id': 'r1', 'text': 'Short answer.'}),
      );
      c.apply(
        ev(2, 'message.completed', {
          'message_id': 'r1',
          'content': [
            {'type': 'text', 'text': 'Short answer.'},
          ],
        }),
      );
      c.apply(ev(3, 'run.completed', {'final_message_id': 'r1'}));
      await frames(tester, 40);
      for (var k = 0; k < 6; k++) {
        c.apply(
          ev(10 + k, 'message.completed', {
            'message_id': 'p$k',
            'content': [
              {
                'type': 'text',
                'text':
                    'Proactive note $k ${'with more words to take up space. ' * 4}',
              },
            ],
          }),
        );
        await frames(tester, 10);
      }
      expect(onScreen(tester, find.byType(AssistantMessage)), isTrue);
      expect(
        tester.getRect(find.byType(AssistantMessage).last).bottom,
        lessThanOrEqualTo(tester.getRect(_thread_).bottom + 1),
      );
      await close(tester);
    },
  );

  testWidgets(
    'the first message of a brand-new chat stays on screen near the top',
    (tester) async {
      await setSize(tester, const Size(500, 900));
      final backend = FakeBackend();
      await tester.pumpWidget(harness(backend, const ChatScreen(botId: botId)));
      await tester.pumpAndSettle();
      await sendQuestion(tester, 'Hello there new chat');
      expect(backend.sent, ['Hello there new chat']);
      final q = find.text('Hello there new chat');
      expect(onScreen(tester, q), isTrue);
      final v = tester.getRect(_thread_);
      expect(tester.getTopLeft(q).dy - v.top, lessThan(v.height / 3));
      await close(tester);
    },
  );

  testWidgets('a search jump into another chat shows the jump button there', (
    tester,
  ) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend()..storedMessages = _thread(300);
    final chat = ValueNotifier<(String, String?)>((convId, null));
    await tester.pumpWidget(
      harness(
        backend,
        ValueListenableBuilder<(String, String?)>(
          valueListenable: chat,
          builder: (context, c, _) => ChatScreen(
            botId: botId,
            conversationId: c.$1,
            focusMessageId: c.$2,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    chat.value = ('conv-2', 'm-100');
    await tester.pumpAndSettle();
    expect(find.text('Message number 100'), findsOneWidget);
    final jump = find.ancestor(
      of: find.byTooltip('Jump to latest'),
      matching: find.byType(AnimatedOpacity),
    );
    expect(tester.widget<AnimatedOpacity>(jump.first).opacity, 1);
    await close(tester);
  });

  testWidgets(
    'the admin switch turns the classic list back on for this device',
    (tester) async {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: Scaffold(body: ChatScrollAdminTile())),
        ),
      );
      expect(container.read(chatScrollStyleProvider), ChatScrollStyle.turns);
      await tester.tap(find.byKey(const Key('adminChatScrollSwitch')));
      await tester.pumpAndSettle();
      expect(container.read(chatScrollStyleProvider), ChatScrollStyle.classic);
      expect(
        (await SharedPreferences.getInstance()).getString('chat.scrollStyle'),
        'classic',
      );
      final changed = events
          .where((e) => e.$1 == 'chat_scroll_style_changed')
          .single
          .$2!;
      expect(changed, {'from': 'turns', 'to': 'classic'});
    },
  );
}
