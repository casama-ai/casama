import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/date_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/segmented.dart';
import 'admin_nav.dart';
import 'admin_search.dart';
import 'capacity_card.dart';
import 'model_speed_card.dart';
import 'services_tab.dart' show adminServicesProvider, ServiceHealthCard;
import 'ui/admin_ui.dart';

final adminFailedRunsProvider = FutureProvider.autoDispose.family<List<AdminFailedRun>, int>(
  (ref, hours) => ref.watch(backendProvider).adminFailedRuns(hours: hours, limit: 100),
);

/// Admin → Health & Speed (ADMIN-CONSOLE-V2-PLAN):
/// runtime service health, server & provider capacity, model latency, and actionable failed runs.
class HealthTab extends ConsumerStatefulWidget {
  const HealthTab({super.key, this.initialSubTab});
  final String? initialSubTab;

  @override
  ConsumerState<HealthTab> createState() => _HealthTabState();
}

class _HealthTabState extends ConsumerState<HealthTab> {
  late String _sub = widget.initialSubTab == 'failures' ? 'failures' : 'health';
  int _hours = 24;

  @override
  void didUpdateWidget(HealthTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSubTab != oldWidget.initialSubTab && widget.initialSubTab != null) {
      setState(() => _sub = widget.initialSubTab == 'failures' ? 'failures' : 'health');
    }
  }

  Future<void> _refresh() async {
    ref.invalidate(adminServicesProvider);
    ref.invalidate(adminCapacityProvider);
    ref.invalidate(adminModelSpeedProvider);
    ref.invalidate(adminFailedRunsProvider(_hours));
    await ref.read(adminServicesProvider.future).then<void>((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        AdminSectionHeader(section: AdminSection.health, onRefresh: _refresh),
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpace.md),
          child: AppSegmentedControl<String>(
            key: const Key('healthSubTabs'),
            values: const ['health', 'failures'],
            labels: const {'health': 'Health & Capacity', 'failures': 'Failed Runs'},
            groupValue: _sub,
            onValueChanged: (v) {
              setState(() => _sub = v);
              unawaited(Analytics.capture('admin_section_switched', properties: {'section': 'health', 'sub_tab': v}));
            },
          ),
        ),
        if (_sub == 'health') ...[
          const AdminAnchor(id: AdminAnchors.health, child: ServiceHealthCard()),
          const SizedBox(height: AppSpace.md),
          const AdminAnchor(id: AdminAnchors.capacity, child: CapacityCard()),
          const AdminAnchor(id: AdminAnchors.speed, child: ModelSpeedCard()),
        ] else ...[
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.sm),
            child: AdminFilterChips<int>(
              values: const [24, 168],
              labels: const {24: 'Last 24h', 168: 'Last 7 days'},
              selected: _hours,
              onSelected: (h) => setState(() => _hours = h),
            ),
          ),
          _FailedRunsList(hours: _hours, l10n: l10n),
        ],
      ],
    );
  }
}

class _FailedRunsList extends ConsumerWidget {
  const _FailedRunsList({required this.hours, required this.l10n});
  final int hours;
  final dynamic l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    return AsyncView<List<AdminFailedRun>>(
      value: ref.watch(adminFailedRunsProvider(hours)),
      onRetry: () => ref.invalidate(adminFailedRunsProvider(hours)),
      loading: const Center(
        child: Padding(padding: EdgeInsets.all(AppSpace.xl), child: CircularProgressIndicator()),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const AdminEmptyCard(
            key: Key('failedRunsEmpty'),
            icon: LucideIcons.circleCheck,
            message: 'No failed runs in this window.',
          );
        }
        return GroupedCard(
          key: const Key('adminFailedRunsList'),
          children: [
            for (final r in items)
              Padding(
                key: Key('failedRun-${r.id}'),
                padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AdminStatusPill(r.errorCode ?? 'error', tone: AdminTone.negative, icon: LucideIcons.circleAlert),
                        const SizedBox(width: AppSpace.xs),
                        if (r.trigger != null)
                          AdminStatusPill(r.trigger!, tone: AdminTone.neutral),
                        const Spacer(),
                        Text(r.createdAt.toLocal().formattedExact(context), style: muted),
                      ],
                    ),
                    if (r.errorMessage != null && r.errorMessage!.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        r.errorMessage!,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: AppSpace.sm,
                      runSpacing: 4,
                      children: [
                        if (r.userId != null)
                          InkWell(
                            onTap: () => AdminNav.openUser(context, r.userId!, source: 'failed_runs'),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(LucideIcons.user, size: 13, color: scheme.primary),
                                const SizedBox(width: 4),
                                Text(
                                  r.userEmail ?? r.userId!,
                                  style: context.textTheme.labelSmall?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        InkWell(
                          onTap: () => AdminNav.openWorkspace(context, r.orgId, source: 'failed_runs'),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(LucideIcons.boxes, size: 13, color: scheme.primary),
                              const SizedBox(width: 4),
                              Text(
                                r.orgName ?? r.orgId,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (r.botName != null)
                          Text('Bot: ${r.botName}', style: muted),
                        if (r.model != null)
                          Text(r.model!, style: muted),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
