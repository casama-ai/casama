import 'dart:async';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/date_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'activity_log.dart';
import 'admin_nav.dart';
import 'resets_tab.dart' show showGiveWorkspaceReset;
import 'ui/admin_ui.dart';
import 'workspaces_tab.dart' show adminOrgsPageProvider, adminOrgsProvider;

final adminOrgDetailProvider = FutureProvider.autoDispose.family<AdminOrgDetail, String>(
  (ref, orgId) => ref.watch(backendProvider).adminOrgDetail(orgId),
);

/// Unified workspace profile inside the unlocked Admin Console (ADMIN-CONSOLE-V2-PLAN):
/// plan & balance, usage/spend breakdown, clickable members, bots, domains, mail addresses,
/// comps, abuse events, and direct actions (reset, release withheld credits, resume mail, suspend).
class AdminWorkspaceDetailView extends ConsumerStatefulWidget {
  const AdminWorkspaceDetailView({
    super.key,
    required this.orgId,
    required this.onClose,
    this.isPanel = false,
  });

  final String orgId;
  final VoidCallback onClose;
  final bool isPanel;

  @override
  ConsumerState<AdminWorkspaceDetailView> createState() => _AdminWorkspaceDetailViewState();
}

class _AdminWorkspaceDetailViewState extends ConsumerState<AdminWorkspaceDetailView> {
  Future<void> _refresh() async {
    ref.invalidate(adminOrgDetailProvider(widget.orgId));
    await ref
        .read(adminOrgDetailProvider(widget.orgId).future)
        .then<void>((_) {}, onError: (_) {});
  }

  Future<void> _grantCredits(AdminOrg o) async {
    final ok = await adminConfirm(
      context,
      title: 'Release free credits for ${o.name}?',
      message: 'Overrides the anti-abuse hold and grants this workspace its free credits.',
      confirmLabel: 'Release credits',
      confirmKey: Key('confirmWsReleaseCredits-${o.id}'),
    );
    if (!ok || !mounted) return;
    final usd = await runGuarded(context, () => ref.read(backendProvider).grantOrgFreeCredits(o.id));
    if (!mounted || usd == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'grant_credits', 'surface': 'workspace_detail'}));
    showSuccess(context, 'Granted ${formatUsd(usd, context.l10n.localeName)} in free credits');
    ref.invalidate(adminOrgDetailProvider(widget.orgId));
    ref.invalidate(adminOrgsProvider);
    ref.invalidate(adminOrgsPageProvider);
  }

  Future<void> _resumeMail(AdminOrg o) async {
    final resumed = await runGuarded(context, () => ref.read(backendProvider).resumeWorkspaceMail(o.id));
    if (!mounted || resumed == null) return;
    unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'resume_mail', 'surface': 'workspace_detail'}));
    showSuccess(context, resumed ? 'Workspace mail resumed' : 'Mail was already active');
    ref.invalidate(adminOrgDetailProvider(widget.orgId));
  }

  Future<void> _toggleSuspend(AdminOrg o) async {
    final l10n = context.l10n;
    final backend = ref.read(backendProvider);
    if (o.suspendedAt != null) {
      final ok = await adminConfirm(
        context,
        title: l10n.adminWsUnsuspendQuestion(o.name),
        message: l10n.adminWsUnsuspendHelp,
        confirmLabel: l10n.unsuspendWorkspace,
        confirmKey: const Key('confirmWsDetailUnsuspend'),
      );
      if (!ok || !mounted) return;
      final done = await runGuarded(context, () => backend.unsuspendOrg(o.id));
      if (!mounted || done == null) return;
      unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'unsuspend', 'surface': 'workspace_detail'}));
      showSuccess(context, l10n.adminWsLiftedDone(o.name));
    } else {
      final reason = TextEditingController();
      var notify = true;
      final ok = await showAdaptiveSheet<bool>(
        context: context,
        builder: (c) => FormSheet(
          icon: LucideIcons.ban,
          title: '${l10n.suspendWorkspace}: ${o.name}',
          subtitle: l10n.suspendWorkspaceHelp,
          submitLabel: l10n.suspendWorkspace,
          submitKey: const Key('confirmWsDetailSuspend'),
          destructive: true,
          onSubmit: () => Navigator.pop(c, true),
          children: [
            TextField(
              controller: reason,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(labelText: l10n.suspendReason),
            ),
            StatefulBuilder(
              builder: (context, setState) => SwitchListTile.adaptive(
                key: const Key('wsDetailSuspendNotify'),
                contentPadding: EdgeInsets.zero,
                value: notify,
                onChanged: (v) => setState(() => notify = v),
                title: Text(l10n.suspendNotifyOwners),
                subtitle: Text(l10n.suspendNotifyOwnersHelp),
              ),
            ),
          ],
        ),
      );
      if (ok != true || !mounted) return;
      final text = reason.text.trim().isEmpty ? l10n.suspendedByInstanceOwner : reason.text.trim();
      final done = await runGuarded(context, () => backend.suspendOrg(o.id, text, notify: notify));
      if (!mounted || done == null) return;
      unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'suspend', 'surface': 'workspace_detail'}));
      showSuccess(context, l10n.adminWsSuspendedDone(o.name));
    }
    ref.invalidate(adminOrgDetailProvider(widget.orgId));
    ref.invalidate(adminOrgsProvider);
    ref.invalidate(adminOrgsPageProvider);
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(adminOrgDetailProvider(widget.orgId));
    final l10n = context.l10n;
    return Column(
      key: Key('adminOrgDetail-${widget.orgId}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.xs),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            children: [
              if (!widget.isPanel)
                IconButton(
                  key: const Key('adminOrgDetailBack'),
                  tooltip: l10n.back,
                  icon: const Icon(LucideIcons.arrowLeftDir, size: 18),
                  onPressed: widget.onClose,
                ),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  l10n.adminWorkspaces,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                tooltip: l10n.refresh,
                icon: const Icon(LucideIcons.refreshCw, size: 16),
                onPressed: _refresh,
              ),
              if (widget.isPanel)
                IconButton(
                  key: const Key('adminOrgDetailClose'),
                  tooltip: l10n.close,
                  icon: const Icon(LucideIcons.x, size: 18),
                  onPressed: widget.onClose,
                ),
            ],
          ),
        ),
        Expanded(
          child: AsyncView<AdminOrgDetail>(
            value: async,
            onRetry: _refresh,
            loading: const Center(child: CircularProgressIndicator()),
            data: (d) => _buildBody(context, d),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(BuildContext context, AdminOrgDetail d) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    final o = d.org;
    final billing = ref.watch(billingProvider).value?.enabled ?? false;
    final suspended = o.suspendedAt != null;
    final hasPausedMail = d.mailAddresses.any((m) => m.autoPaused || m.status == 'paused');
    final totals = d.totals;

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
          Row(
            children: [
              AdminAvatar(o.name, size: 44, tone: suspended ? AdminTone.negative : null),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(o.name, style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        AdminStatusPill(
                          [o.planCode ?? 'free', d.planStatus].whereType<String>().join(' · '),
                          tone: AdminTone.info,
                        ),
                        if (suspended)
                          AdminStatusPill('Suspended', tone: AdminTone.negative, icon: LucideIcons.ban),
                        if (d.freeCreditsWithheld)
                          AdminStatusPill('Credits withheld', tone: AdminTone.warning, icon: LucideIcons.shieldAlert),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.md),

          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              if (billing)
                OutlinedButton.icon(
                  onPressed: () async {
                    await showGiveWorkspaceReset(context, workspaceId: o.id, workspaceName: o.name);
                    if (mounted) {
                      unawaited(Analytics.capture('admin_quick_action_run', properties: {'action': 'reset', 'surface': 'workspace_detail'}));
                      ref.invalidate(adminOrgDetailProvider(widget.orgId));
                    }
                  },
                  icon: const Icon(LucideIcons.rotateCcw, size: 15),
                  label: Text(l10n.adminWsGiveReset),
                ),
              if (d.freeCreditsWithheld)
                OutlinedButton.icon(
                  key: const Key('wsDetailReleaseCredits'),
                  onPressed: () => _grantCredits(o),
                  icon: const Icon(LucideIcons.coins, size: 15),
                  label: const Text('Release withheld credits'),
                ),
              if (hasPausedMail)
                OutlinedButton.icon(
                  key: const Key('wsDetailResumeMail'),
                  onPressed: () => _resumeMail(o),
                  icon: const Icon(LucideIcons.mailCheck, size: 15),
                  label: const Text('Resume mail'),
                ),
              OutlinedButton.icon(
                onPressed: () => _toggleSuspend(o),
                icon: Icon(suspended ? LucideIcons.circlePlay : LucideIcons.ban, size: 15),
                label: Text(suspended ? l10n.unsuspendWorkspace : l10n.suspendWorkspace),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: o.id));
                  if (context.mounted) showMessage(context, l10n.copied);
                },
                icon: const Icon(LucideIcons.copy, size: 15),
                label: const Text('Copy ID'),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.md),

          AdminStatStrip(
            maxColumns: widget.isPanel ? 2 : 4,
            stats: [
              AdminStat(icon: LucideIcons.banknote, label: '30d Spend', value: formatUsd(d.usage.cost30dUsd, locale)),
              AdminStat(icon: LucideIcons.wallet, label: 'Credits', value: formatUsd(d.creditBalanceUsd, locale)),
              AdminStat(icon: LucideIcons.users, label: l10n.adminWsSortMembers, value: '${totals?.members ?? o.members}'),
              AdminStat(icon: LucideIcons.bot, label: l10n.adminWsSortBots, value: '${totals?.bots ?? o.bots}'),
            ],
          ),

          const SectionHeader(title: 'Plan'),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AdminKeyValue(label: l10n.adminWsPlan, value: Text(o.planCode ?? 'free')),
                AdminKeyValue(label: 'Plan status', value: Text(d.planStatus ?? 'No subscription')),
                AdminKeyValue(label: 'Charged (30d)', value: Text(formatUsd(d.usage.charged30dUsd, locale))),
                if (d.createdAt case final DateTime created)
                  AdminKeyValue(label: 'Created', value: Text('${created.toLocal().formattedDate(context)} · ${relativeTime(created, context)}')),
              ],
            ),
          ),

          const SectionHeader(title: 'Usage & Spend'),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: AppSpace.lg,
                  runSpacing: AppSpace.xs,
                  children: [
                    _mini(context, '7d cost', formatUsd(d.usage.cost7dUsd, locale)),
                    _mini(context, '30d cost', formatUsd(d.usage.cost30dUsd, locale)),
                    _mini(context, 'Charged (30d)', formatUsd(d.usage.charged30dUsd, locale)),
                    _mini(context, 'All-time', formatUsd(d.usage.costAllUsd, locale)),
                    _mini(context, 'Runs (30d)', '${d.usage.runs30d} (${d.usage.failedRuns30d} failed)'),
                    if (d.usage.messages30d != null) _mini(context, 'Messages (30d)', '${d.usage.messages30d}'),
                    if (d.usage.computerHours30d != null) _mini(context, 'Computer hours (30d)', _hours(d.usage.computerHours30d!)),
                  ],
                ),
                if (d.usage.byDay14d case final List<AdminOrgDailyRuns> days when days.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  Text('Runs, last 14 days', style: muted),
                  const SizedBox(height: AppSpace.xs),
                  SizedBox(key: const Key('wsRunsSparkline'), height: 56, child: _RunsSparkline(days: days)),
                ],
                if (d.usage.byKind30d.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  for (final s in d.usage.byKind30d) _slice(context, s, muted),
                ],
                if (d.usage.topModels30d.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  Text('Top models (30d)', style: muted),
                  const SizedBox(height: AppSpace.xxs),
                  for (final s in d.usage.topModels30d) _slice(context, s, muted),
                ],
              ],
            ),
          ),

          SectionHeader(
            title: l10n.adminWsSortMembers,
            count: '${totals?.members ?? d.members.length}',
            trailing: _showAll(context, 'members', d.members.length, totals?.members, l10n.adminWsSortMembers),
          ),
          GroupedCard(children: [for (final m in d.members) _memberTile(context, m)]),

          if (d.bots.isNotEmpty) ...[
            SectionHeader(
              title: l10n.adminWsSortBots,
              count: '${totals?.bots ?? d.bots.length}',
              trailing: _showAll(context, 'bots', d.bots.length, totals?.bots, l10n.adminWsSortBots),
            ),
            GroupedCard(children: [for (final b in d.bots) _botTile(context, b)]),
          ],

          if (d.channels case final List<AdminOrgChannelSummary> channels when channels.isNotEmpty) ...[
            SectionHeader(title: 'Channels', count: '${totals?.channels ?? channels.length}'),
            GroupedCard(
              children: [
                for (final ch in channels)
                  GroupedTile(
                    key: Key('wsChannel-${ch.id}'),
                    icon: LucideIcons.messagesSquare,
                    title: '${ch.kind} · ${ch.name}',
                    subtitle: [
                      if (d.bots.where((b) => b.id == ch.botId).firstOrNull case final AdminOrgBotSummary b) b.name,
                      ch.lastInboundAt != null ? 'Last message ${relativeTime(ch.lastInboundAt!, context)}' : 'No messages yet',
                    ].join(' · '),
                    trailing: !ch.enabled
                        ? const AdminStatusPill('Off', tone: AdminTone.neutral)
                        : ch.hasError
                        ? const AdminStatusPill('Error', tone: AdminTone.negative)
                        : null,
                  ),
              ],
            ),
          ],

          if (d.computers case final List<AdminOrgComputerSummary> computers when computers.isNotEmpty) ...[
            SectionHeader(title: 'Computers', count: '${totals?.computers ?? computers.length}'),
            GroupedCard(
              children: [
                for (final c in computers)
                  GroupedTile(
                    key: Key('wsComputer-${c.id}'),
                    icon: LucideIcons.monitor,
                    title: c.name,
                    subtitle: [
                      c.kind,
                      '${_hours(c.hours30d)} in 30d',
                      if (c.lastActiveAt != null) 'Active ${relativeTime(c.lastActiveAt!, context)}',
                    ].join(' · '),
                    trailing: AdminStatusPill(c.state, tone: c.state == 'running' ? AdminTone.positive : AdminTone.neutral),
                  ),
              ],
            ),
          ],

          if (d.domains.isNotEmpty) ...[
            SectionHeader(
              title: l10n.adminDomains,
              count: '${totals?.domains ?? d.domains.length}',
              trailing: _showAll(context, 'domains', d.domains.length, totals?.domains, l10n.adminDomains),
            ),
            GroupedCard(children: [for (final dom in d.domains) _domainTile(dom)]),
          ],

          if (d.mailAddresses.isNotEmpty) ...[
            SectionHeader(
              title: l10n.adminMail,
              count: '${totals?.mailAddresses ?? d.mailAddresses.length}',
              trailing: _showAll(context, 'mail_addresses', d.mailAddresses.length, totals?.mailAddresses, l10n.adminMail),
            ),
            GroupedCard(children: [for (final a in d.mailAddresses) _mailTile(a)]),
          ],

          if (d.comps.isNotEmpty || d.abuseEvents.isNotEmpty) ...[
            SectionHeader(
              title: 'Comps & Safety',
              trailing: Wrap(
                children: [
                  ?_showAll(context, 'comps', d.comps.length, totals?.comps, 'Comps'),
                  ?_showAll(context, 'abuse_events', d.abuseEvents.length, totals?.abuseEvents, 'Safety events'),
                ],
              ),
            ),
            GroupedCard(
              children: [
                for (final c in d.comps) _compTile(context, c),
                for (final a in d.abuseEvents) _abuseTile(context, a),
              ],
            ),
          ],

          // History: admin actions that targeted this workspace (ADMIN-VISIBILITY-PLAN §4.5).
          AdminTargetHistory(targetType: 'org', targetId: widget.orgId),
        ],
      ),
    );
  }

  Widget _slice(BuildContext context, AdminUsageSlice s, TextStyle? muted) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Expanded(child: Text(s.key, maxLines: 1, overflow: TextOverflow.ellipsis)),
        Text('${s.calls} · ', style: muted),
        Text(formatUsd(s.costUsd, context.l10n.localeName), style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700)),
      ],
    ),
  );

  /// "Show all" beside a list header when the server capped the list ([shown] of [total]).
  Widget? _showAll(BuildContext context, String list, int shown, int? total, String title) {
    if (total == null || total <= shown) return null;
    return TextButton(
      key: Key('wsShowAll-$list'),
      onPressed: () => showAdaptiveSheet<void>(
        context: context,
        builder: (_) => _FullListSheet(orgId: widget.orgId, list: list, title: '$title ($total)'),
      ),
      child: Text('Show all $total'),
    );
  }

  Widget _mini(BuildContext context, String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(label, style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.onSurfaceVariant)),
      Text(value, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontFeatures: AppText.tabular)),
    ],
  );
}


String _hours(num h) => h == 0 ? '0 h' : (h < 10 ? '${h.toStringAsFixed(1)} h' : '${h.round()} h');

Widget _memberTile(BuildContext context, AdminOrgMemberSummary m) {
  final name = m.displayName?.trim();
  final hasName = name != null && name.isNotEmpty;
  return GroupedTile(
    key: Key('wsMember-${m.userId}'),
    icon: LucideIcons.user,
    title: hasName ? name : (m.email ?? m.userId),
    subtitle: [
      if (hasName && m.email != null) m.email!,
      m.role,
      if (m.joinedAt != null) 'Joined ${m.joinedAt!.toLocal().formattedDate(context)}',
      m.lastActiveAt != null ? 'Active ${relativeTime(m.lastActiveAt!, context)}' : 'Never active',
    ].join(' · '),
    onTap: () => AdminNav.openUser(context, m.userId, source: 'workspace_detail'),
  );
}

Widget _botTile(BuildContext context, AdminOrgBotSummary b) {
  final failed = b.failedRuns30d ?? 0;
  return GroupedTile(
    key: Key('wsBot-${b.id}'),
    icon: LucideIcons.bot,
    title: b.name,
    subtitle: [
      if (b.runs30d != null) '${b.runs30d} runs${failed > 0 ? ' ($failed failed)' : ''}',
      if (b.messages30d != null) '${b.messages30d} messages (30d)',
      b.lastRunAt != null ? 'Last run ${relativeTime(b.lastRunAt!, context)}' : 'Created ${b.createdAt.toLocal().formattedDate(context)}',
      ?b.model,
      if (b.channels case final List<String> ch when ch.isNotEmpty) ch.join(', '),
    ].join(' · '),
    trailing: b.archived == true
        ? const AdminStatusPill('Archived', tone: AdminTone.neutral)
        : failed > 0 && b.runs30d != null && failed * 5 >= b.runs30d!
        ? AdminStatusPill('$failed failed', tone: AdminTone.warning)
        : null,
  );
}

Widget _domainTile(AdminOrgDomainSummary dom) => GroupedTile(
  icon: LucideIcons.globe,
  title: dom.name,
  subtitle: dom.status,
  trailing: dom.suspended ? const AdminStatusPill('Suspended', tone: AdminTone.negative) : null,
);

Widget _mailTile(AdminOrgMailSummary a) => GroupedTile(
  icon: LucideIcons.mail,
  title: a.address,
  subtitle: a.autoPaused ? 'Auto-paused' : a.status,
);

Widget _compTile(BuildContext context, AdminUserCompSummary c) => GroupedTile(
  icon: LucideIcons.gift,
  title: 'Comp · ${c.planCode}',
  subtitle: c.endedAt != null
      ? 'Ended ${c.endedAt!.toLocal().formattedDate(context)}'
      : 'Until ${c.endsAt.toLocal().formattedDate(context)}',
);

Widget _abuseTile(BuildContext context, AdminUserAbuseSummary a) => GroupedTile(
  icon: LucideIcons.shieldAlert,
  title: a.kind,
  subtitle: relativeTime(a.createdAt, context),
);

/// One of the workspace's capped lists in whole, loaded when opened.
class _FullListSheet extends ConsumerWidget {
  const _FullListSheet({required this.orgId, required this.list, required this.title});
  final String orgId;
  final String list;
  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(_adminOrgFullListProvider((orgId: orgId, list: list)));
    return SizedBox(
      key: Key('wsFullList-$list'),
      height: MediaQuery.sizeOf(context).height * 0.8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.xs, AppSpace.lg, AppSpace.sm),
            child: Text(title, style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          ),
          Expanded(
            child: AsyncView<AdminOrgDetail>(
              value: async,
              onRetry: () => ref.invalidate(_adminOrgFullListProvider((orgId: orgId, list: list))),
              loading: const Center(child: CircularProgressIndicator()),
              data: (d) {
                final tiles = switch (list) {
                  'members' => [for (final m in d.members) _memberTile(context, m)],
                  'bots' => [for (final b in d.bots) _botTile(context, b)],
                  'domains' => [for (final dom in d.domains) _domainTile(dom)],
                  'mail_addresses' => [for (final a in d.mailAddresses) _mailTile(a)],
                  'comps' => [for (final c in d.comps) _compTile(context, c)],
                  _ => [for (final a in d.abuseEvents) _abuseTile(context, a)],
                };
                return ListView(
                  padding: EdgeInsets.fromLTRB(AppSpace.md, 0, AppSpace.md, AppSpace.lg + MediaQuery.paddingOf(context).bottom),
                  children: [GroupedCard(children: tiles)],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

final _adminOrgFullListProvider = FutureProvider.autoDispose.family<AdminOrgDetail, ({String orgId, String list})>(
  (ref, q) => ref.watch(backendProvider).adminOrgDetail(q.orgId, full: q.list),
);

/// Runs per day for the last 14 days, failed runs in the error color.
class _RunsSparkline extends StatelessWidget {
  const _RunsSparkline({required this.days});
  final List<AdminOrgDailyRuns> days;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final peak = days.fold<int>(0, (m, d) => math.max(m, d.runs));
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
                  toY: days[i].runs == 0 ? 0.05 * maxY : days[i].runs.toDouble(),
                  width: 10,
                  color: days[i].runs == 0
                      ? scheme.surfaceContainerHighest
                      : days[i].failed > 0
                      ? scheme.error
                      : scheme.primary,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
