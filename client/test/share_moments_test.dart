// Share moments (SHARE-GROWTH-PLAN #5): which moment a reply had, how often a prompt may show
// (never on the first day, once a day, three a week, never with another ask), what it logs, and the
// row under the newest reply that shows it or Share a Replay.
import 'dart:typed_data';

import 'package:casama/core/analytics.dart';
import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/share/run_reel_recorder.dart';
import 'package:casama/features/share/share_moments.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_backend.dart';

class _Chat extends ChatController {
  _Chat(super.botId);
  static ChatState initial = const ChatState();

  @override
  ChatState build() => initial;

  void set(ChatState s) => state = s;
}

final _png = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, //
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
  0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
  0x42, 0x60, 0x82,
]);

Uint8List _frame(int i) => Uint8List.fromList([..._png, i]);

MessageEntry _ask(DateTime at, {String id = 'u1'}) => MessageEntry(id: id, role: 'user', text: 'make it', at: at);

const _site = ToolEntry(callId: 's1', tool: 'sites.publish', args: {}, status: ToolStatus.done, preview: 'https://maya.casama.site');
const _file = MessageEntry(
  id: 'a1',
  role: 'assistant',
  text: 'Here it is',
  attachments: [AttachmentRef(path: 'media:m1', name: 'poster.png', mimeType: 'image/png', size: 10)],
);
const _reply = MessageEntry(id: 'a2', role: 'assistant', text: 'Done');

void _fill(RunReelRecorder r, {String reply = 'u1', int n = 9}) {
  for (var i = 0; i < n; i++) {
    r.add(chat: 'c', reply: reply, computer: 'pc', botName: 'Ava', bytes: _frame(i));
  }
}

void main() {
  final day1 = DateTime(2026, 12, 1, 9);

  group('which moment', () {
    late RunReelRecorder r;
    setUp(() => r = RunReelRecorder());
    tearDown(() => r.dispose());

    ShareMoment? of(List<ChatEntry> e, DateTime now) => shareMomentIn(e, chatId: 'c', botName: 'Ava', recorder: r, now: now);

    test('a published site comes first, then a file, then a long run with a replay', () {
      final at = day1;
      final later = at.add(const Duration(minutes: 5));
      _fill(r);
      final site = of([_ask(at), _site, _file, _reply], later)!;
      expect(site.kind, ShareMomentKind.sitePublished);
      expect(site.url, 'https://maya.casama.site');
      expect(of([_ask(at), _file, _reply], later)!.kind, ShareMomentKind.fileMade);
      final run = of([_ask(at), _reply], later)!;
      expect(run.kind, ShareMomentKind.longRun);
      expect(run.minutes, 5);
      expect(run.take, isNotNull);
    });

    test('a short run, a run without a replay, or an earlier reply\'s site is no moment', () {
      _fill(r);
      expect(of([_ask(day1), _reply], day1.add(const Duration(minutes: 2))), isNull);
      r.clear();
      expect(of([_ask(day1), _reply], day1.add(const Duration(minutes: 9))), isNull);
      expect(of([_ask(day1), _site, _reply, _ask(day1, id: 'u2'), _reply], day1.add(const Duration(minutes: 1))), isNull);
    });
  });

  group('how often', () {
    late DateTime now;
    late ShareMomentRules rules;
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      now = day1;
      rules = ShareMomentRules(now: () => now);
    });

    test('never on the first day, then once a day and three times a week', () async {
      expect(await rules.allowed(), isFalse, reason: 'no chat yet');
      await rules.noteReply();
      expect(await rules.allowed(), isFalse, reason: 'their first chat');
      now = DateTime(2026, 12, 2, 10);
      expect(await rules.allowed(), isTrue);
      await rules.recordShown();
      now = DateTime(2026, 12, 2, 22);
      expect(await rules.allowed(), isFalse, reason: 'once a day');
      now = DateTime(2026, 12, 3, 10);
      await rules.recordShown();
      now = DateTime(2026, 12, 4, 10);
      await rules.recordShown();
      now = DateTime(2026, 12, 5, 10);
      expect(await rules.allowed(), isFalse, reason: 'three this week');
      now = DateTime(2026, 12, 9, 11);
      expect(await rules.allowed(), isTrue, reason: 'the oldest is more than a week ago');
    });
  });

  group('the prompt', () {
    late ProviderContainer container;
    late RunReelRecorder recorder;
    late List<(String, Map<String, Object>?)> events;

    setUp(() {
      SharedPreferences.setMockInitialValues({ShareMomentRules.firstDayKey: '2020-01-01'});
      recorder = RunReelRecorder();
      events = [];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      _Chat.initial = const ChatState();
      container = ProviderContainer(
        overrides: [
          backendProvider.overrideWithValue(FakeBackend()),
          runReelRecorderProvider.overrideWithValue(recorder),
          chatControllerProvider.overrideWith2(_Chat.new),
        ],
      );
    });
    tearDown(() {
      Analytics.onCaptureForTest = null;
      container.dispose();
      recorder.dispose();
    });

    ShareMoments moments() => container.read(shareMomentsProvider.notifier);
    List<ChatEntry> siteReply({String id = 'u1'}) => [_ask(DateTime.now(), id: id), _site, _reply];

    test('shows after a big moment and logs it; once a day', () async {
      expect(await moments().afterReply(chatId: 'c', botName: 'Ava', entries: siteReply()), isTrue);
      expect(container.read(shareMomentsProvider)['c']?.kind, ShareMomentKind.sitePublished);
      expect(events.where((e) => e.$1 == 'share_moment_shown').single.$2, {'moment': 'site_published'});
      expect(
        await moments().afterReply(
          chatId: 'c',
          botName: 'Ava',
          entries: siteReply(id: 'u2'),
        ),
        isFalse,
      );
      // The newer reply turned the unanswered one into "later".
      expect(events.last.$2, {'moment': 'site_published', 'action': 'later'});
      expect(container.read(shareMomentsProvider)['c'], isNull);
    });

    test('never on a reply where another ask (the invite ask) showed, nor when the person left', () async {
      expect(await moments().afterReply(chatId: 'c', botName: 'Ava', entries: siteReply(), anotherShown: true), isFalse);
      expect(await moments().afterReply(chatId: 'c', botName: 'Ava', entries: siteReply(), stillIdle: () => false), isFalse);
      expect(events.where((e) => e.$1 == 'share_moment_shown'), isEmpty);
    });

    test('Not Now and Share log what the person did', () async {
      await moments().afterReply(chatId: 'c', botName: 'Ava', entries: siteReply());
      final m = container.read(shareMomentsProvider)['c']!;
      moments().act(m, 'dismiss');
      moments().act(m, 'dismiss');
      expect(events.where((e) => e.$1 == 'share_moment_acted').single.$2, {'moment': 'site_published', 'action': 'dismiss'});
    });

    Future<void> pumpRow(WidgetTester tester, ChatState chat) async {
      _Chat.initial = chat;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: ChatShareRow(chatId: 'c')),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
    }

    testWidgets('the row offers a replay under the newest finished reply with enough frames', (tester) async {
      _fill(recorder);
      recorder.finish('c', 'u1');
      await pumpRow(tester, ChatState(entries: [_ask(day1), _reply]));
      expect(find.byKey(const Key('runReelOffer')), findsOneWidget);
      expect(find.text('Share a Replay'), findsOneWidget);
      expect(events.where((e) => e.$1 == 'run_reel_offered'), hasLength(1));

      (container.read(chatControllerProvider('c').notifier) as _Chat).set(
        ChatState(
          entries: [
            _ask(day1),
            _reply,
            _ask(day1, id: 'u2'),
          ],
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const Key('runReelOffer')), findsNothing, reason: 'a newer message: it was about the last reply');
      recorder.clear(); // Its 30-minute expiry timer.
    });

    testWidgets('the row shows the moment, and Not Now hides it', (tester) async {
      moments().show(const ShareMoment(kind: ShareMomentKind.sitePublished, chatId: 'c', reply: 'u1', botName: 'Ava', url: 'https://maya.casama.site'));
      await pumpRow(tester, ChatState(entries: [_ask(day1), _site, _reply]));
      expect(find.text('Show someone what Ava made?'), findsOneWidget);
      await tester.tap(find.byKey(const Key('shareMomentNotNow')));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const Key('shareMoment')), findsNothing);
    });
  });
}
