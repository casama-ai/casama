// After Stop the chat says the reply was cancelled, also when the run's own run.cancelled never
// arrives, and after a reload; a reply that finished before the stop landed gets no marker (E4).
import 'dart:async';

import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_backend.dart';

void main() {
  final realWait = cancelSettleWait;
  setUp(() => cancelSettleWait = const Duration(milliseconds: 20));
  tearDown(() => cancelSettleWait = realWait);

  (ProviderContainer, FakeBackend, ChatController) setUpChat({
    List<ChatMessageView> stored = const [],
  }) {
    final backend = FakeBackend()..storedMessages = stored;
    final container = ProviderContainer(
      overrides: [backendProvider.overrideWithValue(backend)],
    );
    addTearDown(container.dispose);
    container.listen(chatControllerProvider(botId), (_, _) {});
    return (
      container,
      backend,
      container.read(chatControllerProvider(botId).notifier),
    );
  }

  List<NoticeEntry> cancelled(ProviderContainer c) => c
      .read(chatControllerProvider(botId))
      .entries
      .whereType<NoticeEntry>()
      .where((n) => n.kind == NoticeKind.cancelled)
      .toList();

  Future<(ProviderContainer, FakeBackend, ChatController)> running() async {
    final chat = setUpChat();
    final (container, _, c) = chat;
    await c.open(convId);
    await c.send('Write me a long story');
    expect(container.read(chatControllerProvider(botId)).running, isTrue);
    return chat;
  }

  test('Stop with no run.cancelled heard: the marker goes in here', () async {
    final (container, backend, c) = await running();
    backend.runStatuses[runId] = RunStatus.cancelled;
    await c.cancel();
    expect(backend.cancelled, isTrue);
    final marks = cancelled(container);
    expect(marks, hasLength(1));
    expect(marks.single.refId, runId);
    expect(container.read(chatControllerProvider(botId)).running, isFalse);
  });

  test('a Stop request that never answers is sent again, then the marker goes in', () async {
    final realTimeout = cancelRequestTimeout;
    cancelRequestTimeout = const Duration(milliseconds: 30);
    addTearDown(() => cancelRequestTimeout = realTimeout);
    final (container, backend, c) = await running();
    backend
      ..runStatuses[runId] = RunStatus.cancelled
      ..cancelHangs = 1;
    await c.cancel();
    expect(backend.cancelCalls, 2);
    expect(cancelled(container), hasLength(1));
    expect(container.read(chatControllerProvider(botId)).running, isFalse);
  });

  test('a Stop that never answers twice says so instead of hanging on Working', () async {
    final realTimeout = cancelRequestTimeout;
    cancelRequestTimeout = const Duration(milliseconds: 30);
    addTearDown(() => cancelRequestTimeout = realTimeout);
    final (_, backend, c) = await running();
    backend.cancelHangs = 2;
    await expectLater(c.cancel(), throwsA(isA<TimeoutException>()));
  });

  test('run.cancelled arriving in time puts one marker in', () async {
    final (container, backend, c) = await running();
    backend.runStatuses[runId] = RunStatus.cancelled;
    final stopping = c.cancel();
    backend.runEventsController.add(
      ev(2, 'run.cancelled', {'cancelled_by': 'user'}),
    );
    await stopping;
    expect(cancelled(container), hasLength(1));
    // A late copy of the event adds nothing.
    c.apply(ev(3, 'run.cancelled', {'cancelled_by': 'user'}));
    expect(cancelled(container), hasLength(1));
  });

  test('a reply that finished before the stop landed gets no marker', () async {
    final (container, backend, c) = await running();
    backend.runStatuses[runId] = RunStatus.completed;
    await c.cancel();
    expect(cancelled(container), isEmpty);
    expect(container.read(chatControllerProvider(botId)).running, isFalse);
  });

  // N-W7 (build 128, Windows): the words were kept after Stop and folded (so the thread had been
  // read again), but the "Stopped." line was gone. A reload drops the live marker and only puts
  // it back when it can read the run's end; now this device remembers the runs it saw stopped.
  for (final (label, failRead) in [('the run can\'t be read', true), ('the run still reads as running', false)]) {
    test('a stopped reply keeps its marker through a reload when $label', () async {
      final (container, backend, c) = await running();
      final story = List.filled(300, 'word').join(' ');
      backend.runEventsController.add(ev(2, 'message.delta', {'message_id': 'a1', 'text': story}));
      await Future<void>.delayed(Duration.zero);
      backend.runStatuses[runId] = RunStatus.cancelled;
      final stopping = c.cancel();
      backend.runEventsController.add(ev(3, 'run.cancelled', {'cancelled_by': 'user'}));
      await stopping;
      expect(cancelled(container), hasLength(1));

      // The server kept the words under the streamed id (keepStoppedText); the thread is read again.
      backend.storedMessages = [
        ChatMessageView(id: 'u1', role: 'user', text: 'Write me a long story', createdAt: DateTime(2026), runId: runId),
        ChatMessageView(id: 'a1', role: 'assistant', text: story, createdAt: DateTime(2026), runId: runId),
      ];
      if (failRead) {
        backend.runReadError = Exception('429');
      } else {
        backend.runStatuses[runId] = RunStatus.running;
      }
      await c.open(convId);
      final marks = cancelled(container);
      expect(marks, hasLength(1));
      expect(marks.single.refId, runId);
      final entries = container.read(chatControllerProvider(botId)).entries;
      expect(entries.last, isA<NoticeEntry>(), reason: 'the line sits under the kept words');
    });
  }

  test('a cancelled last run shows its marker when the chat opens', () async {
    final (container, backend, c) = setUpChat(
      stored: [
        ChatMessageView(
          id: 'm-1',
          role: 'user',
          text: 'Write me a long story',
          createdAt: DateTime(2026),
          runId: runId,
        ),
      ],
    );
    backend.runStatus = RunStatus.cancelled;
    await c.open(convId);
    final marks = cancelled(container);
    expect(marks, hasLength(1));
    expect(marks.single.refId, runId);
  });
}
