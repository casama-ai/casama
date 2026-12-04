import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'ambient_motion.dart';
import 'glow_button.dart';

/// The sheet for a one-time ask (Star on GitHub, send an invite, a testimonial): a lit picture at the
/// top, a centered headline and a sentence, an optional card or fields, then one main button and a
/// quiet "Not now". Shown with `showAdaptiveSheet`, so phones get a bottom sheet and larger windows a
/// dialog. These asks show rarely and once, so they get more care than a form: the picture rises in,
/// the text follows a beat later, and the stars around the picture twinkle while looping motion is on.
///
/// The main button is always in view: the content above it scrolls in a short window, and with a
/// phone keyboard open the picture folds down so the field and the button stay on screen.
class AskSheet extends StatelessWidget {
  const AskSheet({
    super.key,
    required this.hero,
    required this.title,
    required this.primaryLabel,
    required this.onPrimary,
    this.body,
    this.eyebrow,
    this.colors,
    this.detail,
    this.children = const [],
    this.primaryIcon,
    this.primaryKey,
    this.primaryColor,
    this.secondaryLabel,
    this.onSecondary,
    this.footnote,
    this.busy = false,
  });

  /// The picture in the middle of the lit panel (a [MascotHero], a painted picture).
  final Widget hero;

  /// The panel's two glow colors, brightest behind [hero]; the theme's primary when null.
  final List<Color>? colors;
  final String title;
  final String? body;

  /// A small label over the title, in the glow's color ("Casama on GitHub").
  final String? eyebrow;

  /// A card under the text (the repo, a reward).
  final Widget? detail;

  /// Fields under [detail], evenly spaced.
  final List<Widget> children;
  final String primaryLabel;
  final IconData? primaryIcon;
  final Key? primaryKey;

  /// The main button's color, for an ask with its own (the theme's primary when null).
  final Color? primaryColor;

  /// Null disables the main button (an empty field).
  final VoidCallback? onPrimary;

  /// "Not now"; closes the sheet when [onSecondary] is null.
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  /// A small line under the buttons: where the button goes, what happens next.
  final String? footnote;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final compact = AppBreakpoints.of(MediaQuery.sizeOf(context).width) == WindowSize.compact;
    final keyboardOpen = compact && MediaQuery.viewInsetsOf(context).bottom > 0;
    final glow = colors ?? [scheme.primary, scheme.tertiary];
    final buttonColor = primaryColor;

    final label = busy
        ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2.2, color: buttonColor == null ? scheme.onPrimary : null),
          )
        : Text(primaryLabel);
    final style = buttonColor == null ? null : GlowButton.glow(context, color: buttonColor);
    final onPressed = busy ? null : onPrimary;
    final primary = primaryIcon == null || busy
        ? GlowButton(key: primaryKey, style: style, onPressed: onPressed, child: label)
        : GlowButton.icon(key: primaryKey, style: style, onPressed: onPressed, icon: Icon(primaryIcon, size: 19), label: label);
    final secondary = secondaryLabel == null
        ? null
        : TextButton(
            onPressed: busy ? null : (onSecondary ?? () => Navigator.of(context).maybePop()),
            style: TextButton.styleFrom(foregroundColor: scheme.onSurfaceVariant),
            child: Text(secondaryLabel!),
          );

    final heroHeight = keyboardOpen ? 76.0 : (compact ? 168.0 : 184.0);
    final pad = compact ? AppSpace.lg : AppSpace.xl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(pad, compact ? AppSpace.xxs : 0, pad, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: AppMotion.of(context, AppMotion.duration),
                  curve: AppMotion.curve,
                  height: heroHeight,
                  child: AskHeroPanel(colors: glow, compact: keyboardOpen, child: hero),
                ),
                SizedBox(height: keyboardOpen ? AppSpace.md : AppSpace.lg),
                if (eyebrow != null && !keyboardOpen) ...[
                  _Rise(
                    index: 0,
                    child: Text(
                      eyebrow!.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: text.labelSmall?.copyWith(
                        color: Color.lerp(glow.first, scheme.onSurface, context.isDark ? 0.1 : 0.35),
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                _Rise(
                  index: 1,
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: text.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        height: 1.15,
                      ),
                    ),
                  ),
                ),
                if (body != null && !keyboardOpen) ...[
                  const SizedBox(height: AppSpace.xs),
                  _Rise(
                    index: 2,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpace.xs),
                      child: Text(
                        body!,
                        textAlign: TextAlign.center,
                        style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
                      ),
                    ),
                  ),
                ],
                if (detail != null) ...[
                  SizedBox(height: keyboardOpen ? AppSpace.sm : AppSpace.lg),
                  _Rise(index: 3, child: detail!),
                ],
                if (children.isNotEmpty) ...[
                  SizedBox(height: keyboardOpen ? AppSpace.sm : AppSpace.lg),
                  _Rise(
                    index: 3,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: AppSpace.sm, children: children),
                  ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(pad, keyboardOpen ? AppSpace.sm : AppSpace.lg, pad, keyboardOpen ? AppSpace.xs : AppSpace.md),
          child: _Rise(
            index: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 52, child: primary),
                if (secondary != null) ...[const SizedBox(height: AppSpace.xxs), SizedBox(height: 44, child: secondary)],
                if (footnote != null && !keyboardOpen) ...[
                  const SizedBox(height: AppSpace.xxs),
                  Text(
                    footnote!,
                    textAlign: TextAlign.center,
                    style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant.withValues(alpha: 0.8)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// The lit panel at the top of an [AskSheet]: a rounded card washed in [colors], brightest behind
/// [child], with soft rings and a scatter of small stars that twinkle while looping motion is on.
/// [child] rises and settles in when the sheet opens.
class AskHeroPanel extends StatefulWidget {
  const AskHeroPanel({super.key, required this.colors, required this.child, this.compact = false});

  final List<Color> colors;
  final Widget child;

  /// Folded down (a phone keyboard is open): fewer stars, no rings.
  final bool compact;

  @override
  State<AskHeroPanel> createState() => _AskHeroPanelState();
}

class _AskHeroPanelState extends State<AskHeroPanel> with SingleTickerProviderStateMixin {
  AnimationController? _twinkle;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final on = ambientMotionOn(context);
    if (on && _twinkle == null) {
      _twinkle = AnimationController(vsync: this, duration: const Duration(milliseconds: 5200))..repeat();
    } else if (!on && _twinkle != null) {
      _twinkle!.dispose();
      _twinkle = null;
    }
  }

  @override
  void dispose() {
    _twinkle?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final scheme = context.colorScheme;
    final a = widget.colors.first;
    final b = widget.colors.length > 1 ? widget.colors[1] : a;
    final base = scheme.surfaceContainerHighest;
    final twinkle = _twinkle;
    final reduce = MediaQuery.disableAnimationsOf(context);

    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(base, a, dark ? 0.30 : 0.20)!,
                Color.lerp(base, b, dark ? 0.22 : 0.14)!,
              ],
            ),
            border: Border.all(color: a.withValues(alpha: dark ? 0.28 : 0.18)),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // The glow behind the picture.
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 0.75,
                    colors: [a.withValues(alpha: dark ? 0.55 : 0.42), b.withValues(alpha: 0.0)],
                  ),
                ),
              ),
              Positioned.fill(
                child: twinkle == null
                    ? CustomPaint(painter: _SkyPainter(color: a, accent: b, t: 0.3, dark: dark, compact: widget.compact))
                    : AnimatedBuilder(
                        animation: twinkle,
                        builder: (context, _) => CustomPaint(
                          painter: _SkyPainter(color: a, accent: b, t: twinkle.value, dark: dark, compact: widget.compact),
                        ),
                      ),
              ),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: widget.compact ? 8 : 14),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: reduce ? 1 : 0, end: 1),
                    duration: reduce ? Duration.zero : const Duration(milliseconds: 620),
                    curve: Curves.easeOutBack,
                    builder: (context, v, child) => Opacity(
                      opacity: v.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, (1 - v) * 18),
                        child: Transform.scale(scale: 0.86 + 0.14 * v, child: child),
                      ),
                    ),
                    child: FittedBox(child: widget.child),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Rings around the middle and a fixed scatter of four-point stars, each twinkling at its own phase
/// of [t] (0..1, one loop).
class _SkyPainter extends CustomPainter {
  _SkyPainter({required this.color, required this.accent, required this.t, required this.dark, required this.compact});

  final Color color;
  final Color accent;
  final double t;
  final bool dark;
  final bool compact;

  // x, y (0..1 of the panel), size, phase.
  static const _stars = [
    (0.09, 0.22, 7.0, 0.00),
    (0.20, 0.72, 5.0, 0.35),
    (0.30, 0.14, 4.0, 0.70),
    (0.14, 0.48, 3.0, 0.15),
    (0.70, 0.12, 5.0, 0.55),
    (0.84, 0.30, 8.0, 0.25),
    (0.92, 0.68, 5.0, 0.85),
    (0.78, 0.84, 3.5, 0.45),
    (0.62, 0.88, 3.0, 0.05),
    (0.40, 0.86, 3.0, 0.62),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    if (!compact) {
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = color.withValues(alpha: dark ? 0.16 : 0.12);
      for (final r in [0.30, 0.46, 0.64]) {
        canvas.drawCircle(center, size.height * r + size.height * 0.02 * math.sin((t + r) * math.pi * 2), ring);
      }
    }
    final fill = Paint();
    for (var i = 0; i < _stars.length; i++) {
      if (compact && i.isOdd) continue;
      final (x, y, s, phase) = _stars[i];
      final wave = 0.5 + 0.5 * math.sin((t + phase) * math.pi * 2);
      final scale = 0.65 + 0.35 * wave;
      final c = i.isEven ? color : accent;
      fill.color = Color.lerp(c, Colors.white, dark ? 0.35 : 0.0)!.withValues(alpha: (dark ? 0.45 : 0.55) + 0.4 * wave);
      _star(canvas, Offset(size.width * x, size.height * y), s * scale * (compact ? 0.8 : 1), fill);
    }
  }

  void _star(Canvas canvas, Offset c, double r, Paint paint) {
    final w = r * 0.28;
    final path = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx + w * 0.4, c.dy - w * 0.4, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx + w * 0.4, c.dy + w * 0.4, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx - w * 0.4, c.dy + w * 0.4, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx - w * 0.4, c.dy - w * 0.4, c.dx, c.dy - r)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SkyPainter old) =>
      old.t != t || old.color != color || old.accent != accent || old.dark != dark || old.compact != compact;
}

/// A big soft five-point star with a warm gradient, to stand behind a picture ("a star").
class AskStarBurst extends StatelessWidget {
  const AskStarBurst({super.key, this.size = 140, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) =>
      SizedBox.square(dimension: size, child: CustomPaint(painter: _BurstPainter(colors)));
}

class _BurstPainter extends CustomPainter {
  _BurstPainter(this.colors);
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final outer = size.shortestSide / 2;
    final inner = outer * 0.5;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final a = -math.pi / 2 + i * math.pi / 5;
      final p = Offset(c.dx + r * math.cos(a), c.dy + r * math.sin(a));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    final rect = Offset.zero & size;
    final paint = Paint()
      ..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors).createShader(rect)
      ..strokeJoin = StrokeJoin.round;
    // Rounded points: fill, then a thick stroke in the same paint.
    canvas.drawPath(path, paint);
    canvas.drawPath(
      path,
      Paint()
        ..shader = paint.shader
        ..style = PaintingStyle.stroke
        ..strokeWidth = outer * 0.16
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_BurstPainter old) => old.colors != colors;
}

/// A card for the detail of an ask: a leading badge, a title and a line, and something on the right.
class AskDetailCard extends StatelessWidget {
  const AskDetailCard({super.key, required this.leading, required this.title, this.subtitle, this.trailing, this.footer, this.tint});

  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  /// A row under the title (chips).
  final Widget? footer;

  /// Washes the card faintly in this color (a reward); a plain outlined card when null.
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final dark = context.isDark;
    return Container(
      padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.sm + 2, AppSpace.md, AppSpace.sm + 2),
      decoration: BoxDecoration(
        color: tint == null ? scheme.surfaceContainerHighest.withValues(alpha: dark ? 0.5 : 0.6) : tint!.withValues(alpha: dark ? 0.16 : 0.09),
        borderRadius: AppRadius.tileAll,
        border: Border.all(color: tint?.withValues(alpha: dark ? 0.35 : 0.25) ?? scheme.outlineVariant.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              leading,
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle!, style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.35)),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: AppSpace.sm), trailing!],
            ],
          ),
          if (footer != null) ...[const SizedBox(height: AppSpace.sm), footer!],
        ],
      ),
    );
  }
}

/// A small rounded label in an [AskDetailCard]'s footer.
class AskChip extends StatelessWidget {
  const AskChip({super.key, required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surface.withValues(alpha: context.isDark ? 0.5 : 0.9),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 13, color: scheme.onSurfaceVariant), const SizedBox(width: 4)],
          Text(label, style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

/// Fades and lifts [child] in a beat after the sheet opens, [index] beats in.
class _Rise extends StatelessWidget {
  const _Rise({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final delay = 120 + index * 60;
    final total = delay + 380;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1, curve: Curves.easeOutCubic),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * 10), child: child),
      ),
      child: child,
    );
  }
}
