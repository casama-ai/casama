import 'vendors_tab.dart';
import 'admin_attention.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/display_text.dart';
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/motion.dart';
import '../../ui/app_card.dart';
import 'builds_in_use_card.dart';
import 'live_users_card.dart' show adminLiveOnlineProvider;
import 'costs/spend_card.dart';
import 'admin_nav.dart';
import 'ui/admin_ui.dart';

final adminOverviewProvider = FutureProvider<AdminOverview?>((ref) async {
  final signedIn = ref.watch(signedInProvider).value ?? false;
  if (!signedIn) return null;
  return ref.watch(backendProvider).adminOverview();
});

final adminUpdatesProvider = FutureProvider<UpdateNotice>((r) => r.watch(backendProvider).adminUpdates());

class OverviewTab extends ConsumerWidget {
  const OverviewTab({super.key, this.sectionList});

  /// On a phone the overview is the console's home: the sections are listed under it.
  final Widget? sectionList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final updates = ref.watch(adminUpdatesProvider);
    final liveOnline = ref.watch(adminLiveOnlineProvider(false)).asData?.value;
    return AsyncView(
      value: ref.watch(adminOverviewProvider),
      onRetry: () => ref.invalidate(adminOverviewProvider),
      loading: const _OverviewSkeleton(),
      data: (o) {
        if (o == null) return EmptyState(icon: LucideIcons.lock, message: l10n.notInstanceOwner);
        final u = updates.value;
        void open(AdminSection s) => AdminNav.open(context, s);
        // Team accounts are left out of the numbers, as on Growth; the count with them is the
        // small line under each (missing on an older server, whose numbers include them).
        final team = o.withTeam;
        String? withTeam(num all, num shown, String text) => team == null || all == shown ? null : '$text with team';
        return AdminSectionList(
          onRefresh: () async {
            ref.invalidate(adminOverviewProvider);
            ref.invalidate(adminLiveOnlineProvider);
            ref.invalidate(adminUpdatesProvider);
            ref.invalidate(adminVendorsProvider);
            ref.invalidate(adminAttentionProvider);
            ref.invalidate(adminBuildsInUseProvider);
            await ref.read(adminOverviewProvider.future);
          },
          children: [
            AdminSectionHeader(section: AdminSection.overview, summary: l10n.casamaVersion(o.version), updatedAt: adminFetchedAt(o)),
            AdminAutoRefresh(onTick: () => ref.invalidate(adminOverviewProvider)),
            // The update check answers after the overview: the notice slides in above the rest.
            ShowHide(
              child: u == null || !u.updateAvailable
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(bottom: AppSpace.md),
                      child: AppCard(
                        key: const Key('updateNotice'),
                        borderColor: context.colorScheme.primary.withValues(alpha: 0.45),
                        child: Row(
                          children: [
                            Icon(LucideIcons.arrowDownToLine, color: context.colorScheme.primary),
                            const SizedBox(width: AppSpace.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.updateAvailable(u.latest.orPlaceholder(), u.current), style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                                  if (u.url.isUsable) SelectableText(u.url!, style: context.textTheme.bodySmall),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
            _Attention(overview: o),
            AdminStatStrip(
              stats: [
                AdminStat(
                  key: const Key('overviewOnlineNow'),
                  icon: LucideIcons.radio,
                  label: l10n.adminLiveOnlineNow,
                  value: liveOnline == null ? '–' : liveOnline.onlineNow.humanizedCount(locale),
                  tone: (liveOnline?.onlineNow ?? 0) > 0 ? AdminTone.positive : null,
                  onTap: () => open(AdminSection.growth),
                ),
                AdminStat(
                  key: const Key('overviewUsers'),
                  icon: LucideIcons.user,
                  label: l10n.adminUsers,
                  value: o.users.humanizedCount(locale),
                  detail: team == null ? null : withTeam(team.users, o.users, team.users.humanizedCount(locale)),
                  onTap: () => AdminNav.openUsers(context, excludeTeam: true),
                ),
                AdminStat(
                  icon: LucideIcons.boxes,
                  label: l10n.adminWorkspaces,
                  value: o.orgs.humanizedCount(locale),
                  detail: team == null ? null : withTeam(team.orgs, o.orgs, team.orgs.humanizedCount(locale)),
                  onTap: () => open(AdminSection.workspaces),
                ),
                AdminStat(
                  icon: LucideIcons.bot,
                  label: l10n.bots,
                  value: o.bots.humanizedCount(locale),
                  detail: team == null ? null : withTeam(team.bots, o.bots, team.bots.humanizedCount(locale)),
                  onTap: () => open(AdminSection.workspaces),
                ),
                AdminStat(
                  icon: LucideIcons.banknote,
                  label: l10n.cost24h,
                  value: formatUsd(o.cost24hUsd, locale),
                  detail: team == null ? null : withTeam(team.cost24hUsd, o.cost24hUsd, formatUsd(team.cost24hUsd, locale)),
                  onTap: () => open(AdminSection.costs),
                ),
                // Growth → Live & Funnel draws runs by day.
                AdminStat(
                  icon: LucideIcons.circlePlay,
                  label: l10n.runs24h,
                  value: o.runs24h.humanizedCount(locale),
                  detail: team == null ? null : withTeam(team.runs24h, o.runs24h, team.runs24h.humanizedCount(locale)),
                  tone: AdminTone.info,
                  onTap: () => AdminNav.open(context, AdminSection.growth, subTab: 'funnel'),
                ),
                AdminStat(
                  key: const Key('overviewFailedRuns'),
                  icon: LucideIcons.circleAlert,
                  label: l10n.failedRuns24h,
                  value: o.failedRuns24h.humanizedCount(locale),
                  detail: team == null ? null : withTeam(team.failedRuns24h, o.failedRuns24h, team.failedRuns24h.humanizedCount(locale)),
                  tone: o.failedRuns24h > 0 ? AdminTone.negative : AdminTone.positive,
                  onTap: () => AdminNav.open(context, AdminSection.health, subTab: 'failures'),
                ),
                AdminStat(icon: LucideIcons.monitor, label: l10n.computersRunning, value: o.computersRunning.humanizedCount(locale), onTap: () => open(AdminSection.health)),
                // No section lists connected devices: the count stands on its own.
                AdminStat(icon: LucideIcons.monitorSmartphone, label: l10n.devicesOnline, value: o.devicesOnline.humanizedCount(locale)),
              ],
            ),
            if (sectionList != null) ...[sectionList!, const SizedBox(height: AppSpace.md)],
            // Spent, charged and margin at a glance; the Costs section has the rest.
            CostSpendCard(onOpen: () => open(AdminSection.costs)),
            // Who runs which build (docs/UPDATE-PROMPTS-PLAN.md §5).
            const BuildsInUseCard(),
          ],
        );
      },
    );
  }
}

/// One row of "Needs attention".
class _Item {
  const _Item({required this.key, required this.icon, required this.title, required this.tone, this.section, this.subTab});
  final String key;
  final IconData icon;
  final String title;
  final AdminTone tone;
  final AdminSection? section;
  final String? subTab;
}

/// What's waiting, at the top of the overview, each row opening its section. Nothing waiting:
/// one calm line instead.
class _Attention extends ConsumerWidget {
  const _Attention({required this.overview});
  final AdminOverview overview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final badges = ref.watch(adminBadgesProvider);
    int count(AdminSection s) => badges[s]!.count;
    // Support and Trust & Safety each merge two kinds; split them so each row says what it is.
    final raw = ref.watch(adminAttentionProvider).value;
    String plural(int n, String one, String many) => '$n ${n == 1 ? one : many}';
    final items = [
      if (badges[AdminSection.vendors] != null)
        _Item(key: 'vendors', icon: LucideIcons.gauge, title: l10n.adminAttentionVendors(badges[AdminSection.vendors]!.count), tone: badges[AdminSection.vendors]!.tone, section: AdminSection.vendors),
      if (overview.failedRuns24h > 0)
        _Item(
          key: 'runs',
          icon: LucideIcons.circleAlert,
          title: l10n.adminAttentionFailedRuns(overview.failedRuns24h.toInt()),
          tone: AdminTone.negative,
          section: AdminSection.health,
          subTab: 'failures',
        ),
      if (raw != null) ...[
        if (raw.openTickets > 0)
          _Item(key: 'support', icon: LucideIcons.lifeBuoy, title: l10n.adminAttentionTickets(raw.openTickets), tone: AdminTone.warning, section: AdminSection.support),
        if ((raw.newFeedback ?? 0) > 0)
          _Item(key: 'feedback', icon: LucideIcons.messageSquareHeart, title: plural(raw.newFeedback!, 'new feedback item', 'new feedback items'), tone: AdminTone.warning, section: AdminSection.support),
        if (raw.newReports > 0)
          _Item(key: 'reports', icon: LucideIcons.flag, title: plural(raw.newReports, 'open content report', 'open content reports'), tone: AdminTone.warning, section: AdminSection.trustSafety, subTab: 'reports'),
        if (raw.abuse24h > 0)
          _Item(key: 'abuse', icon: LucideIcons.shieldAlert, title: plural(raw.abuse24h, 'abuse signal in 24h', 'abuse signals in 24h'), tone: AdminTone.negative, section: AdminSection.trustSafety, subTab: 'abuse'),
      ] else ...[
        if (badges[AdminSection.support] != null)
          _Item(key: 'support', icon: LucideIcons.lifeBuoy, title: l10n.adminAttentionTickets(count(AdminSection.support)), tone: badges[AdminSection.support]!.tone, section: AdminSection.support),
        if (badges[AdminSection.trustSafety] != null)
          _Item(
            key: 'safety',
            icon: LucideIcons.shieldAlert,
            title: '${count(AdminSection.trustSafety)} Trust & Safety item${count(AdminSection.trustSafety) == 1 ? '' : 's'}',
            tone: badges[AdminSection.trustSafety]!.tone,
            section: AdminSection.trustSafety,
          ),
      ],
      if (badges[AdminSection.waitlist] != null)
        _Item(key: 'waitlist', icon: LucideIcons.listOrdered, title: l10n.adminAttentionWaitlist(count(AdminSection.waitlist)), tone: badges[AdminSection.waitlist]!.tone, section: AdminSection.waitlist),
      if (badges[AdminSection.domains] != null)
        _Item(key: 'domains', icon: LucideIcons.globe, title: l10n.adminAttentionDomains(count(AdminSection.domains)), tone: badges[AdminSection.domains]!.tone, section: AdminSection.domains),
      if (badges[AdminSection.testimonials] != null)
        _Item(key: 'testimonials', icon: LucideIcons.quote, title: '${count(AdminSection.testimonials)} testimonial draft${count(AdminSection.testimonials) == 1 ? '' : 's'}', tone: badges[AdminSection.testimonials]!.tone, section: AdminSection.testimonials),
      if (badges[AdminSection.partners] != null)
        _Item(key: 'partners', icon: LucideIcons.handshake, title: '${count(AdminSection.partners)} partner application${count(AdminSection.partners) == 1 ? '' : 's'}', tone: badges[AdminSection.partners]!.tone, section: AdminSection.partners),
      if (badges[AdminSection.mail] != null)
        _Item(key: 'mail', icon: LucideIcons.mail, title: '${count(AdminSection.mail)} auto-paused mail address${count(AdminSection.mail) == 1 ? '' : 'es'}', tone: badges[AdminSection.mail]!.tone, section: AdminSection.mail),
      if (badges[AdminSection.security] != null)
        _Item(key: 'security', icon: LucideIcons.lockKeyhole, title: '${count(AdminSection.security)} pending agent request${count(AdminSection.security) == 1 ? '' : 's'}', tone: badges[AdminSection.security]!.tone, section: AdminSection.security),
    ];
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpace.md),
        child: AppCard(
          key: const Key('adminAllClear'),
          child: Row(
            children: [
              Icon(LucideIcons.circleCheck, color: context.appColors.positive),
              const SizedBox(width: AppSpace.sm),
              Expanded(child: Text(l10n.adminAllClear, style: context.textTheme.bodyMedium)),
            ],
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.adminNeedsAttention, count: '${items.length}', padding: const EdgeInsets.fromLTRB(AppSpace.xxs, 0, AppSpace.xxs, AppSpace.xs)),
        GroupedCard(
          children: [
            for (final i in items)
              GroupedTile(
                key: Key('adminAttention-${i.key}'),
                icon: i.icon,
                iconColor: adminToneColor(context, i.tone),
                title: i.title,
                onTap: i.section == null ? null : () => AdminNav.open(context, i.section!, subTab: i.subTab),
              ),
          ],
        ),
        const SizedBox(height: AppSpace.md),
      ],
    );
  }
}

/// The overview before it loads: the header line and the grid of stat tiles in the same columns.
class _OverviewSkeleton extends StatelessWidget {
  const _OverviewSkeleton();

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final stat = SkeletonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SkeletonText(style: text.bodySmall, widthFactor: 0.6),
          const SizedBox(height: 4),
          SkeletonText(style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800, height: 1.1), widthFactor: 0.4),
        ],
      ),
    );
    return SkeletonPage(
      children: [
        SkeletonText(style: text.bodyMedium, widthFactor: 0.35),
        const SizedBox(height: AppSpace.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 560 ? 4 : (constraints.maxWidth >= 380 ? 3 : 2);
            const count = 8;
            return Column(
              spacing: AppSpace.sm,
              children: [
                for (var r = 0; r < count; r += columns)
                  Row(
                    spacing: AppSpace.sm,
                    children: [
                      for (var c = r; c < r + columns; c++) Expanded(child: c < count ? stat : const SizedBox()),
                    ],
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
