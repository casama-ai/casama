import 'dart:async';

import 'package:dio/dio.dart' show DioException;
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:go_router/go_router.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart' show XFile;

import '../../core/background_tickers.dart' show desktopWindowShown;
import '../../core/fold/fold.dart';
import '../../core/live.dart';
import '../../core/providers.dart';
import '../../core/share.dart';
import '../../core/user_activity.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/fold_split.dart';
import '../../ui/form_sheet.dart';
import '../../ui/motion.dart';
import '../../ui/shell_header.dart';
import '../../ui/side_strip.dart';
import '../../ui/glow_button.dart';
import '../teach/teach_draft_screen.dart';
import 'computer_update.dart';
import 'computer_profile_switch.dart';
import '../teach/teach_recorder.dart';
import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/bot_cursor.dart';
import 'bot_cursors.dart';
import '../app_browser/app_browser_glow.dart';
import '../app_lock/confirm_identity.dart';
import '../chat/widgets/screen_card.dart' show LivePreviewCache;
import '../live/live_activity_tray.dart';
import '../live/live_surface_chrome.dart';
import '../../ui/live_frames.dart';

/// Keeps a live WebRTC [LiveConnection] warm for a short window after leaving [LiveViewScreen]
/// so reopening the computer from the floating chat preview attaches instantly without redialing.
abstract final class LiveConnectionPool {
  static Duration get ttl => KeepAwake.livePoolTtl;
  static final _entries = <String, _ParkedLive>{};

  /// The parked connection for [computerId] and how long it waited, when it is still live and
  /// inside [ttl]; anything else is closed and null comes back (the caller dials as usual).
  static ({LiveConnection conn, Duration age, StreamMeter? meter})? take(String computerId) {
    final entry = _entries.remove(computerId);
    if (entry == null) return null;
    entry.timer?.cancel();
    final age = DateTime.now().difference(entry.parkedAt);
    if (age > ttl || entry.conn.dropped || entry.conn.state.value != LiveState.live) {
      unawaited(entry.conn.close());
      return null;
    }
    return (conn: entry.conn, age: age, meter: entry.meter);
  }

  static bool canPark(LiveConnection conn) =>
      _enabled && ttl > Duration.zero && !conn.dropped && conn.state.value == LiveState.live;

  static void park(String computerId, LiveConnection conn, {StreamMeter? meter}) {
    evict(computerId);
    if (!canPark(conn)) {
      unawaited(conn.close());
      return;
    }
    // The expiry timer runs only in the real app; widget tests check the TTL in take() instead,
    // so no FakeAsync timer is left pending after dispose().
    Timer? timer;
    if (_realApp) {
      timer = Timer(ttl, () => evict(computerId));
    }
    _entries[computerId] = _ParkedLive(conn, DateTime.now(), timer, meter);
  }

  static bool get _realApp => WidgetsBinding.instance is WidgetsFlutterBinding;

  /// Off in widget tests unless a test turns it on (and calls [clear] after), so a connection
  /// parked by one test never turns up in the next.
  static bool get _enabled => enabledForTest ?? _realApp;

  @visibleForTesting
  static bool? enabledForTest;

  static void evict(String computerId) {
    final entry = _entries.remove(computerId);
    if (entry == null) return;
    entry.timer?.cancel();
    unawaited(entry.conn.close());
  }

  @visibleForTesting
  static void clear() {
    for (final entry in _entries.values) {
      entry.timer?.cancel();
      unawaited(entry.conn.close());
    }
    _entries.clear();
  }
}

class _ParkedLive {
  _ParkedLive(this.conn, this.parkedAt, this.timer, this.meter);
  final LiveConnection conn;
  final DateTime parkedAt;
  final Timer? timer;
  final StreamMeter? meter;
}

/// Watch a computer's desktop live and take control (deep link: /computer/live?c=&takeover=).
class LiveViewScreen extends ConsumerStatefulWidget {
  const LiveViewScreen({
    super.key,
    required this.computerId,
    this.botId,
    this.takeoverId,
    this.autoTake = false,
    this.embedded = false,
    this.asleep = false,
    this.waking = false,
    this.onWake,
    this.onExpand,
  });
  final String computerId;

  /// The bot whose computer this was opened as. When a bot is in control the server doesn't say
  /// which one, so this (or the computer's own bot) gives the dock its face.
  final String? botId;
  final String? takeoverId;

  /// Opened from the chat card's "Take Control" button: request control automatically on entry.
  final bool autoTake;

  /// Inside the computer side panel on large screens: no page header, a compact bar, and a button
  /// that opens the full-screen view ([onExpand]).
  final bool embedded;

  /// True while the computer is asleep/stopped: renders the same live-view layout with a Wake
  /// overlay and never connects or wakes the computer automatically (D-226).
  final bool asleep;

  /// True while a wake/start request is in progress for an [asleep] computer.
  final bool waking;

  /// Called when the user taps Wake while [asleep].
  final VoidCallback? onWake;
  final VoidCallback? onExpand;

  @override
  ConsumerState<LiveViewScreen> createState() => _LiveViewScreenState();
}

class _LiveViewScreenState extends ConsumerState<LiveViewScreen> with WidgetsBindingObserver {
  LiveConnection? _conn;
  StreamMeter? _meter;
  Object? _error;
  Lease? _lease;
  Uint8List? _shot;
  final _frames = LiveFrames();
  double? _rtt;
  var _rightClick = false;
  var _busy = false;
  DateTime _lastInput = DateTime.now();
  Timer? _leaseTimer;
  Timer? _shotTimer;
  Timer? _pingTimer;
  final _transform = TransformationController();

  /// The trackpad's pointer on the computer's screen, while the trackpad is in use (a folding
  /// phone, partly folded, D-411). Null otherwise.
  final _padPointer = ValueNotifier<Offset?>(null);
  Offset _padScrollCarry = Offset.zero;
  final _focus = FocusNode();
  // The phone keyboard types into a hidden field that always holds one invisible character, so
  // Backspace on an "empty" field still registers (and reaches the computer).
  static const _sentinel = '\u200b';
  final _typing = TextEditingController(text: _sentinel);
  final _typingFocus = FocusNode();
  var _typed = _sentinel;
  // Teach a task (D-120): a recording while we hold control.
  TeachSession? _teach;
  TeachRecorder? _recorder;
  TeachStep? _lastStep;
  var _stepQueue = Future<void>.value();
  // Activity-based keep-awake (D-195): presence while the person is here, "Still watching?" after
  // a long quiet spell, and a paused stream when nobody answers.
  late final PresenceBeat _presence;
  late final RecentInput _idle;
  var _stillWatching = false;
  var _powerPaused = false;
  Timer? _answerTimer;
  Timer? _idleRecheck;
  var _privacyNote = false;

  /// Shown in the note over the screen instead of the privacy line (after the terminal switch).
  String? _noteText;
  Timer? _privacyTimer;
  // Live view that survives a deploy (D-360): a stream that is cut (it had been live, or the server
  // said it was restarting) redials for about 45 seconds, screenshots meanwhile, before it settles
  // on screenshots with Try again. A stream that never got live (WebRTC blocked) falls back at once.
  static const _redialDelays = [
    Duration(seconds: 1),
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
    Duration(seconds: 15),
    Duration(seconds: 15),
  ];
  var _redials = 0;
  var _reconnecting = false;
  var _gaveUp = false;
  Timer? _redialTimer;
  Timer? _connectFallbackTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    desktopWindowShown.addListener(_onDesktopWindowChanged);
    // Instant handoff from floating ScreenCard: show the last preview frame until live video renders.
    _shot = LivePreviewCache.get(widget.computerId);
    _presence = PresenceBeat(() => _conn?.presence());
    _idle = RecentInput(KeepAwake.stillWatchingAfter, onQuiet: _checkStillWatching, onActive: _keepWatching);
    if (!widget.asleep) {
      _startLive();
    }
  }

  void _startLive() {
    if (_shot == null) {
      unawaited(_fetchInitialFrame());
    }
    _armConnectFallback();
    _connect();
    _refreshLease().then((_) {
      if (widget.autoTake && mounted && !_disposed && _lease?.you != true && _lease?.holderType != LeaseHolderTypeEnum.user) {
        unawaited(_takeControl());
      }
    });
    _leaseTimer?.cancel();
    _leaseTimer = Timer.periodic(const Duration(seconds: 5), (_) => _tickLease());
  }

  /// Fetches one screenshot immediately so the canvas never sits blank on "Connecting…" while
  /// WebRTC negotiates (Linux build 138 U6).
  Future<void> _fetchInitialFrame() async {
    if (_disposed || !mounted || widget.asleep) return;
    try {
      final png = await ref.read(backendProvider).screenshot(widget.computerId);
      if (!_disposed && mounted && png != null && png.isNotEmpty) {
        LivePreviewCache.put(widget.computerId, png);
        if (_shot == null) setState(() => _shot = png);
      }
    } catch (_) {}
  }

  /// If WebRTC stays in connecting for > 12 s without going live, start screenshot fallback so
  /// the user sees live-updating frames instead of getting stuck on "Connecting…" (Linux U6).
  void _armConnectFallback() {
    _connectFallbackTimer?.cancel();
    _connectFallbackTimer = Timer(const Duration(seconds: 12), () {
      if (_disposed || !mounted || widget.asleep || _powerPaused) return;
      final state = _conn?.state.value;
      if (state != LiveState.live && state != LiveState.closed) {
        _startFallback();
      }
    });
  }

  @override
  void didUpdateWidget(LiveViewScreen old) {
    super.didUpdateWidget(old);
    if (old.asleep && !widget.asleep) {
      _powerPaused = false;
      _error = null;
      _gaveUp = false;
      _reconnecting = false;
      _startLive();
    } else if (!old.asleep && widget.asleep) {
      _leaseTimer?.cancel();
      _leaseTimer = null;
      LiveConnectionPool.evict(widget.computerId);
      _closeStream();
      _lease = null;
      _meter = null;
      _error = null;
      _gaveUp = false;
      _reconnecting = false;
    }
  }

  var _disposed = false;

  /// setState that is safe while the connection is closing during dispose.
  void _refresh() {
    if (!_disposed && mounted) setState(() {});
  }

  void _refreshWith(VoidCallback change) {
    if (!_disposed && mounted) setState(change);
  }

  @override
  void dispose() {
    _disposed = true;
    _frames.dispose();
    WidgetsBinding.instance.removeObserver(this);
    desktopWindowShown.removeListener(_onDesktopWindowChanged);
    _leaseTimer?.cancel();
    _shotTimer?.cancel();
    _pingTimer?.cancel();
    _answerTimer?.cancel();
    _idleRecheck?.cancel();
    _padPointer.dispose();
    _privacyTimer?.cancel();
    _redialTimer?.cancel();
    _connectFallbackTimer?.cancel();
    _touchDownTimer?.cancel();
    _presence.dispose();
    _idle.dispose();
    // Leaving (full screen back to chat or side panel): free the input seat and keep the live
    // WebRTC connection warm briefly so reopening from the floating preview doesn't reconnect.
    final conn = _conn;
    _conn = null;
    if (conn != null) {
      conn.state.removeListener(_onState);
      conn.isHost.removeListener(_refresh);
      conn.screenSize.removeListener(_refresh);
      if (conn.isHost.value) conn.releaseControl();
      if (!_powerPaused && conn.state.value == LiveState.live && !conn.dropped) {
        LiveConnectionPool.park(widget.computerId, conn, meter: _meter);
      } else {
        unawaited(conn.close());
      }
    }
    _transform.dispose();
    _focus.dispose();
    _typing.dispose();
    _typingFocus.dispose();
    _recorder?.dispose();
    super.dispose();
  }

  void _onDesktopWindowChanged() {
    if (_disposed || !mounted) return;
    if (!desktopWindowShown.value) {
      LiveConnectionPool.evict(widget.computerId);
      _closeStream();
    } else if (!widget.asleep && _conn == null && !_powerPaused) {
      unawaited(_reconnectIfAwake());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // No video while nobody can see it (app in the background, a hidden browser tab, a minimised
    // window); reconnect when it's back only if the computer is still awake, never waking a
    // sleeping computer automatically.
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden) {
      LiveConnectionPool.evict(widget.computerId);
      _closeStream();
    } else if (state == AppLifecycleState.resumed && !widget.asleep && _conn == null && !_powerPaused) {
      unawaited(_reconnectIfAwake());
    }
  }

  /// True when the server reports this computer is asleep/stopped (never wakes it).
  Future<bool> _computerAsleep() async {
    final org = ref.read(currentOrgProvider);
    if (org == null) return false;
    try {
      final list = await ref.read(backendProvider).computers(org.id);
      for (final c in list) {
        if (c.id == widget.computerId) {
          return c.state != ComputerState.running &&
              c.state != ComputerState.idle &&
              c.state != ComputerState.starting &&
              c.state != ComputerState.provisioning;
        }
      }
    } catch (_) {}
    return false;
  }

  Future<void> _reconnectIfAwake() async {
    if (await _computerAsleep()) {
      if (!_disposed && mounted) _pauseToSavePower();
      return;
    }
    if (!_disposed && mounted && _conn == null && !_powerPaused) {
      unawaited(_connect());
    }
  }

  /// Hands the live WebRTC connection synchronously into [LiveConnectionPool] before a route
  /// transition (maximize, minimize, or back), so the next [LiveViewScreen] reattaches on frame 0
  /// without waiting for this widget's dispose after the transition animation completes.
  bool _parkForHandoff() {
    final conn = _conn;
    if (conn == null || _powerPaused || !LiveConnectionPool.canPark(conn)) return false;
    conn.state.removeListener(_onState);
    conn.isHost.removeListener(_refresh);
    conn.screenSize.removeListener(_refresh);
    _conn = null;
    _pingTimer?.cancel();
    _pingTimer = null;
    LiveConnectionPool.park(widget.computerId, conn, meter: _meter);
    return true;
  }

  /// Closes the stream and stops everything that would keep the computer awake for it.
  void _closeStream() {
    _redialTimer?.cancel();
    _connectFallbackTimer?.cancel();
    _reconnecting = false;
    unawaited(_conn?.close());
    _conn = null;
    _shotTimer?.cancel();
    _shotTimer = null;
    _pingTimer?.cancel();
    _pingTimer = null;
    _refresh();
  }

  // --- still watching? (D-195) ---------------------------------------------

  /// After [KeepAwake.stillWatchingAfter] without input: asks, unless a bot is working here.
  Future<void> _checkStillWatching() async {
    _idleRecheck?.cancel();
    if (_disposed || _idle.active || _stillWatching || _powerPaused || _conn == null) return;
    if (await _botWorking()) {
      _idleRecheck = Timer(const Duration(minutes: 1), _checkStillWatching);
      return;
    }
    if (_disposed || !mounted || _idle.active || _conn == null) return;
    setState(() => _stillWatching = true);
    Analytics.log('live_view_idle_prompt', {'action': 'shown'});
    _answerTimer?.cancel();
    _answerTimer = Timer(KeepAwake.answerWindow, _pauseToSavePower);
  }

  /// Whether a bot is working on this computer now (fresh bot statuses; false when unknown).
  Future<bool> _botWorking() => botWorkingOn(ref, widget.computerId);

  /// Any input (including the Keep watching button) answers the question.
  void _keepWatching() {
    _answerTimer?.cancel();
    _idleRecheck?.cancel();
    if (_stillWatching && !_disposed && mounted) {
      setState(() => _stillWatching = false);
      _conn?.presence();
      Analytics.log('live_view_idle_prompt', {'action': 'kept_watching'});
    }
  }

  void _pauseToSavePower() {
    if (_disposed || !mounted) return;
    _closeStream();
    Analytics.log('live_view_idle_prompt', {'action': 'paused_to_save_power'});
    setState(() {
      _stillWatching = false;
      _powerPaused = true;
    });
  }

  /// Resume after a pause to save power: reconnecting wakes the computer.
  void _resume() {
    Analytics.log('live_view_idle_prompt', {'action': 'resumed'});
    setState(() => _powerPaused = false);
    _connect();
  }

  Future<void> _connect() async {
    if (_disposed || !mounted) return;
    setState(() => _error = null);
    final parked = LiveConnectionPool.take(widget.computerId);
    if (parked != null) {
      // Reopened within the keep-warm window: the same video, no new session or ICE round.
      final pooled = parked.conn;
      Analytics.log('live_view_reattached', {'age_s': parked.age.inSeconds});
      pooled.state.addListener(_onState);
      pooled.isHost.addListener(_refresh);
      pooled.screenSize.addListener(_refresh);
      setState(() {
        _conn = pooled;
        if (parked.meter != null) _meter = parked.meter;
      });
      if (pooled.state.value != LiveState.connecting) _onState();
      _pingTimer?.cancel();
      _pingTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
        final rtt = await _conn?.ping();
        if (mounted && rtt != null) setState(() => _rtt = rtt);
      });
      _ensureControl();
      return;
    }
    try {
      final backend = ref.read(backendProvider);
      final session = await backend.streamSession(widget.computerId, mode: 'control');
      final conn = await ref.read(liveConnectorProvider).connect(session);
      if (!mounted) {
        await conn.close();
        return;
      }
      conn.state.addListener(_onState);
      conn.isHost.addListener(_refresh);
      conn.screenSize.addListener(_refresh);
      setState(() {
        _conn = conn;
        _meter = session.meter;
      });
      // Already live or failed before we listened (a quick redial): act on it now.
      if (conn.state.value != LiveState.connecting) _onState();
      _pingTimer?.cancel();
      _pingTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
        final rtt = await _conn?.ping();
        if (mounted && rtt != null) setState(() => _rtt = rtt);
      });
      // If we already hold the lease (for example after a reconnect), take control again.
      _ensureControl();
    } catch (e) {
      // Redialing while the server comes back: the next try, not an error yet.
      if (_reconnecting) return _scheduleRedial();
      if (mounted) setState(() => _error = e);
      _startFallback();
    }
  }

  /// The next redial after a cut stream, or screenshots with Try again once they are used up.
  void _scheduleRedial() {
    _redialTimer?.cancel();
    if (_disposed || !mounted || _powerPaused) return;
    if (_redials >= _redialDelays.length) {
      _reconnecting = false;
      _gaveUp = true;
      Analytics.log('live_view_failed', {'fallback': 'screenshot', 'after': 'drop'});
      _startFallback();
      _refresh();
      return;
    }
    _reconnecting = true;
    _startFallback();
    _redialTimer = Timer(_redialDelays[_redials++], _redial);
    _refresh();
  }

  /// Drops the cut connection and dials a new one (a new stream session each time), unless the
  /// computer went to sleep while the stream was down (skipped when the user explicitly taps Try again).
  Future<void> _redial({bool explicit = false}) async {
    if (_disposed || !mounted) return;
    final old = _conn;
    if (old != null) {
      old.state.removeListener(_onState);
      old.isHost.removeListener(_refresh);
      old.screenSize.removeListener(_refresh);
      unawaited(old.close());
    }
    _conn = null;
    if (!explicit && await _computerAsleep()) {
      if (!_disposed && mounted) _pauseToSavePower();
      return;
    }
    if (_disposed || !mounted || _powerPaused) return;
    await _connect();
  }

  /// Try again, after the redials ran out: a fresh round, starting now.
  void _retryLive() {
    _redialTimer?.cancel();
    setState(() {
      _redials = 0;
      _gaveUp = false;
      _reconnecting = true;
    });
    _redial(explicit: true);
  }

  var _fallbackLogged = false;

  /// A self-hosted server reached from away (Casama Link) plays live video through Casama
  /// Cloud's relay, on plans that have it. Without it the server says so, and screenshots show.
  bool get _needsPlanAway {
    final e = _error;
    final data = e is DioException ? e.response?.data : null;
    return data is Map && data['code'] == 'live_view_needs_plan';
  }

  void _onState() {
    if (_disposed || !mounted) return;
    final conn = _conn;
    if (conn?.state.value == LiveState.fallback) {
      // Cut, not blocked (or a redial that didn't get live yet): dial again (D-360).
      if (_reconnecting || conn!.dropped) return _scheduleRedial();
      if (!_fallbackLogged) Analytics.log('live_view_failed', {'fallback': 'screenshot'});
      _fallbackLogged = true;
      _startFallback();
    }
    if (conn?.state.value == LiveState.live) {
      // Back: the video replaces the screenshots, and control comes back with the lease.
      _redialTimer?.cancel();
      _connectFallbackTimer?.cancel();
      _redials = 0;
      _reconnecting = false;
      _gaveUp = false;
      _shotTimer?.cancel();
      _shotTimer = null;
      _ensureControl();
    }
    setState(() {});
  }

  int _shotErrors = 0;

  bool get _appBackgrounded {
    final life = WidgetsBinding.instance.lifecycleState;
    // On desktop/web, losing window focus sets `inactive` — keep polling for second-monitor viewers.
    return life == AppLifecycleState.paused ||
        life == AppLifecycleState.hidden ||
        life == AppLifecycleState.detached;
  }

  /// Networks that block WebRTC still see the screen: serial polling with backoff on errors and
  /// paused while backgrounded, so fallback never piles up requests (D-554).
  void _startFallback() {
    if (_shotTimer != null) return;
    _shotErrors = 0;
    _scheduleNextShot(const Duration(seconds: 1));
  }

  void _scheduleNextShot(Duration delay) {
    _shotTimer?.cancel();
    _shotTimer = Timer(delay, () async {
      if (!mounted || _disposed) return;
      final state = _conn?.state.value;
      if (state == null || state == LiveState.closed || state == LiveState.live) {
        _shotTimer = null;
        return;
      }
      if (_appBackgrounded) {
        _scheduleNextShot(const Duration(seconds: 5));
        return;
      }
      var ok = false;
      try {
        final png = await ref.read(backendProvider).screenshot(widget.computerId);
        if (mounted && png != null) {
          if (png.isNotEmpty) LivePreviewCache.put(widget.computerId, png);
          setState(() => _shot = png.isEmpty ? null : png);
          ok = true;
        }
      } catch (_) {
        // Back off on failure rather than hammering once a second (D-554).
      }
      final nextState = _conn?.state.value;
      if (!mounted ||
          _disposed ||
          nextState == null ||
          nextState == LiveState.live ||
          nextState == LiveState.closed) {
        _shotTimer = null;
        return;
      }
      if (ok) {
        _shotErrors = 0;
        // Every 2 s, not every second: a waking computer's screen view used up a person's whole
        // request budget at one a second and a sent message got a 429 (2026-11-24).
        _scheduleNextShot(const Duration(seconds: 2));
      } else {
        _shotErrors = (_shotErrors + 1).clamp(1, 5);
        final secs = (1 << _shotErrors).clamp(2, 30);
        _scheduleNextShot(Duration(seconds: secs));
      }
    });
  }

  Future<void> _refreshLease() async {
    try {
      final l = await ref.read(backendProvider).lease(widget.computerId);
      if (mounted) setState(() => _lease = l);
      _ensureControl();
    } catch (_) {}
  }

  /// Holding the lease means this view should have the input seat. Asked again whenever it isn't:
  /// the lease can arrive after the stream connects, and a request made while another view of
  /// ours still held the seat (the side panel, just before going full screen) is refused once.
  void _ensureControl() {
    final conn = _conn;
    if (_disposed || conn == null || _lease?.you != true || conn.isHost.value) return;
    if (conn.state.value == LiveState.closed || conn.state.value == LiveState.fallback) return;
    conn.requestControl();
  }

  /// Renews our lease while we are giving input; 15 minutes without input lets it lapse.
  Future<void> _tickLease() async {
    if (_lease?.you == true && DateTime.now().difference(_lastInput) < const Duration(minutes: 14)) {
      try {
        final l = await ref.read(backendProvider).takeLease(widget.computerId, allowShell: _allowShell);
        if (mounted) setState(() => _lease = l);
        _ensureControl();
        return;
      } catch (_) {}
    }
    await _refreshLease();
  }

  Future<void> _takeControl() async {
    // Controlling a computer (its signed-in sites, its files) asks to unlock again (D-375). On
    // Windows that's never Windows Hello, whose prompt locked the whole app (build 128, N-W1).
    if (!await confirmIdentity(context, ref, action: 'take_control') || !mounted) return;
    setState(() => _busy = true);
    final l = await runGuarded(context, () => ref.read(backendProvider).takeLease(widget.computerId));
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (l != null) _lease = l;
    });
    if (l != null) {
      Haptic.tap();
      Analytics.log('live_control_action', {
        'surface': 'vm_live',
        'placement': widget.embedded ? 'panel' : 'full',
        'action': 'take_control',
      });
      _lastInput = DateTime.now();
      _conn?.requestControl();
      _focus.requestFocus();
      // Said once, as control starts, over the top of the screen: it doesn't stay, and it doesn't
      // cover the tools the person is about to use.
      _showNote(null);
    }
  }

  void _showNote(String? text) {
    setState(() {
      _privacyNote = true;
      _noteText = text;
    });
    _privacyTimer?.cancel();
    _privacyTimer = Timer(const Duration(seconds: 6), () => _refreshWith(() => _privacyNote = false));
  }

  /// Whether bots may keep using shell and file tools while we have the screen. Off unless the
  /// person turns it on: from a terminal a bot could look at the screen.
  bool get _allowShell => _lease?.you == true && (_lease?.allowShell ?? false);

  Future<void> _toggleShell() async {
    final on = !_allowShell;
    final text = on ? context.l10n.liveShellOnNote : context.l10n.liveShellOffNote;
    setState(() => _busy = true);
    final l = await runGuarded(context, () => ref.read(backendProvider).takeLease(widget.computerId, allowShell: on));
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (l != null) _lease = l;
    });
    if (l != null) {
      _lastInput = DateTime.now();
      _showNote(text);
    }
  }

  Future<void> _handBack() async {
    final text = await showAdaptiveSheet<String>(context: context, builder: (_) => const _HandBackDialog());
    if (text == null || !mounted) return;
    if (_teach != null) await _stopTeach();
    if (!mounted) return;
    _conn?.releaseControl();
    final l = await runGuarded(context, () => ref.read(backendProvider).releaseLease(widget.computerId, note: text.isEmpty ? null : text));
    if (mounted && l != null) {
      Haptic.confirm();
      Analytics.log('live_control_action', {
        'surface': 'vm_live',
        'placement': widget.embedded ? 'panel' : 'full',
        'action': 'hand_back',
      });
      setState(() => _lease = l);
    }
  }

  bool get _controlling =>
      _lease?.you == true &&
      (_conn?.isHost.value ?? false) &&
      _conn?.state.value == LiveState.live;

  // --- quick actions -------------------------------------------------------

  void _keyCombo(int modifier, int key) {
    _send(NekoInput.key(modifier, down: true));
    _send(NekoInput.key(key, down: true));
    _send(NekoInput.key(key, down: false));
    _send(NekoInput.key(modifier, down: false));
  }

  // --- keyboard bar ----------------------------------------------------------

  /// One tap of [sym] on the computer, from the bar above the phone keyboard.
  void _barKey(String name, int sym) {
    if (!_controlling) return;
    Analytics.log('live_keyboard_key', {'key': name});
    _send(NekoInput.key(sym, down: true));
    _send(NekoInput.key(sym, down: false));
  }

  /// The keys a phone keyboard lacks, riding just above it while it is open. The screen itself
  /// stays put under the keyboard (these Scaffolds don't resize for it), so whatever you tapped
  /// to type into keeps its place instead of sliding up and out of view. Null while the
  /// keyboard is closed or you aren't in control.
  Widget? _keyboardBar(BuildContext context) {
    if (MediaQuery.viewInsetsOf(context).bottom <= 0 || !_controlling || !_typingFocus.hasFocus) return null;
    return Material(
      key: const Key('liveKeyboardBar'),
      color: Colors.black.withValues(alpha: 0.72),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            const SizedBox(width: AppSpace.xs),
            _KeyCap(key: const Key('liveKeyEsc'), label: 'Esc', onPressed: () => _barKey('escape', 0xff1b)), // l10n-ok: key cap name, same on every keyboard
            _KeyCap(key: const Key('liveKeyTab'), label: 'Tab', onPressed: () => _barKey('tab', 0xff09)), // l10n-ok: key cap name, same on every keyboard
            _KeyCap(key: const Key('liveKeyLeft'), icon: LucideIcons.arrowLeft, onPressed: () => _barKey('left', 0xff51)),
            _KeyCap(key: const Key('liveKeyRight'), icon: LucideIcons.arrowRight, onPressed: () => _barKey('right', 0xff53)),
            _KeyCap(
              key: const Key('liveKeyPaste'),
              icon: LucideIcons.clipboardPaste,
              tooltip: context.l10n.livePasteToComputer,
              onPressed: () {
                Analytics.log('live_keyboard_key', {'key': 'paste'});
                unawaited(_paste());
              },
            ),
            const Spacer(),
            _KeyCap(
              key: const Key('liveKeyHide'),
              icon: LucideIcons.keyboardOff,
              tooltip: context.l10n.showKeyboard,
              onPressed: () {
                Analytics.log('live_keyboard_key', {'key': 'hide'});
                _typingFocus.unfocus();
              },
            ),
            const SizedBox(width: AppSpace.xs),
          ],
        ),
      ),
    );
  }

  /// Native VM browser navigation controls handled server-side so Chromium launches or focuses
  /// cleanly even from a blank desktop and without clipboard RTT races.
  void _browserAction(String action, {String? url}) {
    if (!_controlling) return;
    _lastInput = DateTime.now();
    UserActivity.instance.mark();
    _conn?.browserAction(action, url: url);
  }

  void _vmBrowserBack() => _browserAction('back');
  void _vmBrowserForward() => _browserAction('forward');
  void _vmBrowserReload() => _browserAction('reload');
  void _vmBrowserStop() => _browserAction('stop');
  void _vmBrowserClearData() => _browserAction('clear_data');

  Future<void> _vmBrowserGoToUrl() async {
    if (_conn == null || !_controlling) return;
    Analytics.log('live_control_action', {
      'surface': 'vm_live',
      'placement': widget.embedded ? 'panel' : 'full',
      'action': 'nav_bar',
    });
    final url = await showAdaptiveSheet<String>(
      context: context,
      builder: (_) => const _VmUrlSheet(),
    );
    if (url == null || url.trim().isEmpty || !mounted) return;
    final raw = url.trim();
    final target = raw.contains('://') ? raw : 'https://$raw';
    _browserAction('open', url: target);
  }

  /// This device's clipboard onto the computer's, then Ctrl+V there.
  Future<void> _paste() async {
    final conn = _conn;
    if (conn == null || !_controlling) return;
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text ?? '';
    if (!mounted) return;
    if (text.isEmpty) return showWarning(context, context.l10n.livePasteEmpty);
    conn.setClipboard(text);
    await Future<void>.delayed(const Duration(milliseconds: 150));
    _keyCombo(0xffe3, 0x76);
  }

  /// Ctrl+C on the computer, then what it copied onto this device's clipboard.
  Future<void> _copy() async {
    final conn = _conn;
    if (conn == null || !_controlling) return;
    final before = conn.remoteClipboard.value;
    final done = Completer<String?>();
    void changed() {
      if (!done.isCompleted && conn.remoteClipboard.value != before) done.complete(conn.remoteClipboard.value);
    }

    conn.remoteClipboard.addListener(changed);
    _keyCombo(0xffe3, 0x63);
    final text = await done.future.timeout(const Duration(milliseconds: 1500), onTimeout: () => null);
    conn.remoteClipboard.removeListener(changed);
    if (!mounted) return;
    if (text == null || text.isEmpty) return showWarning(context, context.l10n.liveNothingCopied);
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) showMessage(context, context.l10n.liveCopied);
  }

  /// A screenshot of the computer, saved or shared from this device.
  Future<void> _screenshot(BuildContext button) async {
    final origin = shareOrigin(button);
    final fetched = await runGuarded(context, () => ref.read(backendProvider).screenshot(widget.computerId));
    final png = (fetched == null || fetched.isEmpty) ? _shot : fetched;
    if (png == null || !mounted) return;
    final name = 'computer-${DateTime.now().toIso8601String().replaceAll(RegExp(r'[:.]'), '-')}.png';
    await shareFiles([XFile.fromData(png, name: name, mimeType: 'image/png')], names: [name], origin: origin);
  }

  // --- teach a task (D-120) -------------------------------------------------

  Future<void> _startTeach() async {
    final l10n = context.l10n;
    final computers = await ref.read(computersProvider.future).catchError((Object _) => const <Computer>[]);
    if (!mounted) return;
    var botId = computers.where((c) => c.id == widget.computerId).firstOrNull?.ownerBotId;
    if (botId == null) {
      final bots = await ref.read(botsProvider.future).catchError((Object _) => const <Bot>[]);
      if (!mounted) return;
      botId = (await showChoiceSheet<String>(
        context,
        icon: LucideIcons.graduationCap,
        title: l10n.teachWhichBot,
        choices: [
          for (final b in bots)
            Choice(key: Key('teachBot-${b.id}'), value: b.id, label: b.name, leading: BotAvatar(name: b.name, avatar: b.avatarUrl, size: 32, animate: false)),
        ],
      ))?.value;
      if (botId == null || !mounted) return;
    }
    final s = await runGuarded(context, () => ref.read(backendProvider).startTeach(widget.computerId, botId!));
    if (s == null || !mounted) return;
    setState(() {
      _teach = s;
      _lastStep = null;
      _recorder = TeachRecorder(_sendStep);
    });
  }

  /// Steps go one at a time, in order; losing control ends the recording.
  void _sendStep(AddTeachStepRequest step) {
    final s = _teach;
    if (s == null) return;
    _stepQueue = _stepQueue.then((_) async {
      try {
        final st = await ref.read(backendProvider).addTeachStep(s.id, step);
        if (mounted && _teach?.id == s.id) setState(() => _lastStep = st);
      } catch (e) {
        if (!mounted || _teach?.id != s.id) return;
        showError(context, e);
        setState(() {
          _recorder?.dispose();
          _recorder = null;
        });
      }
    });
  }

  Future<void> _stopTeach() async {
    final s = _teach;
    if (s == null) return;
    _recorder?.flush();
    await _stepQueue;
    if (!mounted) return;
    setState(() {
      _recorder?.dispose();
      _recorder = null;
      _teach = null;
      _lastStep = null;
    });
    final stopped = await runGuarded(context, () => ref.read(backendProvider).stopTeach(s.id));
    if (stopped != null && mounted) unawaited(GoRouter.maybeOf(context)?.pushOnce('/teach/${s.id}'));
  }

  Future<void> _markSecret(TeachStep st) async {
    final s = _teach;
    if (s == null) return;
    final name = await showAdaptiveSheet<String>(context: context, builder: (_) => const _SecretNameSheet());
    if (name == null || !mounted) return;
    final updated = await runGuarded(context, () => ref.read(backendProvider).markTeachSecret(s.id, st.seq, name));
    if (updated != null && mounted) setState(() => _lastStep = updated);
  }

  /// A Flutter key as a readable name for the recording.
  static String? _keyName(KeyEvent e) {
    final k = e.logicalKey;
    if ({LogicalKeyboardKey.shift, LogicalKeyboardKey.shiftLeft, LogicalKeyboardKey.shiftRight, LogicalKeyboardKey.control, LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.controlRight, LogicalKeyboardKey.alt, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.altRight, LogicalKeyboardKey.meta, LogicalKeyboardKey.metaLeft, LogicalKeyboardKey.metaRight}.contains(k)) return null;
    final mods = [
      if (HardwareKeyboard.instance.isControlPressed) 'Ctrl',
      if (HardwareKeyboard.instance.isMetaPressed) 'Cmd',
      if (HardwareKeyboard.instance.isAltPressed) 'Alt',
    ];
    final label = k.keyLabel.isEmpty ? k.debugName ?? '?' : k.keyLabel;
    return [...mods, label].join('+');
  }

  void _recordKey(KeyEvent e) {
    final r = _recorder;
    if (r == null || e is KeyUpEvent) return;
    final ch = e.character;
    final plain = !HardwareKeyboard.instance.isControlPressed && !HardwareKeyboard.instance.isMetaPressed;
    if (plain && ch != null && ch.isNotEmpty && ch.runes.every((c) => c >= 0x20 && c != 0x7f)) {
      r.char(ch);
    } else if (e.logicalKey == LogicalKeyboardKey.backspace) {
      r.backspace();
    } else {
      final name = _keyName(e);
      if (name != null) r.key(name);
    }
  }

  // --- input ---------------------------------------------------------------

  Offset? _toRemote(Offset local, Size box) {
    final size = _conn?.screenSize.value;
    if (size == null || box.width == 0) return null;
    return Offset(local.dx / box.width * size.width, local.dy / box.height * size.height);
  }

  void _send(Uint8List data) {
    _lastInput = DateTime.now();
    UserActivity.instance.mark();
    _conn?.send(data);
  }

  void _pointer(PointerEvent e, Size box, {bool? down}) {
    if (!_controlling) return;
    final p = _toRemote(e.localPosition, box);
    if (p == null) return;
    if (_padPointer.value != null) _padPointer.value = p;
    _send(NekoInput.move(p.dx.round(), p.dy.round()));
    if (down == null) return;
    final button = e.kind == PointerDeviceKind.mouse
        ? (e.buttons & kSecondaryMouseButton != 0 || (!down && _lastButton == 3) ? 3 : (e.buttons & kMiddleMouseButton != 0 ? 2 : 1))
        : (_rightClick ? 3 : 1);
    if (down) _lastButton = button;
    _send(NekoInput.button(down ? button : _lastButton, down: down));
    if (!down) _recorder?.click(p.dx.round(), p.dy.round(), button: _lastButton);
    if (!down && _rightClick) setState(() => _rightClick = false);
  }

  int _lastButton = 1;

  // Multi-touch guard for touch pointers: a 2-finger pinch-zoom in InteractiveViewer must never
  // send mouse-down + drag to the remote VM (which would select text across the page).
  final _activeTouches = <int>{};
  var _multiTouch = false;
  var _touchDownSent = false;
  Offset? _pendingTouchLocal;
  Offset? _pendingTouchRemote;
  Timer? _touchDownTimer;

  void _flushPendingTouchDown() {
    _touchDownTimer?.cancel();
    _touchDownTimer = null;
    if (_multiTouch || _touchDownSent || !_controlling) return;
    final p = _pendingTouchRemote;
    if (p == null) return;
    _pendingTouchLocal = null;
    _pendingTouchRemote = null;
    if (_padPointer.value != null) _padPointer.value = p;
    _send(NekoInput.move(p.dx.round(), p.dy.round()));
    final button = _rightClick ? 3 : 1;
    _lastButton = button;
    _send(NekoInput.button(button, down: true));
    _touchDownSent = true;
  }

  void _onSurfacePointerDown(PointerDownEvent e, Size s) {
    _focus.requestFocus();
    if (e.kind != PointerDeviceKind.touch) {
      _pointer(e, s, down: true);
      return;
    }
    _activeTouches.add(e.pointer);
    if (_activeTouches.length >= 2) {
      _multiTouch = true;
      _touchDownTimer?.cancel();
      _touchDownTimer = null;
      _pendingTouchLocal = null;
      _pendingTouchRemote = null;
      if (_touchDownSent) {
        _touchDownSent = false;
        _send(NekoInput.button(_lastButton, down: false));
      }
      return;
    }
    _multiTouch = false;
    _touchDownSent = false;
    if (!_controlling) return;
    final p = _toRemote(e.localPosition, s);
    if (p == null) return;
    _pendingTouchLocal = e.localPosition;
    _pendingTouchRemote = p;
    _touchDownTimer?.cancel();
    _touchDownTimer = Timer(const Duration(milliseconds: 90), _flushPendingTouchDown);
  }

  void _onSurfacePointerMove(PointerMoveEvent e, Size s) {
    if (e.kind != PointerDeviceKind.touch) {
      _pointer(e, s);
      return;
    }
    if (_multiTouch || _activeTouches.length >= 2) return;
    if (!_touchDownSent && _pendingTouchLocal != null) {
      if ((e.localPosition - _pendingTouchLocal!).distance < 10) return;
      _flushPendingTouchDown();
    }
    if (_touchDownSent) _pointer(e, s);
  }

  void _onSurfacePointerUp(PointerUpEvent e, Size s) {
    if (e.kind != PointerDeviceKind.touch) {
      _pointer(e, s, down: false);
      return;
    }
    _activeTouches.remove(e.pointer);
    if (_multiTouch) {
      if (_activeTouches.isEmpty) _multiTouch = false;
      return;
    }
    if (!_touchDownSent && _pendingTouchRemote != null) _flushPendingTouchDown();
    if (_touchDownSent) {
      _touchDownSent = false;
      _pointer(e, s, down: false);
    }
  }

  void _onSurfacePointerCancel(PointerCancelEvent e) {
    if (e.kind != PointerDeviceKind.touch) return;
    _activeTouches.remove(e.pointer);
    _touchDownTimer?.cancel();
    _touchDownTimer = null;
    _pendingTouchLocal = null;
    _pendingTouchRemote = null;
    if (_touchDownSent) {
      _touchDownSent = false;
      _send(NekoInput.button(_lastButton, down: false));
    }
    if (_activeTouches.isEmpty) _multiTouch = false;
  }

  // --- the trackpad (D-411): the lower half of a propped-up folding phone ---

  Size get _remoteSize => _conn?.screenSize.value ?? const Size(1280, 800);

  /// Shows the trackpad's pointer while the trackpad is on screen, and takes it away after.
  void _syncPad(bool on) {
    if (on == (_padPointer.value != null)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _padPointer.value = on ? _remoteSize.center(Offset.zero) : null;
    });
  }

  void _padMove(Offset delta) {
    if (!_controlling) return;
    final screen = _remoteSize;
    final at = _padPointer.value ?? screen.center(Offset.zero);
    // The pad is about half as wide as the computer's screen in its own pixels.
    final next = Offset(
      (at.dx + delta.dx * 2.2).clamp(0.0, screen.width - 1),
      (at.dy + delta.dy * 2.2).clamp(0.0, screen.height - 1),
    );
    _padPointer.value = next;
    _send(NekoInput.move(next.dx.round(), next.dy.round()));
  }

  void _padTap() {
    final at = _padPointer.value;
    if (!_controlling || at == null) return;
    final button = _rightClick ? 3 : 1;
    HapticsHelper.selection();
    _send(NekoInput.move(at.dx.round(), at.dy.round()));
    _send(NekoInput.button(button, down: true));
    _send(NekoInput.button(button, down: false));
    _recorder?.click(at.dx.round(), at.dy.round(), button: button);
    if (_rightClick) setState(() => _rightClick = false);
  }

  /// Two fingers: the page follows them, as on a laptop's trackpad.
  void _padScroll(Offset delta) {
    if (!_controlling) return;
    _padScrollCarry += delta / 14;
    final dx = _padScrollCarry.dx.truncate();
    final dy = _padScrollCarry.dy.truncate();
    if (dx == 0 && dy == 0) return;
    _padScrollCarry -= Offset(dx.toDouble(), dy.toDouble());
    _send(NekoInput.scroll(-dx, -dy));
    _recorder?.scroll(-dx, -dy);
  }

  KeyEventResult _key(FocusNode _, KeyEvent e) {
    if (!_controlling) return KeyEventResult.ignored;
    final sym = keysymFor(e.logicalKey, character: e.character);
    if (sym == null) return KeyEventResult.ignored;
    _send(NekoInput.key(sym, down: e is! KeyUpEvent));
    _recordKey(e);
    return KeyEventResult.handled;
  }

  /// Soft keyboard on phones: diff the hidden field and send key presses.
  void _onTyped(String value) {
    if (!_controlling) {
      _resetTyping();
      return;
    }
    if (value.length < _typed.length) {
      for (var i = 0; i < _typed.length - value.length; i++) {
        _recorder?.backspace();
        _send(NekoInput.key(0xff08, down: true));
        _send(NekoInput.key(0xff08, down: false));
      }
    } else {
      for (final ch in value.substring(_typed.length).runes) {
        if (ch == 0x200b) continue;
        final sym = ch == 10 ? 0xff0d : (ch < 0x100 ? ch : 0x01000000 | ch);
        ch == 10 ? _recorder?.key('Enter') : _recorder?.char(String.fromCharCode(ch));
        _send(NekoInput.key(sym, down: true));
        _send(NekoInput.key(sym, down: false));
      }
    }
    _typed = value;
    // After Return, or once the sentinel itself was deleted, start the buffer over.
    if (value.isEmpty || value.contains('\n') || value.length > 200) _resetTyping();
  }

  void _resetTyping() {
    _typed = _sentinel;
    _typing.value = const TextEditingValue(text: _sentinel, selection: TextSelection.collapsed(offset: 1));
  }

  // --- build ---------------------------------------------------------------

  /// Touch devices and phone-sized windows get the keyboard and right-click buttons; a mouse and a
  /// hardware keyboard don't need them.
  bool get _touch {
    final platform = Theme.of(context).platform;
    return platform == TargetPlatform.iOS || platform == TargetPlatform.android || AppBreakpoints.of(MediaQuery.sizeOf(context).width) == WindowSize.compact;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final conn = _conn;
    final state = _reconnecting ? LiveState.reconnecting : (conn?.state.value ?? (_error != null || _gaveUp ? LiveState.fallback : LiveState.connecting));
    final takeovers = ref.watch(takeoversProvider).value ?? const <TakeoverRequest>[];
    TakeoverRequest? takeover;
    for (final t in takeovers) {
      if (t.id == widget.takeoverId || (widget.takeoverId == null && t.computerId == widget.computerId)) takeover = t;
    }
    final holder = _holderLabel(context);
    final media = MediaQuery.of(context);
    // A phone on its side: the computer's screen gets all of it, the controls float on top.
    final immersive = !widget.embedded && media.size.height < 500 && media.size.width > media.size.height;
    final minimize = !widget.embedded && AppBreakpoints.of(media.size.width) != WindowSize.compact && Navigator.of(context).canPop();

    final fallbackHelp = _needsPlanAway ? l10n.liveAwayNeedsPlan : (_gaveUp ? l10n.liveDroppedHelp : null);
    final onRetry = _gaveUp && state == LiveState.fallback ? _retryLive : null;
    final status = _StatusChip(
      state: state,
      rtt: _rtt,
      holder: holder,
      onDark: immersive,
      fallbackHelp: fallbackHelp,
      onRetry: onRetry,
      asleep: widget.asleep,
      waking: widget.waking,
    );
    final more = _moreMenu(context, onDark: immersive);
    final banners = [
      if (takeover != null && _lease?.you != true) _TakeoverBanner(takeover: takeover, onDismiss: () => _dismissTakeover(takeover!)),
      if (_controlling && !widget.embedded)
        _VmBrowserBar(
          onBack: _vmBrowserBack,
          onForward: _vmBrowserForward,
          onReload: _vmBrowserReload,
          onStop: _vmBrowserStop,
          onUrl: _vmBrowserGoToUrl,
        ),
      if (_teach != null)
        _RecordingBanner(
          lastStep: _lastStep,
          recording: _recorder != null,
          onStop: _stopTeach,
          onMarkSecret: _lastStep != null && _lastStep!.kind == TeachStepKindEnum.type && _lastStep!.secretName == null ? () => _markSecret(_lastStep!) : null,
        ),
    ];
    final glowLook = widget.asleep || _powerPaused || _lease?.you == true
        ? AppBrowserGlow.off
        : (takeover != null
              ? AppBrowserGlow.waiting
              : (_botInControlId() != null ? AppBrowserGlow.driving : AppBrowserGlow.off));
    final canvas = AppBrowserDriveGlow(
      look: glowLook,
      semanticsLabel: _botInControlName() != null ? l10n.computerInUseBy(_botInControlName()!) : null,
      child: _canvas(
        context,
        conn: conn,
        state: state,
        hint: !immersive && !widget.embedded && AppBreakpoints.of(media.size.width) == WindowSize.compact,
        onDark: immersive,
      ),
    );
    final dock = LiveControlDock(floating: immersive, compact: widget.embedded, children: _dockChildren(context, holder: holder));
    final typing = _typingField();
    final keyBar = _keyboardBar(context);
    final keyInset = MediaQuery.viewInsetsOf(context).bottom;

    // A folding phone, partly folded (D-411): the computer's screen on one side of the fold and
    // everything you touch on the other. Propped up, that is a small laptop: the screen on top, a
    // trackpad, the keys and Hand Back under the hand.
    final divided = !widget.embedded && FoldSplit.dividing(context);
    _syncPad(divided && _controlling);
    if (divided) {
      return Scaffold(
        body: FoldSplit(
          whole: const SizedBox.shrink(),
          first: ColoredBox(
            color: context.colorScheme.surfaceContainerLow,
            child: SafeArea(child: canvas),
          ),
          second: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.sm, AppSpace.xs, AppSpace.xs, AppSpace.xs),
                  child: Row(
                    children: [
                      HeaderIconButton(
                        icon: LucideIcons.arrowLeftDir,
                        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(width: AppSpace.xs),
                      // Half a screen held like a book is narrow: the dot says it, a tap the rest.
                      if (FoldInfo.of(context).foldVertical)
                        _StatusChip(state: state, rtt: _rtt, holder: holder, onDark: false, dotOnly: true, fallbackHelp: fallbackHelp, onRetry: onRetry)
                      else
                        Flexible(child: status),
                      const Spacer(),
                      more,
                    ],
                  ),
                ),
                for (final b in banners)
                  Padding(padding: const EdgeInsets.fromLTRB(AppSpace.sm, 0, AppSpace.sm, AppSpace.xs), child: b),
                Expanded(
                  child: _Trackpad(
                    enabled: _controlling,
                    hint: _controlling ? l10n.trackpadHint : l10n.trackpadTakeControl,
                    onMove: _padMove,
                    onScroll: _padScroll,
                    onTap: _padTap,
                  ),
                ),
                dock,
                typing,
              ],
            ),
          ),
        ),
      );
    }

    final screen = conn?.screenSize.value ?? const Size(1280, 800);
    final rail = (media.size.width - media.size.height * screen.width / screen.height) / 2;
    if (immersive && rail >= 72) {
      // The rails follow the reading direction; their SafeArea sides are physical, so they swap too.
      final rtl = Directionality.of(context) == TextDirection.rtl;
      return Scaffold(
        backgroundColor: Colors.black,
        // The phone keyboard covers the screen rather than pushing it up (see _keyboardBar).
        resizeToAvoidBottomInset: false,
        body: Stack(
          fit: StackFit.expand,
          children: [
            canvas,
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              width: rail,
              child: SafeArea(
                left: !rtl,
                right: rtl,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpace.sm),
                  child: Column(
                    children: [
                      _GlassButton(tooltip: MaterialLocalizations.of(context).backButtonTooltip, icon: LucideIcons.arrowLeftDir, onPressed: () => Navigator.of(context).maybePop()),
                      const SizedBox(height: AppSpace.xs),
                      more,
                      const Spacer(),
                      _StatusChip(state: state, rtt: _rtt, holder: holder, onDark: true, dotOnly: true, fallbackHelp: fallbackHelp, onRetry: onRetry),
                    ],
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              end: 0,
              top: 0,
              bottom: 0,
              width: rail,
              child: SafeArea(
                left: rtl,
                right: !rtl,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpace.sm),
                  child: _RailColumn(children: _railChildren(context)),
                ),
              ),
            ),
            if (banners.isNotEmpty)
              Positioned(
                left: rail,
                right: rail,
                top: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpace.xs),
                    child: Column(children: [for (final b in banners) Padding(padding: const EdgeInsets.only(bottom: AppSpace.xs), child: b)]),
                  ),
                ),
              ),
            Positioned(left: 0, bottom: 0, child: typing),
            if (keyBar != null) Positioned(left: 0, right: 0, bottom: keyInset, child: keyBar),
          ],
        ),
      );
    }

    final compactScreen = AppBreakpoints.of(media.size.width) == WindowSize.compact;
    final computerForTray = !widget.embedded
        ? (ref.watch(computersProvider).value ?? const <Computer>[])
            .where((c) => c.id == widget.computerId)
            .firstOrNull
        : null;
    final trayBotId = !widget.embedded
        ? (_botInControlId() ?? widget.botId ?? computerForTray?.ownerBotId ?? computerForTray?.inUseBy?.botId)
        : null;

    if (immersive) {
      return Scaffold(
        backgroundColor: Colors.black,
        resizeToAvoidBottomInset: false,
        body: Stack(
          fit: StackFit.expand,
          children: [
            canvas,
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpace.xs),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _GlassButton(tooltip: MaterialLocalizations.of(context).backButtonTooltip, icon: LucideIcons.arrowLeftDir, onPressed: () => Navigator.of(context).maybePop()),
                        const SizedBox(width: AppSpace.xs),
                        status,
                        const Spacer(),
                        more,
                      ],
                    ),
                    for (final b in banners) Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 560), child: Padding(padding: const EdgeInsets.only(top: AppSpace.xs), child: b))),
                    const Spacer(),
                    if (trayBotId != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpace.xs),
                        child: Center(
                          child: LiveActivityImmersivePill(
                            botId: trayBotId,
                            computerId: widget.computerId,
                            controlling: _controlling,
                            onTakeControl: () => unawaited(_takeControl()),
                          ),
                        ),
                      ),
                    Center(child: dock),
                  ],
                ),
              ),
            ),
            Positioned(left: 0, bottom: 0, child: typing),
            if (keyBar != null) Positioned(left: 0, right: 0, bottom: keyInset, child: keyBar),
          ],
        ),
      );
    }

    final gutter = widget.embedded ? AppSpace.sm : AppSpace.gutter;
    final page = Column(
      children: [
        if (widget.embedded)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(gutter, AppSpace.xs, AppSpace.xxs, AppSpace.xs),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      status,
                      if (_meter != null) ...[
                        const SizedBox(width: AppSpace.xs),
                        Flexible(child: LiveCostPill.stream(_meter!)),
                      ],
                    ],
                  ),
                ),
                more,
                if (widget.onExpand != null)
                  IconButton(
                    key: const Key('liveExpand'),
                    tooltip: l10n.liveExpand,
                    // Hand off the live WebRTC connection synchronously into LiveConnectionPool
                    // BEFORE pushing full-screen so full-screen reattaches on frame 0 with no
                    // 3-5s "Connecting" redial (the embedded widget's dispose runs a frame later).
                    onPressed: () {
                      Analytics.log('live_focus_toggled', {'surface': 'vm_live', 'expanded': true});
                      if (!_parkForHandoff()) _conn?.releaseControl();
                      widget.onExpand!();
                    },
                    icon: const Icon(LucideIcons.maximize2, size: 18)),
              ],
            ),
          ),
        for (final b in banners) Padding(padding: EdgeInsets.fromLTRB(gutter, 0, gutter, AppSpace.xs), child: b),
        Expanded(child: canvas),
        if (!widget.embedded && trayBotId != null)
          LiveActivityTray(
            botId: trayBotId,
            computerId: widget.computerId,
            controlling: _controlling,
            surface: 'vm_live',
            layout: compactScreen ? 'compact' : 'focus',
            showTakeoverStrip: takeover == null,
            onTakeControl: () => unawaited(_takeControl()),
          ),
        dock,
        typing,
      ],
    );
    if (widget.embedded) return Material(type: MaterialType.transparency, child: page);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _parkForHandoff();
      },
      child: Scaffold(
        // The phone keyboard covers the screen rather than shrinking it and sliding the picture up;
        // the key bar rides above the keyboard instead (see _keyboardBar).
        resizeToAvoidBottomInset: false,
        appBar: ShellHeader(
          title: l10n.liveView,
          actions: [
            // In an iPhone Duo's side strip (D-411) there is room for the dot, not the words; a
            // tap on it says the rest.
            if (StripSlot.of(context) != null)
              _StatusChip(state: state, rtt: _rtt, holder: holder, onDark: false, dotOnly: true, fallbackHelp: fallbackHelp, onRetry: onRetry)
            else ...[
              if (_meter != null)
                Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Center(child: LiveCostPill.stream(_meter!))),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Center(child: status)),
            ],
            if (minimize)
              HeaderIconButton(
                key: const Key('liveMinimize'),
                tooltip: l10n.liveMinimize,
                icon: LucideIcons.minimize2,
                onPressed: () {
                  Analytics.log('live_focus_toggled', {'surface': 'vm_live', 'expanded': false});
                  _parkForHandoff();
                  Navigator.of(context).maybePop();
                },
              ),
            more,
          ],
        ),
        // Always a Stack, so the video isn't rebuilt from scratch when the keyboard comes and goes.
        body: Stack(
          children: [
            Positioned.fill(child: page),
            if (keyBar != null) Positioned(left: 0, right: 0, bottom: keyInset, child: keyBar),
          ],
        ),
      ),
    );
  }

  Future<void> _dismissTakeover(TakeoverRequest t) async {
    await runGuarded(context, () => ref.read(backendProvider).dismissTakeover(t.id));
    ref.invalidate(takeoversProvider);
  }

  /// Who has the screen, by name. The server names the bot whose working run drives it (D-617);
  /// with no such run nobody does, so it says Watching rather than a nameless "Bot in control"
  /// (the customer's build 117 round, check 33).
  String _holderLabel(BuildContext context) {
    final l10n = context.l10n;
    final lease = _lease;
    if (lease == null) return l10n.liveWatching;
    if (lease.you) return l10n.youAreInControl;
    if (lease.holderType == LeaseHolderTypeEnum.user) return l10n.someoneElseInControl;
    final name = _botInControlName();
    return name == null ? l10n.liveWatching : l10n.computerInUseBy(name);
  }

  /// The bot whose run drives the screen, from the lease or, while that catches up, the computer's
  /// `in_use_by`. Never the chat's own bot by default: on a team computer that is often the wrong one.
  String? _botInControlId() {
    if (_lease == null || _lease!.holderType != LeaseHolderTypeEnum.bot) return null;
    final computer = (ref.watch(computersProvider).value ?? const <Computer>[]).where((c) => c.id == widget.computerId).firstOrNull;
    return _lease!.holderId ?? computer?.inUseBy?.botId;
  }

  String? _botInControlName() {
    final id = _botInControlId();
    if (id == null) return null;
    final bot = ref.watch(botProvider(id));
    if (bot != null) return bot.name;
    final computer = (ref.watch(computersProvider).value ?? const <Computer>[]).where((c) => c.id == widget.computerId).firstOrNull;
    return computer?.inUseBy?.botId == id ? computer!.inUseBy!.botName : null;
  }

  /// The bot in control, for its face in the dock.
  Bot? _botInControl() {
    final id = _botInControlId();
    return id == null ? null : ref.watch(botProvider(id));
  }

  /// Back to browser-only (headless) from the live view itself. The live view ends with the
  /// desktop, so the full-screen view closes; in the side panel the Screen tab takes over.
  Future<void> _switchToBrowserOnly(Computer computer) async {
    final done = await switchComputerProfile(context, ref, computer, toDesktop: false);
    if (done && mounted && !widget.embedded) await Navigator.of(context).maybePop();
  }

  /// What waits behind ⋯: things done now and then, so the dock keeps to what's used all the time.
  Widget _moreMenu(BuildContext context, {required bool onDark}) {
    final l10n = context.l10n;
    final canTeach = _lease?.you == true && _teach == null;
    // A newer system waiting (D-360): applied from here too, never pushed on the person.
    final computer = (ref.watch(computersProvider).value ?? const <Computer>[]).where((c) => c.id == widget.computerId).firstOrNull;
    final canUpdate = computer != null && computerUpdateWaiting(computer);
    final canGoHeadless = computer != null && computer.profile == ComputerProfileEnum.desktop && computer.kind != ComputerKindEnum.local;
    return Builder(
      builder: (button) => PopupMenuButton<String>(
        key: const Key('liveMore'),
        tooltip: l10n.liveMore,
        position: PopupMenuPosition.under,
        onSelected: (v) => switch (v) {
          'screenshot' => _screenshot(button),
          'clearBrowserData' => _vmBrowserClearData(),
          'teach' => _startTeach(),
          'update' when computer != null => confirmComputerUpdate(context, ref, computer),
          'browserOnly' when computer != null => _switchToBrowserOnly(computer),
          _ => null,
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            key: const Key('liveScreenshot'),
            value: 'screenshot',
            child: ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(LucideIcons.camera, size: 20), title: Text(l10n.liveSaveScreenshot)),
          ),
          if (_controlling)
            PopupMenuItem(
              key: const Key('liveClearBrowserData'),
              value: 'clearBrowserData',
              child: ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(LucideIcons.eraser, size: 20), title: Text(l10n.liveClearBrowserData)),
            ),
          if (canTeach)
            PopupMenuItem(
              key: const Key('teachStart'),
              value: 'teach',
              child: ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(LucideIcons.graduationCap, size: 20), title: Text(l10n.teachTask)),
            ),
          if (canUpdate)
            PopupMenuItem(
              key: const Key('liveUpdateComputer'),
              value: 'update',
              child: ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(LucideIcons.download, size: 20), title: Text(l10n.computerUpdateMenu)),
            ),
          if (canGoHeadless)
            PopupMenuItem(
              key: const Key('liveSwitchToBrowserOnly'),
              value: 'browserOnly',
              child: ListTile(dense: true, contentPadding: EdgeInsets.zero, leading: const Icon(LucideIcons.globe, size: 20), title: Text(l10n.switchToBrowserOnly)),
            ),
        ],
        child: ExcludeSemantics(child: IgnorePointer(child: onDark ? _GlassButton(tooltip: l10n.liveMore, icon: LucideIcons.ellipsis, onPressed: () {}) : HeaderIconButton(tooltip: l10n.liveMore, icon: LucideIcons.ellipsis, onPressed: () {}))),
      ),
    );
  }

  /// Watching: who has the screen, and Take Control. In control: the tools a finger needs (keyboard,
  /// right-click, paste, copy) and Hand Back.
  List<Widget> _dockChildren(BuildContext context, {required String holder}) {
    final l10n = context.l10n;
    if (widget.asleep) {
      return [
        Icon(LucideIcons.moon, size: 18, color: context.colorScheme.onSurfaceVariant),
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: Text(
            widget.waking ? l10n.stateStarting : l10n.stateSleeping,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: AppSpace.sm),
        GlowButton.icon(
          key: const Key('takeControl'),
          onPressed: null,
          icon: const Icon(LucideIcons.hand, size: 17),
          label: Text(l10n.takeControl),
        ),
      ];
    }
    if (_lease?.you != true) {
      final someoneElse = _lease?.holderType == LeaseHolderTypeEnum.user;
      return [
        switch (_botInControl()) {
          final b? => BotAvatar(name: b.name, avatar: b.avatarUrl, size: 20, animate: false),
          null => Icon(someoneElse ? LucideIcons.user : (_botInControlId() == null ? LucideIcons.eye : LucideIcons.bot), size: 18, color: context.colorScheme.onSurfaceVariant),
        },
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: _botInControlId() != null
              ? Shimmer(
                  color: context.colorScheme.onSurface,
                  band: 0.35,
                  duration: const Duration(milliseconds: 1100),
                  child: Text(
                    holder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
              : Text(holder, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ),
        const SizedBox(width: AppSpace.sm),
        GlowButton.icon(
          key: const Key('takeControl'),
          onPressed: _busy || someoneElse ? null : _takeControl,
          icon: const Icon(LucideIcons.hand, size: 17),
          label: Text(l10n.takeControl),
        ),
      ];
    }
    final wide = AppBreakpoints.of(MediaQuery.sizeOf(context).width) != WindowSize.compact && !widget.embedded;
    final handBack = FilledButton.tonalIcon(
      key: const Key('handBack'),
      onPressed: _handBack,
      style: wide
          ? null
          : FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              visualDensity: VisualDensity.compact,
            ),
      icon: const Icon(LucideIcons.undo2Dir, size: 17),
      label: Text(l10n.handBack, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    return [
      if (wide) const Spacer(),
      if (_touch) ...[
        _DockButton(key: const Key('liveKeyboard'), icon: LucideIcons.keyboard, tooltip: l10n.showKeyboard, compact: !wide, onPressed: _controlling ? () => _typingFocus.requestFocus() : null),
        _DockButton(
          key: const Key('liveRightClick'),
          icon: LucideIcons.mousePointerClick,
          tooltip: l10n.rightClickNextTap,
          selected: _rightClick,
          compact: !wide,
          onPressed: _controlling ? () => setState(() => _rightClick = !_rightClick) : null,
        ),
      ],
      _DockButton(key: const Key('livePaste'), icon: LucideIcons.clipboardPaste, tooltip: l10n.livePasteToComputer, compact: !wide, onPressed: _controlling ? _paste : null),
      _DockButton(key: const Key('liveCopy'), icon: LucideIcons.copy, tooltip: l10n.liveCopyFromComputer, compact: !wide, onPressed: _controlling ? _copy : null),
      _DockButton(
        key: const Key('liveShell'),
        icon: LucideIcons.squareTerminal,
        tooltip: _allowShell ? l10n.liveShellOffTooltip : l10n.liveShellOnTooltip,
        selected: _allowShell,
        compact: !wide,
        onPressed: _busy ? null : _toggleShell,
      ),
      if (wide) const SizedBox(width: AppSpace.lg) else const SizedBox(width: AppSpace.xxs),
      if (wide) handBack else Expanded(child: Align(alignment: AlignmentDirectional.centerEnd, child: handBack)),
      if (wide) const Spacer(),
    ];
  }

  /// The right-hand bar on a phone held sideways: the same tools as the dock, stacked, with the
  /// main action at the bottom under the thumb.
  List<Widget> _railChildren(BuildContext context) {
    final l10n = context.l10n;
    if (_lease?.you != true) {
      final someoneElse = _lease?.holderType == LeaseHolderTypeEnum.user;
      return [
        const Spacer(),
        _RailAction(
          key: const Key('takeControl'),
          icon: LucideIcons.mousePointer2,
          label: l10n.takeControl,
          primary: true,
          onPressed: _busy || someoneElse ? null : _takeControl,
        ),
      ];
    }
    return [
      if (_touch) ...[
        _DockButton(key: const Key('liveKeyboard'), icon: LucideIcons.keyboard, tooltip: l10n.showKeyboard, onDark: true, onPressed: _controlling ? () => _typingFocus.requestFocus() : null),
        _DockButton(
          key: const Key('liveRightClick'),
          icon: LucideIcons.mousePointerClick,
          tooltip: l10n.rightClickNextTap,
          selected: _rightClick,
          onDark: true,
          onPressed: _controlling ? () => setState(() => _rightClick = !_rightClick) : null,
        ),
      ],
      _DockButton(key: const Key('livePaste'), icon: LucideIcons.clipboardPaste, tooltip: l10n.livePasteToComputer, onDark: true, onPressed: _controlling ? _paste : null),
      _DockButton(key: const Key('liveCopy'), icon: LucideIcons.copy, tooltip: l10n.liveCopyFromComputer, onDark: true, onPressed: _controlling ? _copy : null),
      _DockButton(
        key: const Key('liveShell'),
        icon: LucideIcons.squareTerminal,
        tooltip: _allowShell ? l10n.liveShellOffTooltip : l10n.liveShellOnTooltip,
        selected: _allowShell,
        onDark: true,
        onPressed: _busy ? null : _toggleShell,
      ),
      const Spacer(),
      _RailAction(key: const Key('handBack'), icon: LucideIcons.undo2Dir, label: l10n.handBack, onPressed: _handBack),
    ];
  }

  /// The computer's screen, pinch to zoom; touches and keys go to the computer while you have
  /// control. Follows the app theme unless [onDark] is set (immersive landscape mode).
  Widget _canvas(BuildContext context, {required LiveConnection? conn, required LiveState state, required bool hint, required bool onDark}) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final isDarkSurface = onDark || scheme.brightness == Brightness.dark;
    final canvasBg = onDark ? Colors.black : scheme.surfaceContainerLow;
    final mutedText = onDark ? Colors.white70 : scheme.onSurfaceVariant;
    final subtleText = onDark ? Colors.white54 : scheme.onSurfaceVariant;
    final subtleIcon = onDark ? Colors.white38 : scheme.onSurfaceVariant.withValues(alpha: 0.7);
    final size = conn?.screenSize.value ?? const Size(1280, 800);
    final renderer = conn?.renderer;
    final hasLiveVideo = state == LiveState.live && renderer != null && (renderer.videoWidth > 0 || conn?.screenSize.value != null);
    final preview = _shot == null
        ? Center(child: Text(state == LiveState.reconnecting ? l10n.liveReconnecting : l10n.connectingLive, style: TextStyle(color: mutedText)))
        : Stack(
            fit: StackFit.expand,
            children: [
              Image(image: _frames.track(MemoryImage(_shot!)), gaplessPlayback: true, fit: BoxFit.contain),
              if (state == LiveState.connecting || state == LiveState.reconnecting)
                Positioned(
                  top: AppSpace.sm,
                  right: AppSpace.sm,
                  child: IgnorePointer(
                    child: Container(
                      key: const Key('liveViewConnectingPill'),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 10,
                            height: 10,
                            child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.white70),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            state == LiveState.reconnecting ? l10n.liveReconnecting : l10n.connectingLive,
                            style: context.textTheme.labelSmall?.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
    final video = state == LiveState.fallback || state == LiveState.reconnecting || renderer == null
        ? preview
        : Stack(
            fit: StackFit.expand,
            children: [
              if (!hasLiveVideo || _shot != null) preview,
              RTCVideoView(renderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain),
            ],
          );
    if (widget.asleep) {
      return ColoredBox(
        color: canvasBg,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_shot != null)
              Opacity(
                opacity: isDarkSurface ? 0.35 : 0.18,
                child: Image(image: _frames.track(MemoryImage(_shot!)), gaplessPlayback: true, fit: BoxFit.contain),
              ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpace.lg),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.liveViewWakesHelp,
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(color: mutedText, height: 1.45),
                      ),
                      const SizedBox(height: AppSpace.md),
                      GlowButton.icon(
                        key: const Key('openLiveView'),
                        onPressed: widget.waking ? null : widget.onWake,
                        icon: widget.waking
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(LucideIcons.sunrise, size: 18),
                        label: Text(widget.waking ? l10n.stateStarting : l10n.wakeAndWatch),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
    if (_powerPaused) return _PausedToSavePower(onResume: _resume);
    return ColoredBox(
      color: canvasBg,
      child: LayoutBuilder(
        builder: (context, area) {
          // Room left under the screen on a phone held upright: say it gets bigger sideways.
          final screenHeight = area.maxWidth * size.height / size.width;
          final showHint = hint && area.maxHeight - screenHeight > 160;
          return Stack(
            fit: StackFit.expand,
            children: [
              Focus(
                focusNode: _focus,
                onKeyEvent: _key,
                child: InteractiveViewer(
                  transformationController: _transform,
                  minScale: 1,
                  maxScale: 5,
                  panEnabled: !_controlling,
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: size.width / size.height,
                      child: LayoutBuilder(
                        builder: (context, box) {
                          final s = Size(box.maxWidth, box.maxHeight);
                          return Listener(
                            key: const Key('liveSurface'),
                            onPointerHover: (e) => _pointer(e, s),
                            onPointerMove: (e) => _onSurfacePointerMove(e, s),
                            onPointerDown: (e) => _onSurfacePointerDown(e, s),
                            onPointerUp: (e) => _onSurfacePointerUp(e, s),
                            onPointerCancel: _onSurfacePointerCancel,
                            onPointerSignal: (e) {
                              if (e is PointerScrollEvent && _controlling) {
                                _send(NekoInput.scroll((e.scrollDelta.dx / 20).round(), (e.scrollDelta.dy / 20).round()));
                                _recorder?.scroll((e.scrollDelta.dx / 20).round(), (e.scrollDelta.dy / 20).round());
                              }
                            },
                            child: ValueListenableBuilder<Offset?>(
                              valueListenable: _padPointer,
                              // The bot's cursor (BOT-CURSOR-PLAN) over the picture, until the person
                              // takes the screen and has a pointer of their own.
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  video,
                                  ScreenCursor(
                                    computerId: widget.computerId,
                                    botId: widget.botId,
                                    ownerBot: true,
                                    fit: BotCursorFits.fill,
                                    size: BotCursorSize.large,
                                    named: true,
                                    visible: _lease?.you != true,
                                  ),
                                ],
                              ),
                              builder: (context, at, video) => at == null
                                  ? video!
                                  : Stack(
                                      fit: StackFit.expand,
                                      clipBehavior: Clip.none,
                                      children: [
                                        video!,
                                        Positioned(
                                          left: at.dx / size.width * s.width,
                                          top: at.dy / size.height * s.height,
                                          child: const IgnorePointer(child: _PadPointer()),
                                        ),
                                      ],
                                    ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: AppSpace.gutter,
                right: AppSpace.gutter,
                top: AppSpace.sm,
                child: IgnorePointer(
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: _privacyNote && _lease?.you == true
                          ? Container(
                              key: const Key('livePrivacy'),
                              constraints: const BoxConstraints(maxWidth: 440),
                              padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 14, 8),
                              decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.72), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white24)),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(_noteText == null ? LucideIcons.lock : LucideIcons.squareTerminal, size: 16, color: Colors.white70),
                                  const SizedBox(width: AppSpace.xs),
                                  Flexible(child: Text(_noteText ?? l10n.takeoverPrivacy, style: context.textTheme.bodySmall?.copyWith(color: Colors.white, height: 1.35))),
                                ],
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
              if (showHint)
                Positioned(
                  left: AppSpace.gutter,
                  right: AppSpace.gutter,
                  bottom: AppSpace.lg,
                  child: IgnorePointer(
                    child: Row(
                      key: const Key('liveRotateHint'),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(LucideIcons.smartphone, size: 16, color: subtleIcon),
                        const SizedBox(width: AppSpace.xs),
                        Flexible(child: Text(l10n.liveRotateHint, textAlign: TextAlign.center, style: context.textTheme.bodySmall?.copyWith(color: subtleText))),
                      ],
                    ),
                  ),
                ),
              if (_stillWatching) _StillWatching(onKeepWatching: _keepWatching),
            ],
          );
        },
      ),
    );
  }

  /// Hidden field that brings up the phone keyboard. Multi-line, so the keyboard's Enter types
  /// Return on the computer instead of closing.
  Widget _typingField() => SizedBox(
    width: 1,
    height: 1,
    child: Opacity(
      opacity: 0,
      child: TextField(
        key: const Key('liveTyping'),
        focusNode: _typingFocus,
        controller: _typing,
        onChanged: _onTyped,
        autocorrect: false,
        enableSuggestions: false,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        maxLines: null,
      ),
    ),
  );
}

/// The trackpad under a propped-up folding phone's fold (D-411): one finger moves the pointer, two
/// scroll, a tap clicks. The dock's right-click button makes the next tap a right click, as it does
/// for a tap on the screen itself.
class _Trackpad extends StatelessWidget {
  const _Trackpad({required this.enabled, required this.hint, required this.onMove, required this.onScroll, required this.onTap});
  final bool enabled;
  final String hint;
  final ValueChanged<Offset> onMove;
  final ValueChanged<Offset> onScroll;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.sm, 0, AppSpace.sm, AppSpace.sm),
      child: Semantics(
        label: context.l10n.trackpad,
        hint: hint,
        child: GestureDetector(
          key: const Key('liveTrackpad'),
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? onTap : null,
          onScaleUpdate: enabled ? (d) => d.pointerCount >= 2 ? onScroll(d.focalPointDelta) : onMove(d.focalPointDelta) : null,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: context.appColors.hairline),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpace.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.mousePointer2, size: 22, color: scheme.onSurfaceVariant.withValues(alpha: enabled ? 0.55 : 0.35)),
                    const SizedBox(height: AppSpace.xs),
                    Text(
                      hint,
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant.withValues(alpha: 0.8)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The trackpad's pointer on the computer's screen: its tip is the spot a tap clicks.
class _PadPointer extends StatelessWidget {
  const _PadPointer();

  @override
  Widget build(BuildContext context) => const Icon(
    LucideIcons.mousePointer2,
    size: 22,
    color: Colors.white,
    shadows: [Shadow(color: Colors.black, blurRadius: 3), Shadow(color: Colors.black87, blurRadius: 1)],
  );
}

/// Live or Screenshots, and the round trip, in one pill. Tap it for what it means and who has the
/// screen.
class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.state,
    required this.rtt,
    required this.holder,
    this.onDark = false,
    this.dotOnly = false,
    this.fallbackHelp,
    this.onRetry,
    this.asleep = false,
    this.waking = false,
  });
  final LiveState state;

  /// Set once redialing a cut stream gave up (D-360): the chip offers Try again.
  final VoidCallback? onRetry;

  /// Why there are screenshots instead of video, when it isn't the network (default: it is).
  final String? fallbackHelp;
  final double? rtt;
  final String holder;
  final bool onDark;

  /// Just the dot in a round button (the narrow bar beside the screen); the words are in the tip.
  final bool dotOnly;
  final bool asleep;
  final bool waking;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final dot = asleep
        ? (waking ? colors.warning : context.colorScheme.outline)
        : switch (state) {
            LiveState.live => colors.positive,
            LiveState.fallback || LiveState.reconnecting => colors.warning,
            _ => context.colorScheme.outline,
          };
    final label = asleep
        ? (waking ? l10n.stateStarting : l10n.stateSleeping)
        : switch (state) {
            LiveState.live => l10n.live,
            LiveState.fallback => l10n.liveScreenshots,
            LiveState.closed => l10n.paused,
            LiveState.connecting => l10n.connectingLive,
            LiveState.reconnecting => l10n.liveReconnecting,
          };
    final text = onDark ? Colors.white : context.colorScheme.onSurface;
    final muted = onDark ? Colors.white70 : context.colorScheme.onSurfaceVariant;
    final style = context.textTheme.labelLarge?.copyWith(color: text, fontWeight: FontWeight.w700);
    final message = [
      if (dotOnly) [label, if (rtt != null && state == LiveState.live) l10n.latencyMs(rtt!.round())].join(' · '),
      if (state == LiveState.fallback) fallbackHelp ?? l10n.liveScreenshotsHelp,
      if (state == LiveState.reconnecting) l10n.liveReconnectingHelp,
      holder,
    ].join('\n');
    if (dotOnly) {
      // Given up on a cut stream: the dot itself is Try again; its words show on a long press.
      final retry = onRetry;
      return Tooltip(
        triggerMode: retry == null ? TooltipTriggerMode.tap : TooltipTriggerMode.longPress,
        showDuration: const Duration(seconds: 5),
        message: retry == null ? message : '$message\n${l10n.liveTryAgain}',
        child: GestureDetector(
          key: retry == null ? null : const Key('liveRetry'),
          onTap: retry,
          child: Container(
          key: const Key('liveStatus'),
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.55), shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
          child: _Pulse(color: dot, on: state == LiveState.live),
          ),
        ),
      );
    }
    return Tooltip(
      triggerMode: TooltipTriggerMode.tap,
      showDuration: const Duration(seconds: 5),
      message: message,
      child: Container(
        key: const Key('liveStatus'),
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: onDark ? Colors.black.withValues(alpha: 0.55) : context.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(17),
          border: onDark ? Border.all(color: Colors.white24) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Pulse(color: dot, on: state == LiveState.live),
            const SizedBox(width: 8),
            if (waking || (!asleep && (state == LiveState.connecting || state == LiveState.reconnecting)))
              Shimmer(
                color: text,
                band: 0.35,
                duration: const Duration(milliseconds: 1100),
                child: Text(label, style: style?.copyWith(color: muted)),
              )
            else
              Text(label, style: style),
            if (rtt != null && state == LiveState.live) ...[
              Text('  ·  ', style: style?.copyWith(color: muted)),
              Text(l10n.latencyMs(rtt!.round()), key: const Key('latency'), style: style?.copyWith(color: muted, fontWeight: FontWeight.w600, fontFeatures: const [FontFeature.tabularFigures()])),
            ],
            if (onRetry != null) ...[
              Text('  ·  ', style: style?.copyWith(color: muted)),
              GestureDetector(
                key: const Key('liveRetry'),
                onTap: onRetry,
                child: Text(l10n.liveTryAgain, style: style?.copyWith(color: onDark ? Colors.white : context.colorScheme.primary, decoration: TextDecoration.underline)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The status dot, with a soft halo while the video is live. Still on purpose: a looping
/// animation would redraw the page all the time it's open.
class _Pulse extends StatelessWidget {
  const _Pulse({required this.color, required this.on});
  final Color color;
  final bool on;

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: color,
      boxShadow: on ? [BoxShadow(color: color.withValues(alpha: 0.6), blurRadius: 6, spreadRadius: 1.5)] : null,
    ),
  );
}

/// A square tool in the dock; [selected] tints it (right-click armed).
typedef _DockButton = LiveDockToolButton;

/// The bar's tools at the top, its main action at the bottom; the tools scroll if a short screen
/// can't fit them all.
class _RailColumn extends StatelessWidget {
  const _RailColumn({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final split = children.indexWhere((w) => w is Spacer);
    final tools = split < 0 ? const <Widget>[] : children.sublist(0, split);
    final rest = split < 0 ? children : children.sublist(split + 1);
    return Column(
      children: [
        Expanded(child: SingleChildScrollView(child: Column(children: tools))),
        ...rest,
      ],
    );
  }
}

/// The main action in the bar beside the screen: a round button with its name under it.
class _RailAction extends StatelessWidget {
  const _RailAction({super.key, required this.icon, required this.label, required this.onPressed, this.primary = false});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onPressed,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primary ? scheme.primary : scheme.secondaryContainer,
                  boxShadow: primary ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.45), blurRadius: 18)] : null,
                ),
                child: Icon(icon, size: 22, color: primary ? scheme.onPrimary : scheme.onSecondaryContainer),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: context.textTheme.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700, height: 1.15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A round button over the video (phone held sideways).
class _GlassButton extends StatelessWidget {
  const _GlassButton({required this.tooltip, required this.icon, required this.onPressed});
  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    style: IconButton.styleFrom(
      fixedSize: const Size(40, 40),
      backgroundColor: Colors.black.withValues(alpha: 0.55),
      foregroundColor: Colors.white,
      side: const BorderSide(color: Colors.white24),
    ),
    icon: Icon(icon, size: 20),
  );
}

/// One key on the bar above the phone keyboard: a key name (Esc, Tab) or an icon.
class _KeyCap extends StatelessWidget {
  const _KeyCap({super.key, this.label, this.icon, this.tooltip, required this.onPressed});
  final String? label;
  final IconData? icon;
  final String? tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cap = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          minimumSize: const Size(44, 32),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          foregroundColor: Colors.white,
          backgroundColor: Colors.white.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: icon != null ? Icon(icon, size: 18) : Text(label ?? '', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ),
    );
    return tooltip == null ? cap : Tooltip(message: tooltip!, child: cap);
  }
}

/// A bot asking the person to step in, with its reason.
class _TakeoverBanner extends StatelessWidget {
  const _TakeoverBanner({required this.takeover, required this.onDismiss});
  final TakeoverRequest takeover;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final waiting = context.appColors.waiting;
    return Container(
      key: const Key('takeoverBanner'),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 6, 10),
      decoration: BoxDecoration(
        color: Color.alphaBlend(waiting.withValues(alpha: context.isDark ? 0.18 : 0.1), context.colorScheme.surface),
        borderRadius: BorderRadius.circular(AppRadius.row),
        border: Border.all(color: waiting.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.hand, size: 20, color: waiting),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Text(
              context.l10n.botAsksForHelp(takeover.reason),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodyMedium?.copyWith(height: 1.35),
            ),
          ),
          TextButton(onPressed: onDismiss, child: Text(context.l10n.dismiss)),
        ],
      ),
    );
  }
}

/// "Still watching?" over a dimmed view after a long quiet spell (D-195).
class _StillWatching extends StatelessWidget {
  const _StillWatching({required this.onKeepWatching});
  final VoidCallback onKeepWatching;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ColoredBox(
      key: const Key('stillWatching'),
      color: Colors.black.withValues(alpha: 0.6),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.gutter),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: AppCard(
              padding: const EdgeInsets.all(AppSpace.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.eye, size: 28, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: AppSpace.sm),
                  Text(l10n.liveStillWatching, style: Theme.of(context).textTheme.titleMedium, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpace.xs),
                  Text(l10n.liveStillWatchingHelp, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpace.md),
                  FilledButton(key: const Key('keepWatching'), onPressed: onKeepWatching, child: Text(l10n.liveKeepWatching)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The stream closed because nobody answered "Still watching?"; Resume wakes the computer again.
class _PausedToSavePower extends StatelessWidget {
  const _PausedToSavePower({required this.onResume});
  final VoidCallback onResume;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EmptyState(
      key: const Key('livePausedToSavePower'),
      icon: LucideIcons.moon,
      title: l10n.livePausedToSavePower,
      message: l10n.livePausedToSavePowerHelp,
      action: GlowButton.icon(
        key: const Key('liveResume'),
        onPressed: onResume,
        icon: const Icon(LucideIcons.play, size: 18),
        label: Text(l10n.liveResume),
      ),
    );
  }
}

/// Asks for an optional note for the bot; returns null when cancelled.
class _HandBackDialog extends StatefulWidget {
  const _HandBackDialog();

  @override
  State<_HandBackDialog> createState() => _HandBackDialogState();
}

class _HandBackDialogState extends State<_HandBackDialog> {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.undo2Dir,
      title: l10n.handBack,
      subtitle: l10n.handBackHelp,
      submitLabel: l10n.handBack,
      submitKey: const Key('confirmHandBack'),
      onSubmit: () => Navigator.pop(context, _note.text.trim()),
      children: [
        TextField(
          key: const Key('handBackNote'),
          controller: _note,
          autofocus: true,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(labelText: l10n.handBackNote, hintText: l10n.handBackNoteHint, alignLabelWithHint: true),
          minLines: 2,
          maxLines: 4,
        ),
      ],
    );
  }
}

/// The red banner that stays on screen for the whole recording (D-120).
class _RecordingBanner extends StatelessWidget {
  const _RecordingBanner({required this.lastStep, required this.recording, required this.onStop, this.onMarkSecret});
  final TeachStep? lastStep;
  final bool recording;
  final VoidCallback onStop;
  final VoidCallback? onMarkSecret;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final red = Theme.of(context).colorScheme.error;
    return Container(
      key: const Key('teachRecording'),
      margin: const EdgeInsets.fromLTRB(AppSpace.gutter, 0, AppSpace.gutter, AppSpace.sm),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 6, 8),
      decoration: BoxDecoration(color: red.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(AppRadius.row), border: Border.all(color: red)),
      child: Row(
        children: [
          Icon(LucideIcons.circleDot, size: 18, color: red),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(recording ? l10n.teachRecording : l10n.teachRecordingPaused, style: TextStyle(color: red, fontWeight: FontWeight.w700)),
                Text(lastStep == null ? l10n.teachRecordingHelp : teachStepLabel(context, lastStep!), maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          if (onMarkSecret != null) TextButton(key: const Key('teachMarkSecret'), onPressed: onMarkSecret, child: Text(l10n.teachMarkSecret)),
          FilledButton(key: const Key('teachStop'), style: FilledButton.styleFrom(backgroundColor: red), onPressed: onStop, child: Text(l10n.teachStop)),
        ],
      ),
    );
  }
}

/// Names a secret input: uppercase letters, digits and underscores.
class _SecretNameSheet extends StatefulWidget {
  const _SecretNameSheet();

  @override
  State<_SecretNameSheet> createState() => _SecretNameSheetState();
}

class _SecretNameSheetState extends State<_SecretNameSheet> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = _name.text.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9_]'), '_');
    final valid = RegExp(r'^[A-Z][A-Z0-9_]{0,63}$').hasMatch(name);
    return FormSheet(
      icon: LucideIcons.keyRound,
      title: l10n.teachMarkSecret,
      subtitle: l10n.teachMarkSecretHelp,
      submitLabel: l10n.save,
      submitKey: const Key('teachSecretSave'),
      onSubmit: valid ? () => Navigator.pop(context, name) : null,
      children: [
        TextField(
          key: const Key('teachSecretName'),
          controller: _name,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          textInputAction: TextInputAction.done,
          autocorrect: false,
          enableSuggestions: false,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: l10n.secretName, hintText: 'EMPLOYEE_ID'),
        ),
      ],
    );
  }
}

/// Native browser navigation bar shown above the VM canvas while the user holds control, sharing
/// [LiveBrowserToolbar] with the In-App Browser so both surfaces match pixel-for-pixel.
class _VmBrowserBar extends StatelessWidget {
  const _VmBrowserBar({
    required this.onBack,
    required this.onForward,
    required this.onReload,
    required this.onStop,
    required this.onUrl,
  });
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onReload;
  final VoidCallback onStop;
  final VoidCallback onUrl;

  @override
  Widget build(BuildContext context) => LiveBrowserToolbar(
    key: const Key('vmBrowserBar'),
    backKey: const Key('vmBrowserBack'),
    forwardKey: const Key('vmBrowserForward'),
    reloadKey: const Key('vmBrowserReload'),
    stopKey: const Key('vmBrowserStop'),
    goToUrlKey: const Key('vmBrowserGoToUrl'),
    onBack: onBack,
    onForward: onForward,
    onReload: onReload,
    onStopLoading: onStop,
    onGoToUrl: onUrl,
  );
}

class _VmUrlSheet extends StatefulWidget {
  const _VmUrlSheet();

  @override
  State<_VmUrlSheet> createState() => _VmUrlSheetState();
}

class _VmUrlSheetState extends State<_VmUrlSheet> {
  final _url = TextEditingController();

  @override
  void dispose() {
    _url.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = _url.text.trim();
    return FormSheet(
      icon: LucideIcons.globe,
      title: l10n.liveGoToUrl,
      subtitle: l10n.liveGoToUrlHelp,
      submitLabel: l10n.previewGo,
      submitKey: const Key('vmUrlSubmit'),
      onSubmit: text.isNotEmpty ? () => Navigator.pop(context, text) : null,
      children: [
        TextField(
          key: const Key('vmUrlField'),
          controller: _url,
          autofocus: true,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.go,
          autocorrect: false,
          enableSuggestions: false,
          onChanged: (_) => setState(() {}),
          onSubmitted: (v) {
            if (v.trim().isNotEmpty) Navigator.pop(context, v.trim());
          },
          decoration: InputDecoration(labelText: l10n.appBrowserAddress, hintText: 'https://example.com'),
        ),
      ],
    );
  }
}

/// Compact real-time compute cost + elapsed time pill in the live view & computer headers.
/// Ticks locally once per second with zero extra server polling.
class LiveCostPill extends StatefulWidget {
  const LiveCostPill({
    super.key,
    required this.runningSince,
    required this.usdPerHour,
    required this.todayUsd,
    required this.byo,
    required this.provider,
  });

  LiveCostPill.stream(StreamMeter m, {super.key})
      : runningSince = m.runningSince,
        usdPerHour = m.usdPerHour,
        todayUsd = m.todayUsd,
        byo = m.byo,
        provider = m.provider;

  LiveCostPill.computer(ComputerMeter m, {super.key})
      : runningSince = m.runningSince,
        usdPerHour = m.usdPerHour,
        todayUsd = m.todayUsd,
        byo = m.byo,
        provider = m.provider;

  final DateTime runningSince;
  final num usdPerHour;
  final num todayUsd;
  final bool byo;
  final String provider;

  @override
  State<LiveCostPill> createState() => _LiveCostPillState();
}

class _LiveCostPillState extends State<LiveCostPill> {
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  static String formatElapsed(Duration d) {
    final secs = d.inSeconds < 0 ? 0 : d.inSeconds;
    final h = secs ~/ 3600;
    final m = (secs % 3600) ~/ 60;
    final s = secs % 60;
    if (h > 0) return '${h}h ${m.toString().padLeft(2, '0')}m';
    if (m > 0) return '${m}m ${s.toString().padLeft(2, '0')}s';
    return '${s}s';
  }

  static String formatUsd(double usd) {
    if (usd < 0.10) return '\$${usd.toStringAsFixed(4)}';
    if (usd < 1.0) return '\$${usd.toStringAsFixed(3)}';
    return '\$${usd.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final elapsed = DateTime.now().toUtc().difference(widget.runningSince.toUtc());
    final secs = elapsed.inSeconds < 0 ? 0 : elapsed.inSeconds;
    final elapsedStr = formatElapsed(Duration(seconds: secs));
    final rate = widget.usdPerHour.toDouble();
    final todayBase = widget.todayUsd.toDouble();
    final liveUsd = todayBase + (secs / 3600.0) * rate;
    final costLabel = widget.byo
        ? 'BYO'
        : (rate <= 0 && todayBase <= 0 ? 'Free' : formatUsd(liveUsd));
    final label = '$costLabel · $elapsedStr';
    final tip = widget.byo
        ? 'BYO ${widget.provider} — \$0 billed by Casama · Running $elapsedStr'
        : (rate <= 0
            ? 'Free (${widget.provider}) · Running $elapsedStr'
            : '${formatUsd(liveUsd)} today (${formatUsd(rate)}/hr on ${widget.provider}) · Running $elapsedStr');
    final scheme = context.colorScheme;
    return Tooltip(
      message: tip,
      child: Container(
        key: const Key('liveCostPill'),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.72),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.byo ? LucideIcons.keyRound : LucideIcons.gauge,
              size: 12,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
