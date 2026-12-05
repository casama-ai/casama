import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/haptics.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import 'invite_ask.dart' show InvitePlace;

/// Show QR Code (docs/SHARE-GROWTH-PLAN.md §2.3): the invite link as a big, bright QR code for a
/// friend standing next to you, the code under it, and a way to share it as a picture. Always on
/// white, whatever the theme, so any camera reads it.

const _ink = Color(0xFF1B1035);

/// Opens the QR screen full screen, above the sheet that opened it.
Future<void> openInviteQr(
  BuildContext context, {
  required String link,
  required String code,
  required InvitePlace place,
}) => Navigator.of(context, rootNavigator: true).push<void>(
  PageRouteBuilder<void>(
    opaque: true,
    transitionDuration: AppMotion.of(context, AppMotion.duration),
    reverseTransitionDuration: AppMotion.of(context, AppMotion.fast),
    pageBuilder: (_, _, _) =>
        InviteQrScreen(link: link, code: code, place: place),
    transitionsBuilder: (_, animation, _, child) => FadeTransition(
      opacity: animation,
      child: ScaleTransition(
        scale: Tween(
          begin: 0.96,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: AppMotion.curve)),
        child: child,
      ),
    ),
  ),
);

/// The QR code as a square PNG picture with the code under it, for sharing.
Future<Uint8List> renderInviteQr({
  required String link,
  required String code,
}) async {
  const w = 1080.0;
  const h = 1260.0;
  const qr = 860.0;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, w, h));
  canvas.drawRect(
    const Rect.fromLTWH(0, 0, w, h),
    Paint()..color = Colors.white,
  );
  canvas.save();
  canvas.translate((w - qr) / 2, 110);
  QrPainter(
    data: link,
    version: QrVersions.auto,
    errorCorrectionLevel: QrErrorCorrectLevel.M,
    gapless: true,
    eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: _ink),
    dataModuleStyle: const QrDataModuleStyle(
      dataModuleShape: QrDataModuleShape.square,
      color: _ink,
    ),
  ).paint(canvas, const Size.square(qr));
  canvas.restore();
  final b = ui.ParagraphBuilder(ui.ParagraphStyle(textAlign: TextAlign.center))
    ..pushStyle(
      ui.TextStyle(
        color: _ink,
        fontSize: 96,
        fontWeight: FontWeight.w700,
        fontFamily: AppFonts.sans,
        letterSpacing: 14,
      ),
    )
    ..addText(code);
  final p = b.build()..layout(const ui.ParagraphConstraints(width: w));
  canvas.drawParagraph(p, Offset(0, 110 + qr + (h - 110 - qr - p.height) / 2));
  final image = await recorder.endRecording().toImage(w.toInt(), h.toInt());
  try {
    return (await image.toByteData(format: ui.ImageByteFormat.png))!.buffer
        .asUint8List();
  } finally {
    image.dispose();
  }
}

class InviteQrScreen extends StatelessWidget {
  const InviteQrScreen({
    super.key,
    required this.link,
    required this.code,
    required this.place,
  });

  final String link;
  final String code;
  final InvitePlace place;

  Future<void> _share(BuildContext context) async {
    Haptic.tap();
    final origin = shareOrigin(context);
    final png = await renderInviteQr(link: link, code: code);
    await shareTracked(
      kind: ShareKind.inviteQr,
      place: place.share,
      files: [
        XFile.fromData(
          png,
          mimeType: 'image/png',
          name: 'casama-invite-qr.png',
        ),
      ],
      names: const ['casama-invite-qr.png'],
      origin: origin,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Bright and the same in light and dark: a QR code reads best dark on white.
    return Theme(
      data: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7C3AED)),
        fontFamily: AppFonts.sans,
      ),
      child: Scaffold(
        key: const Key('inviteQrScreen'),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) {
              final side = (c.maxWidth - AppSpace.xl * 2)
                  .clamp(160.0, 420.0)
                  .toDouble();
              final qr = side
                  .clamp(160.0, (c.maxHeight * 0.52).clamp(160.0, 420.0))
                  .toDouble();
              return Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: IconButton(
                      key: const Key('inviteQrClose'),
                      tooltip: l10n.inviteQrClose,
                      icon: const Icon(LucideIcons.x, color: _ink),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpace.xl,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: c.maxHeight - 140,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              l10n.inviteQrTitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: _ink,
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(height: AppSpace.xs),
                            Text(
                              l10n.inviteQrBody,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF6B6385),
                                fontSize: 15,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: AppSpace.xl),
                            Container(
                              padding: const EdgeInsets.all(AppSpace.md),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                                border: Border.all(
                                  color: const Color(0xFFEDE9FE),
                                  width: 2,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x1F7C3AED),
                                    blurRadius: 32,
                                    offset: Offset(0, 12),
                                  ),
                                ],
                              ),
                              child: QrImageView(
                                key: const Key('inviteQrCode'),
                                data: link,
                                size: qr,
                                padding: EdgeInsets.zero,
                                backgroundColor: Colors.white,
                                errorCorrectionLevel: QrErrorCorrectLevel.M,
                                semanticsLabel: l10n.inviteQrTitle,
                                eyeStyle: const QrEyeStyle(
                                  eyeShape: QrEyeShape.square,
                                  color: _ink,
                                ),
                                dataModuleStyle: const QrDataModuleStyle(
                                  dataModuleShape: QrDataModuleShape.square,
                                  color: _ink,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpace.lg),
                            Text(
                              l10n.inviteQrCode(code),
                              key: const Key('inviteQrCodeText'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: _ink,
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 4,
                                fontFeatures: AppText.tabular,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              link.replaceFirst(RegExp('^https?://'), ''),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF7C3AED),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpace.xl,
                      AppSpace.sm,
                      AppSpace.xl,
                      AppSpace.lg,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Builder(
                        builder: (button) => SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            key: const Key('inviteQrShare'),
                            onPressed: () => _share(button),
                            icon: const Icon(LucideIcons.share2, size: 18),
                            label: Text(l10n.inviteQrShare),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
