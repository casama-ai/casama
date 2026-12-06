import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import 'invite_ask.dart' show InvitePlace;

/// Share to Story (docs/SHARE-GROWTH-PLAN.md §2.3): a 1080×1920 picture for Instagram Stories or
/// WhatsApp Status. One of three backgrounds, a headline in the calm top, the invite link as a QR
/// code on a white card in the calm band under the mascot, the code in big letters, and casama.ai at
/// the foot. Drawn offscreen with the app's own font, so it looks the same on every device.

/// The three story backgrounds (1080×1920).
const inviteStoryArt = [
  'assets/share/story-1.jpg',
  'assets/share/story-2.jpg',
  'assets/share/story-3.jpg',
];

/// The picture's size in pixels.
const inviteStorySize = Size(1080, 1920);

const _ink = Color(0xFF1B1035);

/// Reads background [index] of [inviteStoryArt]. Null when it can't be read.
Future<ui.Image?> loadInviteStoryArt(int index, {AssetBundle? bundle}) async {
  try {
    final data = await (bundle ?? rootBundle).load(
      inviteStoryArt[index % inviteStoryArt.length],
    );
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    return (await codec.getNextFrame()).image;
  } catch (_) {
    return null;
  }
}

/// Draws the story picture and returns it as PNG bytes. [art] is the background (a purple
/// gradient stands in without one); [headline] goes at the top, [scan] on the QR card.
Future<Uint8List> renderInviteStory({
  ui.Image? art,
  required String headline,
  required String link,
  required String code,
  required String scan,
  String site = 'casama.ai',
}) async {
  final w = inviteStorySize.width;
  final h = inviteStorySize.height;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, Offset.zero & inviteStorySize);

  // The background, cover-fitted.
  if (art != null) {
    final src = Size(art.width.toDouble(), art.height.toDouble());
    final fitted = applyBoxFit(BoxFit.cover, src, inviteStorySize);
    final from = Alignment.center.inscribe(fitted.source, Offset.zero & src);
    canvas.drawImageRect(
      art,
      from,
      Offset.zero & inviteStorySize,
      Paint()..filterQuality = FilterQuality.high,
    );
  } else {
    canvas.drawRect(
      Offset.zero & inviteStorySize,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset.zero,
          Offset(0, h),
          const [Color(0xFF2A1060), Color(0xFF7C3AED), Color(0xFF3B1A7A)],
          const [0, 0.55, 1],
        ),
    );
  }
  // Soft shade behind the headline and the site name, so white text reads on any background.
  canvas.drawRect(
    Rect.fromLTWH(0, 0, w, h * 0.3),
    Paint()
      ..shader = ui.Gradient.linear(Offset.zero, Offset(0, h * 0.3), const [
        Color(0x66000000),
        Color(0x00000000),
      ]),
  );
  canvas.drawRect(
    Rect.fromLTWH(0, h * 0.84, w, h * 0.16),
    Paint()
      ..shader = ui.Gradient.linear(Offset(0, h * 0.84), Offset(0, h), const [
        Color(0x00000000),
        Color(0x73000000),
      ]),
  );

  const shadow = [
    Shadow(color: Color(0x80000000), blurRadius: 18, offset: Offset(0, 4)),
  ];

  // The headline, in the top quarter.
  final title = _paragraph(
    headline,
    width: 900,
    size: 88,
    weight: FontWeight.w700,
    color: Colors.white,
    shadows: shadow,
    maxLines: 3,
    height: 1.12,
    align: TextAlign.center,
  );
  canvas.drawParagraph(
    title,
    Offset((w - 900) / 2, h * 0.075 + (h * 0.17 - title.height) / 2),
  );

  // The QR card, in the calm band (about 56% to 79% of the height).
  const cardW = 840.0;
  const pad = 44.0;
  const qr = 340.0;
  const cardH = qr + pad * 2;
  final card = RRect.fromRectAndRadius(
    Rect.fromLTWH((w - cardW) / 2, h * 0.565, cardW, cardH),
    const Radius.circular(56),
  );
  canvas.drawRRect(
    card.shift(const Offset(0, 14)),
    Paint()
      ..color = const Color(0x40000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30),
  );
  canvas.drawRRect(card, Paint()..color = Colors.white);
  final painter = QrPainter(
    data: link,
    version: QrVersions.auto,
    errorCorrectionLevel: QrErrorCorrectLevel.M,
    gapless: true,
    eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: _ink),
    dataModuleStyle: const QrDataModuleStyle(
      dataModuleShape: QrDataModuleShape.square,
      color: _ink,
    ),
  );
  canvas.save();
  canvas.translate(card.left + pad, card.top + pad);
  painter.paint(canvas, const Size.square(qr));
  canvas.restore();

  // Beside the code: "Scan to join", the code in big letters, the site.
  final textLeft = card.left + pad * 2 + qr;
  final textW = card.right - pad - textLeft;
  final scanP = _paragraph(
    scan,
    width: textW,
    size: 38,
    weight: FontWeight.w500,
    color: const Color(0xFF6B6385),
  );
  var codeSize = 92.0;
  var codeP = _paragraph(
    code,
    width: textW,
    size: codeSize,
    weight: FontWeight.w700,
    color: _ink,
    letterSpacing: 8,
  );
  // A code that doesn't fit wraps instead of overflowing, so shrink until it sits on one line.
  while ((codeP.computeLineMetrics().length > 1 || codeP.longestLine > textW) && codeSize > 40) {
    codeSize -= 6;
    codeP = _paragraph(
      code,
      width: textW,
      size: codeSize,
      weight: FontWeight.w700,
      color: _ink,
      letterSpacing: 6,
    );
  }
  final siteP = _paragraph(
    site,
    width: textW,
    size: 36,
    weight: FontWeight.w700,
    color: const Color(0xFF7C3AED),
  );
  final block = scanP.height + 8 + codeP.height + 14 + siteP.height;
  var y = card.top + (cardH - block) / 2;
  canvas.drawParagraph(scanP, Offset(textLeft, y));
  y += scanP.height + 8;
  canvas.drawParagraph(codeP, Offset(textLeft, y));
  y += codeP.height + 14;
  canvas.drawParagraph(siteP, Offset(textLeft, y));

  // casama.ai at the foot.
  final foot = _paragraph(
    site,
    width: w,
    size: 48,
    weight: FontWeight.w700,
    color: Colors.white,
    shadows: shadow,
    align: TextAlign.center,
    letterSpacing: 1,
  );
  canvas.drawParagraph(foot, Offset(0, h * 0.93 - foot.height / 2));

  final image = await recorder.endRecording().toImage(w.toInt(), h.toInt());
  try {
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return bytes!.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}

ui.Paragraph _paragraph(
  String text, {
  required double width,
  required double size,
  required FontWeight weight,
  required Color color,
  List<Shadow>? shadows,
  int? maxLines,
  double? height,
  double letterSpacing = 0,
  TextAlign align = TextAlign.start,
}) {
  final b =
      ui.ParagraphBuilder(
          ui.ParagraphStyle(
            textAlign: align,
            maxLines: maxLines,
            ellipsis: maxLines != null ? '…' : null,
          ),
        )
        ..pushStyle(
          ui.TextStyle(
            color: color,
            fontSize: size,
            fontWeight: weight,
            fontFamily: AppFonts.sans,
            height: height,
            letterSpacing: letterSpacing,
            shadows: shadows,
          ),
        )
        ..addText(text);
  return b.build()..layout(ui.ParagraphConstraints(width: width));
}

/// The story preview: swipe between the three backgrounds, then Share Picture. Pops true when it
/// was shared (or the platform can't say).
Future<bool> showInviteStorySheet(
  BuildContext context, {
  required String link,
  required String code,
  required String? name,
  required InvitePlace place,
}) async {
  final sent = await showAdaptiveSheet<bool>(
    context: context,
    dialogMaxWidth: 460,
    dialogMaxHeight: 900,
    builder: (_) =>
        InviteStorySheet(link: link, code: code, name: name, place: place),
  );
  return sent ?? false;
}

class InviteStorySheet extends StatefulWidget {
  const InviteStorySheet({
    super.key,
    required this.link,
    required this.code,
    this.name,
    required this.place,
  });

  final String link;
  final String code;
  final String? name;
  final InvitePlace place;

  @override
  State<InviteStorySheet> createState() => _InviteStorySheetState();
}

class _InviteStorySheetState extends State<InviteStorySheet> {
  final _pages = PageController(viewportFraction: 0.78);
  final _pictures = <int, Future<Uint8List?>>{};
  var _index = 0;
  var _busy = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<Uint8List?> _picture(int i) => _pictures[i] ??= () async {
    final l10n = context.l10n;
    final headline = widget.name != null
        ? l10n.inviteStoryHeadlineNamed(widget.name!)
        : l10n.inviteStoryHeadline;
    final scan = l10n.inviteStoryScan;
    final art = await loadInviteStoryArt(i);
    try {
      return await renderInviteStory(
        art: art,
        headline: headline,
        link: widget.link,
        code: widget.code,
        scan: scan,
      );
    } catch (_) {
      return null;
    } finally {
      art?.dispose();
    }
  }();

  Future<void> _share(BuildContext button) async {
    setState(() => _busy = true);
    final png = await _picture(_index);
    if (!mounted) return;
    setState(() => _busy = false);
    if (png == null) {
      showToast(context, context.l10n.inviteStoryFailed, kind: ToastKind.error);
      return;
    }
    Haptic.tap();
    Analytics.log('referral_shared', {
      'method': 'story',
      'place': widget.place.value,
      'named': widget.name != null,
    });
    final ok = await shareTracked(
      kind: ShareKind.inviteStory,
      place: widget.place.share,
      files: [
        XFile.fromData(png, mimeType: 'image/png', name: 'casama-invite.png'),
      ],
      names: const ['casama-invite.png'],
      origin: button.mounted ? shareOrigin(button) : null,
    );
    if (ok && mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final height = (MediaQuery.sizeOf(context).height * 0.55).clamp(
      300.0,
      560.0,
    );
    return Column(
      key: const Key('inviteStorySheet'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitle(l10n.inviteStory, subtitle: l10n.inviteStoryPick),
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _pages,
            itemCount: inviteStoryArt.length,
            onPageChanged: (i) {
              Haptic.select();
              setState(() => _index = i);
            },
            itemBuilder: (context, i) => AnimatedScale(
              scale: i == _index ? 1 : 0.92,
              duration: AppMotion.of(context, AppMotion.duration),
              curve: AppMotion.curve,
              child: Center(
                child: AspectRatio(
                  aspectRatio: inviteStorySize.width / inviteStorySize.height,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      child: FutureBuilder<Uint8List?>(
                        future: _picture(i),
                        builder: (context, snap) {
                          final png = snap.data;
                          if (png == null) {
                            return Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  inviteStoryArt[i],
                                  fit: BoxFit.cover,
                                  cacheWidth: 540,
                                  excludeFromSemantics: true,
                                ),
                                if (snap.connectionState !=
                                    ConnectionState.done)
                                  const Center(
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                              ],
                            );
                          }
                          return Image.memory(
                            png,
                            key: Key('inviteStoryPicture-$i'),
                            fit: BoxFit.cover,
                            gaplessPlayback: true,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpace.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < inviteStoryArt.length; i++)
              AnimatedContainer(
                duration: AppMotion.of(context, AppMotion.fast),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _index ? 18 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: i == _index
                      ? scheme.primary
                      : scheme.onSurfaceVariant.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.lg,
            AppSpace.md,
            AppSpace.lg,
            AppSpace.lg,
          ),
          child: Builder(
            builder: (button) => FilledButton.icon(
              key: const Key('inviteStoryShare'),
              onPressed: _busy ? null : () => _share(button),
              icon: _busy
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(LucideIcons.share2, size: 18),
              label: Text(l10n.inviteStoryShare),
            ),
          ),
        ),
      ],
    );
  }
}
