import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/effects.dart';
import '../../ui/mascot.dart';
import '../../ui/motion.dart';
import '../../ui/painted_cover.dart';

const _blue = Color(0xFF7299F7);
const _gold = Color(0xFFFFC970);
const _mint = Color(0xFF6ED5C0);

double _wave(double t, [double offset = 0]) =>
    math.sin(t * math.pi * 2 + offset);
String _chip(List<String> chips, int index) =>
    index < chips.length ? chips[index] : '';

/// A fixed composition scaled down to fit even the smallest onboarding panel.
class _Stage extends StatelessWidget {
  const _Stage({required this.builder});
  final Widget Function(BuildContext, double) builder;

  @override
  Widget build(BuildContext context) {
    Widget canvas(double phase) => LayoutBuilder(
      builder: (context, constraints) => Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 400,
            height: 300,
            child: builder(context, phase),
          ),
        ),
      ),
    );
    if (!Effects.decorative(context)) return canvas(0);
    return LowRatePhase(
      period: const Duration(seconds: 8),
      fps: 24,
      builder: (context, t, _) => canvas(t),
    );
  }
}

BoxDecoration _glass(BuildContext context, {double radius = AppRadius.card}) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        (dark ? const Color(0xFF343D50) : Colors.white).withValues(alpha: .96),
        (dark ? const Color(0xFF202838) : const Color(0xFFF2F6FF)).withValues(
          alpha: .94,
        ),
      ],
    ),
    border: Border.all(
      color: (dark ? Colors.white : _blue).withValues(alpha: dark ? .18 : .18),
    ),
    boxShadow: [
      BoxShadow(
        color: (dark ? Colors.black : _blue).withValues(
          alpha: dark ? .24 : .14,
        ),
        blurRadius: 28,
        offset: const Offset(0, 12),
      ),
    ],
  );
}

Widget _halo(Color color, double size) => Container(
  width: size,
  height: size,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    gradient: RadialGradient(
      colors: [
        color.withValues(alpha: .26),
        color.withValues(alpha: .08),
        color.withValues(alpha: 0),
      ],
    ),
  ),
);

class OnboardingComputerStage extends StatelessWidget {
  const OnboardingComputerStage({
    super.key,
    required this.chips,
    this.pageDelta = 0,
  });
  final List<String> chips;
  final double pageDelta;

  @override
  Widget build(BuildContext context) => _Stage(
    builder: (context, t) {
      final ink = Theme.of(context).colorScheme.onSurface;
      final drift = pageDelta.clamp(-1.0, 1.0) * 10;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 35, top: 0, child: _halo(_blue, 310)),
          Positioned(left: 135, top: 38, child: _halo(_mint, 220)),
          Positioned.fill(
            child: CustomPaint(
              painter: _AtmospherePainter(
                color: _blue,
                phase: t,
                kind: _Atmosphere.grid,
              ),
            ),
          ),
          Positioned(
            left: 52 - drift,
            top: 43,
            width: 296,
            height: 202,
            child: Container(
              decoration: _glass(context),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    Row(
                      children: [
                        for (final c in [const Color(0xFFFF9C91), _gold, _mint])
                          Padding(
                            padding: const EdgeInsets.only(right: 5),
                            child: _dot(c, 6),
                          ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            height: 17,
                            decoration: BoxDecoration(
                              color: _blue.withValues(alpha: .10),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(left: 9),
                                child: Icon(
                                  LucideIcons.lockKeyhole,
                                  size: 9,
                                  color: _blue.withValues(alpha: .75),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            width: 48,
                            decoration: BoxDecoration(
                              color: _blue.withValues(alpha: .08),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (var i = 0; i < 3; i++)
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: _line(
                                      23,
                                      4,
                                      _blue.withValues(alpha: .25),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _line(88, 7, ink.withValues(alpha: .22)),
                                const SizedBox(height: 8),
                                _line(125, 4, ink.withValues(alpha: .09)),
                                const SizedBox(height: 13),
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _blue.withValues(alpha: .07),
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                    child: CustomPaint(
                                      painter: _ChartPainter(),
                                      child: const SizedBox.expand(),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    for (final label in chips.take(2))
                                      Flexible(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            right: 5,
                                          ),
                                          child: _smallLabel(
                                            context,
                                            label,
                                            _blue,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 215 + 28 * _wave(t),
            top: 150 + 16 * _wave(t, 1),
            child: Transform.rotate(
              angle: -.2,
              child: Icon(
                LucideIcons.mousePointer2,
                size: 23,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          Positioned(
            left: 278 + drift,
            top: 183 + 4 * _wave(t),
            child: const MascotImage(Mascot.focused, size: 78, animate: false),
          ),
        ],
      );
    },
  );
}

class OnboardingToolsStage extends StatelessWidget {
  const OnboardingToolsStage({super.key, this.pageDelta = 0});
  final double pageDelta;

  @override
  Widget build(BuildContext context) => _Stage(
    builder: (context, t) {
      final drift = pageDelta.clamp(-1.0, 1.0) * 10;
      final tools = <(String, IconData, Color, double, double)>[
        ('Gmail', LucideIcons.mail, const Color(0xFFEA655B), 32, 54),
        ('Calendar', LucideIcons.calendar, const Color(0xFF6594F5), 238, 38),
        ('GitHub', LucideIcons.code2, const Color(0xFF9B80CE), 264, 131),
        ('Slack', LucideIcons.hash, const Color(0xFFDF74A7), 210, 222),
        ('Drive', LucideIcons.folder, const Color(0xFF54B991), 36, 205),
      ];
      return Stack(
        children: [
          Positioned(left: 67, top: 17, child: _halo(_gold, 266)),
          Positioned.fill(
            child: CustomPaint(
              painter: _AtmospherePainter(
                color: _blue,
                phase: t,
                kind: _Atmosphere.orbit,
              ),
            ),
          ),
          Positioned(
            left: 158 + drift,
            top: 102 + 3 * _wave(t),
            child: const MascotImage(Mascot.starry, size: 84, animate: false),
          ),
          for (var i = 0; i < tools.length; i++)
            Positioned(
              left: tools[i].$4 + drift * (i.isEven ? -.6 : .6),
              top: tools[i].$5 + 4 * _wave(t, i * 1.2),
              child: Container(
                height: 35,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: _glass(context, radius: AppRadius.pill),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(tools[i].$2, size: 15, color: tools[i].$3),
                    const SizedBox(width: 6),
                    Text(
                      tools[i].$1,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 6),
                    _dot(tools[i].$3, 5),
                  ],
                ),
              ),
            ),
        ],
      );
    },
  );
}

class OnboardingAutopilotStage extends StatelessWidget {
  const OnboardingAutopilotStage({
    super.key,
    required this.chips,
    this.pageDelta = 0,
  });
  final List<String> chips;
  final double pageDelta;

  @override
  Widget build(BuildContext context) => _Stage(
    builder: (context, t) {
      final drift = pageDelta.clamp(-1.0, 1.0) * 10;
      final colors = [_blue, _gold, _mint];
      final icons = [
        LucideIcons.clock3,
        LucideIcons.sparkles,
        LucideIcons.check,
      ];
      return Stack(
        children: [
          Positioned(left: 75, top: 0, child: _halo(_gold, 290)),
          Positioned.fill(
            child: CustomPaint(
              painter: _AtmospherePainter(
                color: _gold,
                phase: t,
                kind: _Atmosphere.sunrise,
              ),
            ),
          ),
          for (var i = 2; i >= 0; i--)
            Positioned(
              left: 58 + i * 15 - drift,
              top: 48 + i * 60 + 3 * _wave(t, i * .8),
              width: 250,
              height: 68,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: _glass(context),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: colors[i].withValues(alpha: .16),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icons[i], size: 18, color: colors[i]),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _chip(chips, i),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 7),
                          _line(75, 4, colors[i].withValues(alpha: .25)),
                        ],
                      ),
                    ),
                    _dot(
                      colors[i].withValues(
                        alpha: .7 + .3 * (_wave(t, i.toDouble()) + 1) / 2,
                      ),
                      7,
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            left: 274 + drift,
            top: 26 + 4 * _wave(t),
            child: const MascotImage(Mascot.winky, size: 74, animate: false),
          ),
        ],
      );
    },
  );
}

class PostValueHeroStage extends StatelessWidget {
  const PostValueHeroStage({
    super.key,
    required this.multiplierLabel,
    this.hasTrial = true,
  });
  final String multiplierLabel;
  final bool hasTrial;

  @override
  Widget build(BuildContext context) => _Stage(
    builder: (context, t) {
      final accent = hasTrial ? _gold : _blue;
      return Stack(
        children: [
          Positioned(left: 63, top: 14, child: _halo(accent, 274)),
          Positioned.fill(
            child: CustomPaint(
              painter: _AtmospherePainter(
                color: accent,
                phase: t,
                kind: _Atmosphere.rays,
              ),
            ),
          ),
          Positioned(
            left: 150,
            top: 73 + 4 * _wave(t),
            child: const MascotImage(Mascot.starry, size: 96, animate: false),
          ),
          Positioned(
            left: 252 + 7 * _wave(t),
            top: 68 + 5 * _wave(t, 1),
            child: PaintedCover(
              size: 52,
              seed: 'plan-plus',
              asset: paintedAsset('plan-plus'),
            ),
          ),
          Positioned(
            left: 145,
            top: 194,
            child: Transform.scale(
              scale: 1 + .025 * _wave(t),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 23,
                  vertical: 9,
                ),
                decoration: _glass(context, radius: AppRadius.pill),
                child: Text(
                  multiplierLabel,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

Widget _dot(Color color, double size) => Container(
  width: size,
  height: size,
  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
);
Widget _line(double width, double height, Color color) => Container(
  width: width,
  height: height,
  decoration: BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(height),
  ),
);
Widget _smallLabel(BuildContext context, String label, Color color) =>
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(fontSize: 9, color: AppColors.of(context).info),
      ),
    );

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(10, size.height * .75)
      ..cubicTo(
        size.width * .25,
        size.height * .72,
        size.width * .3,
        size.height * .43,
        size.width * .47,
        size.height * .55,
      )
      ..cubicTo(
        size.width * .65,
        size.height * .64,
        size.width * .7,
        size.height * .24,
        size.width - 10,
        size.height * .27,
      );
    canvas.drawPath(
      path,
      Paint()
        ..color = _blue.withValues(alpha: .8)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) => false;
}

enum _Atmosphere { grid, orbit, sunrise, rays }

class _AtmospherePainter extends CustomPainter {
  _AtmospherePainter({
    required this.color,
    required this.phase,
    required this.kind,
  });
  final Color color;
  final double phase;
  final _Atmosphere kind;
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = color.withValues(alpha: .17)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    if (kind == _Atmosphere.grid) {
      final dots = Paint()..color = color.withValues(alpha: .16);
      for (var x = 20.0; x < size.width; x += 24) {
        for (var y = 20.0; y < size.height; y += 24) {
          canvas.drawCircle(Offset(x, y), 1, dots);
        }
      }
    } else if (kind == _Atmosphere.orbit) {
      for (final radii in [const Size(130, 92), const Size(155, 116)]) {
        final rect = Rect.fromCenter(
          center: center,
          width: radii.width * 2,
          height: radii.height * 2,
        );
        for (var i = 0; i < 36; i++) {
          canvas.drawArc(rect, i * math.pi / 18, math.pi / 36, false, paint);
        }
        final angle = phase * 2 * math.pi + radii.width;
        canvas.drawCircle(
          center +
              Offset(
                math.cos(angle) * radii.width,
                math.sin(angle) * radii.height,
              ),
          3,
          Paint()..color = color.withValues(alpha: .7),
        );
      }
      for (final point in [
        const Offset(82, 74),
        const Offset(290, 57),
        const Offset(307, 148),
        const Offset(260, 238),
        const Offset(85, 220),
      ]) {
        canvas.drawLine(
          center,
          point,
          paint..color = color.withValues(alpha: .10),
        );
      }
    } else if (kind == _Atmosphere.sunrise) {
      for (var i = 0; i < 3; i++) {
        canvas.drawArc(
          Rect.fromCircle(
            center: const Offset(205, 160),
            radius: 100.0 + i * 15,
          ),
          math.pi * 1.05,
          math.pi * .9,
          false,
          paint,
        );
      }
    } else {
      for (var i = 0; i < 16; i++) {
        final angle = i * math.pi / 8;
        final direction = Offset(math.cos(angle), math.sin(angle));
        canvas.drawLine(
          center + direction * 85,
          center + direction * (95 + 8 * (_wave(phase, i.toDouble()) + 1)),
          paint,
        );
        if (i.isEven) {
          canvas.drawCircle(
            center + direction * 112,
            2,
            Paint()
              ..color = color.withValues(
                alpha: .35 + .25 * (_wave(phase, i.toDouble()) + 1) / 2,
              ),
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _AtmospherePainter oldDelegate) =>
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.kind != kind;
}
