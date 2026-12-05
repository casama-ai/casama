import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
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
import 'admin_nav.dart';
import 'resets_tab.dart' show showGiveWorkspaceReset;
import 'ui/admin_ui.dart';
import 'workspaces_tab.dart' show adminOrgsProvider;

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
              AdminStat(icon: LucideIcons.users, label: l10n.adminWsSortMembers, value: '${o.members}'),
              AdminStat(icon: LucideIcons.bot, label: l10n.adminWsSortBots, value: '${o.bots}'),
            ],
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
                    _mini(context, 'All-time', formatUsd(d.usage.costAllUsd, locale)),
                    _mini(context, 'Runs (30d)', '${d.usage.runs30d} (${d.usage.failedRuns30d} failed)'),
                  ],
                ),
                if (d.usage.byKind30d.isNotEmpty) ...[
                  const Divider(height: AppSpace.lg),
                  for (final s in d.usage.byKind30d)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        children: [
                          Expanded(child: Text(s.key)),
                          Text('${s.calls} · ', style: muted),
                          Text(formatUsd(s.costUsd, locale), style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),

          SectionHeader(title: l10n.adminWsSortMembers, count: '${d.members.length}'),
          GroupedCard(
            children: [
              for (final m in d.members)
                GroupedTile(
                  key: Key('wsMember-${m.userId}'),
                  icon: LucideIcons.user,
                  title: m.email ?? m.userId,
                  subtitle: [
                    m.role,
                    if (m.lastActiveAt != null) 'Active ${relativeTime(m.lastActiveAt!, context)}',
                  ].join(' · '),
                  onTap: () => AdminNav.openUser(context, m.userId, source: 'workspace_detail'),
                ),
            ],
          ),

          if (d.bots.isNotEmpty) ...[
            SectionHeader(title: l10n.adminWsSortBots, count: '${d.bots.length}'),
            GroupedCard(
              children: [
                for (final b in d.bots)
                  GroupedTile(
                    icon: LucideIcons.bot,
                    title: b.name,
                    subtitle: 'Created ${b.createdAt.toLocal().formattedDate(context)}',
                  ),
              ],
            ),
          ],

          if (d.domains.isNotEmpty) ...[
            SectionHeader(title: l10n.adminDomains, count: '${d.domains.length}'),
            GroupedCard(
              children: [
                for (final dom in d.domains)
                  GroupedTile(
                    icon: LucideIcons.globe,
                    title: dom.name,
                    subtitle: dom.status,
                    trailing: dom.suspended ? const AdminStatusPill('Suspended', tone: AdminTone.negative) : null,
                  ),
              ],
            ),
          ],

          if (d.mailAddresses.isNotEmpty) ...[
            SectionHeader(title: l10n.adminMail, count: '${d.mailAddresses.length}'),
            GroupedCard(
              children: [
                for (final a in d.mailAddresses)
                  GroupedTile(
                    icon: LucideIcons.mail,
                    title: a.address,
                    subtitle: a.autoPaused ? 'Auto-paused' : a.status,
                  ),
              ],
            ),
          ],

          if (d.comps.isNotEmpty || d.abuseEvents.isNotEmpty) ...[
            const SectionHeader(title: 'Comps & Safety'),
            GroupedCard(
              children: [
                for (final c in d.comps)
                  GroupedTile(
                    icon: LucideIcons.gift,
                    title: 'Comp · ${c.planCode}',
                    subtitle: c.endedAt != null
                        ? 'Ended ${c.endedAt!.toLocal().formattedDate(context)}'
                        : 'Until ${c.endsAt.toLocal().formattedDate(context)}',
                  ),
                for (final a in d.abuseEvents)
                  GroupedTile(
                    icon: LucideIcons.shieldAlert,
                    title: a.kind,
                    subtitle: relativeTime(a.createdAt, context),
                  ),
              ],
            ),
          ],
        ],
      ),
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
