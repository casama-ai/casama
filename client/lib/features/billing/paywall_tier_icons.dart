import 'package:material_ui/material_ui.dart';

/// A compact, custom brand mark for a paid tier.
class PaywallTierIcon extends StatelessWidget {
  const PaywallTierIcon({
    super.key,
    required this.tierCode,
    required this.selected,
    required this.brightness,
    this.size = 18,
  });

  final String tierCode;
  final bool selected;
  final Brightness brightness;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      key: Key('paywallTierIcon-$tierCode'),
      size: Size.square(size),
      painter: _TierPainter(tierCode, selected, brightness),
    );
  }
}

class _TierPainter extends CustomPainter {
  const _TierPainter(this.tier, this.selected, this.brightness);

  final String tier;
  final bool selected;
  final Brightness brightness;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final dark = brightness == Brightness.dark;
    final colors = selected
        ? [
            const Color(0xFFFFFFFF),
            const Color(0xFFFFE5FA),
            const Color(0xFFDDE1FF),
          ]
        : dark
        ? [
            const Color(0xFFF2B0EC),
            const Color(0xFFFFB1D4),
            const Color(0xFFBDC2FF),
          ]
        : [
            const Color(0xFF9C3A9E),
            const Color(0xFFB8407F),
            const Color(0xFF5562CF),
          ];
    final fill = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(const Rect.fromLTWH(2, 2, 20, 20));
    final glow = Paint()
      ..color = colors[1].withValues(alpha: selected ? .24 : .16)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);
    final highlight = Paint()
      ..color =
          (selected || dark ? const Color(0xFFFFFFFF) : const Color(0xFFFFE9FA))
              .withValues(alpha: .8)
      ..strokeWidth = .8
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    switch (tier.toLowerCase()) {
      case 'lite':
        final bolt = Path()
          ..moveTo(13.6, 2.5)
          ..lineTo(5.6, 13.2)
          ..lineTo(11.3, 13.2)
          ..lineTo(10.1, 21.5)
          ..lineTo(18.4, 10.6)
          ..lineTo(12.6, 10.6)
          ..close();
        canvas.drawPath(bolt, glow);
        canvas.drawPath(bolt, fill);
        canvas.drawPath(
          Path()
            ..moveTo(12.3, 5.4)
            ..lineTo(8.3, 11.4),
          highlight,
        );
        break;
      case 'plus':
        final mark = Path()
          ..moveTo(12, 2.3)
          ..cubicTo(13.1, 7.5, 15.1, 9.5, 20.6, 11.1)
          ..cubicTo(15.1, 12.6, 13.1, 15, 12, 20.5)
          ..cubicTo(10.8, 15, 8.8, 12.6, 3.4, 11.1)
          ..cubicTo(8.8, 9.5, 10.8, 7.5, 12, 2.3)
          ..close();
        canvas.drawPath(mark, glow);
        canvas.drawPath(mark, fill);
        canvas.drawPath(
          Path()
            ..moveTo(8, 10.5)
            ..quadraticBezierTo(10.8, 9.3, 11.7, 6.3),
          highlight,
        );
        canvas.drawCircle(const Offset(19.7, 18.7), 1.2, fill);
        break;
      case 'pro':
        final diamond = Path()
          ..moveTo(12, 3)
          ..lineTo(19.1, 10.5)
          ..lineTo(12, 20.5)
          ..lineTo(4.9, 10.5)
          ..close();
        canvas.drawPath(diamond, glow);
        canvas.drawPath(diamond, fill);
        canvas.drawPath(
          Path()
            ..moveTo(6.8, 10.5)
            ..lineTo(12, 5.1)
            ..lineTo(17.2, 10.5),
          highlight,
        );
        canvas.drawPath(
          Path()
            ..moveTo(12, 5.4)
            ..lineTo(10.2, 10.5)
            ..lineTo(12, 17.8),
          highlight..color = highlight.color.withValues(alpha: .48),
        );
        canvas.drawCircle(const Offset(3.4, 5), 1.1, fill);
        canvas.drawCircle(const Offset(20.5, 18.3), 1.3, fill);
        break;
      case 'max':
        final crest = Path()
          ..moveTo(3, 7.2)
          ..lineTo(7.7, 10)
          ..lineTo(12, 3.1)
          ..lineTo(16.3, 10)
          ..lineTo(21, 7.2)
          ..lineTo(19.1, 17.6)
          ..quadraticBezierTo(12, 20.8, 4.9, 17.6)
          ..close();
        canvas.drawPath(crest, glow);
        canvas.drawPath(crest, fill);
        canvas.drawPath(
          Path()
            ..moveTo(6.1, 15.5)
            ..quadraticBezierTo(12, 17.7, 17.9, 15.5),
          highlight,
        );
        canvas.drawCircle(
          const Offset(12, 10.8),
          1.25,
          Paint()
            ..color = selected || dark
                ? const Color(0xFFFFFFFF)
                : const Color(0xFFFFE9FA),
        );
        canvas.drawCircle(const Offset(12, 1.4), .8, fill);
        break;
      default:
        canvas.drawCircle(const Offset(12, 12), 7.5, glow);
        canvas.drawCircle(const Offset(12, 12), 7.5, fill);
        canvas.drawPath(
          Path()
            ..moveTo(12, 7)
            ..lineTo(12, 17)
            ..moveTo(7, 12)
            ..lineTo(17, 12),
          highlight..strokeWidth = 1.5,
        );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TierPainter oldDelegate) =>
      tier != oldDelegate.tier ||
      selected != oldDelegate.selected ||
      brightness != oldDelegate.brightness;
}
