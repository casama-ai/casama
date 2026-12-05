import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/client_tuning.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/review_prompt.dart';
import '../../core/router.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/ask_sheet.dart';
import '../../ui/form_sheet.dart';
import '../../ui/painted_cover.dart';
import '../../ui/shell_header.dart';
import '../community/community.dart' show casamaCloudProvider;
import 'invite_friends.dart' show creditLabel, referralProvider;
import 'invite_links.dart';
import 'invite_share_sheet.dart';

/// Invites that spread (D-588, docs/INVITE-GROWTH-PLAN.md §4.5), while Casama Cloud is invite-only:
/// - the share text: "I saved you one of my 3 Casama invites";
/// - **Send an Invite**: "Who's it for?" (a first name, optional), then the share sheet;
/// - the one-time ask after a finished reply ([InviteAskPrompt]);
/// - the invites button on the Chats screen ([InvitesButton]).
///
/// Every line is about letting someone else in, never about getting in yourself (App Store 3.2.2).

/// Where an invite was sent from, sent with `referral_shared` and the invite sheet's events.
enum InvitePlace {
  settings('settings', SharePlace.settings),
  ask('ask', SharePlace.ask),
  chats('chats', SharePlace.chats),
  moment('moment', SharePlace.moment),
  runEnd('run_end', SharePlace.runEnd);

  const InvitePlace(this.value, this.share);

  /// The catalog value (`referral_shared.place`, `invite_sheet_*.place`).
  final String value;

  /// The same place for `share_result`.
  final SharePlace share;
}

/// The invites this person can give right now while Casama Cloud is invite-only (D-427): null when
/// the gate is open, the server has no invites, they're still locked, or none are left.
ReferralInvites? invitesToGive(Referral? r) {
  final invites = r?.invites;
  if (r == null || !r.enabled || r.link == null || r.code == null) return null;
  if (invites == null || !invites.unlocked || invites.left <= 0) return null;
  return invites;
}

final _nameShape = RegExp(r"^\p{L}[\p{L}\p{M} .'’-]*$", unicode: true);

/// A first name the invite page will greet (the website's own rule: 1 to 30 letters, spaces, dots,
/// hyphens or apostrophes, starting with a letter), or null.
String? invitedName(String? value) {
  final s = (value ?? '').trim().replaceAll(RegExp(r'\s+'), ' ');
  if (s.isEmpty || s.length > 30 || !_nameShape.hasMatch(s)) return null;
  return s;
}

/// The invite link, with the friend's first name for the page's greeting (`?to=`) when there is
/// one, and the website language (`?l=`, see [inviteLanguage]) when it isn't English.
String invitedLink(String link, String? name, {String? lang}) {
  final to = invitedName(name);
  if (to == null && lang == null) return link;
  final uri = Uri.parse(link);
  return uri
      .replace(queryParameters: {...uri.queryParameters, 'to': ?to, 'l': ?lang})
      .toString();
}

/// [invitedLink] in the app's language.
String invitedLinkFor(BuildContext context, String link, String? name) =>
    invitedLink(link, name, lang: inviteLanguage(Localizations.localeOf(context)));

/// What gets shared: while invites are scarce, "I saved you one of my 3 Casama invites"; otherwise
/// D-211's text. A first name goes in front ("Maya, I saved you…") and on the link.
String inviteShareText(BuildContext context, Referral r, {String? name}) {
  final l10n = context.l10n;
  final link = invitedLinkFor(context, r.link!, name);
  final invites = r.invites;
  final bonus = r.welcomeUsd > 0 ? creditLabel(context, r.welcomeUsd) : null;
  final text = invites != null
      ? (bonus != null
            ? l10n.inviteShareSavedBonus(invites.total, link, bonus)
            : l10n.inviteShareSaved(invites.total, link))
      : (bonus != null
            ? l10n.inviteFriendsShareTextBonus(link, r.code!, bonus)
            : l10n.inviteFriendsShareText(link, r.code!));
  final to = invitedName(name);
  return to == null ? text : l10n.inviteShareNamed(to, text);
}

/// Send an Invite: while invites are scarce, asks who it's for first; then the invite sheet
/// (preview, quick-send apps, story, QR, contacts: [InviteShareSheet]). [origin] places the system
/// share sheet on iPad and macOS.
Future<void> sendInvite(
  BuildContext context,
  Referral r,
  InvitePlace place, {
  Rect? origin,
}) async {
  String? name;
  if (r.invites != null) {
    name = await showAdaptiveSheet<String>(
      context: context,
      dialogMaxWidth: 460,
      builder: (_) => const InviteNameSheet(),
    );
    // Closing the sheet sends nothing.
    if (name == null || !context.mounted) return;
  }
  await showInviteShareSheet(context, r, place, name: invitedName(name), origin: origin);
}

/// "Who's it for?": an optional first name. Pops with the name ('' for none), or null when closed.
class InviteNameSheet extends StatefulWidget {
  const InviteNameSheet({super.key});

  @override
  State<InviteNameSheet> createState() => _InviteNameSheetState();
}

class _InviteNameSheetState extends State<InviteNameSheet> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _done() => Navigator.of(context).pop(_name.text.trim());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.ticket,
      title: l10n.inviteNameTitle,
      subtitle: l10n.inviteNameHelp,
      submitLabel: l10n.inviteNameShare,
      submitIcon: LucideIcons.share2,
      submitKey: const Key('inviteNameShare'),
      onSubmit: _done,
      children: [
        TextField(
          key: const Key('inviteNameField'),
          controller: _name,
          autofocus: true,
          maxLength: 30,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.givenName],
          decoration: InputDecoration(hintText: l10n.inviteNameHint),
          onSubmitted: (_) => _done(),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------------------- the one-time ask

/// "Who else would use this?" (D-588 #7): after a finished reply the person asked for, once per
/// device, ever. "Not Now" (or closing it) is final.
///
/// Asks when: Casama Cloud, the remote flag `invite_ask` not off, no error showed this session, at
/// least [minReplies] finished replies on this device, the store's rating sheet, the testimonial ask
/// and the star ask not shown in the last [gapDays] days (they wait after this one too), and the
/// server says invites are unlocked and left while new accounts are by invitation. The store's sheet
/// keeps first place: a reply that showed another ask only counts here.
class InviteAskPrompt {
  InviteAskPrompt(
    this._ref, {
    DateTime Function()? now,
    Duration delay = const Duration(seconds: 3),
    Future<bool?> Function(BuildContext context, Referral r)? show,
    BuildContext? Function()? context,
  }) : _now = now ?? DateTime.now,
       // ignore: prefer_initializing_formals
       _delay = delay,
       _show = show ?? showInviteAskSheet,
       // ignore: prefer_initializing_formals
       _context = context;

  final Ref _ref;
  final DateTime Function() _now;
  final Duration _delay;
  final Future<bool?> Function(BuildContext context, Referral r) _show;

  /// Where the sheet opens; the app's navigator unless a test gives one.
  final BuildContext? Function()? _context;

  static int get minReplies => ClientTuning.inviteMinReplies;
  static int get gapDays => ClientTuning.inviteGapDays;

  static const repliesKey = 'casama.inviteAsk.replies';
  static const askedKey = 'casama.inviteAsk.asked';
  // The other asks' records (review_prompt.dart, testimonials.dart, community.dart).
  static const _otherAskedKeys = [
    'casama.review.asked',
    'casama.testimonial.asked',
    'casama.starAsk.asked',
  ];

  var _busy = false;

  /// Whether this device's rules hold at reply number [replies] (the stored count when null).
  /// Doesn't count or ask the server.
  @visibleForTesting
  Future<bool> due({int? replies}) async {
    final p = await SharedPreferences.getInstance();
    if (p.getString(askedKey) != null) return false;
    final n = replies ?? (p.getInt(repliesKey) ?? 0);
    if (n < minReplies) return false;
    final now = _now();
    for (final key in _otherAskedKeys) {
      final at = DateTime.tryParse(p.getString(key) ?? '');
      if (at != null && now.difference(at) < Duration(days: gapDays)) {
        return false;
      }
    }
    return true;
  }

  /// A reply the person asked for finished. [anotherShown]: another ask showed for it, so this one
  /// only counts the reply. Returns whether the ask showed.
  Future<bool> moment({
    bool Function()? stillIdle,
    bool anotherShown = false,
  }) async {
    if (_busy || !_ref.mounted) return false;
    _busy = true;
    try {
      final p = await SharedPreferences.getInstance();
      final n = (p.getInt(repliesKey) ?? 0) + 1;
      await p.setInt(repliesKey, n);
      if (anotherShown || ReviewPrompt.errorThisSession) return false;
      if (_ref.read(casamaCloudProvider) != true) return false;
      final flags = _ref.read(remoteConfigProvider).value?.flags ?? const {};
      if (flags['invite_ask'] == false) return false;
      if (!await due(replies: n)) return false;
      if (!_ref.mounted) return false;
      final r = await _ref.read(backendProvider).referral();
      if (!_ref.mounted) return false;
      // The Chats button follows what the server says now (invites unlock after a first chat).
      final cached = _ref.read(referralProvider).value;
      if (cached?.invites?.left != r.invites?.left ||
          cached?.invites?.unlocked != r.invites?.unlocked) {
        _ref.invalidate(referralProvider);
      }
      final invites = invitesToGive(r);
      if (invites == null) return false;
      await Future<void>.delayed(_delay);
      if (ReviewPrompt.errorThisSession ||
          (stillIdle != null && !stillIdle()) ||
          !_ref.mounted) {
        return false;
      }
      final context =
          _context?.call() ??
          _ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
      if (context == null || !context.mounted) return false;
      // Once per device, ever: recorded before it shows, so nothing can show it twice.
      await p.setString(askedKey, _now().toIso8601String());
      unawaited(
        Analytics.capture(
          'invite_ask_shown',
          properties: {'invites_left': invites.left},
        ),
      );
      if (!context.mounted) return false;
      final send = await _show(context, r);
      if (send == true) {
        if (context.mounted) await sendInvite(context, r, InvitePlace.ask);
      } else {
        unawaited(Analytics.capture('invite_ask_dismissed'));
      }
      return true;
    } catch (_) {
      return false;
    } finally {
      _busy = false;
    }
  }
}

final inviteAskProvider = Provider<InviteAskPrompt>(
  (ref) => InviteAskPrompt(ref),
);

/// The ask itself: true when Send an Invite was tapped; false or null for Not Now or closing it.
Future<bool?> showInviteAskSheet(BuildContext context, Referral r) =>
    showAdaptiveSheet<bool>(
      context: context,
      dialogMaxWidth: 440,
      builder: (_) => InviteAskSheet(referral: r),
    );

class InviteAskSheet extends StatelessWidget {
  const InviteAskSheet({super.key, required this.referral});

  final Referral referral;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = referral;
    final left = r.invites?.left ?? 0;
    final reward = r.rewardUsd > 0 && r.rewardUsd == r.welcomeUsd
        ? l10n.inviteAskRewardBoth(creditLabel(context, r.rewardUsd))
        : r.rewardUsd > 0
        ? l10n.inviteAskReward(creditLabel(context, r.rewardUsd))
        : null;
    return AskSheet(
      key: const Key('inviteAskSheet'),
      colors: const [Color(0xFF8B5CF6), Color(0xFFFF6FAE)],
      hero: _InviteHero(left: left),
      title: l10n.inviteAskTitle,
      body: l10n.inviteAskBody(left),
      detail: reward == null
          ? null
          : AskDetailCard(
              key: const Key('inviteAskReward'),
              tint: const Color(0xFF22C55E),
              leading: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF22C55E).withValues(alpha: context.isDark ? 0.25 : 0.16),
                  borderRadius: BorderRadius.circular(11),
                ),
                alignment: Alignment.center,
                child: Icon(LucideIcons.gift, size: 20, color: context.isDark ? const Color(0xFF4ADE80) : const Color(0xFF15803D)),
              ),
              title: reward,
            ),
      primaryLabel: l10n.inviteAskSend,
      primaryIcon: LucideIcons.sendDir,
      primaryKey: const Key('inviteAskSend'),
      onPrimary: () => Navigator.of(context).pop(true),
      secondaryLabel: l10n.inviteAskNotNow,
      onSecondary: () => Navigator.of(context).pop(false),
    );
  }
}

/// The painted invitation, with how many are left on a ticket stub at its corner.
class _InviteHero extends StatelessWidget {
  const _InviteHero({required this.left});

  final int left;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return SizedBox(
      width: 168,
      height: 140,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          const PaintedHero(name: 'invite', size: 120, icon: LucideIcons.ticket, float: true),
          if (left > 0)
            PositionedDirectional(
              end: 0,
              top: 2,
              child: Container(
                key: const Key('inviteAskLeft'),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 3))],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(LucideIcons.ticket, size: 14, color: Color(0xFF8B5CF6)),
                    const SizedBox(width: 4),
                    Text('×$left', style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, fontFeatures: AppText.tabular)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------------- the Chats button

/// A ticket on the Chats screen while this person has invites to give (D-588 #8). Opens Invite
/// Friends; the tooltip says how many are left.
class InvitesButton extends ConsumerWidget {
  const InvitesButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invites = invitesToGive(ref.watch(referralProvider).value);
    if (invites == null) return const SizedBox.shrink();
    return HeaderIconButton(
      key: const Key('chatsInvites'),
      icon: LucideIcons.ticket,
      badge: true,
      tooltip: context.l10n.inviteFriendsInvitesLeft(invites.left),
      onPressed: () => context.push('/settings/invite'),
    );
  }
}
