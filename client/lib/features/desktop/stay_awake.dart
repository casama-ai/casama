import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/distribution.dart';
import 'stay_awake_platform.dart';

/// How awake the person wants this computer kept (KEEP-AWAKE-PLAN, D-675).
enum StayAwakeMode {
  off('off'),
  pluggedIn('plugged_in'),
  lidClosed('lid_closed');

  const StayAwakeMode(this.value);
  final String value;

  static StayAwakeMode parse(String? v) =>
      values.firstWhere((m) => m.value == v, orElse: () => off);
}

/// What is happening right now, for the line under the choice.
enum StayAwakeState {
  off,
  notNeeded,
  holding,
  pausedOnBattery,
  needsApproval,
  failed,
}

/// Keeps this computer from sleeping while bots or phones need it: "Use this computer for bots"
/// (companion mode) is on, or this app's own server runs here (Casama Link). Only on mains power:
/// unplugged, everything is let go, so a laptop in a bag sleeps as usual. Nothing outlives the app:
/// macOS's `caffeinate -w` and Linux's inhibitor end with it, the Mac lid helper needs a heartbeat,
/// and Windows puts its power plan values back (at the latest on the next start).
class StayAwake extends ChangeNotifier {
  StayAwake._();

  static final instance = StayAwake._();

  static const _modeKey = 'casama.stay_awake.mode';

  /// The Link-only switch before D-675 (on meant "while plugged in").
  static const _legacyKey = 'casama.link.keep_awake';
  static const pollEvery = Duration(seconds: 30);

  /// Tests put a fake here, and may force [supported].
  @visibleForTesting
  static StayAwakePlatform? debugPlatform;
  @visibleForTesting
  static bool? debugSupported;

  /// Desktops where bots can use this computer or a server can run on it: not the web, phones,
  /// the Mac App Store build or the strict snap (no companion and no server there, so nothing to
  /// keep awake for).
  static bool get supported {
    if (debugSupported != null) return debugSupported!;
    if (kIsWeb || isSandboxedDesktopBuild) return false;
    return Platform.isMacOS || Platform.isWindows || Platform.isLinux;
  }

  StayAwakePlatform? _platformCache;
  StayAwakePlatform? get _platform =>
      debugPlatform ?? (_platformCache ??= StayAwakePlatform.forThisComputer());

  StayAwakeMode _mode = StayAwakeMode.off;
  StayAwakeMode get mode => _mode;
  StayAwakeState _state = StayAwakeState.off;
  StayAwakeState get state => _state;

  /// The [StayAwakeFailure] behind [StayAwakeState.failed] or [StayAwakeState.needsApproval].
  String? _failure;
  String? get failure => _failure;

  /// Null until known. A computer without a battery is never offered the lid choice.
  bool? _hasBattery;
  bool get isLaptop => _hasBattery ?? true;

  final _needs = <String>{};
  bool get needed => _needs.isNotEmpty;

  Timer? _poll;
  DateTime? _heldSince;
  String? _lastFailureLogged;
  bool _loaded = false;
  Future<void> _queue = Future.value();

  /// At app start: reads the choice, undoes leftovers of a crashed run, and holds when needed.
  Future<void> restore() async {
    if (!supported || _platform == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_modeKey);
      if (stored != null) {
        _mode = StayAwakeMode.parse(stored);
      } else if (prefs.getBool(_legacyKey) ?? false) {
        _mode = StayAwakeMode.pluggedIn;
        await prefs.setString(_modeKey, _mode.value);
      }
    } catch (_) {}
    _loaded = true;
    await _serial(() async {
      await _platform!.recover();
      _hasBattery = await _platform!.hasBattery();
      if (_mode == StayAwakeMode.lidClosed && _hasBattery == false) {
        _mode = StayAwakeMode.pluggedIn;
      }
    });
    await _apply();
  }

  /// Something that needs this computer awake started ([on]) or stopped: `companion`, `server`.
  void setNeed(String key, bool on) {
    final changed = on ? _needs.add(key) : _needs.remove(key);
    if (changed && supported) unawaited(_apply());
  }

  Future<void> setMode(StayAwakeMode next, {required String source}) async {
    if (!supported || _platform == null) return;
    final previous = _mode;
    if (next == previous) return;
    _mode = next;
    _loaded = true;
    notifyListeners();
    try {
      await (await SharedPreferences.getInstance()).setString(
        _modeKey,
        next.value,
      );
    } catch (_) {}
    Analytics.log('keep_awake_mode_set', {
      'mode': next.value,
      'previous': previous.value,
      'source': source,
    });
    if (previous == StayAwakeMode.lidClosed) {
      await _serial(() => _platform!.forgetLid());
    }
    _lastFailureLogged = null;
    await _apply(releaseReason: 'turned_off');
  }

  /// Opens the place the person approves the lid helper (System Settings → Login Items).
  Future<void> openApproval() async {
    Analytics.log('keep_awake_helper_prompted', const {});
    await _platform?.openApproval();
  }

  /// Reads the state again soon (after the person came back from System Settings).
  void refresh() {
    if (supported) unawaited(_apply());
  }

  Future<void> _serial(Future<void> Function() work) {
    final next = _queue
        .then((_) => work())
        .catchError((Object e) => debugPrint('stay awake: $e'));
    _queue = next;
    return next;
  }

  Future<void> _apply({String releaseReason = 'not_needed'}) =>
      _serial(() async {
        final platform = _platform;
        if (platform == null || !_loaded) return;
        if (_mode == StayAwakeMode.off || _needs.isEmpty) {
          await _release(
            platform,
            _mode == StayAwakeMode.off ? releaseReason : 'not_needed',
          );
          _set(
            _mode == StayAwakeMode.off
                ? StayAwakeState.off
                : StayAwakeState.notNeeded,
            null,
          );
          _poll?.cancel();
          _poll = null;
          return;
        }
        _poll ??= Timer.periodic(pollEvery, (_) => unawaited(_apply()));
        if (await platform.onMains() == false) {
          await _release(platform, 'unplugged');
          _set(StayAwakeState.pausedOnBattery, null);
          return;
        }
        final wasNeedingApproval = _state == StayAwakeState.needsApproval;
        final failure = await platform.hold(_mode);
        _heldSince ??= DateTime.now();
        if (failure == null) {
          if (wasNeedingApproval) {
            Analytics.log('keep_awake_helper_result', const {
              'result': 'approved',
            });
          }
          _set(StayAwakeState.holding, null);
        } else {
          _set(
            failure == StayAwakeFailure.needsApproval
                ? StayAwakeState.needsApproval
                : StayAwakeState.failed,
            failure,
          );
          if (_lastFailureLogged != failure) {
            _lastFailureLogged = failure;
            Analytics.log('keep_awake_hold_failed', {
              'reason': failure,
              'mode': _mode.value,
            });
          }
        }
      });

  Future<void> _release(StayAwakePlatform platform, String reason) async {
    final since = _heldSince;
    if (since == null) return;
    _heldSince = null;
    await platform.release();
    Analytics.log('keep_awake_released', {
      'reason': reason,
      'minutes': DateTime.now().difference(since).inMinutes,
    });
  }

  void _set(StayAwakeState s, String? failure) {
    if (s == _state && failure == _failure) return;
    _state = s;
    _failure = failure;
    notifyListeners();
  }

  /// The app is quitting: let go now, at most a few seconds, so Windows gets its power plan
  /// values back right away rather than at the next start.
  Future<void> releaseForExit() async {
    _poll?.cancel();
    _poll = null;
    final platform = _platform;
    if (platform == null || _heldSince == null) return;
    await _serial(() => _release(platform, 'app_quit'))
        .timeout(const Duration(seconds: 3), onTimeout: () {});
  }

  /// Lets go of everything (tests).
  @visibleForTesting
  Future<void> debugReset() async {
    _poll?.cancel();
    _poll = null;
    // Not `await _queue`: the queue may belong to an earlier test's fake-async zone, whose
    // microtasks never run again. Start a fresh one instead.
    _queue = Future.value();
    if (_heldSince != null) await _platform?.release();
    _heldSince = null;
    _needs.clear();
    _mode = StayAwakeMode.off;
    _state = StayAwakeState.off;
    _failure = null;
    _hasBattery = null;
    _loaded = false;
    _lastFailureLogged = null;
    _queue = Future.value();
  }
}
