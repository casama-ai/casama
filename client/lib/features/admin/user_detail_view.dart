import 'dart:async';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/date_format.dart';
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import 'activity_log.dart';
import 'admin_nav.dart';
import 'growth_tab.dart' show adminGrowthProvider;
import 'live_users_card.dart' show adminLiveOnlineProvider;
import 'resets_tab.dart' show showGiveWorkspaceReset;
import 'ui/admin_ui.dart';
import 'users_tab.dart' show adminUsersPageProvider, adminUsersProvider;
import 'workspaces_tab.dart' show adminOrgsPageProvider, adminOrgsProvider;

final adminUserDetailProvider = FutureProvider.autoDispose.family<AdminUserDetail, String>(
  (ref, userId) => ref.watch(backendProvider).adminUserDetail(userId),
);

/// Casama's PostHog project (US cloud, as `POSTHOG_HOST` in client/config/telemetry.json) and
/// Sentry organization (scripts/crash-summary.sh): a person's page and their errors, by user id.
const _posthogProject = '750357';
const _sentryOrg = 'stackwares-founder';

Uri adminPosthogPersonUrl(String userId) =>
    Uri.parse('https://us.posthog.com/project/$_posthogProject/person/${Uri.encodeComponent(userId)}');

/// Issues for this user id in every project (casama-app and casama-server among them).
Uri adminSentryUserUrl(String userId) => Uri.https('$_sentryOrg.sentry.io', '/issues/', {
  'query': 'user.id:$userId',
  'project': '-1',
  'statsPeriod': '90d',
});

Future<void> _openExternal(BuildContext context, Uri url) async {
  final ok = await launchUrl(url, mode: LaunchMode.externalApplication).catchError((_) => false);
  if (!ok && context.mounted) showMessage(context, 'Could not open $url');
}

/// Unified user profile inside the unlocked Admin Console (ADMIN-CONSOLE-V2-PLAN):
/// identity, live presence, 7d/30d/all spend, 14-day activity sparkline, top models & kinds,
/// workspaces, comps, limit resets, devices, acquisition journey, tickets, abuse events,
/// and one-off admin actions — never private chat content.
class AdminUserDetailView extends ConsumerStatefulWidget {
  const AdminUserDetailView({
    super.key,
    required this.userId,
    required this.onClose,
    this.isPanel = false,
  });

  final String userId;
  final VoidCallback onClose;
  final bool isPanel;

  @override
  ConsumerState<AdminUserDetailView> createState() => _AdminUserDetailViewState();
}

class _AdminUserDetailViewState extends ConsumerState<AdminUserDetailView> {
  Future<void> _refresh() async {
    ref.invalidate(adminUserDetailProvider(widget.userId));
    await ref
        .read(adminUserDetailProvider(widget.userId).future)
        .then<void>((_) {}, onError: (_) {});
  }

  Future<void> _toggleKeep(AdminUser u) async {
    final l10n = context.l10n;
    final next = !(u.keep ?? false);
    final label = u.email ?? u.id;
    final ok = await adminConfirm(
      context,
      title: next ? l10n.adminUsersKeepQuestion(label) : l10n.adminUsersStopKeepingQuestion(label),
      message: next ? l10n.keepAccountHelp : l10n.adminUsersStopKeepingHelp,
      confirmLabel: next ? l10n.keepAccount : l10n.adminUsersStopKeeping,
      confirmKey: const Key('confirmKeepUserDetail'),
    );
    if (!ok || !mounted) return;
    final done = await runGuarded(context, () => ref.read(backendProvider).setUserKeep(u.id, next));
    if (!mounted || done == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'keep', 'surface': 'user_detail'}));
    showSuccess(context, next ? l10n.adminUsersKeptDone(label) : l10n.adminUsersUnkeptDone(label));
    ref.invalidate(adminUserDetailProvider(widget.userId));
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider);
  }

  Future<void> _toggleTeam(AdminUser u) async {
    final l10n = context.l10n;
    final next = !(u.team ?? false);
    final label = u.email ?? u.id;
    final done = await runGuarded(context, () => ref.read(backendProvider).setUserTeam(u.id, next));
    if (!mounted || done == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'team', 'surface': 'user_detail'}));
    showSuccess(context, next ? l10n.adminUsersTeamDone(label) : l10n.adminUsersCustomerDone(label));
    ref.invalidate(adminUserDetailProvider(widget.userId));
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider);
    ref.invalidate(adminGrowthProvider);
    ref.invalidate(adminLiveOnlineProvider);
  }

  Future<void> _grantCredits(AdminUserWorkspaceSummary ws) async {
    final ok = await adminConfirm(
      context,
      title: 'Release free credits for ${ws.name}?',
      message: 'Overrides the anti-abuse hold and grants this workspace its free credits.',
      confirmLabel: 'Release credits',
      confirmKey: Key('confirmReleaseCredits-${ws.id}'),
    );
    if (!ok || !mounted) return;
    final usd = await runGuarded(context, () => ref.read(backendProvider).grantOrgFreeCredits(ws.id));
    if (!mounted || usd == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'grant_credits', 'surface': 'user_detail'}));
    showSuccess(context, 'Granted ${formatUsd(usd, context.l10n.localeName)} in free credits');
    ref.invalidate(adminUserDetailProvider(widget.userId));
    ref.invalidate(adminOrgsProvider);
    ref.invalidate(adminOrgsPageProvider);
  }

  Future<void> _giveReset(AdminUserWorkspaceSummary ws) async {
    await showGiveWorkspaceReset(context, workspaceId: ws.id, workspaceName: ws.name);
    if (!mounted) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'reset', 'surface': 'user_detail'}));
    ref.invalidate(adminUserDetailProvider(widget.userId));
  }

  Future<void> _wipeUser(AdminUserDetail d) async {
    final u = d.user;
    final expected = (u.email != null && u.email!.trim().isNotEmpty) ? u.email!.trim() : u.id;
    final owned = d.workspaces.where((w) => w.role == 'owner').toList();
    final totalBots = owned.fold<int>(0, (sum, w) => sum + w.bots);
    final paidWorkspaces = owned.where((w) => w.planCode != null && w.planCode != 'free').toList();

    final choice = await showDialog<({bool resetEligibility, bool allowPaid})>(
      context: context,
      builder: (dialogContext) => _WipeUserDialog(
        expected: expected,
        ownedWorkspaces: owned.length,
        totalBots: totalBots,
        paidPlanNames: paidWorkspaces.map((w) => '${w.name} (${w.planCode})').toList(),
      ),
    );
    if (choice == null || !mounted) return;

    final result = await runGuarded(
      context,
      () => ref.read(backendProvider).wipeUser(
            u.id,
            confirmEmail: expected,
            resetEligibility: choice.resetEligibility,
            allowPaid: choice.allowPaid,
          ),
    );
    if (!mounted || result == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'wipe', 'surface': 'user_detail'}));
    final eligibilityNote = result.resetEligibility ? ' · eligibility reset' : '';
    showSuccess(
      context,
      'Wiped ${result.email ?? u.id} (${result.orgsDeleted} workspaces, ${result.botsDeleted} bots, ${result.computersDeleted} computers$eligibilityNote)',
    );
    ref.invalidate(adminUsersProvider);
    ref.invalidate(adminUsersPageProvider);
    ref.invalidate(adminOrgsProvider);
    ref.invalidate(adminOrgsPageProvider);
    ref.invalidate(adminGrowthProvider);
    ref.invalidate(adminLiveOnlineProvider);
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(adminUserDetailProvider(widget.userId));
    final scheme = context.colorScheme;
    final l10n = context.l10n;

    return Column(
      key: Key('adminUserDetail-${widget.userId}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.xs),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            children: [
              if (!widget.isPanel)
                IconButton(
                  key: const Key('adminUserDetailBack'),
                  tooltip: l10n.back,
                  icon: const Icon(LucideIcons.arrowLeftDir, size: 18),
                  onPressed: widget.onClose,
                ),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  l10n.adminUsers,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                key: const Key('adminUserDetailRefresh'),
                tooltip: l10n.refresh,
                icon: const Icon(LucideIcons.refreshCw, size: 16),
                onPressed: _refresh,
              ),
              if (widget.isPanel)
                IconButton(
                  key: const Key('adminUserDetailClose'),
                  tooltip: l10n.close,
                  icon: const Icon(LucideIcons.x, size: 18),
                  onPressed: widget.onClose,
                ),
            ],
          ),
        ),
        Expanded(
          child: AsyncView<AdminUserDetail>(
            value: async,
            onRetry: _refresh,
            loading: const Center(child: CircularProgressIndicator()),
            data: (d) => _buildBody(context, d, scheme),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context, AdminUserDetail d, ColorScheme scheme) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final u = d.user;
    final email = (u.email != null && u.email!.isNotEmpty) ? u.email! : u.id;
    final billing = ref.watch(billingProvider).value?.enabled ?? false;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpace.md,
          AppSpace.md,
          AppSpace.md,
          AppSpace.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          // Identity Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AdminAvatar(email, size: 44, tone: d.online?.active == true ? AdminTone.positive : null),
                  if (d.online?.active == true)
                    PositionedDirectional(
                      end: -2,
                      bottom: -2,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: adminToneColor(context, AdminTone.positive),
                          shape: BoxShape.circle,
                          border: Border.all(color: scheme.surface, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (d.displayName != null && d.displayName!.isNotEmpty)
                      Text(
                        d.displayName!,
                        style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    InkWell(
                      onTap: () async {
                        await Clipboard.setData(ClipboardData(text: email));
                        if (context.mounted) showMessage(context, l10n.copied);
                      },
                      child: Text(
                        email,
                        style: d.displayName != null && d.displayName!.isNotEmpty
                            ? muted
                            : context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (d.online?.active == true)
                          AdminStatusPill(
                            d.online!.inChat ? l10n.adminLiveStatusInChat : l10n.adminLiveStatusInApp,
                            tone: AdminTone.positive,
                            icon: LucideIcons.radio,
                          ),
                        if (u.keep == true)
                          AdminStatusPill(l10n.inactivityKept, tone: AdminTone.info, icon: LucideIcons.shieldCheck),
                        if (u.team == true)
                          AdminStatusPill(l10n.adminUsersTeam, tone: AdminTone.neutral, icon: LucideIcons.badgeCheck),
                        if (d.workspaces.any((w) => w.suspendedAt != null))
                          AdminStatusPill('Suspended', tone: AdminTone.negative, icon: LucideIcons.ban),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.md),

          // Quick Actions
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              if (u.keep != null)
                OutlinedButton.icon(
                  key: const Key('userDetailKeepBtn'),
                  onPressed: () => _toggleKeep(u),
                  icon: Icon(u.keep! ? LucideIcons.shieldOff : LucideIcons.shieldCheck, size: 15),
                  label: Text(u.keep! ? l10n.adminUsersStopKeeping : l10n.keepAccount),
                ),
              if (u.team != null && u.owner != true)
                OutlinedButton.icon(
                  key: const Key('userDetailTeamBtn'),
                  onPressed: () => _toggleTeam(u),
                  icon: Icon(u.team! ? LucideIcons.userCheck : LucideIcons.badgeCheck, size: 15),
                  label: Text(u.team! ? l10n.adminUsersCountAsCustomer : l10n.adminUsersCountAsTeam),
                ),
              OutlinedButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: u.id));
                  if (context.mounted) showMessage(context, l10n.copied);
                },
                icon: const Icon(LucideIcons.copy, size: 15),
                label: const Text('Copy ID'),
              ),
              OutlinedButton.icon(
                key: const Key('userDetailPosthog'),
                onPressed: () => _openExternal(context, adminPosthogPersonUrl(u.id)),
                icon: const Icon(LucideIcons.chartLine, size: 15),
                label: const Text('PostHog'),
              ),
              OutlinedButton.icon(
                key: const Key('userDetailSentry'),
                onPressed: () => _openExternal(context, adminSentryUserUrl(u.id)),
                icon: const Icon(LucideIcons.bug, size: 15),
                label: const Text('Sentry'),
              ),
              if (u.owner != true)
                OutlinedButton.icon(
                  key: const Key('userDetailWipeBtn'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.error,
                    side: BorderSide(color: scheme.error.withValues(alpha: 0.5)),
                  ),
                  onPressed: () => _wipeUser(d),
                  icon: const Icon(LucideIcons.trash2, size: 15),
                  label: const Text('Wipe account'),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.md),

          // KPI Strip
          AdminStatStrip(
            maxColumns: widget.isPanel ? 2 : 4,
            stats: [
              AdminStat(
                icon: LucideIcons.banknote,
                label: '30d Spend',
                value: formatUsd(d.usage.cost30dUsd, locale),
              ),
              AdminStat(
                icon: LucideIcons.messageSquare,
                label: 'Messages',
                value: d.usage.messagesTotal.humanizedCount(locale),
              ),
              AdminStat(
                key: const Key('userDetailMessages30d'),
                icon: LucideIcons.messagesSquare,
                label: 'Messages (30d)',
                value: d.usage.messages30d.humanizedCount(locale),
              ),
              AdminStat(
                icon: LucideIcons.calendarCheck,
                label: 'Active days (30d)',
                value: '${d.usage.activeDays30d}',
              ),
              AdminStat(
                icon: LucideIcons.circleAlert,
                label: 'Failed runs (30d)',
                value: '${d.usage.failedRuns30d}',
                tone: d.usage.failedRuns30d > 0 ? AdminTone.negative : null,
              ),
            ],
          ),

          // Account dates
          const SectionHeader(title: 'Account'),
          GroupedCard(
            children: [
              _kv(context, 'User ID', u.id, mono: true),
              _kv(context, l10n.adminUsersJoined, u.createdAt.toLocal().formattedExact(context)),
              _kv(
                context,
                l10n.adminUsersSortLastActive,
                u.lastActiveAt == null ? l10n.adminUsersNever : relativeTime(u.lastActiveAt!, context),
              ),
              _kv(
                context,
                l10n.adminUsersLastSignIn,
                u.lastSignInAt == null ? l10n.adminUsersNever : relativeTime(u.lastSignInAt!, context),
              ),
            ],
          ),

          // Usage & Spend Breakdown
          const SectionHeader(title: 'Usage & Spend'),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: AppSpace.lg,
                  runSpacing: AppSpace.xs,
                  children: [
                    _miniMetric(context, '7d cost', formatUsd(d.usage.cost7dUsd, locale)),
                    _miniMetric(context, '30d cost', formatUsd(d.usage.cost30dUsd, locale)),
                    _miniMetric(context, 'All-time', formatUsd(d.usage.costAllUsd, locale)),
                    _miniMetric(context, 'Charged (30d)', formatUsd(d.usage.charged30dUsd, locale)),
                    _miniMetric(context, 'Runs (30d)', d.usage.runs30d.humanizedCount(locale)),
                  ],
                ),
                if (d.usage.byDay14d.isNotEmpty) ...[
                  const SizedBox(height: AppSpace.md),
                  Text('Messages · last 14 days', style: muted),
                  const SizedBox(height: AppSpace.xs),
                  SizedBox(height: 56, child: _DailySparkline(days: d.usage.byDay14d)),
                ],
                if (d.usage.byKind30d.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  Text('By category (30d)', style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: AppSpace.xs),
                  for (final s in d.usage.byKind30d)
                    _sliceRow(context, s.key, s.calls, s.costUsd, locale),
                ],
                if (d.usage.topModels30d.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  Text('Top models (30d)', style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: AppSpace.xs),
                  for (final s in d.usage.topModels30d)
                    _sliceRow(context, s.key, s.calls, s.costUsd, locale),
                ],
              ],
            ),
          ),

          // Recent runs (ADMIN-VISIBILITY-PLAN §4 item 4)
          _RunsCard(userId: u.id),

          // Payment history
          if (d.payments case final payments?) ...[
            SectionHeader(title: 'Payments', count: '${payments.length}'),
            if (payments.isEmpty)
              const AdminEmptyCard(icon: LucideIcons.creditCard, message: 'No purchases, refunds or checkouts')
            else
              GroupedCard(
                key: const Key('userDetailPayments'),
                children: [for (final p in payments) _paymentRow(context, p, locale)],
              ),
          ],

          // Workspaces
          SectionHeader(title: l10n.adminWorkspaces, count: '${d.workspaces.length}'),
          if (d.workspaces.isEmpty)
            const AdminEmptyCard(icon: LucideIcons.boxes, message: 'No workspaces')
          else
            GroupedCard(
              children: [
                for (final ws in d.workspaces)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                key: Key('userDetailWs-${ws.id}'),
                                onTap: () => AdminNav.openWorkspace(context, ws.id, source: 'user_detail'),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ws.name,
                                      style: context.textTheme.bodyLarge?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: scheme.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      [
                                        ws.role,
                                        ws.planCode ?? 'free',
                                        '${ws.bots} bots',
                                        '${formatUsd(ws.cost30dUsd, locale)} 30d',
                                        '${formatUsd(ws.creditBalanceUsd, locale)} credits',
                                      ].join(' · '),
                                      style: muted,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Open workspace',
                              icon: const Icon(LucideIcons.chevronRightDir, size: 18),
                              onPressed: () => AdminNav.openWorkspace(context, ws.id, source: 'user_detail'),
                            ),
                          ],
                        ),
                        if (ws.monthlyCapUsd != null && ws.monthlyCapUsd! > 0) ...[
                          const SizedBox(height: 6),
                          AdminMeter(
                            fraction: (ws.cost30dUsd / ws.monthlyCapUsd!).toDouble(),
                            start: formatUsd(ws.cost30dUsd, locale),
                            end: formatUsd(ws.monthlyCapUsd!, locale),
                          ),
                        ],
                        if (ws.suspendedAt != null || ws.freeCreditsWithheld || billing) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              if (ws.suspendedAt != null)
                                AdminStatusPill('Suspended', tone: AdminTone.negative, icon: LucideIcons.ban),
                              if (ws.freeCreditsWithheld)
                                OutlinedButton.icon(
                                  key: Key('userDetailGrantCredits-${ws.id}'),
                                  onPressed: () => _grantCredits(ws),
                                  icon: const Icon(LucideIcons.coins, size: 14),
                                  label: const Text('Release withheld credits'),
                                ),
                              if (billing)
                                OutlinedButton.icon(
                                  onPressed: () => _giveReset(ws),
                                  icon: const Icon(LucideIcons.rotateCcw, size: 14),
                                  label: Text(l10n.adminWsGiveReset),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),

          // Comps & Resets
          if (d.comps.isNotEmpty || d.recentResets.isNotEmpty) ...[
            const SectionHeader(title: 'Comps & Limit Resets'),
            GroupedCard(
              children: [
                for (final c in d.comps)
                  _kv(
                    context,
                    'Comp · ${c.planCode}',
                    c.endedAt != null
                        ? 'Ended ${c.endedAt!.toLocal().formattedDate(context)}'
                        : 'Until ${c.endsAt.toLocal().formattedDate(context)}',
                  ),
                for (final r in d.recentResets)
                  _kv(context, 'Reset · ${r.action}', relativeTime(r.createdAt, context)),
              ],
            ),
          ],

          // Devices
          if (d.devices.isNotEmpty) ...[
            SectionHeader(title: 'Devices', count: '${d.devices.length}'),
            GroupedCard(
              children: [
                for (final dev in d.devices)
                  _kv(
                    context,
                    dev.platform,
                    dev.lastSeenAt == null ? 'Never' : relativeTime(dev.lastSeenAt!, context),
                  ),
              ],
            ),
          ],

          // Journey & Acquisition
          if (d.journey case final j?) ...[
            const SectionHeader(title: 'Acquisition & Journey'),
            GroupedCard(
              children: [
                if (j.source_ != null) _kv(context, 'Source', [j.source_, j.medium].whereType<String>().join(' · ')),
                if (j.campaign != null) _kv(context, 'Campaign', j.campaign!),
                if (j.country != null) _kv(context, 'Country', j.country!),
                if (j.platform != null) _kv(context, 'Platform', [j.platform, j.distribution, j.appVersion].whereType<String>().join(' · ')),
                Padding(
                  key: const Key('userDetailJourneySteps'),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 10),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final (label, done) in [
                        ('Clicked', j.steps.click),
                        ('Opened', j.steps.open),
                        ('Signed up', j.steps.signup),
                        ('Chatted', j.steps.chat),
                        ('Paid', j.steps.paying),
                      ])
                        AdminStatusPill(
                          label,
                          tone: done ? AdminTone.positive : AdminTone.neutral,
                          icon: done ? LucideIcons.check : LucideIcons.minus,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          _JourneyCard(userId: u.id, fallback: d.journey?.events.reversed.toList() ?? const []),

          // Support & Safety
          if (d.tickets.isNotEmpty || d.abuseEvents.isNotEmpty) ...[
            const SectionHeader(title: 'Support & Safety'),
            GroupedCard(
              children: [
                for (final t in d.tickets)
                  _kv(context, '${t.reference} (${t.status})', t.subject),
                for (final a in d.abuseEvents)
                  _kv(context, 'Abuse · ${a.kind}', relativeTime(a.createdAt, context)),
              ],
            ),
          ],

          // History: admin actions that targeted this account (ADMIN-VISIBILITY-PLAN §4.5).
          AdminTargetHistory(targetType: 'user', targetId: widget.userId),
        ],
      ),
    );
  }

  Widget _paymentRow(BuildContext context, AdminUserPayment p, String locale) {
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    final (label, tone) = switch (p.kind) {
      AdminUserPaymentKindEnum.purchase => ('Purchase', AdminTone.positive),
      AdminUserPaymentKindEnum.renewal => ('Renewal', AdminTone.positive),
      AdminUserPaymentKindEnum.refund => ('Refund', AdminTone.negative),
      AdminUserPaymentKindEnum.clawback => ('Store refund', AdminTone.negative),
      AdminUserPaymentKindEnum.cancel => ('Cancelled', AdminTone.warning),
      AdminUserPaymentKindEnum.checkout => ('Checkout started', AdminTone.info),
      AdminUserPaymentKindEnum.trial => ('Trial started', AdminTone.info),
    };
    final store = switch (p.store) {
      'app_store' => 'App Store',
      'google_play' => 'Google Play',
      'dodo' => 'Web',
      final s => s,
    };
    final detail = switch (p.kind) {
      AdminUserPaymentKindEnum.checkout || AdminUserPaymentKindEnum.trial when p.detail != null => 'from ${p.detail}',
      _ => p.detail,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 9),
      child: Row(
        children: [
          AdminStatusPill(label, tone: tone),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Text(
              [?p.product, ?store, ?detail, if (p.sandbox) 'test purchase'].join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: muted,
            ),
          ),
          if (p.amountUsd != null) ...[
            Text(formatUsd(p.amountUsd!, locale), style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, fontFeatures: AppText.tabular)),
            const SizedBox(width: AppSpace.xs),
          ],
          TimeAgo(p.at, style: muted),
        ],
      ),
    );
  }

  Widget _kv(BuildContext context, String label, String value, {bool mono = false}) {
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: muted)),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: SelectableText(
              value,
              style: mono
                  ? context.textTheme.bodySmall?.copyWith(fontFamily: 'monospace')
                  : context.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniMetric(BuildContext context, String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label, style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.onSurfaceVariant)),
      Text(
        value,
        style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontFeatures: AppText.tabular),
      ),
    ],
  );

  Widget _sliceRow(BuildContext context, String key, int calls, num costUsd, String locale) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontFeatures: AppText.tabular,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(key, maxLines: 1, overflow: TextOverflow.ellipsis)),
          Text('${calls.humanizedCount(locale)} · ', style: muted),
          Text(
            formatUsd(costUsd, locale),
            style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, fontFeatures: AppText.tabular),
          ),
        ],
      ),
    );
  }
}

/// A person's runs, newest first, 10 at a time; a tap shows the run's details.
class _RunsCard extends ConsumerStatefulWidget {
  const _RunsCard({required this.userId});
  final String userId;

  @override
  ConsumerState<_RunsCard> createState() => _RunsCardState();
}

class _RunsCardState extends ConsumerState<_RunsCard> {
  static const _page = 10;
  final _runs = <AdminUserRun>[];
  int? _total;
  bool _loading = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _more();
  }

  Future<void> _more() async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final page = await ref.read(backendProvider).adminUserRuns(widget.userId, limit: _page, offset: _runs.length);
      if (!mounted) return;
      setState(() {
        _runs.addAll(page.items);
        _total = page.total;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _show(AdminUserRun r) {
    final locale = context.l10n.localeName;
    showAdaptiveSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.md),
          child: Column(
            key: Key('userRunSheet-${r.id}'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(r.botName ?? 'Run', style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: AppSpace.sm),
              AdminKeyValue(label: 'Run ID', value: SelectableText(r.id)),
              AdminKeyValue(label: 'Status', value: Text(r.status)),
              if (r.trigger != null) AdminKeyValue(label: 'Started by', value: Text(r.trigger!)),
              AdminKeyValue(label: 'Cost', value: Text(formatUsdFine(r.costUsd, locale))),
              AdminKeyValue(label: 'When', value: Text(r.createdAt.toLocal().formattedExact(context))),
              if (r.errorCode != null) AdminKeyValue(label: 'Error', value: SelectableText(r.errorCode!)),
              if (r.errorMessage != null) ...[
                const SizedBox(height: AppSpace.xs),
                SelectableText(r.errorMessage!, style: context.textTheme.bodySmall),
              ],
              const SizedBox(height: AppSpace.md),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  AdminNav.openWorkspace(this.context, r.orgId, source: 'user_runs');
                },
                icon: const Icon(LucideIcons.boxes, size: 16),
                label: const Text('Open workspace'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    // An older server has no runs list: say nothing rather than show an error.
    if (_error != null && _runs.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('userDetailRuns'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Recent runs', count: _total == null ? null : '$_total'),
        if (_total == null && _loading)
          const Padding(padding: EdgeInsets.all(AppSpace.md), child: Center(child: CircularProgressIndicator()))
        else if (_runs.isEmpty)
          const AdminEmptyCard(icon: LucideIcons.play, message: 'No runs yet')
        else
          GroupedCard(
            children: [
              for (final r in _runs)
                InkWell(
                  key: Key('userRun-${r.id}'),
                  onTap: () => _show(r),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 9),
                    child: Row(
                      children: [
                        AdminStatusPill(
                          r.status,
                          tone: switch (r.status) {
                            'failed' => AdminTone.negative,
                            'completed' => AdminTone.positive,
                            'cancelled' => AdminTone.neutral,
                            _ => AdminTone.info,
                          },
                        ),
                        const SizedBox(width: AppSpace.xs),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(r.botName ?? 'Bot', maxLines: 1, overflow: TextOverflow.ellipsis),
                              if (r.errorCode != null)
                                Text(
                                  [r.errorCode!, ?r.errorMessage].join(': '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: muted?.copyWith(color: adminToneColor(context, AdminTone.negative)),
                                ),
                            ],
                          ),
                        ),
                        Text(formatUsdFine(r.costUsd, locale), style: muted?.copyWith(fontFeatures: AppText.tabular)),
                        const SizedBox(width: AppSpace.xs),
                        TimeAgo(r.createdAt, style: muted),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        if (_total != null && _runs.length < _total!)
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.xs),
            child: Center(
              child: TextButton(
                key: const Key('userRunsMore'),
                onPressed: _loading ? null : _more,
                child: Text('Show more runs (${_runs.length} of $_total)'),
              ),
            ),
          ),
      ],
    );
  }
}

/// A person's whole journey, newest first, 20 at a time. An older server without the paged
/// list shows the events the detail carried.
class _JourneyCard extends ConsumerStatefulWidget {
  const _JourneyCard({required this.userId, required this.fallback});
  final String userId;
  final List<AdminUserJourneyEvent> fallback;

  @override
  ConsumerState<_JourneyCard> createState() => _JourneyCardState();
}

class _JourneyCardState extends ConsumerState<_JourneyCard> {
  static const _page = 20;
  final _events = <AdminUserJourneyEvent>[];
  int? _total;
  bool _loading = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _more();
  }

  Future<void> _more() async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final page = await ref.read(backendProvider).adminUserJourney(widget.userId, limit: _page, offset: _events.length);
      if (!mounted) return;
      setState(() {
        _events.addAll(page.items);
        _total = page.total;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant);
    final events = _failed && _events.isEmpty ? widget.fallback.take(10).toList() : _events;
    if (events.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('userDetailJourney'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: 'Journey', count: _total == null ? null : '$_total'),
        GroupedCard(
          children: [
            for (final ev in events)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(ev.title, style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                          if (ev.body.isNotEmpty) Text(ev.body, style: muted),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    TimeAgo(ev.createdAt, style: muted),
                  ],
                ),
              ),
          ],
        ),
        if (_total != null && _events.length < _total!)
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.xs),
            child: Center(
              child: TextButton(
                key: const Key('userJourneyMore'),
                onPressed: _loading ? null : _more,
                child: Text('Show more (${_events.length} of $_total)'),
              ),
            ),
          ),
      ],
    );
  }
}

class _DailySparkline extends StatelessWidget {
  const _DailySparkline({required this.days});
  final List<AdminUserDailyActivity> days;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final peak = days.fold<int>(0, (m, d) => math.max(m, d.messages));
    final maxY = math.max(peak, 1).toDouble();
    return BarChart(
      BarChartData(
        minY: 0,
        maxY: maxY,
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(
          topTitles: AxisTitles(),
          rightTitles: AxisTitles(),
          leftTitles: AxisTitles(),
          bottomTitles: AxisTitles(),
        ),
        barGroups: [
          for (var i = 0; i < days.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: days[i].messages == 0 ? 0.05 * maxY : days[i].messages.toDouble(),
                  width: 10,
                  color: days[i].messages == 0 ? scheme.surfaceContainerHighest : scheme.primary,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _WipeUserDialog extends StatefulWidget {
  const _WipeUserDialog({
    required this.expected,
    required this.ownedWorkspaces,
    required this.totalBots,
    required this.paidPlanNames,
  });

  final String expected;
  final int ownedWorkspaces;
  final int totalBots;
  final List<String> paidPlanNames;

  @override
  State<_WipeUserDialog> createState() => _WipeUserDialogState();
}

class _WipeUserDialogState extends State<_WipeUserDialog> {
  final _controller = TextEditingController();
  bool _resetEligibility = false;
  bool _allowPaid = false;

  bool get _hasPaid => widget.paidPlanNames.isNotEmpty;

  bool get _canConfirm =>
      _controller.text.trim().toLowerCase() == widget.expected.toLowerCase() &&
      (!_hasPaid || _allowPaid);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final l10n = context.l10n;
    return AlertDialog(
      title: const Text('Wipe account permanently?'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'This immediately deletes ${widget.expected}, ${widget.ownedWorkspaces} owned workspace(s), '
                '${widget.totalBots} bot(s), their computers and snapshots, newsletter contact, and analytics. '
                'This cannot be undone.',
              ),
              const SizedBox(height: AppSpace.sm),
              CheckboxListTile(
                key: const Key('wipeResetEligibility'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _resetEligibility,
                onChanged: (v) => setState(() => _resetEligibility = v ?? false),
                title: const Text('Reset first-time-user eligibility'),
                subtitle: const Text(
                  'Also clear credit and trial history so this email can sign up as a brand-new user.',
                ),
              ),
              if (_hasPaid)
                CheckboxListTile(
                  key: const Key('wipeAllowPaid'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: _allowPaid,
                  onChanged: (v) => setState(() => _allowPaid = v ?? false),
                  title: Text(
                    'Allow wiping paid account',
                    style: TextStyle(color: scheme.error, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('Active plan(s): ${widget.paidPlanNames.join(', ')}'),
                ),
              const SizedBox(height: AppSpace.sm),
              Text(
                'Type ${widget.expected} to confirm:',
                style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpace.xs),
              TextField(
                key: const Key('wipeConfirmEmailInput'),
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: widget.expected,
                  isDense: true,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('confirmWipeUser'),
          style: FilledButton.styleFrom(
            backgroundColor: scheme.error,
            foregroundColor: scheme.onError,
          ),
          onPressed: _canConfirm
              ? () => Navigator.of(context).pop((
                    resetEligibility: _resetEligibility,
                    allowPaid: _allowPaid,
                  ))
              : null,
          child: const Text('Wipe account'),
        ),
      ],
    );
  }
}
