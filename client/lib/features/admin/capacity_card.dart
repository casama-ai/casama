import 'package:casama_sdk/casama_sdk.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/motion.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'provider_capacity_card.dart';
import 'ui/admin_ui.dart';

/// Server capacity (D-250): null when the server has no capacity report (an older server).
final adminCapacityProvider = FutureProvider.autoDispose<ServerCapacity?>(
  (ref) => ref
      .watch(backendProvider)
      .adminCapacity()
      .then<ServerCapacity?>((c) => c, onError: (_) => null),
);

String _gb(num mb) => '${(mb / 1024).toStringAsFixed(1)} GB';

String _ms(int ms) =>
    ms >= 1000 ? '${(ms / 1000).toStringAsFixed(1)}s' : '${ms}ms';

bool _hasComputerMetrics(ServerCapacityComputerMetrics m) =>
    m.wakeTimes.isNotEmpty ||
    m.browserOoms7d > 0 ||
    m.wakesByCaller7d.isNotEmpty ||
    m.shellPrograms7d.isNotEmpty ||
    m.jobBoxes7d.count > 0;

/// A list cut to its first [limit] rows with a "Show all (N)" / "Show less" toggle under it.
class CapacityShowAll extends StatefulWidget {
  const CapacityShowAll({super.key, required this.count, required this.limit, required this.builder, this.toggleKey});
  final int count;
  final int limit;

  /// Builds the rows: [shown] is how many to draw.
  final Widget Function(BuildContext context, int shown) builder;
  final Key? toggleKey;

  @override
  State<CapacityShowAll> createState() => _CapacityShowAllState();
}

class _CapacityShowAllState extends State<CapacityShowAll> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final cut = widget.count > widget.limit;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.builder(context, _all || !cut ? widget.count : widget.limit),
        if (cut)
          TextButton(
            key: widget.toggleKey,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 28),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            onPressed: () => setState(() => _all = !_all),
            child: Text(_all ? 'Show less' : 'Show all (${widget.count})'),
          ),
      ],
    );
  }
}

class _ComputerMetricsSection extends StatelessWidget {
  const _ComputerMetricsSection({required this.metrics});
  final ServerCapacityComputerMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontFeatures: AppText.tabular,
    );
    final label = context.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final jobs = metrics.jobBoxes7d;
    final l10n = context.l10n;
    return Column(
      key: const Key('capacityComputerMetrics'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.adminCapacityComputersTitle, style: label),
        if (metrics.wakeTimes.isNotEmpty) ...[
          const SizedBox(height: AppSpace.xs),
          Wrap(
            spacing: AppSpace.md,
            runSpacing: AppSpace.xs,
            children: [
              for (final w in metrics.wakeTimes)
                Text(
                  l10n.adminCapacityWakeTime(w.mode, _ms(w.p50Ms), _ms(w.p90Ms), w.count),
                  style: muted,
                ),
            ],
          ),
        ],
        if (jobs.count > 0) ...[
          const SizedBox(height: AppSpace.xs),
          Text(
            jobs.p50Ms != null && jobs.p90Ms != null
                ? l10n.adminCapacityFileJobsTimed(jobs.count, _ms(jobs.p50Ms!), _ms(jobs.p90Ms!))
                : l10n.adminCapacityFileJobs(jobs.count),
            style: muted,
          ),
        ],
        if (metrics.browserOoms7d > 0) ...[
          const SizedBox(height: AppSpace.xs),
          Text(
            l10n.adminCapacityBrowserOoms(metrics.browserOoms7d),
            style: muted?.copyWith(color: colors.negative),
          ),
        ],
        if (metrics.wakesByCaller7d.isNotEmpty) ...[
          const SizedBox(height: AppSpace.xs),
          CapacityShowAll(
            toggleKey: const Key('capacityWakesAll'),
            count: metrics.wakesByCaller7d.length,
            limit: 5,
            builder: (context, shown) => Text(
              l10n.adminCapacityWakesByCaller(
                metrics.wakesByCaller7d.take(shown).map((w) => '${w.caller} (${w.count})').join(', '),
              ),
              style: muted,
            ),
          ),
        ],
        if (metrics.shellPrograms7d.isNotEmpty) ...[
          const SizedBox(height: AppSpace.xs),
          CapacityShowAll(
            toggleKey: const Key('capacityShellAll'),
            count: metrics.shellPrograms7d.length,
            limit: 8,
            builder: (context, shown) => Text(
              l10n.adminCapacityShellPrograms(
                metrics.shellPrograms7d.take(shown).map((p) => '${p.program} (${p.count})').join(', '),
              ),
              style: muted,
            ),
          ),
        ],
      ],
    );
  }
}

/// How full the server is: computers against their memory budget now, the daily peak over 30 days
/// with the budget line, when it fills up at the current trend, refusals and recent alerts.
class CapacityCard extends ConsumerWidget {
  const CapacityCard({super.key});

  // Its data loads after the screen: it slides in rather than pushing what's around it.
  @override
  Widget build(BuildContext context, WidgetRef ref) => ShowHide(child: _card(context, ref));

  Widget? _card(BuildContext context, WidgetRef ref) {
    final c = ref.watch(adminCapacityProvider).value;
    if (c == null) return null;
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final latest = c.latest;
    final budget = c.budgetMb;
    final used = latest?.computersMemMb ?? 0;
    final share = budget > 0 ? (used / budget).clamp(0.0, 1.0) : 0.0;
    final tone = share >= 0.9
        ? AdminTone.negative
        : (share >= 0.6 ? AdminTone.warning : AdminTone.positive);
    final barColor = adminToneColor(context, tone);
    final weeks = c.fullInWeeks;
    final forecast = budget <= 0
        ? l10n.adminCapacityNoBudget
        : weeks == null
        ? l10n.adminCapacityNoGrowth
        : weeks == 0
        ? l10n.adminCapacityFullNow
        : l10n.adminCapacityFullIn(weeks.round().clamp(1, 999));
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Column(
      key: const Key('capacityCard'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.adminCapacityTitle),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if ((c.alarm?.level ?? 0) > 0) ...[
                _AlarmBanner(alarm: c.alarm!),
                const SizedBox(height: AppSpace.md),
              ],
              if (latest == null)
                FormNote(
                  l10n.adminCapacityNoData,
                  key: const Key('capacityNoData'),
                  icon: LucideIcons.hourglass,
                )
              else ...[
                Row(
                  children: [
                    Icon(LucideIcons.memoryStick, size: 18, color: barColor),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Text(
                        budget > 0
                            ? l10n.adminCapacityComputers(
                                _gb(used),
                                _gb(budget),
                              )
                            : l10n.adminCapacityComputersNoBudget(_gb(used)),
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Text(
                      '${latest.computersRunning}',
                      style: context.textTheme.titleSmall?.copyWith(
                        fontFeatures: AppText.tabular,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      LucideIcons.monitor,
                      size: 16,
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
                if (budget > 0) ...[
                  const SizedBox(height: AppSpace.xs),
                  AdminMeter(
                    key: const Key('capacityMeter'),
                    fraction: share,
                    tone: tone,
                  ),
                ],
                const SizedBox(height: AppSpace.sm),
                Wrap(
                  spacing: AppSpace.md,
                  runSpacing: AppSpace.xs,
                  children: [
                    Text(
                      l10n.adminCapacityFree(
                        _gb(latest.memAvailableMb),
                        _gb(latest.memTotalMb),
                      ),
                      style: muted,
                    ),
                    if (latest.diskUsedPct != null)
                      Text(
                        l10n.adminCapacityDisk(latest.diskUsedPct!.round()),
                        style: muted,
                      ),
                    Text(
                      l10n.adminCapacityLoad(
                        latest.load1.toStringAsFixed(1),
                        latest.cpus,
                      ),
                      style: muted,
                    ),
                  ],
                ),
              ],
              if (c.days.length > 1) ...[
                const SizedBox(height: AppSpace.md),
                Text(
                  l10n.adminCapacityPeakChart,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpace.xs),
                SizedBox(
                  height: 140,
                  child: _PeakChart(days: c.days.toList(), budgetMb: budget),
                ),
                const SizedBox(height: AppSpace.xs),
                // The 30 days' extremes: most computers at once, least free memory, highest load.
                Builder(
                  builder: (context) {
                    final peakN = c.days.fold<int>(0, (m, d) => d.peakComputers > m ? d.peakComputers : m);
                    final minFree = c.days.map((d) => d.minAvailableMb).reduce((a, b) => a < b ? a : b);
                    final peakLoad = c.days.fold<num>(0, (m, d) => d.peakLoad1 > m ? d.peakLoad1 : m);
                    return Text(
                      '30 days: up to $peakN computers at once · lowest free memory ${_gb(minFree)} · peak load ${peakLoad.toStringAsFixed(1)}',
                      key: const Key('capacityPeaks'),
                      style: muted,
                    );
                  },
                ),
              ],
              const SizedBox(height: AppSpace.sm),
              Row(
                children: [
                  Icon(
                    LucideIcons.trendingUp,
                    size: 16,
                    color: weeks != null && weeks < 6
                        ? colors.warning
                        : scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(
                      forecast,
                      key: const Key('capacityForecast'),
                      style: context.textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.xs),
              Text(
                l10n.adminCapacityRefusals(c.refusals30d),
                style: muted?.copyWith(
                  color: c.refusals30d > 0 ? colors.negative : null,
                ),
              ),
              if (c.alerts.isNotEmpty)
                CapacityShowAll(
                  toggleKey: const Key('capacityAlertsAll'),
                  count: c.alerts.length,
                  limit: 3,
                  builder: (context, shown) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final a in c.alerts.take(shown)) ...[
                        const SizedBox(height: AppSpace.xs),
                        Text('${a.day}: ${a.body}', style: muted),
                      ],
                    ],
                  ),
                ),
              if (c.queues != null) ...[
                const SizedBox(height: AppSpace.md),
                Divider(height: 1, color: colors.hairline),
                const SizedBox(height: AppSpace.md),
                _QueuesSection(queues: c.queues!.toList()),
              ],
              if (c.computerMetrics != null &&
                  _hasComputerMetrics(c.computerMetrics!)) ...[
                const SizedBox(height: AppSpace.md),
                Divider(height: 1, color: colors.hairline),
                const SizedBox(height: AppSpace.md),
                _ComputerMetricsSection(metrics: c.computerMetrics!),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
        for (final p in c.providers ?? const <ProviderCapacity>[])
          ProviderCapacityCard(provider: p),
      ],
    );
  }
}

/// The worker's backlog (ADMIN-VISIBILITY-PLAN §4.7): jobs waiting and running per queue, and how
/// long the oldest waiting one has waited. A wait over a minute turns amber, over five red.
class _QueuesSection extends StatelessWidget {
  const _QueuesSection({required this.queues});
  final List<WorkerQueue> queues;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final muted = context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, fontFeatures: AppText.tabular);
    String wait(int s) => s >= 3600 ? '${s ~/ 3600}h ${(s % 3600) ~/ 60}m' : (s >= 60 ? '${s ~/ 60}m ${s % 60}s' : '${s}s');
    final waiting = queues.fold<int>(0, (n, q) => n + q.enqueued);
    return Column(
      key: const Key('capacityQueues'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Worker queue',
          style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpace.xs),
        if (queues.isEmpty)
          Text('Nothing waiting or running.', style: muted)
        else ...[
          Text('$waiting job${waiting == 1 ? '' : 's'} waiting for a worker', style: context.textTheme.bodyMedium),
          for (final q in queues)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  Expanded(child: Text(q.queue, style: muted)),
                  Text(
                    [
                      '${q.enqueued} waiting',
                      '${q.running} running',
                      if (q.oldestWaitS != null) 'oldest ${wait(q.oldestWaitS!)}',
                    ].join(' · '),
                    style: muted?.copyWith(
                      color: (q.oldestWaitS ?? 0) >= 300
                          ? context.appColors.negative
                          : (q.oldestWaitS ?? 0) >= 60
                          ? context.appColors.warning
                          : null,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

/// How often each alarm level pushes, in minutes; null = once (D-601, matches the server).
const _alarmRepeatMin = {70: null, 80: 30, 90: 15, 95: 5, 100: 5};

/// The capacity alarm (D-601): its level, how often it pushes, and Snooze 1 hour / I'm upgrading.
class _AlarmBanner extends ConsumerStatefulWidget {
  const _AlarmBanner({required this.alarm});
  final CapacityAlarm alarm;

  @override
  ConsumerState<_AlarmBanner> createState() => _AlarmBannerState();
}

class _AlarmBannerState extends ConsumerState<_AlarmBanner> {
  bool _busy = false;

  String _time(String iso) =>
      TimeOfDay.fromDateTime(DateTime.parse(iso).toLocal()).format(context);

  Future<void> _snooze(int minutes) async {
    setState(() => _busy = true);
    final a = await runGuarded(
      context,
      () => ref.read(backendProvider).snoozeCapacityAlarm(minutes),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    final until = a?.snoozedUntil;
    if (until != null) {
      showSuccess(context, context.l10n.adminCapacitySnoozedDone(_time(until)));
    }
    ref.invalidate(adminCapacityProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final level = widget.alarm.level;
    final tone = level >= 90 ? AdminTone.negative : AdminTone.warning;
    final color = adminToneColor(context, tone);
    final title = switch (level) {
      >= 100 => l10n.adminCapacityAlarmFull,
      >= 95 => l10n.adminCapacityAlarm95,
      >= 90 => l10n.adminCapacityAlarm90,
      >= 80 => l10n.adminCapacityAlarm80,
      _ => l10n.adminCapacityAlarm70,
    };
    final every = _alarmRepeatMin[level];
    final until = widget.alarm.snoozedUntil;
    final snoozed = until != null && DateTime.parse(until).isAfter(DateTime.now());
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Container(
      key: const Key('capacityAlarm'),
      padding: const EdgeInsets.all(AppSpace.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: AppRadius.rowAll,
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.siren, size: 18, color: color),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            snoozed
                ? l10n.adminCapacityAlarmSnoozed(_time(until))
                : every == null
                ? l10n.adminCapacityAlarmOnce
                : l10n.adminCapacityAlarmRepeats(every),
            key: const Key('capacityAlarmNote'),
            style: muted,
          ),
          if (every != null) ...[
            const SizedBox(height: AppSpace.sm),
            Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.xs,
              children: [
                OutlinedButton.icon(
                  key: const Key('capacitySnoozeHour'),
                  onPressed: _busy ? null : () => _snooze(60),
                  icon: const Icon(LucideIcons.bellOff, size: 16),
                  label: Text(l10n.adminCapacitySnoozeHour),
                ),
                FilledButton.tonalIcon(
                  key: const Key('capacityUpgrading'),
                  onPressed: _busy ? null : () => _snooze(120),
                  icon: const Icon(LucideIcons.serverCog, size: 16),
                  label: Text(l10n.adminCapacityUpgrading),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PeakChart extends StatelessWidget {
  const _PeakChart({required this.days, required this.budgetMb});
  final List<ServerCapacityDaysInner> days;
  final int budgetMb;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final peak = days.fold<int>(
      0,
      (m, d) => d.peakComputersMemMb > m ? d.peakComputersMemMb : m,
    );
    final top = (budgetMb > peak ? budgetMb : peak) * 1.1;
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: top <= 0 ? 1024 : top.toDouble(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: context.appColors.hairline, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          bottomTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 52,
              getTitlesWidget: (v, meta) => v == meta.max
                  ? const SizedBox.shrink()
                  : Text(
                      _gb(v),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontFeatures: AppText.tabular,
                      ),
                    ),
            ),
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            if (budgetMb > 0)
              HorizontalLine(
                y: budgetMb.toDouble(),
                color: context.appColors.negative,
                strokeWidth: 1.5,
                dashArray: [6, 4],
              ),
          ],
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => scheme.inverseSurface,
            getTooltipItems: (spots) => [
              for (final s in spots)
                LineTooltipItem(
                  [
                    days[s.x.toInt()].day,
                    _gb(s.y),
                    '${days[s.x.toInt()].peakComputers} computers',
                    '${_gb(days[s.x.toInt()].minAvailableMb)} free at lowest',
                    'load ${days[s.x.toInt()].peakLoad1.toStringAsFixed(1)}',
                  ].join('\n'),
                  context.textTheme.labelMedium!.copyWith(
                    color: scheme.onInverseSurface,
                  ),
                ),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            isCurved: false,
            color: scheme.primary,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: scheme.primary.withValues(alpha: 0.12),
            ),
            spots: [
              for (final (i, d) in days.indexed)
                FlSpot(i.toDouble(), d.peakComputersMemMb.toDouble()),
            ],
          ),
        ],
      ),
    );
  }
}
