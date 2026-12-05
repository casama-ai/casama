import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/mascot.dart';
import 'invite_friends.dart' show referralProvider;

/// Made with Casama (docs/SHARE-GROWTH-PLAN.md §2.6): a slim strip under a card picture shared from
/// chat, with the small Casama mark, "Made with Casama" and the person's invite link
/// (casama.ai/i/CODE) when they have one, else casama.ai.

/// What the strip says for this person: the label and the link to show (no scheme).
({String label, String link}) madeWithCasamaWords(BuildContext context) {
  String? link;
  try {
    final r = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(referralProvider).value;
    if (r != null && r.enabled && r.code != null) link = r.link;
  } catch (_) {}
  final shown = (link ?? 'casama.ai')
      .replaceFirst(RegExp('^https?://'), '')
      .replaceFirst(RegExp(r'/+$'), '');
  return (label: context.l10n.madeWithCasama, link: shown);
}

/// [card] (drawn at [scale] pixels per point) with the strip under it, as PNG bytes. The strip is
/// as wide as the card; the card itself is left as it was drawn.
Future<Uint8List> withMadeWithCasama(
  ui.Image card, {
  required String label,
  required String link,
  double scale = 3,
  AssetBundle? bundle,
}) async {
  final s = scale;
  final w = card.width.toDouble();
  final gap = 6 * s;
  final stripH = 34 * s;
  final h = card.height + gap + stripH;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, w, h));
  canvas.drawImage(
    card,
    Offset.zero,
    Paint()..filterQuality = FilterQuality.high,
  );

  final strip = RRect.fromRectAndRadius(
    Rect.fromLTWH(0, card.height + gap, w, stripH),
    Radius.circular(12 * s),
  );
  canvas.drawRRect(strip, Paint()..color = const Color(0xFFF5F3FF));
  canvas.drawRRect(
    strip.deflate(0.5 * s),
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s
      ..color = const Color(0xFFE4DDFB),
  );

  final pad = 10 * s;
  var x = strip.left + pad;
  final mark = await _mark((20 * s).round(), bundle);
  if (mark != null) {
    final size = 20 * s;
    canvas.drawImageRect(
      mark,
      Rect.fromLTWH(0, 0, mark.width.toDouble(), mark.height.toDouble()),
      Rect.fromLTWH(x, strip.center.dy - size / 2, size, size),
      Paint()..filterQuality = FilterQuality.high,
    );
    mark.dispose();
    x += size + 6 * s;
  }
  final right = strip.right - pad;
  final linkP = _text(
    link,
    12 * s,
    FontWeight.w700,
    const Color(0xFF6D28D9),
    maxWidth: (right - x) * 0.62,
  );
  final labelP = _text(
    label,
    12.5 * s,
    FontWeight.w600,
    const Color(0xFF2A2140),
    maxWidth: right - x - linkP.longestLine - 8 * s,
  );
  canvas.drawParagraph(labelP, Offset(x, strip.center.dy - labelP.height / 2));
  canvas.drawParagraph(
    linkP,
    Offset(right - linkP.longestLine, strip.center.dy - linkP.height / 2),
  );

  final image = await recorder.endRecording().toImage(w.toInt(), h.ceil());
  try {
    return (await image.toByteData(format: ui.ImageByteFormat.png))!.buffer
        .asUint8List();
  } finally {
    image.dispose();
  }
}

Future<ui.Image?> _mark(int px, AssetBundle? bundle) async {
  try {
    final data = await (bundle ?? rootBundle).load(Mascot.winky.stillAsset);
    final codec = await ui.instantiateImageCodec(
      data.buffer.asUint8List(),
      targetWidth: px,
      targetHeight: px,
    );
    return (await codec.getNextFrame()).image;
  } catch (_) {
    return null;
  }
}

ui.Paragraph _text(
  String text,
  double size,
  FontWeight weight,
  Color color, {
  required double maxWidth,
}) {
  final b = ui.ParagraphBuilder(ui.ParagraphStyle(maxLines: 1, ellipsis: '…'))
    ..pushStyle(
      ui.TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,
        fontFamily: AppFonts.sans,
      ),
    )
    ..addText(text);
  return b.build()
    ..layout(ui.ParagraphConstraints(width: maxWidth < 1 ? 1 : maxWidth));
}
