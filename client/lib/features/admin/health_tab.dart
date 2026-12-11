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

/// How many failed runs one page loads (the route's most).
const kFailedRunsPage = 200;

/// One page of failed runs: the window, whether team runs count, one error code or all, and where
/// the page starts (ADMIN-VISIBILITY-PLAN §2).
typedef FailedRunsKey = ({int hours, bool includeTeam, String? code, int offset});

final adminFailedRunsProvider = FutureProvider.autoDispose.family<AdminFailedRunList, FailedRunsKey>(
  (ref, k) => ref
      .watch(backendProvider)
      .adminFailedRunsPage(hours: k.hours, limit: kFailedRunsPage, offset: k.offset, includeTeam: k.includeTeam, code: k.code),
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
    ref.invalidate(adminFailedRunsProvider);
    await ref.read(adminServicesProvider.future).then<void>((_) {}, onError: (_) {});
  }

  @override
  Widget build(BuildContext context) {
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
          _FailedRunsList(key: ValueKey(_hours), hours: _hours),
        ],
      ],
    );
  }
}

class _FailedRunsList extends ConsumerStatefulWidget {
  const _FailedRunsList({super.key, required this.hours});
  final int hours;

  @override
  ConsumerState<_FailedRunsList> createState() => _FailedRunsListState();
}

/// Failed runs in the window: how many, grouped by error code (tap one to see only it), team runs
/// left out unless asked, a page at a time with "Load more".
class _FailedRunsListState extends ConsumerState<_FailedRunsList> {
  bool _includeTeam = false;
  String? _code;
  int _pages = 1;

  FailedRunsKey _key(int page) => (hours: widget.hours, includeTeam: _includeTeam, code: _code, offset: page * kFailedRunsPage);

  void _set({bool? includeTeam, String? code, bool clearCode = false}) => setState(() {
    _includeTeam = includeTeam ?? _includeTeam;
    _code = clearCode ? null : (code ?? _code);
    _pages = 1;
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    final first = ref.watch(adminFailedRunsProvider(_key(0)));
    // Codes and the total come from the unfiltered first page, so the chips keep every code.
    final all = _code == null ? first : ref.watch(adminFailedRunsProvider((hours: widget.hours, includeTeam: _includeTeam, code: null, offset: 0)));
    final pages = [for (var p = 0; p < _pages; p++) ref.watch(adminFailedRunsProvider(_key(p)))];
    final loadingMore = pages.length > 1 && pages.last.isLoading;
    final codes = all.value?.byCode ?? const <AdminFailedRunCode>[];
    final teamToggle = Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.sm),
      child: Wrap(
        spacing: AppSpace.xs,
        runSpacing: AppSpace.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          AdminChip(
            key: const Key('failedRunsIncludeTeam'),
            label: 'Include team runs',
            icon: _includeTeam ? LucideIcons.check : LucideIcons.users,
            selected: _includeTeam,
            onTap: () => _set(includeTeam: !_includeTeam),
          ),
        ],
      ),
    );
    return AsyncView<AdminFailedRunList>(
      value: first,
      onRetry: () => ref.invalidate(adminFailedRunsProvider),
      loading: const Center(
        child: Padding(padding: EdgeInsets.all(AppSpace.xl), child: CircularProgressIndicator()),
      ),
      data: (firstPage) {
        final items = [for (final p in pages) ...?p.value?.items];
        final total = firstPage.total;
        final hasMore = (pages.last.value ?? firstPage).hasMore == true;
        if (items.isEmpty && _code == null) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              teamToggle,
              AdminEmptyCard(
                key: const Key('failedRunsEmpty'),
                icon: LucideIcons.circleCheck,
                message: _includeTeam ? 'No failed runs in this window.' : 'No failed runs by customers in this window.',
              ),
            ],
          );
        }
        final allTotal = all.value?.total;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            teamToggle,
            if (codes.isNotEmpty) ...[
              SectionHeader(
                title: 'By error',
                count: allTotal == null ? null : '$allTotal',
                padding: const EdgeInsets.fromLTRB(AppSpace.xxs, 0, AppSpace.xxs, AppSpace.xs),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.md),
                child: Wrap(
                  key: const Key('failedRunsByCode'),
                  spacing: AppSpace.xs,
                  runSpacing: AppSpace.xs,
                  children: [
                    AdminChip(label: 'All', count: allTotal, selected: _code == null, onTap: () => _set(clearCode: true)),
                    for (final c in codes)
                      AdminChip(
                        key: Key('failedRunsCode-${c.code}'),
                        label: c.code,
                        count: c.runs,
                        selected: _code == c.code,
                        onTap: () => _code == c.code ? _set(clearCode: true) : _set(code: c.code),
                      ),
                  ],
                ),
              ),
            ],
            if (total != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpace.xxs, 0, AppSpace.xxs, AppSpace.xs),
                child: Text(
                  total > items.length ? 'Showing ${items.length} of $total' : '$total failed run${total == 1 ? '' : 's'}',
                  key: const Key('failedRunsTotal'),
                  style: muted,
                ),
              ),
            _rows(context, items),
            if (hasMore || loadingMore)
              Padding(
                padding: const EdgeInsets.only(top: AppSpace.md),
                child: Center(
                  child: OutlinedButton(
                    key: const Key('failedRunsLoadMore'),
                    onPressed: loadingMore ? null : () => setState(() => _pages++),
                    child: Text(loadingMore ? 'Loading…' : 'Load more'),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _rows(BuildContext context, List<AdminFailedRun> items) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
    return Builder(
      builder: (context) {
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
