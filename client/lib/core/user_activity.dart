import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart' show PublicConfigComputerSleep;
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Activity-based keep-awake (D-195, refines D-178). Timings come from the server in `GET /v1/config`
/// (`computer_sleep`) so they can be tuned remotely without a new app build; the defaults below are
/// the fallback for offline launches or older servers.
abstract final class KeepAwake {
  static const _defaultPresenceInterval = Duration(seconds: 30);
  static const _defaultRecentInput = Duration(seconds: 45);
  static const _defaultStillWatchingAfter = Duration(seconds: 60);
  static const _defaultAnswerWindow = Duration(seconds: 30);
  static const _defaultLivePoolTtl = Duration(seconds: 45);
  static const _defaultIdleSleepMinutes = 1;
  static const _defaultIdleSleepChoices = [1, 5, 15, 30, 60];

  /// How often the live view and terminal send `{"event":"presence"}` while the person is there.
  static Duration presenceInterval = _defaultPresenceInterval;

  /// The person counts as there while they touched the app (pointer, key or scroll) this recently
  /// and the window is visible and focused.
  static Duration recentInput = _defaultRecentInput;

  /// The live view asks "Still watching?" after this long without input, unless a bot is working.
  static Duration stillWatchingAfter = _defaultStillWatchingAfter;

  /// Unanswered for this long, the live view closes its stream ("Paused to save power").
  static Duration answerWindow = _defaultAnswerWindow;

  /// How long a live WebRTC connection stays parked warm after leaving live view.
  static Duration livePoolTtl = _defaultLivePoolTtl;

  /// Default per-computer idle sleep timeout (minutes) when the computer has no override.
  static int defaultIdleSleepMinutes = _defaultIdleSleepMinutes;

  /// Choices shown in the computer sleep timer picker (minutes).
  static List<int> idleSleepChoices = _defaultIdleSleepChoices;

  /// Applies server-supplied timings from `/v1/config` (`computer_sleep`), or resets to defaults.
  static void applyRemote(PublicConfigComputerSleep? remote) {
    if (remote == null) {
      presenceInterval = _defaultPresenceInterval;
      recentInput = _defaultRecentInput;
      stillWatchingAfter = _defaultStillWatchingAfter;
      answerWindow = _defaultAnswerWindow;
      livePoolTtl = _defaultLivePoolTtl;
      defaultIdleSleepMinutes = _defaultIdleSleepMinutes;
      idleSleepChoices = _defaultIdleSleepChoices;
      return;
    }
    presenceInterval = Duration(seconds: remote.presenceIntervalSeconds.clamp(10, 120));
    recentInput = Duration(seconds: remote.recentInputSeconds.clamp(15, 300));
    stillWatchingAfter = Duration(seconds: remote.stillWatchingSeconds.clamp(20, 600));
    answerWindow = Duration(seconds: remote.answerWindowSeconds.clamp(10, 120));
    livePoolTtl = Duration(seconds: remote.livePoolTtlSeconds.clamp(0, 300));
    defaultIdleSleepMinutes = remote.defaultIdleSleepMinutes.clamp(1, 60);
    final choices = remote.idleSleepChoices.where((m) => m >= 1 && m <= 60).toSet().toList()..sort();
    idleSleepChoices = choices.isEmpty ? _defaultIdleSleepChoices : choices;
  }
}

/// Input anywhere in the app: pointer down, move, hover or scroll, and hardware keys. Listeners
/// are told on every input; the global hooks are installed only while someone listens.
class UserActivity {
  UserActivity._();
  static final instance = UserActivity._();

  final _listeners = <VoidCallback>{};

  void addListener(VoidCallback listener) {
    if (_listeners.isEmpty) {
      GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
      HardwareKeyboard.instance.addHandler(_onKey);
    }
    _listeners.add(listener);
  }

  void removeListener(VoidCallback listener) {
    if (!_listeners.remove(listener) || _listeners.isNotEmpty) return;
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    HardwareKeyboard.instance.removeHandler(_onKey);
  }

  /// Something the person did that the global hooks don't see (for example soft-keyboard typing).
  void mark() {
    for (final l in List.of(_listeners)) {
      l();
    }
  }

  void _onPointer(PointerEvent e) {
    if (e is PointerDownEvent || e is PointerMoveEvent || e is PointerHoverEvent || e is PointerSignalEvent || e is PointerPanZoomUpdateEvent) mark();
  }

  bool _onKey(KeyEvent e) {
    mark();
    return false;
  }

  /// The window is visible and focused (null before the first lifecycle report counts as visible).
  static bool get appVisible {
    final s = WidgetsBinding.instance.lifecycleState;
    return s == null || s == AppLifecycleState.resumed;
  }
}

/// Whether the person gave input within [window]. Starts active: opening the screen took input.
/// [onQuiet] runs when the window passes without input, [onActive] when input returns.
class RecentInput {
  RecentInput(this.window, {this.onQuiet, this.onActive}) {
    UserActivity.instance.addListener(_input);
    _timer = Timer(window, _quiet);
  }

  final Duration window;
  final VoidCallback? onQuiet;
  final VoidCallback? onActive;
  Timer? _timer;
  var _active = true;

  bool get active => _active;

  void _input() {
    _timer?.cancel();
    _timer = Timer(window, _quiet);
    if (_active) return;
    _active = true;
    onActive?.call();
  }

  void _quiet() {
    _active = false;
    onQuiet?.call();
  }

  void dispose() {
    _timer?.cancel();
    UserActivity.instance.removeListener(_input);
  }
}

/// Calls [send] every [KeepAwake.presenceInterval] while the app is visible and focused and the
/// person touched it within [KeepAwake.recentInput].
class PresenceBeat {
  PresenceBeat(this.send) {
    _timer = Timer.periodic(KeepAwake.presenceInterval, (_) => beat());
  }

  final VoidCallback send;
  final _recent = RecentInput(KeepAwake.recentInput);
  Timer? _timer;

  void beat() {
    if (_recent.active && UserActivity.appVisible) send();
  }

  void dispose() {
    _timer?.cancel();
    _recent.dispose();
  }
}
