import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../chat/widgets/intro_video.dart' show showIntroFilm;
import 'invite_ask.dart';
import 'invite_contacts.dart';
import 'invite_friends.dart' show creditLabel;
import 'invite_links.dart';
import 'invite_qr.dart';
import 'invite_story.dart';

/// The invite sheet (docs/SHARE-GROWTH-PLAN.md §2.3): after "Who's it for?", a preview of the
/// card the link unfurls to, one-tap sends (WhatsApp, Telegram, Messages, Email, More), Share to
/// Story, Show QR Code, From Contacts, Copy Link, and the film.
///
/// Logs `invite_sheet_opened` / `invite_sheet_closed` (sent or closed), `referral_shared` for each
/// way picked, and `share_result` for what came of it.
Future<void> showInviteShareSheet(
  BuildContext context,
  Referral r,
  InvitePlace place, {
  String? name,
  Rect? origin,
}) async {
  final outcome = InviteSheetOutcome();
  Analytics.log('invite_sheet_opened', {'place': place.value});
  await showAdaptiveSheet<void>(
    context: context,
    dialogMaxWidth: 480,
    dialogMaxHeight: 860,
    builder: (_) => InviteShareSheet(
      referral: r,
      place: place,
      name: name,
      outcome: outcome,
    ),
  );
  Analytics.log('invite_sheet_closed', {
    'place': place.value,
    'outcome': outcome.sent ? 'sent' : 'closed',
  });
}

/// Whether anything was sent, shown or copied from the sheet, for `invite_sheet_closed`.
class InviteSheetOutcome {
  bool sent = false;
}

/// Opens a quick-send address outside the app. Overridable in tests.
@visibleForTesting
Future<bool> Function(Uri uri) inviteLaunch = (uri) async {
  try {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    return false;
  }
};

/// The `share_result` target for a quick-send app (the catalog's closed list).
String quickSendTarget(QuickSend q) => switch (q) {
  QuickSend.whatsapp => 'whatsapp',
  QuickSend.telegram => 'telegram',
  QuickSend.sms => 'messages',
  QuickSend.email => 'mail',
};

/// Opens [q] with [text] (to [phone] or [email] when a contact was picked) and logs it. Says
/// whether the app opened; when it didn't, a toast points to More.
Future<bool> sendInviteVia(
  BuildContext context,
  QuickSend q, {
  required String text,
  required String link,
  required InvitePlace place,
  required bool named,
  String method = '',
  String? phone,
  String? email,
}) async {
  Haptic.tap();
  final uri = quickSendUri(
    q,
    text: text,
    link: link,
    subject: context.l10n.inviteEmailSubject,
    phone: phone,
    email: email,
  );
  Analytics.log('referral_shared', {
    'method': method.isEmpty ? q.method : method,
    'place': place.value,
    'named': named,
  });
  final ok = await inviteLaunch(uri);
  logDirectShare(
    kind: ShareKind.inviteLink,
    place: place.share,
    target: quickSendTarget(q),
    sent: ok,
  );
  if (!ok && context.mounted) {
    showToast(context, context.l10n.inviteSendFailed, kind: ToastKind.warning);
  }
  return ok;
}

class InviteShareSheet extends StatefulWidget {
  const InviteShareSheet({
    super.key,
    required this.referral,
    required this.place,
    this.name,
    required this.outcome,
  });

  final Referral referral;
  final InvitePlace place;

  /// The friend's first name, already checked ([invitedName]), or null.
  final String? name;
  final InviteSheetOutcome outcome;

  @override
  State<InviteShareSheet> createState() => _InviteShareSheetState();
}

class _InviteShareSheetState extends State<InviteShareSheet> {
  Referral get r => widget.referral;
  bool get named => widget.name != null;

  String get _link => invitedLinkFor(context, r.link!, widget.name);
  String get _text => inviteShareText(context, r, name: widget.name);

  void _sent() => widget.outcome.sent = true;

  void _log(String method) => Analytics.log('referral_shared', {
    'method': method,
    'place': widget.place.value,
    'named': named,
  });

  Future<void> _quick(QuickSend q) async {
    if (await sendInviteVia(
      context,
      q,
      text: _text,
      link: _link,
      place: widget.place,
      named: named,
    )) {
      _sent();
    }
  }

  Future<void> _more(BuildContext button) async {
    Haptic.tap();
    _log('share');
    final ok = await shareTracked(
      kind: ShareKind.inviteLink,
      place: widget.place.share,
      text: _text,
      subject: context.l10n.inviteEmailSubject,
      origin: shareOrigin(button),
    );
    if (ok) _sent();
  }

  Future<void> _copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: _link));
    } catch (_) {
      return;
    }
    Haptic.confirm();
    _log('copy');
    logDirectShare(
      kind: ShareKind.inviteLink,
      place: widget.place.share,
      target: 'copy',
    );
    _sent();
    if (mounted) showMessage(context, context.l10n.inviteFriendsCopied);
  }

  Future<void> _story() async {
    Haptic.tap();
    final ok = await showInviteStorySheet(
      context,
      link: _link,
      code: r.code!,
      name: widget.name,
      place: widget.place,
    );
    if (ok) _sent();
  }

  Future<void> _qr() async {
    Haptic.tap();
    _log('qr');
    _sent();
    await openInviteQr(
      context,
      link: _link,
      code: r.code!,
      place: widget.place,
    );
  }

  Future<void> _contacts() async {
    Haptic.tap();
    final ok = await inviteFromContacts(context, r, place: widget.place);
    if (ok) _sent();
  }

  String _perk(BuildContext context) {
    final l10n = context.l10n;
    if (r.welcomeUsd > 0) {
      return l10n.inviteCardPerkBonus(creditLabel(context, r.welcomeUsd));
    }
    if (r.invites != null) return l10n.inviteCardPerkScarce;
    return l10n.inviteCardPerk;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final targets = quickSendTargets();
    return SingleChildScrollView(
      key: const Key('inviteShareSheet'),
      padding: const EdgeInsets.fromLTRB(
        AppSpace.lg,
        AppSpace.xs,
        AppSpace.lg,
        AppSpace.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.inviteSheetTitle,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            named
                ? l10n.inviteSheetSubtitleNamed(widget.name!)
                : l10n.inviteSheetSubtitle,
            style: context.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpace.md),
          InviteCardPreview(
            headline: named
                ? l10n.inviteCardHeadlineNamed(widget.name!)
                : l10n.inviteCardHeadline,
            perk: _perk(context),
            link: _link,
          ).appCardEntrance(),
          const SizedBox(height: AppSpace.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final q in targets)
                Expanded(
                  child: _QuickButton.of(context, q, onTap: () => _quick(q)),
                ),
              Expanded(
                child: Builder(
                  builder: (button) => _QuickButton(
                    key: const Key('inviteSendMore'),
                    icon: LucideIcons.ellipsis,
                    label: l10n.inviteSendMore,
                    color: scheme.onSurfaceVariant,
                    neutral: true,
                    onTap: () => _more(button),
                  ),
                ),
              ),
            ],
          ).appListItemEntrance(2),
          const SizedBox(height: AppSpace.lg),
          GroupedCard(
            children: [
              GroupedTile(
                key: const Key('inviteStory'),
                icon: LucideIcons.images,
                iconColor: const Color(0xFFE1306C),
                title: l10n.inviteStory,
                subtitle: l10n.inviteStoryHelp,
                onTap: _story,
              ),
              GroupedTile(
                key: const Key('inviteQr'),
                icon: LucideIcons.qrCode,
                iconColor: const Color(0xFF8B5CF6),
                title: l10n.inviteQr,
                subtitle: l10n.inviteQrHelp,
                onTap: _qr,
              ),
              if (inviteContactsSupported())
                GroupedTile(
                  key: const Key('inviteContacts'),
                  icon: LucideIcons.bookUser,
                  iconColor: const Color(0xFF0EA5E9),
                  title: l10n.inviteContacts,
                  subtitle: l10n.inviteContactsHelp,
                  onTap: _contacts,
                ),
              GroupedTile(
                key: const Key('inviteCopyLink'),
                icon: LucideIcons.link,
                title: l10n.inviteFriendsCopyLink,
                subtitle: l10n.inviteCopyLinkHelp,
                showChevron: false,
                trailing: Icon(
                  LucideIcons.copy,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
                onTap: _copy,
              ),
            ],
          ).appListItemEntrance(4),
          const SizedBox(height: AppSpace.sm),
          Center(
            child: TextButton.icon(
              key: const Key('inviteWatchFilm'),
              onPressed: () => showIntroFilm(context, 'invite'),
              icon: const Icon(LucideIcons.circlePlay, size: 18),
              label: Text(l10n.inviteWatchFilm),
            ),
          ),
        ],
      ),
    );
  }
}

/// One quick-send app: a round brand-colored button with its name under it.
class _QuickButton extends StatelessWidget {
  const _QuickButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.neutral = false,
  });

  factory _QuickButton.of(
    BuildContext context,
    QuickSend q, {
    required VoidCallback onTap,
  }) {
    final l10n = context.l10n;
    final (icon, label, color) = switch (q) {
      QuickSend.whatsapp => (
        LucideIcons.messageCircle,
        l10n.inviteSendWhatsApp,
        const Color(0xFF25D366),
      ),
      QuickSend.telegram => (
        LucideIcons.send,
        l10n.inviteSendTelegram,
        const Color(0xFF229ED9),
      ),
      QuickSend.sms => (
        LucideIcons.messageSquareText,
        l10n.inviteSendMessages,
        const Color(0xFF34C759),
      ),
      QuickSend.email => (
        LucideIcons.mail,
        l10n.inviteSendEmail,
        const Color(0xFF3B82F6),
      ),
    };
    return _QuickButton(
      key: Key('inviteSend-${q.name}'),
      icon: icon,
      label: label,
      color: color,
      onTap: onTap,
    );
  }

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool neutral;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.tile),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpace.xxs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: neutral ? scheme.surfaceContainerHighest : color,
                  boxShadow: neutral
                      ? null
                      : [
                          BoxShadow(
                            color: color.withValues(alpha: 0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                alignment: Alignment.center,
                child: Icon(
                  icon,
                  size: 24,
                  color: neutral ? scheme.onSurface : Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the invite link looks like in a chat app: the server's card (purple art, the greeting and
/// the perk) over the site's name and the link, drawn here so the person sees it before sending.
class InviteCardPreview extends StatelessWidget {
  const InviteCardPreview({
    super.key,
    required this.headline,
    required this.perk,
    required this.link,
  });

  final String headline;
  final String perk;
  final String link;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final shown = link.replaceFirst(RegExp('^https?://'), '');
    return Semantics(
      container: true,
      label: '$headline. $perk',
      child: Container(
        key: const Key('inviteCardPreview'),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: colors.hairline),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF5B21B6)
                  .withValues(alpha: context.isDark ? 0.35 : 0.18),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1.91,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    // The link preview's own art: the mascot on the right, clear of the headline.
                    'assets/share/invite-card.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    cacheWidth: 900,
                    excludeFromSemantics: true,
                    errorBuilder: (_, _, _) => const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF8B5CF6), Color(0xFF4C1D95)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: [0, 0.75],
                        colors: [Color(0x991E0B3D), Color(0x001E0B3D)],
                      ),
                    ),
                  ),
                  // The text keeps to the left 60%, like the link preview the friend sees.
                  Positioned.fill(
                    left: AppSpace.md,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: 0.6,
                        child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          headline,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          perk,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.86),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.md,
                AppSpace.sm,
                AppSpace.md,
                AppSpace.sm,
              ),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.link,
                    size: 14,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      shown,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
