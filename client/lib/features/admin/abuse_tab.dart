import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import 'admin_nav.dart';
import 'admin_security_gate.dart';
import 'ui/admin_ui.dart';
import 'workspaces_tab.dart' show AdminPeopleSkeleton;

final _adminAbuseProvider = FutureProvider.autoDispose<List<AbuseEvent>>(
  (r) => r.watch(backendProvider).adminAbuseEvents(),
);

final _abuseClustersProvider = FutureProvider.autoDispose<List<AbuseCluster>>(
  (ref) => ref.watch(backendProvider).adminAbuseClusters(),
);

final _abuseClusterAccountsProvider =
    FutureProvider.autoDispose.family<AbuseClusterAccountsResponse, String>(
      (ref, clusterId) => ref.watch(backendProvider).adminAbuseClusterAccounts(clusterId),
    );

String _clusterTitle(AbuseCluster c) => c.label ?? c.signalKind.replaceAll('_', ' ');

String _clusterSubtitle(AbuseCluster c) {
  final parts = <String>[
    '${c.accountCount} accounts',
    if (c.freeSpendUsd > 0) '\$${c.freeSpendUsd.toStringAsFixed(2)} spent',
    if (c.referralUsd > 0) '\$${c.referralUsd.toStringAsFixed(2)} ref',
    // An automatic hold (D-661) reads differently from one an admin chose.
    c.autoHeld == true ? 'auto-held' : c.status.name,
  ];
  return parts.join(' · ');
}

enum _AbuseFilter {
  all,
  mining,
  ports,
  floods,
  signups,
  suspensions,
  multiAccount,
  withheld,
}

_AbuseFilter? _group(String kind) => switch (kind) {
  'mining_pool' => _AbuseFilter.mining,
  'blocked_port' => _AbuseFilter.ports,
  'egress_flood' => _AbuseFilter.floods,
  'signup_blocked' => _AbuseFilter.signups,
  'multi_account_cluster' => _AbuseFilter.multiAccount,
  'free_credits_withheld' ||
  'trial_withheld' ||
  'referral_withheld' => _AbuseFilter.withheld,
  'suspended' || 'unsuspended' => _AbuseFilter.suspensions,
  _ => null,
};

/// Recent abuse signals and actions (D-094).
class AbuseTab extends ConsumerStatefulWidget {
  const AbuseTab({super.key});

  @override
  ConsumerState<AbuseTab> createState() => _AbuseTabState();
}

class _AbuseTabState extends ConsumerState<AbuseTab> {
  _AbuseFilter _filter = _AbuseFilter.all;

  Future<void> _refresh() async {
    ref.invalidate(_adminAbuseProvider);
    ref.invalidate(_abuseClustersProvider);
    await ref
        .read(_adminAbuseProvider.future)
        .catchError((_) => <AbuseEvent>[]);
  }

  Future<void> _act(
    AbuseCluster cluster,
    AbuseClusterActionRequestActionEnum action,
  ) async {
    var notify = false;
    if (action != AbuseClusterActionRequestActionEnum.allow) {
      final suspend = action == AbuseClusterActionRequestActionEnum.suspend;
      // Quiet by default: telling a ring it was caught mostly teaches it to switch devices (D-659).
      final choice = await showDialog<bool>(
        context: context,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: Text(suspend ? 'Suspend free workspaces in this cluster?' : 'Hold free credits for this cluster?'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  suspend
                      ? 'Their bots stop and their computers stop. Files are kept.'
                      : 'No more free monthly credits or referral payouts. Paid plans and own keys still work.',
                ),
                const SizedBox(height: AppSpace.sm),
                SwitchListTile.adaptive(
                  key: const Key('abuseClusterNotify'),
                  contentPadding: EdgeInsets.zero,
                  value: notify,
                  onChanged: (v) => setState(() => notify = v),
                  title: const Text('Email the affected people'),
                  subtitle: Text(
                    notify
                        ? 'Each account gets one email with a Contact support button. Your note stays internal.'
                        : 'Quiet: nobody is told.',
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(context.l10n.cancel),
              ),
              TextButton(
                key: const Key('abuseClusterConfirm'),
                onPressed: () => Navigator.pop(context, true),
                child: Text(suspend ? 'Suspend' : 'Hold'),
              ),
            ],
          ),
        ),
      );
      if (choice != true || !mounted) return;
      if (suspend && (!await showAdminConfirmation(context) || !mounted)) return;
    }
    await runGuarded(context, () async {
      await ref
          .read(backendProvider)
          .adminActOnAbuseCluster(cluster.id, action, notify: notify);
      if (mounted) await _refresh();
    });
  }

  Future<void> _openCluster(AbuseCluster cluster) async {
    final parentContext = context;
    await showAdaptiveSheet<void>(
      context: parentContext,
      heightFactor: 0.78,
      builder: (_) => _AbuseClusterAccountsSheet(
        cluster: cluster,
        onAct: (action) async {
          await _act(cluster, action);
          if (mounted) ref.invalidate(_abuseClusterAccountsProvider(cluster.id));
        },
        onOpenUser: (userId) {
          if (parentContext.mounted) {
            AdminNav.openUser(parentContext, userId, source: 'trust_safety');
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final clusters =
        ref.watch(_abuseClustersProvider).value ?? const <AbuseCluster>[];
    final clusterSection = clusters.isEmpty
        ? const <Widget>[]
        : <Widget>[
            SectionHeader(title: 'Multi-account clusters', count: '${clusters.length}'),
            GroupedCard(
              key: const Key('adminAbuseClusters'),
              children: [
                for (final cluster in clusters)
                  InkWell(
                    key: Key('abuseCluster_${cluster.id}'),
                    onTap: () => _openCluster(cluster),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, 10, AppSpace.xs, 10),
                      child: Row(
                        children: [
                          Icon(LucideIcons.users, size: 18, color: adminToneColor(context, AdminTone.warning)),
                          const SizedBox(width: AppSpace.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _clusterTitle(cluster),
                                  style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  _clusterSubtitle(cluster),
                                  style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<AbuseClusterActionRequestActionEnum>(
                            onSelected: (action) => _act(cluster, action),
                            itemBuilder: (context) => const [
                              PopupMenuItem(
                                value: AbuseClusterActionRequestActionEnum.allow,
                                child: Text('Allow'),
                              ),
                              PopupMenuItem(
                                value: AbuseClusterActionRequestActionEnum.holdFree,
                                child: Text('Hold free credits'),
                              ),
                              PopupMenuItem(
                                value: AbuseClusterActionRequestActionEnum.suspend,
                                child: Text('Suspend free workspaces'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpace.md),
          ];
    return AsyncView<List<AbuseEvent>>(
      value: ref.watch(_adminAbuseProvider),
      onRetry: () => ref.invalidate(_adminAbuseProvider),
      loading: const AdminPeopleSkeleton(stats: 0),
      data: (items) {
        final header = AdminSectionHeader(
          section: AdminSection.trustSafety,
          onRefresh: _refresh,
        );
        if (items.isEmpty) {
          return AdminSectionList(
            onRefresh: _refresh,
            children: [
              header,
              ...clusterSection,
              AdminEmptyCard(
                icon: LucideIcons.shieldCheck,
                message: l10n.adminNoAbuse,
              ),
            ],
          );
        }
        final counts = {
          for (final f in _AbuseFilter.values)
            f: f == _AbuseFilter.all
                ? items.length
                : items.where((e) => _group(e.kind) == f).length,
        };
        final visible = _filter == _AbuseFilter.all
            ? items
            : [
                for (final e in items)
                  if (_group(e.kind) == _filter) e,
              ];
        return AdminSectionList(
          onRefresh: _refresh,
          children: [
            header,
            ...clusterSection,
            AdminListToolbar(
              filters: AdminFilterChips<_AbuseFilter>(
                values: _AbuseFilter.values,
                labels: {
                  _AbuseFilter.all: l10n.adminPeopleAll,
                  _AbuseFilter.mining: l10n.adminAbuseMining,
                  _AbuseFilter.ports: l10n.adminAbuseBlockedPorts,
                  _AbuseFilter.floods: l10n.adminAbuseFloods,
                  _AbuseFilter.signups: l10n.adminAbuseSignups,
                  _AbuseFilter.suspensions: l10n.adminAbuseSuspensions,
                  _AbuseFilter.multiAccount: 'Multi-account',
                  _AbuseFilter.withheld: 'Withheld',
                },
                counts: counts,
                selected: _filter,
                onSelected: (f) => setState(() => _filter = f),
              ),
            ),
            if (visible.isEmpty)
              AdminEmptyCard(
                icon: LucideIcons.searchX,
                message: l10n.adminAbuseNoMatch,
              )
            else
              GroupedCard(
                key: const Key('adminAbuseList'),
                dividerIndent: 60,
                children: [for (final e in visible) _AbuseRow(event: e)],
              ),
          ],
        );
      },
    );
  }
}

class _AbuseRow extends StatelessWidget {
  const _AbuseRow({required this.event});
  final AbuseEvent event;

  static String label(BuildContext context, String kind) {
    final l10n = context.l10n;
    return switch (kind) {
      'mining_pool' => l10n.abuseKind_mining_pool,
      'blocked_port' => l10n.abuseKind_blocked_port,
      'egress_flood' => l10n.abuseKind_egress_flood,
      'signup_blocked' => l10n.abuseKind_signup_blocked,
      'suspended' => l10n.abuseKind_suspended,
      'unsuspended' => l10n.abuseKind_unsuspended,
      _ => kind,
    };
  }

  static IconData icon(String kind) => switch (kind) {
    'mining_pool' => LucideIcons.pickaxe,
    'blocked_port' => LucideIcons.mailX,
    'egress_flood' => LucideIcons.waves,
    'signup_blocked' => LucideIcons.userX,
    'suspended' => LucideIcons.ban,
    'unsuspended' => LucideIcons.circlePlay,
    _ => LucideIcons.shieldAlert,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final e = event;
    // Lifting a suspension is good news; everything else here was blocked or stopped.
    final tone = e.kind == 'unsuspended'
        ? AdminTone.positive
        : AdminTone.negative;
    final color = adminToneColor(context, tone);
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      height: 1.3,
    );
    final at = DateTime.tryParse(e.createdAt);
    final target = e.detail['target'];
    final reason = e.detail['reason'];
    Widget line(IconData i, String text, {bool mono = false}) => Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              i,
              size: 13,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: mono ? muted?.copyWith(fontFamily: 'monospace') : muted,
            ),
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.md,
        12,
        AppSpace.md,
        12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppRadius.icon),
            ),
            child: Icon(icon(e.kind), size: 16, color: color),
          ),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        label(context, e.kind),
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    if (at != null)
                      TimeAgo(at, style: muted)
                    else
                      Text(e.createdAt, style: muted),
                  ],
                ),
                line(
                  LucideIcons.boxes,
                  e.orgName ?? l10n.adminAbuseNoWorkspace,
                ),
                if (target is String && target.isNotEmpty)
                  line(LucideIcons.crosshair, target, mono: true),
                if (reason is String && reason.isNotEmpty)
                  line(LucideIcons.messageSquareText, reason),
                if (e.action == 'workspace_suspended' && e.kind != 'suspended')
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: AdminStatusPill(
                      l10n.abuseKind_suspended,
                      tone: AdminTone.negative,
                      icon: LucideIcons.ban,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AbuseClusterAccountsSheet extends ConsumerWidget {
  const _AbuseClusterAccountsSheet({
    required this.cluster,
    required this.onAct,
    required this.onOpenUser,
  });

  final AbuseCluster cluster;
  final Future<void> Function(AbuseClusterActionRequestActionEnum action) onAct;
  final void Function(String userId) onOpenUser;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(_abuseClusterAccountsProvider(cluster.id));
    final current = async.value?.cluster ?? cluster;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitle(
          _clusterTitle(current),
          subtitle: _clusterSubtitle(current),
          trailing: PopupMenuButton<AbuseClusterActionRequestActionEnum>(
            onSelected: (action) async {
              await onAct(action);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: AbuseClusterActionRequestActionEnum.allow,
                child: Text('Allow'),
              ),
              PopupMenuItem(
                value: AbuseClusterActionRequestActionEnum.holdFree,
                child: Text('Hold free credits'),
              ),
              PopupMenuItem(
                value: AbuseClusterActionRequestActionEnum.suspend,
                child: Text('Suspend free workspaces'),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: AsyncView<AbuseClusterAccountsResponse>(
            value: async,
            onRetry: () => ref.invalidate(_abuseClusterAccountsProvider(cluster.id)),
            loading: const Center(child: CircularProgressIndicator()),
            data: (data) {
              if (data.items.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpace.lg),
                    child: Text('No active accounts in this cluster.'),
                  ),
                );
              }
              return ListView(
                padding: const EdgeInsets.all(AppSpace.md),
                children: [
                  GroupedCard(
                    key: const Key('abuseClusterAccountsList'),
                    children: [
                      for (final account in data.items)
                        _ClusterAccountRow(
                          account: account,
                          onTap: () {
                            Navigator.of(context).pop();
                            onOpenUser(account.userId);
                          },
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ClusterAccountRow extends StatelessWidget {
  const _ClusterAccountRow({required this.account, required this.onTap});

  final AbuseClusterAccount account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final createdAt = DateTime.tryParse(account.createdAt);
    final meta = <String>[
      if (account.provider != null && account.provider!.isNotEmpty) account.provider!,
      if (account.plan != null && account.plan!.isNotEmpty) account.plan!,
      if (account.grantedUsd > 0) '\$${account.grantedUsd.toStringAsFixed(2)} granted',
      if (account.freeSpendUsd > 0) '\$${account.freeSpendUsd.toStringAsFixed(2)} spent',
    ];
    return InkWell(
      key: Key('clusterAccount_${account.userId}'),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, 10, AppSpace.sm, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          account.email ?? account.userId,
                          style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (createdAt != null) ...[
                        const SizedBox(width: AppSpace.xs),
                        TimeAgo(createdAt, style: muted),
                      ],
                    ],
                  ),
                  if (account.displayName != null && account.displayName!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Text(account.displayName!, style: muted, overflow: TextOverflow.ellipsis),
                    ),
                  if (meta.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(meta.join(' · '), style: muted),
                    ),
                  if (account.suspended || account.withheldCount > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Wrap(
                        spacing: AppSpace.xs,
                        runSpacing: AppSpace.xs,
                        children: [
                          if (account.suspended)
                            const AdminStatusPill(
                              'Suspended',
                              tone: AdminTone.negative,
                              icon: LucideIcons.ban,
                            ),
                          if (account.withheldCount > 0)
                            AdminStatusPill(
                              account.withheldCount == 1
                                  ? 'Credits withheld'
                                  : 'Withheld ×${account.withheldCount}',
                              tone: AdminTone.warning,
                              icon: LucideIcons.shieldAlert,
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpace.xs),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                LucideIcons.chevronRightDir,
                size: 16,
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
