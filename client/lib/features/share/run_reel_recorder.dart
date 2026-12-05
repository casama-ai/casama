import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';

/// Run replays ("watch my bot do it", SHARE-GROWTH-PLAN #4): while a bot works on its computer the
/// screen card already fetches a small picture about once a second. The recorder keeps the
/// distinct ones per chat and reply, in memory only, so a finished run can be offered as a short
/// video. Nothing new is captured and nothing is written to disk.
///
/// A take is dropped when it is made into a video ([RunReelRecorder.consume]), 30 minutes after its
/// last frame, when newer takes push it out, or at sign-out.

/// One kept picture of the screen.
@immutable
class ReelFrame {
  const ReelFrame(this.bytes, this.at);
  final Uint8List bytes;
  final DateTime at;
}

/// The frames of one run: what the bot's screen showed while it answered one message.
class ReelTake {
  ReelTake._({required this.chatId, required this.reply, required this.computerId, required this.botName, required this.started});

  /// The chat (the screen card's bot id) and the person's message the run answered.
  final String chatId;
  final String reply;
  String computerId;
  String botName;
  final DateTime started;
  DateTime lastAt = DateTime.fromMillisecondsSinceEpoch(0);

  /// Where the frames came from, for `run_reel_offered` (`screen_card` or `app_browser`).
  String source = 'screen_card';

  final _frames = <ReelFrame>[];
  var _bytes = 0;
  int? _lastSig;
  var _finished = false;
  var _offered = false;

  List<ReelFrame> get frames => List.unmodifiable(_frames);
  int get length => _frames.length;
  int get bytes => _bytes;

  /// The run ended well (the screen card said so).
  bool get finished => _finished;

  /// How long the bot worked on the screen, first kept frame to last.
  Duration get span => _frames.isEmpty ? Duration.zero : _frames.last.at.difference(_frames.first.at);

  /// The picture to share when no video can be made: the last one, what the bot finished on.
  Uint8List? get bestFrame => _frames.isEmpty ? null : _frames.last.bytes;
}

/// A fingerprint of a picture: its length and an FNV-style hash of every byte (the screen card's
/// pictures are small, ~30–60 KB, so this costs well under a millisecond). The server sends the
/// same bytes for the same screen, so equal fingerprints mean nothing moved.
int reelFrameSignature(Uint8List b) {
  var h = 0x811c9dc5 ^ b.length;
  for (var i = 0; i < b.length; i++) {
    h = ((h ^ b[i]) * 0x01000193) & 0xffffffff;
  }
  return h;
}

class RunReelRecorder extends ChangeNotifier {
  RunReelRecorder({DateTime Function()? now, this.maxFrames = 150, this.maxBytes = 40 * 1024 * 1024, this.ttl = const Duration(minutes: 30), this.maxTakes = 2})
    : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final int maxFrames;
  final int maxBytes;
  final Duration ttl;

  /// Takes kept at once, newest first; older ones are dropped (memory is the limit, not history).
  final int maxTakes;

  /// A replay needs at least this many distinct frames to be worth offering.
  static const minFrames = 8;

  final _takes = <String, ReelTake>{};
  Timer? _expiry;

  static String _key(String chat, String reply) => '$chat|$reply';

  /// Every take still kept (tests and the debug screen).
  @visibleForTesting
  List<ReelTake> get takes => List.unmodifiable(_takes.values);

  ReelTake? take(String chat, String reply) {
    _evictExpired();
    return _takes[_key(chat, reply)];
  }

  /// A new picture of [computer]'s screen while the bot answers [reply] in [chat]. Kept only when
  /// it differs from the last kept one. Returns whether it was kept.
  bool add({
    required String chat,
    required String reply,
    required String computer,
    required String botName,
    required Uint8List bytes,
    String source = 'screen_card',
  }) {
    if (bytes.isEmpty || reply.isEmpty) return false;
    _evictExpired();
    final key = _key(chat, reply);
    final now = _now();
    var t = _takes[key];
    if (t == null) {
      t = ReelTake._(chatId: chat, reply: reply, computerId: computer, botName: botName, started: now);
      _takes[key] = t;
      while (_takes.length > maxTakes) {
        _takes.remove(_takes.keys.first);
      }
    }
    if (t._finished) return false;
    t
      ..computerId = computer
      ..botName = botName
      ..source = source;
    final sig = reelFrameSignature(bytes);
    if (sig == t._lastSig) return false;
    t._lastSig = sig;
    t._frames.add(ReelFrame(bytes, now));
    t._bytes += bytes.length;
    t.lastAt = now;
    _trim(t);
    _scheduleExpiry();
    return true;
  }

  /// Over the caps: drop frames from the middle, evenly in time (the frame whose neighbours are
  /// closest together goes first), always keeping the first and the last.
  void _trim(ReelTake t) {
    final f = t._frames;
    while ((f.length > maxFrames || t._bytes > maxBytes) && f.length > 2) {
      var drop = 1;
      var best = -1;
      for (var i = 1; i < f.length - 1; i++) {
        final gap = f[i + 1].at.difference(f[i - 1].at).inMicroseconds;
        if (best < 0 || gap < best) {
          best = gap;
          drop = i;
        }
      }
      t._bytes -= f.removeAt(drop).bytes.length;
    }
  }

  /// The run behind [reply] ended well: with enough frames it can be offered now.
  void finish(String chat, String reply) {
    final t = take(chat, reply);
    if (t == null || t._finished) return;
    t._finished = true;
    notifyListeners();
  }

  /// The newest finished take in [chat] worth a replay, if any.
  ReelTake? offerFor(String chat) {
    _evictExpired();
    for (final t in _takes.values.toList().reversed) {
      if (t.chatId == chat && t._finished && t.length >= minFrames) return t;
    }
    return null;
  }

  /// [offerFor] showed it: logs `run_reel_offered` once per take.
  void markOffered(ReelTake t) {
    if (t._offered) return;
    t._offered = true;
    Analytics.log('run_reel_offered', {'frames': t.length, 'source': t.source});
  }

  /// The take was made into a video (or given up for good): its frames go.
  void consume(ReelTake t) {
    if (_takes.remove(_key(t.chatId, t.reply)) != null) notifyListeners();
  }

  /// Everything goes (sign-out).
  void clear() {
    _expiry?.cancel();
    if (_takes.isEmpty) return;
    _takes.clear();
    notifyListeners();
  }

  void _evictExpired() {
    final now = _now();
    final before = _takes.length;
    _takes.removeWhere((_, t) => now.difference(t.lastAt.isAfter(t.started) ? t.lastAt : t.started) >= ttl);
    if (_takes.length != before) notifyListeners();
  }

  void _scheduleExpiry() {
    _expiry?.cancel();
    _expiry = Timer(ttl, _evictExpired);
  }

  @override
  void dispose() {
    _expiry?.cancel();
    super.dispose();
  }
}

/// The app's one recorder; emptied at sign-out. Widgets follow it with a ListenableBuilder.
final runReelRecorderProvider = Provider<RunReelRecorder>((ref) {
  final r = RunReelRecorder();
  final sub = ref.read(backendProvider).signedInChanges.listen((signedIn) {
    if (!signedIn) r.clear();
  });
  ref.onDispose(() {
    unawaited(sub.cancel());
    r.dispose();
  });
  return r;
});
