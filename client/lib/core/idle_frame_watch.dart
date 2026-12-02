import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';

/// Debug builds only (build 128 R1): every [every] it looks at how many animations want the next
/// frame. When some still do after the person has left the app alone for a while, it logs how many
/// and, at most once per [stackEvery], the code that started each of them, so a long idle session
/// shows which animation never stops. Never started in release or profile builds, or in tests.
class IdleFrameWatch {
  IdleFrameWatch({
    this.every = const Duration(seconds: 30),
    this.stackEvery = const Duration(minutes: 5),
    this.isActive,
  });

  final Duration every;
  final Duration stackEvery;

  /// Returns true while the app is intentionally animating without pointer input (e.g. a bot is
  /// actively working or a voice call is live). Resets the idle clock so working animations don't
  /// false-alarm while still catching anything left running once work stops.
  final bool Function()? isActive;

  Timer? _timer;
  DateTime _lastInput = DateTime.now();
  DateTime? _lastStack;

  /// What the last check found, for tests and the debugger.
  int lastCount = 0;

  void start() {
    if (!kDebugMode || _timer != null) return;
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
    _timer = Timer.periodic(every, (_) => check());
  }

  void stop() {
    _timer?.cancel();
    if (_timer != null) GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
    _timer = null;
  }

  void _onPointer(PointerEvent e) => _lastInput = DateTime.now();

  /// One look; public for tests.
  void check() {
    if (isActive?.call() == true) {
      _lastInput = DateTime.now();
      return;
    }
    final n = SchedulerBinding.instance.transientCallbackCount;
    lastCount = n;
    if (n == 0) return;
    final idle = DateTime.now().difference(_lastInput);
    if (idle < every) return;
    debugPrint('[idle-frames] $n animation(s) still asking for frames after ${idle.inSeconds}s without input');
    final now = DateTime.now();
    final last = _lastStack;
    if (last != null && now.difference(last) < stackEvery) return;
    _lastStack = now;
    for (final l in registrationLines().take(30)) {
      debugPrint('[idle-frames]   $l');
    }
  }

  /// The app's own lines from where each animation still asking for frames was started (the
  /// scheduler keeps that stack in debug builds). Read without reporting an error.
  static List<String> registrationLines() {
    final lines = <String>{};
    final report = FlutterError.onError;
    FlutterError.onError = (details) {
      for (final l in details.toString().split('\n')) {
        if (l.contains('package:casama/') || l.contains('package:lottie/')) lines.add(l.trim());
      }
    };
    try {
      SchedulerBinding.instance.debugAssertNoTransientCallbacks('idle frames');
    } finally {
      FlutterError.onError = report;
    }
    return lines.toList();
  }
}
