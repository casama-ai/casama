import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';

import '../core/background_tickers.dart';

/// Small motion toolkit on plain animation controllers (and one timer-paced phase for indicators
/// that stay on screen for hours, [LowRatePhase]), so nothing is left running when a widget goes
/// away, and every effect respects the system's reduce-motion setting.

/// Fades a child in with a small slide or scale, after an optional [delay].
class Entrance extends StatefulWidget {
  const Entrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 320),
    this.offset = const Offset(0, 0.04),
    this.scale = 1,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// Starting offset as a fraction of the child's size.
  final Offset offset;

  /// Starting scale (1 = none).
  final double scale;

  @override
  State<Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<Entrance> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _t;

  @override
  void initState() {
    super.initState();
    final total = widget.delay + widget.duration;
    _controller = AnimationController(vsync: this, duration: total);
    final start = total.inMicroseconds == 0 ? 0.0 : widget.delay.inMicroseconds / total.inMicroseconds;
    // The delay is the start of the interval, so it needs no timer.
    _t = CurvedAnimation(parent: _controller, curve: Interval(start, 1, curve: Curves.easeOutCubic));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.value == 0 && !_controller.isAnimating) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      child: widget.child,
      builder: (context, child) {
        final v = _t.value;
        Widget out = FractionalTranslation(translation: Offset.lerp(widget.offset, Offset.zero, v)!, child: child);
        if (widget.scale != 1) out = Transform.scale(scale: widget.scale + (1 - widget.scale) * v, child: out);
        return _Fade(opacity: v, child: out);
      },
    );
  }
}

/// [Opacity] that paints straight through once opaque. Flutter's [Opacity] keeps its own layer at
/// any opacity above zero, so every list row that ever faded in would carry one for good, and
/// every frame would composite it.
class _Fade extends SingleChildRenderObjectWidget {
  const _Fade({required this.opacity, super.child});
  final double opacity;

  @override
  _RenderFade createRenderObject(BuildContext context) => _RenderFade(opacity);

  @override
  void updateRenderObject(BuildContext context, _RenderFade renderObject) => renderObject.opacity = opacity;
}

class _RenderFade extends RenderProxyBox {
  _RenderFade(double opacity) : _alpha = Color.getAlphaFromOpacity(opacity);

  int _alpha;
  set opacity(double value) {
    final alpha = Color.getAlphaFromOpacity(value);
    if (alpha == _alpha) return;
    final composited = alwaysNeedsCompositing;
    final wasHidden = _alpha == 0;
    _alpha = alpha;
    if (composited != alwaysNeedsCompositing) markNeedsCompositingBitsUpdate();
    markNeedsPaint();
    // Screen readers skip it while invisible (see visitChildrenForSemantics): say when that changes.
    if (wasHidden != (alpha == 0)) markNeedsSemanticsUpdate();
  }

  @override
  bool get alwaysNeedsCompositing => child != null && _alpha > 0 && _alpha < 255;

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child == null || _alpha == 0) {
      layer = null;
      return;
    }
    if (_alpha == 255) {
      layer = null;
      context.paintChild(child, offset);
      return;
    }
    layer = context.pushOpacity(offset, _alpha, super.paint, oldLayer: layer as OpacityLayer?);
  }

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    if (child != null && _alpha > 0) visitor(child!);
  }
}

/// A phase from 0 to 1 that repeats every [period], redrawn [fps] times a second instead of on
/// every frame: for indicators that can sit on screen for hours, such as a bot working (D-549). A
/// looping controller asks for a frame on every vsync (60 to 120 a second), which kept the Mac app
/// at 25 to 56% CPU while a bot showed as working. Holds still while animations are off, under a
/// TickerMode that's off (a covered page), and while the app isn't in front.
class LowRatePhase extends StatefulWidget {
  const LowRatePhase({super.key, required this.period, required this.builder, this.fps = 12, this.child});
  final Duration period;
  final int fps;
  final Widget? child;
  final Widget Function(BuildContext context, double t, Widget? child) builder;

  @override
  State<LowRatePhase> createState() => _LowRatePhaseState();
}

/// One shared timer per [fps] bucket so N working-bot indicators in the sidebar tick on the same
/// frame instead of firing N staggered timers at up to 60+ frames/sec (build 138 Linux Check 8 /
/// Windows Check 9).
class _SharedLowRateClock {
  _SharedLowRateClock(this.fps);
  final int fps;
  final _listeners = <VoidCallback>{};
  final _stopwatch = Stopwatch();
  Timer? _timer;

  static final _clocks = <int, _SharedLowRateClock>{};

  static _SharedLowRateClock of(int fps) => _clocks.putIfAbsent(fps.clamp(1, 60), () => _SharedLowRateClock(fps.clamp(1, 60)));

  int get elapsedMicroseconds => _stopwatch.elapsedMicroseconds;

  void add(VoidCallback fn) {
    _listeners.add(fn);
    if (_timer == null) {
      _stopwatch.start();
      _timer = Timer.periodic(Duration(microseconds: 1000000 ~/ fps), (_) {
        for (final cb in List<VoidCallback>.of(_listeners)) {
          cb();
        }
      });
    }
  }

  void remove(VoidCallback fn) {
    _listeners.remove(fn);
    if (_listeners.isEmpty) {
      _timer?.cancel();
      _timer = null;
      _stopwatch.stop();
    }
  }
}

class _LowRatePhaseState extends State<LowRatePhase> with WidgetsBindingObserver {
  _SharedLowRateClock? _clock;
  var _allowed = false;
  var _t = 0.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    desktopWindowShown.addListener(_sync);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _allowed = !MediaQuery.disableAnimationsOf(context) && TickerMode.valuesOf(context).enabled;
    _sync();
  }

  @override
  void didUpdateWidget(covariant LowRatePhase oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fps != widget.fps && _clock != null) {
      _clock!.remove(_tick);
      _clock = null;
      _sync();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _sync();

  void _sync() {
    final front = (WidgetsBinding.instance.lifecycleState ?? AppLifecycleState.resumed) == AppLifecycleState.resumed;
    final run = _allowed && front && desktopWindowShown.value;
    if (run && _clock == null) {
      _clock = _SharedLowRateClock.of(widget.fps)..add(_tick);
    } else if (!run && _clock != null) {
      _clock!.remove(_tick);
      _clock = null;
    }
  }

  void _tick() {
    if (!mounted || _clock == null) return;
    final period = widget.period.inMicroseconds;
    if (period <= 0) return;
    setState(() => _t = (_clock!.elapsedMicroseconds % period) / period);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    desktopWindowShown.removeListener(_sync);
    _clock?.remove(_tick);
    _clock = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(child: widget.builder(context, _t, widget.child));
}

/// Repeats a gentle scale (and optional fade) back and forth: status dots, recording. With [fps],
/// it's redrawn that many times a second instead of every frame ([LowRatePhase]).
class Pulse extends StatefulWidget {
  const Pulse({super.key, required this.child, this.from = 0.85, this.to = 1.08, this.fadeFrom, this.duration = const Duration(milliseconds: 900), this.fps});
  final Widget child;
  final double from;
  final double to;
  final double? fadeFrom;
  final Duration duration;
  final int? fps;

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: widget.duration);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) || widget.fps != null) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  Widget _frame(double v, Widget? child) {
    final scaled = Transform.scale(scale: widget.from + (widget.to - widget.from) * v, child: child);
    final fade = widget.fadeFrom;
    return fade == null ? scaled : Opacity(opacity: fade + (1 - fade) * v, child: scaled);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    final fps = widget.fps;
    if (fps != null) {
      // There and back in one period of twice the duration, eased like the controller's.
      return LowRatePhase(
        period: widget.duration * 2,
        fps: fps,
        child: widget.child,
        builder: (context, t, child) => _frame(Curves.easeInOut.transform(t < 0.5 ? t * 2 : 2 - t * 2), child),
      );
    }
    final curve = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    return AnimatedBuilder(animation: curve, child: widget.child, builder: (context, child) => _frame(curve.value, child));
  }
}

/// A highlight that sweeps across the child, for "working" text and placeholders. It paints over
/// the child keeping the child's own opacity, so dim the child by color, not transparency.
class Shimmer extends StatefulWidget {
  const Shimmer({super.key, required this.child, required this.color, this.duration = const Duration(milliseconds: 1600), this.band = 0.6});
  final Widget child;
  final Color color;
  final Duration duration;

  /// Half the shine's width, as a fraction of the child's half-width: smaller is a thinner glint
  /// that visibly travels, larger washes over the whole child at once.
  final double band;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: widget.duration);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        // From fully off the left edge to fully off the right.
        final reach = 1 + widget.band;
        final x = -reach + 2 * reach * _controller.value;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(x - widget.band, 0),
            end: Alignment(x + widget.band, 0),
            // Fade the highlight to its own color at zero alpha, not to transparent black, which
            // leaves grey bands either side of the shine.
            colors: [widget.color.withValues(alpha: 0), widget.color, widget.color.withValues(alpha: 0)],
            stops: const [0, 0.5, 1],
          ).createShader(bounds),
          child: child,
        );
      },
    );
  }
}

/// Something that comes and goes after a load or a background check (a banner, a card, a line of
/// status): pass the widget to show, or null for nothing. It grows open and fades in, and shrinks
/// closed and fades out, so what's around it slides instead of jumping. What's there when the
/// screen first builds shows at once, so a screen opening on loaded data doesn't animate.
class ShowHide extends StatefulWidget {
  const ShowHide({super.key, required this.child, this.axis = Axis.vertical, this.duration = const Duration(milliseconds: 240)});

  /// What to show, or null to show nothing.
  final Widget? child;

  /// [Axis.horizontal] for something in a row (a chip, a button).
  final Axis axis;
  final Duration duration;

  @override
  State<ShowHide> createState() => _ShowHideState();
}

class _ShowHideState extends State<ShowHide> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: widget.duration, value: widget.child == null ? 0 : 1);
  late final Animation<double> _size = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);

  /// The last thing shown, kept on screen while it closes.
  Widget? _last;

  @override
  void initState() {
    super.initState();
    _last = widget.child;
    _controller.addStatusListener((s) {
      if (s == AnimationStatus.dismissed && widget.child == null && mounted) setState(() => _last = null);
    });
  }

  @override
  void didUpdateWidget(ShowHide old) {
    super.didUpdateWidget(old);
    final child = widget.child;
    if (child != null) _last = child;
    final still = MediaQuery.disableAnimationsOf(context);
    if (child != null && old.child == null) {
      still ? _controller.value = 1 : _controller.forward();
    } else if (child == null && old.child != null) {
      if (still) {
        _controller.value = 0;
        _last = null;
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final last = _last;
    if (last == null) return const SizedBox.shrink();
    // The same widgets open or moving, so nothing inside loses its state; settled open, it doesn't
    // clip (a card's shadow shows) and the fade paints straight through.
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => ClipRect(clipBehavior: _controller.isAnimating ? Clip.hardEdge : Clip.none, child: child),
      child: SizeTransition(
        sizeFactor: _size,
        axis: widget.axis,
        alignment: AlignmentDirectional.topStart,
        child: AnimatedBuilder(
          animation: _controller,
          child: last,
          builder: (context, child) => _Fade(opacity: _controller.value, child: child),
        ),
      ),
    );
  }
}
