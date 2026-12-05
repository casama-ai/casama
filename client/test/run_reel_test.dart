// Run replays (SHARE-GROWTH-PLAN #4): the recorder keeps distinct screen frames per run within its
// caps, offers a replay once a run ends with enough of them, and the sheet makes, shows and shares
// the video, or falls back to a picture.
import 'dart:async';
import 'dart:typed_data';

import 'package:casama/core/analytics.dart';
import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/core/share.dart';
import 'package:casama/features/share/run_reel_recorder.dart';
import 'package:casama/features/share/run_reel_sheet.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_backend.dart';

// A 1×1 PNG; a byte after its end makes each frame different and still decodable.
final _png = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, //
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
  0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
  0x42, 0x60, 0x82,
]);

Uint8List _frame(int i, {int size = 0}) => Uint8List.fromList([..._png, i & 0xff, (i >> 8) & 0xff, ...List.filled(size, 7)]);

void main() {
  group('recorder', () {
    late DateTime now;
    late RunReelRecorder r;
    setUp(() {
      now = DateTime(2026, 12, 5, 10);
      r = RunReelRecorder(now: () => now);
    });
    tearDown(() => r.dispose());

    bool add(int i, {String reply = 'u1', int size = 0}) {
      now = now.add(const Duration(seconds: 1));
      return r.add(
        chat: 'c',
        reply: reply,
        computer: 'pc',
        botName: 'Ava',
        bytes: _frame(i, size: size),
      );
    }

    test('keeps only frames that differ from the last kept one', () {
      expect(add(1), isTrue);
      expect(add(1), isFalse);
      expect(add(1), isFalse);
      expect(add(2), isTrue);
      expect(add(1), isTrue, reason: 'back to an earlier screen is a change');
      expect(r.take('c', 'u1')!.length, 3);
      expect(r.add(chat: 'c', reply: 'u1', computer: 'pc', botName: 'Ava', bytes: Uint8List(0)), isFalse);
    });

    test('caps at 150 frames, dropping evenly from the middle and keeping the first and last', () {
      for (var i = 0; i < 400; i++) {
        add(i);
      }
      final t = r.take('c', 'u1')!;
      expect(t.length, 150);
      expect(t.frames.first.bytes, _frame(0));
      expect(t.frames.last.bytes, _frame(399));
      // Spread evenly: no gap between kept frames is more than about twice the average.
      final gaps = [for (var i = 1; i < t.length; i++) t.frames[i].at.difference(t.frames[i - 1].at).inSeconds];
      expect(gaps.reduce((a, b) => a > b ? a : b), lessThanOrEqualTo(4));
    });

    test('caps the bytes too', () {
      r.dispose();
      r = RunReelRecorder(now: () => now, maxBytes: 10 * 1000);
      for (var i = 0; i < 30; i++) {
        add(i, size: 1000);
      }
      final t = r.take('c', 'u1')!;
      expect(t.bytes, lessThanOrEqualTo(10 * 1000));
      expect(t.frames.first.bytes, _frame(0, size: 1000));
      expect(t.frames.last.bytes, _frame(29, size: 1000));
    });

    test('offers a finished run only with at least 8 distinct frames', () {
      for (var i = 0; i < 7; i++) {
        add(i);
      }
      r.finish('c', 'u1');
      expect(r.offerFor('c'), isNull);

      for (var i = 0; i < 8; i++) {
        add(i, reply: 'u2');
      }
      expect(r.offerFor('c'), isNull, reason: 'still running');
      r.finish('c', 'u2');
      expect(r.offerFor('c')?.reply, 'u2');
      expect(r.offerFor('other'), isNull);
      // A finished take takes no more frames.
      expect(add(99, reply: 'u2'), isFalse);
    });

    test('drops a take 30 minutes after its last frame, when consumed, when pushed out, and on clear', () {
      for (var i = 0; i < 8; i++) {
        add(i);
      }
      r.finish('c', 'u1');
      now = now.add(const Duration(minutes: 29));
      expect(r.offerFor('c'), isNotNull);
      now = now.add(const Duration(minutes: 2));
      expect(r.offerFor('c'), isNull);
      expect(r.takes, isEmpty);

      for (var i = 0; i < 8; i++) {
        add(i, reply: 'u2');
      }
      r.finish('c', 'u2');
      r.consume(r.offerFor('c')!);
      expect(r.takes, isEmpty);

      add(1, reply: 'a');
      add(1, reply: 'b');
      add(1, reply: 'c');
      expect([for (final t in r.takes) t.reply], ['b', 'c'], reason: 'two takes at most');
      r.clear();
      expect(r.takes, isEmpty);
    });

    test('logs run_reel_offered once per take', () {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);
      for (var i = 0; i < 9; i++) {
        add(i);
      }
      r.finish('c', 'u1');
      final t = r.offerFor('c')!;
      r.markOffered(t);
      r.markOffered(t);
      final offered = events.where((e) => e.$1 == 'run_reel_offered').toList();
      expect(offered, hasLength(1));
      expect(offered.single.$2, {'frames': 9, 'source': 'screen_card'});
    });
  });

  group('sheet', () {
    late FakeBackend fake;
    late RunReelRecorder recorder;
    late List<(String, Map<String, Object>?)> events;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      fake = FakeBackend();
      recorder = RunReelRecorder();
      for (var i = 0; i < 12; i++) {
        recorder.add(chat: 'c', reply: 'u1', computer: 'pc', botName: 'Ava', bytes: _frame(i));
      }
      recorder.finish('c', 'u1');
      events = [];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
    });
    tearDown(() {
      Analytics.onCaptureForTest = null;
      sharePlatform = (p) => SharePlus.instance.share(p);
    });

    Future<void> pump(WidgetTester tester, {bool player = true}) async {
      tester.view.physicalSize = const Size(420, 1400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [backendProvider.overrideWithValue(fake), runReelRecorderProvider.overrideWithValue(recorder)],
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: RunReelSheet(
                  take: recorder.offerFor('c')!,
                  playerAvailable: player,
                  playerBuilder: (_, _) => const ColoredBox(key: Key('fakePlayer'), color: Colors.black),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    List<String> names() => [for (final e in events) e.$1];

    testWidgets('shows the frames with the privacy line, makes the video, then shares it', (tester) async {
      final done = Completer<Uint8List>();
      fake.onMakeRunReel = (frames, o, _) => done.future;
      ShareParams? shared;
      sharePlatform = (p) async {
        shared = p;
        return const ShareResult('com.whatsapp', ShareResultStatus.success);
      };
      await pump(tester);
      expect(find.byKey(const Key('runReel-setup')), findsOneWidget);
      expect(find.text("This shows what was on Ava's screen. Check it before you share."), findsOneWidget);
      expect(find.text('12 moments'), findsOneWidget);

      await tester.tap(find.text('Tall'));
      await tester.pump();
      await tester.tap(find.byKey(const Key('runReelMake')));
      await tester.pump();
      // The fake sends everything at once: the server is making it now.
      expect(find.byKey(const Key('runReel-rendering')), findsOneWidget);
      expect(find.text('Making the video…'), findsOneWidget);
      expect(find.byKey(const Key('runReelProgress')), findsOneWidget);
      expect(fake.runReelCalls.single, (12, ReelOrientation.tall));
      expect(events.firstWhere((e) => e.$1 == 'run_reel_requested').$2, {'orientation': 'tall', 'frames': 12});

      done.complete(Uint8List.fromList([1, 2, 3]));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const Key('runReelReady')), findsOneWidget);
      expect(find.byKey(const Key('fakePlayer')), findsOneWidget);
      expect(names(), contains('run_reel_ready'));
      expect(recorder.offerFor('c'), isNull, reason: 'made: the frames leave memory');

      await tester.tap(find.byKey(const Key('runReelShare')));
      await tester.pump();
      expect(shared?.fileNameOverrides, ['casama-replay.mp4']);
      expect(shared?.files?.single.mimeType, 'video/mp4');
      expect(shared?.text, contains('Watch Ava do it in Casama'));
      expect(events.lastWhere((e) => e.$1 == 'share_result').$2, {'kind': 'run_reel', 'place': 'run_end', 'status': 'success', 'target': 'whatsapp'});
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('the daily limit says so kindly and offers the picture', (tester) async {
      fake.onMakeRunReel = (_, _, _) async => throw const RunReelException('reel_limit');
      await pump(tester);
      await tester.tap(find.byKey(const Key('runReelMake')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('runReelError')), findsOneWidget);
      expect(find.text("That's all the replays for today. You can make more tomorrow."), findsOneWidget);
      expect(find.text('Share Picture'), findsOneWidget);
      expect(events.lastWhere((e) => e.$1 == 'run_reel_failed').$2, {'reason': 'limit'});
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('no job box on the server (503): shares the last picture instead', (tester) async {
      fake.onMakeRunReel = (_, _, _) async => throw const RunReelException('reels_unavailable');
      ShareParams? shared;
      sharePlatform = (p) async {
        shared = p;
        return const ShareResult('', ShareResultStatus.success);
      };
      await pump(tester);
      await tester.tap(find.byKey(const Key('runReelMake')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('runReelPicture')), findsOneWidget);
      expect(events.lastWhere((e) => e.$1 == 'run_reel_failed').$2, {'reason': 'unavailable'});
      await tester.tap(find.byKey(const Key('runReelSharePicture')));
      await tester.pump();
      expect(shared?.files?.single.mimeType, 'image/png');
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('a device without a video player goes straight to the picture, sending nothing', (tester) async {
      await pump(tester, player: false);
      expect(find.byKey(const Key('runReelPicture')), findsOneWidget);
      expect(fake.runReelCalls, isEmpty);
      expect(events.single.$2, {'reason': 'unavailable'});
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('cancel stops the upload and goes back to the start', (tester) async {
      fake.onMakeRunReel = (_, _, cancel) {
        final c = Completer<Uint8List>();
        cancel!.onCancel(() => c.completeError(const RunReelException('cancelled')));
        return c.future;
      };
      await pump(tester);
      await tester.tap(find.byKey(const Key('runReelMake')));
      await tester.pump();
      await tester.tap(find.text('Cancel'));
      await tester.pump();
      await tester.pump();
      expect(events.lastWhere((e) => e.$1 == 'run_reel_failed').$2, {'reason': 'cancelled'});
      expect(recorder.offerFor('c'), isNotNull, reason: 'nothing was made: the frames stay');
      await tester.pump(const Duration(seconds: 1));
    });
  });
}
