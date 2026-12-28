import 'package:flutter/foundation.dart';
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_browser/app_browser_flag.dart' show appBrowserTitleFor, kAppBrowserCode;
import '../voice/call_tools_sheet.dart';
import '../chat/chat_detail.dart';
import '../../core/fold/fold.dart';
import '../../core/age_range.dart';
import '../../core/ai_consent_device.dart';
import '../../core/app_language.dart';
import '../../core/local_cache.dart' show cacheClear, localCacheProvider;
import '../../core/media_cache.dart' show MediaCache;
import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/distribution.dart' show isMicrosoftStoreBuild, isSnapBuild, kDistribution, upsellsAllowed;
import '../desktop/full_app_row.dart';
import '../../core/mac_bridge.dart';
import '../island/island_settings.dart';
import '../../core/app_update/update_ui.dart';
import '../../core/updater.dart';
import '../../core/display_text.dart';
import '../../core/text_fold.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../core/haptics.dart';
import '../../core/default_assistant.dart';
import '../../core/link_browser.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/form_sheet.dart';
import '../voice/wake_word.dart';
import '../voice/wake_word_sheet.dart';
import '../../ui/page.dart';
import 'about_you_screen.dart';
import 'appearance_screen.dart';
import 'me_avatar.dart';
import 'settings_search_index.dart';
import 'version_indicator.dart';
import '../chat/widgets/intro_video.dart' show showIntroFilm;
import '../../ui/app_card.dart';
import '../../ui/shell_header.dart';
import '../admin/admin_screen.dart';
import '../link/link_screen.dart';
import '../../core/remote_config.dart' show remoteFlag;
import '../devices/other_devices_sheet.dart';
import '../link/pair_device_sheet.dart';
import '../notifications/email_tips.dart';
import 'qa_wipe.dart';
import '../notifications/gallery_digest.dart';
import '../notifications/newsletter.dart';
import '../app_lock/app_lock.dart';
import '../notifications/push_prefs.dart';
import '../notifications/quiet_hours.dart';
import '../voice/full_screen_calls.dart';
import '../companion/companion.dart';
import '../referrals/invite_friends.dart';
import '../sites/domains_providers.dart';
import '../cloud_models/cloud_account_section.dart';
import '../privacy/ai_consent_step.dart' show aiConsentNeededProvider;
import '../welcome/first_value_gate.dart' show onboardingMilestonesProvider;
import '../welcome/goal_picker_step.dart' show onboardingGoalProvider;
import '../welcome/heard_from_step.dart' show heardFromFirstRunProvider, resetHeardFromForDebug;
import '../welcome/post_value_trial_sheet.dart' show resetPostValueOfferForDebug;
import '../welcome/value_intro_step.dart' show resetValueIntroForDebug;
import 'language_sheet.dart';
import '../move/move_switch.dart';
import '../../core/selfhost_api.dart' show isCasamaCloud;

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key, this.pane = false, this.current = ''});

  /// The list beside an open settings page on wide windows: one column, the open page highlighted,
  /// and rows swap the page next to it instead of stacking a new one.
  final bool pane;

  /// The location of the page open next to the pane.
  final String current;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  /// Search settings: filters the rows by their title, subtitle, section and [_settingsSearchWords].
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    // The month's spend on the Usage row is read fresh, as the Usage page reads it.
    Future.microtask(() {
      if (mounted) refreshSpend(ref);
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pane = widget.pane;
    final current = widget.current;
    final l10n = context.l10n;
    final backend = ref.watch(backendProvider);
    final org = ref.watch(currentOrgProvider);
    final orgs = ref.watch(organizationsProvider).value ?? const <OrganizationWithRole>[];
    final month = ref.watch(usageMonthProvider).value;
    final isAdmin = org != null && org.role != OrgRole.member;
    final billing = ref.watch(billingProvider).value;
    final referral = ref.watch(referralProvider).value;
    final scheme = context.colorScheme;
    final email = backend.userEmail ?? '';
    final colors = context.appColors;
    void open(String path) => pane ? context.go(path) : context.pushOnce(path);
    bool sel(String path) => pane && current.startsWith(path);
    bool selAny(List<String> paths) => pane && paths.any(current.startsWith);

    // Search settings: every word typed must appear in a row's title, subtitle, section name or its
    // extra search words (what its page holds), so "dark mode" finds Appearance. Case and accents
    // don't count, on either side.
    final tokens = foldForSearch(_search.text.trim()).split(RegExp(r'\s+')).where((t) => t.isNotEmpty).toList();
    final searching = tokens.isNotEmpty;
    // Plus the labels on each row's own page (NF12), so a setting one page down finds its row.
    final words = {..._settingsSearchWords(l10n, orgName: org?.name)};
    settingsPageLabels(l10n).forEach((title, labels) => words[title] = '${words[title] ?? ''} ${labels.join(' ')}');
    bool hit(String text) {
      final haystack = foldForSearch(text);
      return tokens.every(haystack.contains);
    }

    String? rowTitle(Widget row) => switch (row) {
      GroupedTile(:final title) => title,
      _Find(:final title) => title,
      FullAppTile(:final title) => title,
      _ => null,
    };
    String rowText(Widget row) => switch (row) {
      GroupedTile(:final title, :final subtitle) => '$title ${subtitle ?? ''}',
      _Find(:final title, :final subtitle) => '$title $subtitle',
      FullAppTile(:final title) => title,
      _ => '',
    };
    // A section's header and card, or only the rows that match while searching (nothing when none do).
    List<Widget> section(String? header, List<Widget> rows, {double gapAbove = 0}) {
      final shown = !searching
          ? rows
          : [
              for (final row in rows)
                if (rowTitle(row) case final title? when hit('${header ?? ''} ${rowText(row)} ${words[title] ?? ''}')) row,
            ];
      if (shown.isEmpty) return const [];
      return [
        if (gapAbove > 0) SizedBox(height: gapAbove),
        if (header != null) SectionHeader(title: header),
        GroupedCard(children: shown),
      ];
    }

    void openSubpage(String sectionId, String path) {
      unawaited(
        Analytics.capture(
          'settings_subpage_opened',
          properties: {
            'section': sectionId,
            'source': searching ? 'settings_search' : 'settings_list',
          },
        ),
      );
      open(path);
    }

    final notificationsRows = _buildNotificationsRows(context, ref);
    final securityRows = _buildSecurityRows(context, ref, open: open, sel: sel);
    final advancedInfraRows = _buildAdvancedInfraRows(context, ref, open: open, sel: sel);
    final advancedDeviceRows = _buildAdvancedDeviceRows(
      context,
      ref,
      open: open,
      sel: sel,
      includeSearchShortcuts: searching,
    );
    final advancedChatRows = _buildAdvancedChatRows(context, ref);

    return Scaffold(
      // Opened from the person's avatar, not a tab (D-176): phones always get a way back.
      appBar: ShellHeader(title: l10n.settings, phoneFallback: pane ? null : '/bots'),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Wide windows: the groups sit in two columns instead of one long, narrow list.
          // Search results read as one list.
          final twoColumns = !pane && !searching && constraints.maxWidth >= kTwoColumnMinWidth;
          final side = AppSpace.gutter + AppBreakpoints.centeringInset(constraints.maxWidth, maxWidth: twoColumns ? kWidePageMaxWidth : kPageMaxWidth);
          // About you (D-169): the name bots use, and the way into the profile.
          final name = ref.watch(aboutYouProvider).value?.name ?? '';
          final profile = AppCard(
                key: const Key('settingsAboutYou'),
                onTap: () => open('/settings/about-you'),
                padding: const EdgeInsets.all(AppSpace.md),
                child: Row(
                  children: [
                    const MeAvatar(size: 52),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name.isNotEmpty ? name : email,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          if (name.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                          ],
                          const SizedBox(height: 2),
                          Text(l10n.aboutYouRow, style: context.textTheme.bodySmall?.copyWith(color: scheme.primary, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    Icon(LucideIcons.chevronRightDir, color: scheme.onSurfaceVariant.withValues(alpha: 0.7)),
                  ],
                ),
              );
          // Calm Settings (docs/SETTINGS-REORG-PLAN.md): consumer essentials on top; notifications,
          // sign-in & security, and advanced/power-user options live in dedicated subpages while
          // remaining directly searchable from Settings Search.
          final left = <Widget>[
              // A newer build waiting, Later or not (docs/UPDATE-PROMPTS-PLAN.md D3).
              if (!searching) const UpdateSettingsRow(),
              ...section(l10n.workspace, [
                  GroupedTile(
                    icon: LucideIcons.boxes,
                    title: org?.name ?? l10n.workspace,
                    subtitle: [if (org != null) _roleLabel(context, org.role), if (orgs.length > 1) l10n.switchWorkspace].join(' · '),
                    trailing: orgs.length > 1
                        ? PopupMenuButton<String>(
                            tooltip: l10n.switchWorkspace,
                            icon: Icon(LucideIcons.chevronsUpDown, color: scheme.onSurfaceVariant),
                            onSelected: (id) => ref.read(selectedOrgIdProvider.notifier).select(id),
                            itemBuilder: (_) => [for (final o in orgs) PopupMenuItem(value: o.id, child: Text(o.name))],
                          )
                        : null,
                  ),
                  GroupedTile(
                    key: const Key('settingsPeople'),
                    icon: isAdmin ? LucideIcons.userPlus : LucideIcons.users,
                    title: l10n.people,
                    subtitle: isAdmin ? l10n.peopleRow : null,
                    showChevron: true,
                    onTap: () => open('/settings/people'), selected: sel('/settings/people'),
                  ),
                  GroupedTile(
                    key: const Key('settingsWorkspace'),
                    icon: LucideIcons.palette,
                    title: l10n.workspaceSettings,
                    subtitle: l10n.workspaceSettingsHelp,
                    showChevron: true,
                    onTap: () => open('/settings/workspace'), selected: sel('/settings/workspace'),
                  ),
                  GroupedTile(
                    key: const Key('settingsUsage'),
                    icon: LucideIcons.banknote,
                    iconColor: colors.positive,
                    onTap: () => open('/settings/usage'), selected: sel('/settings/usage'),
                    showChevron: true,
                    title: l10n.usage,
                    trailing: Text(
                      formatUsd(month?.totalCostUsd ?? 0, context.l10n.localeName),
                      style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontFeatures: AppText.tabular),
                    ),
                    subtitle: l10n.usageSubtitle,
                  ),
                  if (!upsellsAllowed || (billing?.enabled ?? false))
                    GroupedTile(
                      key: const Key('settingsBilling'),
                      icon: LucideIcons.gem,
                      iconColor: colors.warning,
                      title: upsellsAllowed ? l10n.billing : l10n.setappMembershipTitle,
                      subtitle: upsellsAllowed ? billing!.planName : l10n.setappMembershipRow,
                      onTap: () => open('/settings/billing'), selected: sel('/settings/billing'),
                    ),
                  // Invite friends (D-211): Casama Cloud only.
                  if (referral?.enabled ?? false)
                    GroupedTile(
                      key: const Key('settingsInvite'),
                      icon: LucideIcons.gift,
                      iconColor: scheme.primary,
                      title: l10n.inviteFriends,
                      subtitle: referral!.rewardUsd > 0
                          ? l10n.inviteFriendsRow(creditLabel(context, referral.rewardUsd))
                          : l10n.inviteFriendsRowPlain,
                      showChevron: true,
                      onTap: () => open('/settings/invite'), selected: sel('/settings/invite'),
                    ),
                  if (ref.watch(adminOverviewProvider).value != null)
                    GroupedTile(key: const Key('settingsAdmin'), icon: LucideIcons.shieldUser, title: l10n.adminConsole, subtitle: l10n.adminRowHelp, onTap: () => open('/settings/admin'), selected: sel('/settings/admin')),
                  // Live activity (D-527): the same owners as the admin console.
                  if (ref.watch(adminOverviewProvider).value != null)
                    GroupedTile(key: const Key('settingsLive'), icon: LucideIcons.radio, title: l10n.liveActivity, subtitle: l10n.liveRowHelp, onTap: () => open('/settings/live'), selected: sel('/settings/live')),
              ]),
              ...section(l10n.settingsAppSection, [
                  GroupedTile(
                    key: const Key('settingsAppearance'),
                    icon: LucideIcons.swatchBook,
                    title: l10n.appearance,
                    subtitle: appearanceSummary(context, ref),
                    onTap: () => open('/settings/appearance'), selected: sel('/settings/appearance'),
                  ),
                  if (!searching)
                    GroupedTile(
                      key: const Key('settingsNotifications'),
                      icon: LucideIcons.bell,
                      title: l10n.settingsNotificationsTitle,
                      subtitle: l10n.settingsNotificationsRow,
                      showChevron: true,
                      onTap: () => openSubpage('notifications', '/settings/notifications'),
                      selected: sel('/settings/notifications'),
                    ),
                  GroupedTile(
                    key: const Key('settingsLanguage'),
                    icon: LucideIcons.languages,
                    title: l10n.language,
                    // The current language as the subtitle, like the other rows' one-line summaries.
                    subtitle: AppLanguage.nameOf(Localizations.localeOf(context)),
                    // The picker, once there's more than one language to pick (and in debug builds);
                    // GroupedTile adds the chevron when it opens something.
                    onTap: ref.watch(languagePickerShownProvider) ? () => chooseLanguage(context, ref) : null,
                  ),
              ]),
              if (searching) ...section(l10n.settingsNotificationsTitle, notificationsRows),
          ];
          final right = <Widget>[
              ...section(l10n.settingsConnectionsSection, [
                  GroupedTile(
                    key: const Key('settingsIntegrations'),
                    icon: LucideIcons.puzzle,
                    title: l10n.integrations,
                    subtitle: l10n.integrationsRowHelp,
                    onTap: () {
                      unawaited(
                        Analytics.capture(
                          'connect_apps_opened',
                          properties: {'source': 'settings'},
                        ),
                      );
                      open('/settings/integrations');
                    },
                    selected: sel('/settings/integrations'),
                  ),
                  GroupedTile(
                    key: const Key('settingsChatApps'),
                    icon: LucideIcons.messagesSquare,
                    title: l10n.chatApps,
                    subtitle: l10n.chatAppsRowHelp,
                    showChevron: true,
                    onTap: () => open('/settings/chat-apps'), selected: sel('/settings/chat-apps'),
                  ),
                  GroupedTile(icon: LucideIcons.bookOpen, title: l10n.skills, subtitle: l10n.skillsRowHelp, onTap: () => open('/settings/skills'), selected: sel('/settings/skills')),
              ]),
              ...section(l10n.account, [
                  if (!searching)
                    GroupedTile(
                      key: const Key('settingsSecurity'),
                      icon: LucideIcons.shield,
                      title: l10n.settingsSecuritySection,
                      subtitle: l10n.settingsSecurityRow,
                      showChevron: true,
                      onTap: () => openSubpage('security', '/settings/security'),
                      selected: selAny(const [
                        '/settings/security',
                        '/settings/account',
                        '/settings/two-step',
                        '/settings/passkeys',
                        '/settings/app-lock',
                      ]),
                    )
                  else ...securityRows,
                  GroupedTile(key: const Key('settingsPrivacy'), icon: LucideIcons.shieldCheck, title: l10n.privacy, subtitle: l10n.privacyRowHelp, onTap: () => open('/settings/privacy'), selected: sel('/settings/privacy')),
              ]),
              // The Casama Cloud account this device keeps on a self-hosted server (license, Cloud
              // models): who, sign out, delete (SELFHOST-CLOUD-MODELS-PLAN §7.4.1).
              ...section(l10n.cloudAccountSection, cloudAccountRows(context, ref)),
              if (searching) ...[
                ...section(l10n.advanced, [
                  ...advancedInfraRows,
                  ...advancedDeviceRows,
                  ...advancedChatRows,
                ]),
              ] else
                ...section(null, gapAbove: AppSpace.lg, [
                  GroupedTile(
                    key: const Key('settingsAdvanced'),
                    icon: LucideIcons.slidersHorizontal,
                    title: l10n.advanced,
                    subtitle: l10n.settingsAdvancedRow,
                    showChevron: true,
                    onTap: () => openSubpage('advanced', '/settings/advanced'),
                    selected: selAny(const [
                      '/settings/advanced',
                      '/settings/secrets',
                      '/settings/computers',
                      '/settings/sandbox-provider',
                      '/settings/keys',
                      '/settings/link',
                      '/settings/move',
                      '/settings/domains',
                      '/settings/devices',
                      '/settings/phone-browser',
                      '/settings/permissions',
                      '/settings/fold',
                      '/settings/companion',
                      '/settings/cards',
                      '/settings/widgets',
                      '/settings/watch',
                    ]),
                  ),
                ]),
              // Help & support (D-298): Casama Help, the support team and the ids they ask for.
              ...section(null, gapAbove: AppSpace.sm, [
                GroupedTile(
                  key: const Key('settingsSupport'),
                  icon: LucideIcons.lifeBuoy,
                  title: l10n.helpAndSupport,
                  subtitle: l10n.helpAndSupportRow,
                  onTap: () => open('/settings/support'),
                  selected: sel('/settings/support'),
                ),
                // The film (SHARE-GROWTH-PLAN §2.8), beside Help and the version under it.
                GroupedTile(
                  key: const Key('settingsFilm'),
                  icon: LucideIcons.circlePlay,
                  iconColor: const Color(0xFF8B5CF6),
                  title: l10n.settingsFilm,
                  subtitle: l10n.supportIntroVideoHelp,
                  showChevron: false,
                  onTap: () => showIntroFilm(context, 'settings'),
                ),
              ]),
              // The QA wipe also shows in release builds for the QA test accounts (qa_wipe.dart).
              if (qaWipeOffered(email))
                ...section('Debug', [ // l10n-ok: debug-only QA tools
                  if (kDebugMode)
                  GroupedTile(
                    key: const Key('debugReplayOnboarding'),
                    icon: LucideIcons.rotateCcw,
                    title: 'Replay onboarding', // l10n-ok: debug-only QA tools
                    subtitle: 'Reset local intro, goal & paywall state without wiping your account', // l10n-ok: debug-only QA tools
                    showChevron: false,
                    onTap: () async {
                      await resetValueIntroForDebug(ref);
                      await ref.read(onboardingGoalProvider.notifier).resetForDebug();
                      await resetPostValueOfferForDebug(ref);
                      await ref.read(onboardingMilestonesProvider.notifier).resetForDebug();
                      resetHeardFromForDebug(ref);
                      ref.read(heardFromFirstRunProvider.notifier).mark();
                      if (context.mounted) context.go('/');
                    },
                  ),
                  GroupedTile(
                    key: const Key('debugQaWipeAccount'),
                    icon: LucideIcons.trash2,
                    title: 'Wipe test account & reset app', // l10n-ok: debug-only QA tools
                    subtitle: 'Wipe this allowlisted QA account remotely, clear all local app data & sign out', // l10n-ok: debug-only QA tools
                    destructive: true,
                    showChevron: false,
                    onTap: () async {
                      final ok = await showConfirm(
                        context: context,
                        title: 'Wipe account & reset app?', // l10n-ok: debug-only QA tools
                        message:
                            'Permanently wipes this allowlisted QA account on the server, resets first-time eligibility, clears all local app storage (like a fresh install), and signs out.', // l10n-ok: debug-only QA tools
                        confirmLabel: 'Wipe & reset', // l10n-ok: debug-only QA tools
                        destructive: true,
                      );
                      if (!ok || !context.mounted) return;
                      await runGuarded(context, () async {
                        // Wipe remotely first while the session token is still valid, then clear
                        // every local store so the app behaves like a brand-new install.
                        await backend.qaWipeAccount();
                        await resetValueIntroForDebug(ref);
                        await ref.read(onboardingGoalProvider.notifier).resetForDebug();
                        await resetPostValueOfferForDebug(ref);
                        await ref.read(onboardingMilestonesProvider.notifier).resetForDebug();
                        resetHeardFromForDebug(ref);
                        await AiConsentDevice.save(null);
                        await cacheClear(ref.read(localCacheProvider));
                        await MediaCache.clear();
                        await (await SharedPreferences.getInstance()).clear();
                        await const FlutterSecureStorage().deleteAll().catchError((_) {});
                        ref.invalidate(aiConsentNeededProvider);
                      });
                    },
                  ),
                ]),
              ...section(null, gapAbove: AppSpace.sm, [
                GroupedTile(
                  icon: LucideIcons.logOutDir,
                  title: l10n.signOut,
                  destructive: true,
                  showChevron: false,
                  onTap: () async {
                    final ok = await showConfirm(context: context, title: l10n.signOut, message: l10n.signOutConfirm, confirmLabel: l10n.signOut, destructive: true);
                    if (ok && context.mounted) await runGuarded(context, backend.signOut);
                  },
                ),
              ]),
          ];
          return ListView(
            padding: EdgeInsets.fromLTRB(side, AppSpace.xs, side, AppSpace.xxl + MediaQuery.paddingOf(context).bottom),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.sm),
                child: TextField(
                  key: const Key('settingsSearch'),
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: l10n.settingsSearchHint,
                    prefixIcon: const Icon(LucideIcons.search, size: 20),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            key: const Key('settingsSearchClear'),
                            tooltip: l10n.searchClear,
                            icon: const Icon(LucideIcons.x, size: 18),
                            onPressed: () => setState(_search.clear),
                          ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              if (!searching || hit('${l10n.aboutYou} $name $email ${words[l10n.aboutYou]}')) profile,
              if (searching && left.isEmpty && right.isEmpty && !hit('${l10n.aboutYou} $name $email ${words[l10n.aboutYou]}'))
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpace.xl),
                  child: Text(
                    l10n.settingsSearchNone(_search.text.trim()),
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ),
              if (twoColumns)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: left)),
                    const SizedBox(width: AppSpace.xl),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: right)),
                  ],
                )
              else ...[...left, ...right],
              // The version and build, for bug reports (a tap copies it).
              const SizedBox(height: AppSpace.md),
              const Center(child: VersionIndicator()),
            ],
          );
        },
      ),
    );
  }
}

/// A settings row that isn't a [GroupedTile] (it builds its own), with the title and subtitle the
/// settings search matches.
class _Find extends StatelessWidget {
  const _Find({required this.title, this.subtitle = '', required this.child});

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) => child;
}

List<Widget> _buildNotificationsRows(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  return [
    GroupedTile(
      key: const Key('settingsQuietHours'),
      icon: LucideIcons.moon,
      title: l10n.quietHours,
      subtitle: switch (ref.watch(quietHoursProvider).value) {
        final q? => quietSummary(context, q),
        null => l10n.off,
      },
      onTap: () => showQuietHours(context, ref),
    ),
    // Which kinds push (D-325).
    _Find(title: l10n.pushPrefsTitle, child: const PushPrefsTile()),
    // Bots' calls ringing on the full screen, when Android 14+ has it off (D-424).
    _Find(title: l10n.callFullScreenTitle, child: const FullScreenCallsTile()),
    // Tips and news by email (D-302); account emails have no switch.
    _Find(title: l10n.emailTips, subtitle: l10n.emailTipsHelp, child: const EmailTipsTile()),
    // Monthly gallery picks (D-315), opt-in.
    _Find(title: l10n.galleryDigestEmails, subtitle: l10n.galleryDigestHelp, child: const GalleryDigestTile()),
    // Casama's monthly email (D-408), opt-in, only where the server sends it.
    _Find(title: l10n.newsletterTitle, subtitle: l10n.newsletterHelp, child: const NewsletterTile()),
  ];
}

List<Widget> _buildSecurityRows(
  BuildContext context,
  WidgetRef ref, {
  required ValueChanged<String> open,
  required bool Function(String) sel,
}) {
  final l10n = context.l10n;
  final backend = ref.watch(backendProvider);
  final org = ref.watch(currentOrgProvider);
  return [
    GroupedTile(
      key: const Key('settingsAccount'),
      icon: LucideIcons.circleUser,
      title: l10n.account,
      subtitle: backend.userEmail.orPlaceholder(l10n.accountRow),
      onTap: () => open('/settings/account'),
      selected: sel('/settings/account'),
    ),
    GroupedTile(
      key: const Key('settingsTwoStep'),
      icon: LucideIcons.smartphone,
      title: l10n.twoStepSignIn,
      subtitle: org?.requireMfa == true && org?.role != OrgRole.member && !backend.twoStepVerified
          ? l10n.twoStepNeededForAdmin
          : l10n.twoStepHelp,
      onTap: () => open('/settings/two-step'),
      selected: sel('/settings/two-step'),
    ),
    // Scan to sign in (D-296): a QR code another device scans to get into this account.
    if (backend.signInCodes)
      GroupedTile(
        key: const Key('settingsPairDevice'),
        icon: LucideIcons.scanQrCode,
        title: l10n.pairDevice,
        subtitle: l10n.pairDeviceRow,
        onTap: () => showPairDevice(
          context,
          // On the computer that runs this server, a code a phone can't use yet leads
          // to the switch that gives the server an address.
          onTurnOnLink: ref.read(remoteAccessAvailableProvider).value == true ? () => open('/settings/link') : null,
        ),
      ),
    // Store-compliant cross-platform discovery (CROSS-PLATFORM-DISCOVERY-PLAN).
    GroupedTile(
      key: const Key('settingsOtherDevices'),
      icon: LucideIcons.monitorSmartphone,
      title: l10n.otherDevicesTitle,
      subtitle: isAppleStoreBuild(
            platform: defaultTargetPlatform,
            isWeb: kIsWeb,
            distribution: kDistribution,
          )
          ? l10n.otherDevicesRowApple
          : l10n.otherDevicesRowAll,
      onTap: () => showOtherDevices(
        context,
        iosAppStoreLive: remoteFlag(ref, 'ios_app_store_live'),
      ),
    ),
    // Passkeys (D-183): when the server has them and this device can make them.
    if (ref.watch(authMethodsProvider).value?.passkeys == true)
      GroupedTile(
        key: const Key('settingsPasskeys'),
        icon: LucideIcons.fingerprint,
        title: l10n.passkeys,
        subtitle: l10n.passkeysRow,
        onTap: () => open('/settings/passkeys'),
        selected: sel('/settings/passkeys'),
      ),
    // The app lock (D-375): unlock to open Casama, and before risky actions.
    GroupedTile(
      key: const Key('settingsAppLock'),
      icon: LucideIcons.scanFace,
      title: l10n.appLock,
      subtitle: ref.watch(appLockSettingsProvider).activeFor(backend.userId) ? l10n.appLockTurnedOn : l10n.appLockRow,
      onTap: () => open('/settings/app-lock'),
      selected: sel('/settings/app-lock'),
    ),
  ];
}

List<Widget> _buildAdvancedInfraRows(
  BuildContext context,
  WidgetRef ref, {
  required ValueChanged<String> open,
  required bool Function(String) sel,
}) {
  final l10n = context.l10n;
  final backend = ref.watch(backendProvider);
  final org = ref.watch(currentOrgProvider);
  final isAdmin = org != null && org.role != OrgRole.member;
  final billingEnabled = ref.watch(billingProvider).value?.enabled == true;
  final teen = ref.watch(isTeenModeProvider);
  return [
    GroupedTile(
      key: const Key('settingsSecrets'),
      icon: LucideIcons.lock,
      title: l10n.secrets,
      subtitle: l10n.secretsRowHelp,
      onTap: () => open('/settings/secrets'),
      selected: sel('/settings/secrets'),
    ),
    // Teen mode has no computers (docs/APPLE-INTEGRATIONS-PLAN.md decision 1b).
    if (!teen) ...[
      GroupedTile(
        key: const Key('settingsComputers'),
        icon: LucideIcons.monitor,
        title: l10n.computers,
        subtitle: l10n.computersRowHelp,
        onTap: () => open('/settings/computers'),
        selected: sel('/settings/computers'),
      ),
      GroupedTile(
        key: const Key('settingsSandboxProvider'),
        icon: LucideIcons.box,
        title: l10n.settingsSandboxProviderTitle,
        subtitle: l10n.settingsSandboxProviderRow,
        onTap: () => open('/settings/sandbox-provider'),
        selected: sel('/settings/sandbox-provider'),
      ),
    ],
    // Casama Cloud runs the models (D-188): only search, maps and data keys are left to add,
    // unless own providers are enabled on this server.
    if (billingEnabled) ...[
      if (backend.ownProviders)
        GroupedTile(
          icon: LucideIcons.keyRound,
          title: l10n.modelsTitle,
          subtitle: l10n.modelsRowHelp,
          onTap: () => open('/settings/keys'),
          selected: sel('/settings/keys'),
        )
      else if (ref.watch(backendProvider).keyProviders.cloud.isNotEmpty)
        GroupedTile(
          icon: LucideIcons.keyRound,
          title: l10n.serviceKeys,
          subtitle: l10n.serviceKeysHelp,
          onTap: () => open('/settings/keys'),
          selected: sel('/settings/keys'),
        ),
    ] else
      GroupedTile(
        icon: LucideIcons.keyRound,
        title: l10n.modelKeys,
        subtitle: l10n.modelKeysHelp,
        onTap: () => open('/settings/keys'),
        selected: sel('/settings/keys'),
      ),
    // Casama Link (D-296): the owner of a self-hosted server gives it an address a
    // phone can reach. Casama Cloud itself has one already.
    if (!billingEnabled && ref.watch(remoteAccessAvailableProvider).value == true)
      GroupedTile(
        key: const Key('settingsCasamaLink'),
        icon: LucideIcons.smartphone,
        title: l10n.casamaLink,
        subtitle: l10n.linkRow,
        onTap: () => open('/settings/link'),
        selected: sel('/settings/link'),
      ),
    // Move this workspace to Casama Cloud or to the person's own server.
    if (moveOn && isAdmin)
      GroupedTile(
        key: const Key('settingsMove'),
        icon: LucideIcons.truck,
        title: isCasamaCloud(backend.apiUrl) ? l10n.wsMoveSettingsToServer : l10n.wsMoveSettingsToCloud,
        subtitle: l10n.wsMoveSettingsHelp,
        showChevron: true,
        onTap: () => open('/settings/move'),
        selected: sel('/settings/move'),
      ),
    // Domains (SITES-AND-DOMAINS-PLAN §7.16): admins, when the server connects domains.
    if (isAdmin && ref.watch(customDomainsProvider))
      GroupedTile(
        key: const Key('settingsDomains'),
        icon: LucideIcons.globe,
        title: l10n.settingsDomains,
        subtitle: l10n.settingsDomainsHelp,
        showChevron: true,
        onTap: () => open('/settings/domains'),
        selected: sel('/settings/domains'),
      ),
  ];
}

List<Widget> _buildAdvancedDeviceRows(
  BuildContext context,
  WidgetRef ref, {
  required ValueChanged<String> open,
  required bool Function(String) sel,
  bool includeSearchShortcuts = false,
}) {
  final l10n = context.l10n;
  return [
    // Device connections (D-149): data this device shares with your bots.
    GroupedTile(
      key: const Key('settingsDevices'),
      icon: LucideIcons.smartphone,
      title: l10n.deviceConnections,
      subtitle: l10n.deviceConnectionsRowHelp,
      onTap: () => open('/settings/devices'),
      selected: sel('/settings/devices'),
    ),
    // Direct search result for the in-app browser's "Always this device" setting (NF12).
    if (includeSearchShortcuts && kAppBrowserCode)
      GroupedTile(
        key: const Key('settingsPhoneBrowser'),
        icon: LucideIcons.globe,
        title: appBrowserTitleFor(l10n),
        subtitle: '${l10n.appBrowserModeHeader} · ${l10n.appBrowserModeAlways}',
        showChevron: true,
        onTap: () => open('/settings/phone-browser'),
        selected: sel('/settings/phone-browser'),
      ),
    // System permissions on this device (D-376): what bots can use here.
    GroupedTile(
      key: const Key('settingsPermissions'),
      icon: LucideIcons.shieldCheck,
      title: l10n.permissionsScreenTitle,
      subtitle: l10n.permissionsRowHelp,
      onTap: () => open('/settings/permissions'),
      selected: sel('/settings/permissions'),
    ),
    // Live data cards: home city, units, sources (docs/RICH-CARDS-PLAN.md).
    GroupedTile(
      key: const Key('settingsCards'),
      icon: LucideIcons.cloudSun,
      title: l10n.cardsSettingsTitle,
      subtitle: l10n.cardsSettingsRow,
      onTap: () => open('/settings/cards'),
      selected: sel('/settings/cards'),
    ),
    // Widgets on the Home screen, Lock Screen and desktop (D-405).
    if (!kIsWeb && const {TargetPlatform.iOS, TargetPlatform.android, TargetPlatform.macOS}.contains(defaultTargetPlatform))
      GroupedTile(
        key: const Key('settingsWidgets'),
        icon: LucideIcons.layoutGrid,
        title: l10n.widgetsTitle,
        subtitle: l10n.widgetsRow,
        onTap: () => open('/settings/widgets'),
        selected: sel('/settings/widgets'),
      ),
    // Apple Watch and Wear OS (D-410): on every platform.
    GroupedTile(
      key: const Key('settingsWatch'),
      icon: LucideIcons.watch,
      title: l10n.watchPhoneTitle,
      subtitle: l10n.watchPhoneRow,
      onTap: () => open('/settings/watch'),
      selected: sel('/settings/watch'),
    ),
    // Wake word (D-144): desktop and Android.
    if (wakeWordSupported)
      GroupedTile(
        key: const Key('settingsWakeWord'),
        icon: LucideIcons.audioLines,
        title: l10n.wakeWord,
        subtitle: ref.watch(wakeWordProvider).enabled ? l10n.wakeWordOnRow(ref.watch(wakeWordProvider).phrase) : l10n.wakeWordRow,
        onTap: () => showAdaptiveSheet<void>(context: context, builder: (_) => const WakeWordSheet()),
      ),
    // A phone that folds (D-411): what Casama sees of its screens, for checking a layout.
    if (windowFold(context).hasStrip || windowFold(context).fold != null)
      GroupedTile(
        key: const Key('settingsFold'),
        icon: LucideIcons.bookOpen,
        title: l10n.foldScreenTitle,
        subtitle: l10n.foldRowHelp,
        onTap: () => open('/settings/fold'),
        selected: sel('/settings/fold'),
      ),
    if (ref.watch(companionProvider).supported)
      GroupedTile(
        key: const Key('settingsCompanion'),
        icon: LucideIcons.laptop,
        title: l10n.useThisComputer,
        subtitle: l10n.companionRowHelp,
        onTap: () => open('/settings/companion'),
        selected: sel('/settings/companion'),
      )
    // The strict snap can't let bots use this computer (D-643): point at the full app.
    else if (isSnapBuild)
      FullAppTile(
        key: const Key('settingsCompanionFullApp'),
        feature: FullAppFeature.companion,
        source: 'settings',
        icon: LucideIcons.laptop,
        title: l10n.useThisComputer,
      ),
  ];
}

List<Widget> _buildAdvancedChatRows(BuildContext context, WidgetRef ref) {
  final l10n = context.l10n;
  Future<void> setOpenAtLogin(bool v) async {
    await runGuarded(context, () => setLaunchAtLogin(v));
    ref.invalidate(launchAtLoginProvider);
  }

  return [
    // Off by default: chats show what the bot is doing, not each step (D-162).
    GroupedTile(
      icon: LucideIcons.listTree,
      title: l10n.showBotSteps,
      subtitle: l10n.showBotStepsHelp,
      onTap: () {
        final next = !ref.read(showBotStepsProvider);
        Haptic.toggle(next);
        ref.read(showBotStepsProvider.notifier).set(next);
      },
      trailing: Switch(
        key: const Key('showBotSteps'),
        value: ref.watch(showBotStepsProvider),
        onChanged: hapticOnChanged(ref.read(showBotStepsProvider.notifier).set),
      ),
    ),
    // On by default: the bot's screen in a small card while it works on it (SCREEN-CARD-PLAN).
    GroupedTile(
      icon: LucideIcons.monitorPlay,
      title: l10n.showScreenCard,
      subtitle: l10n.showScreenCardHelp,
      onTap: () {
        final on = !ref.read(showScreenCardProvider);
        Haptic.toggle(on);
        ref.read(showScreenCardProvider.notifier).set(on);
        if (!on) Analytics.log('screen_card_hidden', {'how': 'setting'});
      },
      trailing: Switch(
        key: const Key('showScreenCard'),
        value: ref.watch(showScreenCardProvider),
        onChanged: hapticOnChanged((on) {
          ref.read(showScreenCardProvider.notifier).set(on);
          if (!on) Analytics.log('screen_card_hidden', {'how': 'setting'});
        }),
      ),
    ),
    // Off by default: what each reply cost, in a line under it (D-307).
    GroupedTile(
      icon: LucideIcons.gauge,
      title: l10n.showReplyUsage,
      subtitle: l10n.showReplyUsageHelp,
      onTap: () {
        final next = !ref.read(showReplyUsageProvider);
        Haptic.toggle(next);
        ref.read(showReplyUsageProvider.notifier).set(next);
      },
      trailing: Switch(
        key: const Key('showReplyUsage'),
        value: ref.watch(showReplyUsageProvider),
        onChanged: hapticOnChanged(ref.read(showReplyUsageProvider.notifier).set),
      ),
    ),
    // Phones and desktop: links open in the in-app browser or the default browser app.
    if (linkBrowserChoiceShown)
      GroupedTile(
        icon: LucideIcons.globe,
        title: l10n.openLinksInApp,
        subtitle: l10n.openLinksInAppHelp,
        onTap: () {
          final next = !ref.read(linkBrowserInAppProvider);
          Haptic.toggle(next);
          ref.read(linkBrowserInAppProvider.notifier).set(next);
        },
        trailing: Switch(
          key: const Key('openLinksInApp'),
          value: ref.watch(linkBrowserInAppProvider),
          onChanged: hapticOnChanged(ref.read(linkBrowserInAppProvider.notifier).set),
        ),
      ),
    // Desktop downloads update themselves; Microsoft Store updates its build; Linux is told.
    if (selfUpdating || updateNoticeOnly || isMicrosoftStoreBuild)
      _Find(title: l10n.checkForUpdates, subtitle: l10n.autoUpdates, child: const _UpdatesRows()),
    // Mac: start with the system, ready for the quick-ask shortcut and the menu bar icon.
    if (ref.watch(launchAtLoginProvider).value case final on?)
      GroupedTile(
        icon: LucideIcons.power,
        title: l10n.openAtLogin,
        subtitle: l10n.openAtLoginHelp,
        onTap: () {
          Haptic.toggle(!on);
          setOpenAtLogin(!on);
        },
        trailing: Switch(key: const Key('openAtLogin'), value: on, onChanged: hapticOnChanged(setOpenAtLogin)),
      ),
    // Phones: runs started on another device show here too (D-324, decision 11).
    if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.android))
      GroupedTile(
        icon: LucideIcons.smartphone,
        title: l10n.islandStartElsewhere,
        subtitle: l10n.islandStartElsewhereHelp,
        onTap: () {
          final next = !ref.read(islandStartElsewhereProvider);
          Haptic.toggle(next);
          ref.read(islandStartElsewhereProvider.notifier).set(next);
        },
        trailing: Switch(
          key: const Key('islandStartElsewhere'),
          value: ref.watch(islandStartElsewhereProvider),
          onChanged: hapticOnChanged(ref.read(islandStartElsewhereProvider.notifier).set),
        ),
      ),
    // Android: set Casama as the system Default Digital Assistant app.
    if (DefaultAssistant.isSupported)
      _DefaultAssistantRow(
        title: l10n.defaultAssistant,
        activeSubtitle: l10n.defaultAssistantActive,
        inactiveSubtitle: l10n.defaultAssistantHelp,
      ),
    // Mac: the notch and how it opens (D-324).
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.macOS) ...[
      GroupedTile(
        icon: LucideIcons.panelTop,
        title: l10n.showBotsInNotch,
        subtitle: l10n.showBotsInNotchHelp,
        onTap: () {
          final next = !ref.read(islandNotchOnProvider);
          Haptic.toggle(next);
          ref.read(islandNotchOnProvider.notifier).set(next);
        },
        trailing: Switch(
          key: const Key('showBotsInNotch'),
          value: ref.watch(islandNotchOnProvider),
          onChanged: hapticOnChanged(ref.read(islandNotchOnProvider.notifier).set),
        ),
      ),
      if (ref.watch(islandNotchOnProvider))
        GroupedTile(
          icon: LucideIcons.mousePointer2,
          title: l10n.notchOnHover,
          subtitle: l10n.notchOnHoverHelp,
          onTap: () {
            final next = !ref.read(islandHoverOpensProvider);
            Haptic.toggle(next);
            ref.read(islandHoverOpensProvider.notifier).set(next);
          },
          trailing: Switch(
            key: const Key('notchOnHover'),
            value: ref.watch(islandHoverOpensProvider),
            onChanged: hapticOnChanged(ref.read(islandHoverOpensProvider.notifier).set),
          ),
        ),
    ],
  ];
}

/// Settings → Notifications & emails (docs/SETTINGS-REORG-PLAN.md).
class NotificationsSettingsScreen extends ConsumerWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return SubPage(
      title: l10n.settingsNotificationsTitle,
      backFallback: '/settings',
      children: [
        GroupedCard(children: _buildNotificationsRows(context, ref)),
      ],
    );
  }
}

/// Settings → Sign-in & security (docs/SETTINGS-REORG-PLAN.md).
class SecuritySettingsScreen extends ConsumerWidget {
  const SecuritySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return SubPage(
      title: l10n.settingsSecuritySection,
      backFallback: '/settings',
      children: [
        GroupedCard(
          children: _buildSecurityRows(
            context,
            ref,
            open: (path) => context.pushOnce(path),
            sel: (_) => false,
          ),
        ),
      ],
    );
  }
}

/// Settings → Advanced (docs/SETTINGS-REORG-PLAN.md): infrastructure, devices, and power-user
/// toggles separated from the calm consumer Settings screen without hiding anything behind a mode.
class AdvancedSettingsScreen extends ConsumerWidget {
  const AdvancedSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    void open(String path) => context.pushOnce(path);
    bool sel(String _) => false;
    final infra = _buildAdvancedInfraRows(context, ref, open: open, sel: sel);
    final devices = _buildAdvancedDeviceRows(context, ref, open: open, sel: sel);
    final chat = _buildAdvancedChatRows(context, ref);
    return SubPage(
      title: l10n.advanced,
      backFallback: '/settings',
      children: [
        if (infra.isNotEmpty) ...[
          SectionHeader(title: l10n.settingsAdvancedInfraSection),
          GroupedCard(children: infra),
        ],
        if (devices.isNotEmpty) ...[
          SectionHeader(title: l10n.settingsAdvancedDevicesSection),
          GroupedCard(children: devices),
        ],
        if (chat.isNotEmpty) ...[
          SectionHeader(title: l10n.settingsAdvancedChatSection),
          GroupedCard(children: chat),
        ],
      ],
    );
  }
}

/// Extra words the settings search matches for each row, keyed by the row's title: what its page
/// holds and the other names people use for it, in the app's language.
Map<String, String> _settingsSearchWords(AppLocalizations l10n, {String? orgName}) => {
  orgName ?? l10n.workspace: l10n.settingsWordsWorkspace,
  l10n.aboutYou: l10n.settingsWordsAboutYou,
  l10n.people: l10n.settingsWordsPeople,
  l10n.workspaceSettings: l10n.settingsWordsWorkspaceSettings,
  l10n.settingsDomains: l10n.settingsWordsSettingsDomains,
  l10n.usage: l10n.settingsWordsUsage,
  l10n.billing: l10n.settingsWordsBilling,
  l10n.inviteFriends: l10n.settingsWordsInviteFriends,
  l10n.settingsFilm: l10n.settingsWordsFilm,
  l10n.adminConsole: l10n.settingsWordsAdminConsole,
  l10n.appearance: l10n.settingsWordsAppearance,
  l10n.quietHours: l10n.settingsWordsQuietHours,
  l10n.pushPrefsTitle: l10n.settingsWordsPushPrefsTitle,
  l10n.callFullScreenTitle: l10n.settingsWordsCallFullScreenTitle,
  l10n.emailTips: l10n.settingsWordsEmailTips,
  l10n.galleryDigestEmails: l10n.settingsWordsGalleryDigestEmails,
  l10n.newsletterTitle: l10n.settingsWordsNewsletterTitle,
  l10n.wakeWord: l10n.settingsWordsWakeWord,
  l10n.showBotSteps: l10n.settingsWordsShowBotSteps,
  l10n.showReplyUsage: l10n.settingsWordsShowReplyUsage,
  l10n.checkForUpdates: l10n.settingsWordsCheckForUpdates,
  l10n.openAtLogin: l10n.settingsWordsOpenAtLogin,
  l10n.islandStartElsewhere: l10n.settingsWordsIslandStartElsewhere,
  l10n.showBotsInNotch: l10n.settingsWordsShowBotsInNotch,
  l10n.notchOnHover: l10n.settingsWordsNotchOnHover,
  l10n.language: l10n.settingsWordsLanguage,
  l10n.integrations: l10n.settingsWordsIntegrations,
  l10n.skills: l10n.settingsWordsSkills,
  l10n.casamaLink: l10n.settingsWordsCasamaLink,
  l10n.serviceKeys: l10n.settingsWordsServiceKeys,
  l10n.modelsTitle: l10n.settingsWordsModelsTitle,
  l10n.modelKeys: l10n.settingsWordsModelKeys,
  l10n.account: l10n.settingsWordsAccount,
  l10n.twoStepSignIn: l10n.settingsWordsTwoStepSignIn,
  l10n.pairDevice: l10n.settingsWordsPairDevice,
  l10n.otherDevicesTitle: l10n.settingsWordsOtherDevices,
  l10n.passkeys: l10n.settingsWordsPasskeys,
  l10n.widgetsTitle: l10n.settingsWordsWidgetsTitle,
  l10n.cardsSettingsTitle: l10n.settingsWordsCardsSettingsTitle,
  l10n.appLock: l10n.settingsWordsAppLock,
  l10n.privacy: l10n.settingsWordsPrivacy,
  l10n.secrets: l10n.settingsWordsSecrets,
  l10n.computers: l10n.settingsWordsComputers,
  l10n.deviceConnections: l10n.settingsWordsDeviceConnections,
  l10n.useThisComputer: l10n.settingsWordsUseThisComputer,
  l10n.helpAndSupport: l10n.settingsWordsHelpAndSupport,
  l10n.signOut: l10n.settingsWordsSignOut,
};

String _roleLabel(BuildContext context, OrgRole role) => switch (role) {
  OrgRole.owner => context.l10n.roleOwner,
  OrgRole.admin => context.l10n.roleAdmin,
  _ => context.l10n.roleMember,
};

/// A bot's read-aloud and dictation providers (each uses the workspace's own key).
class VoiceSettingsDialog extends ConsumerStatefulWidget {
  const VoiceSettingsDialog({super.key, required this.botId});
  final String botId;

  @override
  ConsumerState<VoiceSettingsDialog> createState() => _VoiceSettingsDialogState();
}

class _VoiceSettingsDialogState extends ConsumerState<VoiceSettingsDialog> {
  final _voice = TextEditingController();
  var _busy = false;
  var _callTools = <String>[];
  var _loaded = false;

  /// After each call, its card gets a short summary and next steps (call card plan); on unless off.
  var _summarize = true;

  @override
  void initState() {
    super.initState();
    // Start from the bot's current settings rather than Automatic.
    ref.read(backendProvider).loadBotVoice(widget.botId).then((v) {
      if (!mounted) return;
      setState(() {
        _voice.text = (v['tts_voice'] as String?) ?? '';
        _callTools = [for (final t in (v['call_tools'] as List?) ?? const []) '$t'];
        _summarize = v['summarize_calls'] != false;
        _loaded = true;
      });
    }).catchError((_) {
      if (mounted) setState(() => _loaded = true);
    });
  }

  @override
  void dispose() {
    _voice.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    final ok = await runGuarded(context, () async {
      // Read-aloud and calls are Gemini, dictation is OpenAI (D-260): there's no service to pick,
      // so a choice saved before is cleared. The bot's other voice settings are kept.
      await ref.read(backendProvider).updateBotVoice(widget.botId, {
        'tts_provider': null,
        'stt_provider': null,
        'tts_voice': _voice.text.trim().isEmpty ? null : _voice.text.trim(),
        // Stored only when off: on is the default.
        'summarize_calls': _summarize ? null : false,
      });
      return true;
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok == true) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cloud = ref.watch(billingProvider).value?.enabled == true;
    // The server's own keys cover voice, as on Casama Cloud, so there's no key to add.
    final serverVoice = ref.watch(backendProvider).serverVoice.isNotEmpty;
    return FormSheet(
      icon: LucideIcons.speech,
      title: l10n.voiceSettings,
      subtitle: l10n.voiceSettingsHelp,
      submitLabel: l10n.save,
      submitKey: const Key('saveVoice'),
      busy: _busy,
      onSubmit: _save,
      children: [
        if (cloud && !ref.watch(backendProvider).ownProviders)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.md),
            child: Text(l10n.casamaCloudModelLocked),
          )
        else if (serverVoice)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.md),
            child: Text(l10n.serverVoiceSetUp),
          ),
        GroupedCard(
          children: [
            GroupedTile(
              key: const Key('callToolsRow'),
              icon: LucideIcons.wrench,
              title: l10n.callTools,
              subtitle: l10n.callToolsCount(_callTools.length),
              showChevron: true,
              onTap: !_loaded
                  ? null
                  : () async {
                      final chosen = await showAdaptiveSheet<List<String>>(
                        context: context,
                        builder: (_) => CallToolsSheet(botId: widget.botId, initial: _callTools),
                      );
                      if (chosen != null && mounted) setState(() => _callTools = chosen);
                    },
            ),
            GroupedTile(
              key: const Key('summarizeCallsRow'),
              icon: LucideIcons.notebookText,
              title: l10n.summarizeCalls,
              subtitle: l10n.summarizeCallsHelp,
              onTap: !_loaded ? null : () => setState(() => _summarize = !_summarize),
              trailing: Switch(
                key: const Key('summarizeCallsSwitch'),
                value: _summarize,
                onChanged: !_loaded ? null : (v) => setState(() => _summarize = v),
              ),
            ),
          ],
        ),
        TextField(
          controller: _voice,
          keyboardType: TextInputType.text,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: l10n.voiceId, helperText: l10n.voiceIdHelp, prefixIcon: const Icon(LucideIcons.audioLines, size: 20)),
        ),
      ],
    );
  }
}

/// Updates for the desktop downloads: the version, "Check for updates" and automatic updates; on
/// Linux, a newer release when there is one.
class _UpdatesRows extends ConsumerStatefulWidget {
  const _UpdatesRows();

  @override
  ConsumerState<_UpdatesRows> createState() => _UpdatesRowsState();
}

class _UpdatesRowsState extends ConsumerState<_UpdatesRows> {
  var _checking = false;

  /// The last manual check's answer, kept under the row (a toast alone was missed, build 128).
  String? _answer;

  /// "Check for updates" always answers on the row: checking, then the result. On both macOS and
  /// Windows the app reads the platform's appcast feed first so the person always gets visible
  /// feedback (even when Sparkle already staged a background update or WinSparkle suppresses its
  /// window), and opens the native updater when a newer build is available.
  Future<void> _check() async {
    if (_checking) return;
    final l10n = context.l10n;
    setState(() {
      _checking = true;
      _answer = null;
    });
    String answer;
    UpdateCheckResult result;
    try {
      final info = await ref.read(appVersionLabelProvider.future);
      final version = await ref.read(appVersionProvider.future).catchError((_) => '');
      final build = int.tryParse(RegExp(r'\((\d+)\)').firstMatch(info ?? '')?.group(1) ?? '');
      final check = build == null
          ? (result: UpdateCheckResult.available, latestBuild: null)
          : await checkUpdateFeedDetails(build);
      result = check.result;
      switch (result) {
        case UpdateCheckResult.available:
          try {
            await checkForUpdatesNow();
          } catch (_) {}
          answer = check.latestBuild != null && version.isNotEmpty
              ? l10n.updateReady('$version (${check.latestBuild})')
              : l10n.updateReady(check.latestBuild?.toString() ?? '');
        case UpdateCheckResult.upToDate:
          answer = l10n.updateCheckUpToDate(info ?? version);
        case UpdateCheckResult.noReleases:
          answer = l10n.noReleasesToCheck;
        case UpdateCheckResult.failed:
          answer = l10n.updateCheckFailed;
      }
    } catch (_) {
      result = UpdateCheckResult.failed;
      answer = l10n.updateCheckFailed;
    }
    Analytics.log('update_check', {'result': result.value});
    if (!mounted) return;
    setState(() {
      _checking = false;
      _answer = answer;
    });
    showMessage(context, answer);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final version = ref.watch(appVersionProvider).value ?? '';
    final versionLabel = ref.watch(appVersionLabelProvider).value ?? version;
    if (isMicrosoftStoreBuild) {
      return GroupedTile(
        key: const Key('settingsUpdates'),
        icon: LucideIcons.download,
        title: l10n.checkForUpdates,
        subtitle: versionLabel.isEmpty
            ? l10n.updatesManagedByMicrosoftStore
            : '${l10n.updatesManagedByMicrosoftStore} · ${l10n.appVersion(versionLabel)}',
        showChevron: true,
        onTap: () => launchUrl(
          Uri.parse('ms-windows-store://downloadsandupdates'),
          mode: LaunchMode.externalApplication,
        ),
      );
    }
    if (updateNoticeOnly) {
      final newer = ref.watch(newerReleaseProvider).value;
      return GroupedTile(
        key: const Key('settingsUpdates'),
        icon: LucideIcons.download,
        title: newer == null ? l10n.upToDate : l10n.updateReady(newer.version),
        subtitle: l10n.appVersion(versionLabel),
        showChevron: newer != null,
        onTap: newer == null ? null : () => launchUrl(newer.page, mode: LaunchMode.externalApplication),
      );
    }
    final auto = ref.watch(autoUpdateChecksProvider).value;
    Future<void> setAuto(bool v) async {
      await runGuarded(context, () => setAutoUpdateChecks(v));
      ref.invalidate(autoUpdateChecksProvider);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GroupedTile(
          key: const Key('settingsCheckUpdates'),
          icon: LucideIcons.download,
          title: l10n.checkForUpdates,
          subtitle: _checking ? l10n.updateCheckChecking : _answer ?? l10n.appVersion(version),
          showChevron: false,
          trailing: _checking
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : null,
          onTap: _checking ? null : _check,
        ),
        if (auto != null)
          GroupedTile(
            icon: LucideIcons.refreshCw,
            title: l10n.autoUpdates,
            subtitle: l10n.autoUpdatesHelp,
            onTap: () {
              Haptic.toggle(!auto);
              setAuto(!auto);
            },
            trailing: Switch(key: const Key('autoUpdates'), value: auto, onChanged: hapticOnChanged(setAuto)),
          ),
      ],
    );
  }
}

/// Android Settings row to set or review Casama as the system Default Digital Assistant app.
class _DefaultAssistantRow extends ConsumerStatefulWidget {
  const _DefaultAssistantRow({
    required this.title,
    required this.activeSubtitle,
    required this.inactiveSubtitle,
  });

  final String title;
  final String activeSubtitle;
  final String inactiveSubtitle;

  @override
  ConsumerState<_DefaultAssistantRow> createState() => _DefaultAssistantRowState();
}

class _DefaultAssistantRowState extends ConsumerState<_DefaultAssistantRow> with WidgetsBindingObserver {
  var _awaitingReturn = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingReturn) {
      _awaitingReturn = false;
      unawaited(ref.read(defaultAssistantProvider.notifier).refresh());
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDefault = ref.watch(defaultAssistantProvider).value ?? false;
    return GroupedTile(
      key: const Key('settingsDefaultAssistant'),
      icon: LucideIcons.sparkles,
      title: widget.title,
      subtitle: isDefault ? widget.activeSubtitle : widget.inactiveSubtitle,
      showChevron: !isDefault,
      trailing: isDefault ? Icon(LucideIcons.check, size: 18, color: Theme.of(context).colorScheme.primary) : null,
      onTap: () async {
        _awaitingReturn = true;
        final res = await ref.read(defaultAssistantProvider.notifier).openSettings();
        if (res.opened == 'role_dialog') {
          _awaitingReturn = false;
        }
      },
    );
  }
}


