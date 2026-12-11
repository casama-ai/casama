import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import 'admin_nav.dart';
import 'costs/cost_format.dart' show costDay;
import 'ui/admin_ui.dart';

/// The period Admin → Revenue shows: the last [days] days, or [from] to [to] (UTC days).
typedef RevenueRange = ({int days, String? from, String? to});

/// Money in for one range (docs/ADMIN-VISIBILITY-PLAN.md §4 items 1 and 9).
final adminRevenueProvider = FutureProvider.autoDispose
    .family<AdminRevenue, RevenueRange>(
      (ref, r) => ref
          .watch(backendProvider)
          .adminRevenue(days: r.days, from: r.from, to: r.to),
      retry: (_, _) => null,
    );

/// The ranges offered, in days; 0 is a custom range picked on a calendar.
const kRevenueRanges = [7, 30, 90, 365, 0];

String _ymd(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Admin → Revenue: MRR and ARR now, how they moved, money charged and refunded, by plan, store
/// and country, and what promotions brought in. Team accounts and test purchases are left out.
class RevenueTab extends ConsumerStatefulWidget {
  const RevenueTab({super.key});

  @override
  ConsumerState<RevenueTab> createState() => _RevenueTabState();
}

class _RevenueTabState extends ConsumerState<RevenueTab> {
  RevenueRange _range = (days: 30, from: null, to: null);

  /// The last report that loaded: it stays on screen while the next range loads.
  AdminRevenue? _last;

  Future<void> _refresh() async {
    ref.invalidate(adminRevenueProvider(_range));
    await ref
        .read(adminRevenueProvider(_range).future)
        .then<void>((_) {}, onError: (_) {});
  }

  Future<void> _pickRange() async {
    final now = DateTime.now().toUtc();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(today.year - 3, today.month, today.day),
      lastDate: today,
      initialDateRange: DateTimeRange(
        start: DateUtils.addDaysToDate(today, -29),
        end: today,
      ),
    );
    if (picked == null) return;
    final end = DateUtils.dateOnly(picked.end);
    var start = DateUtils.dateOnly(picked.start);
    final earliest = DateUtils.addDaysToDate(end, -365);
    if (start.isBefore(earliest)) start = earliest;
    setState(
      () => _range = (
        days: end.difference(start).inDays + 1,
        from: _ymd(start),
        to: _ymd(end),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(adminRevenueProvider(_range));
    if (async.value != null) _last = async.value;
    final r = async.value ?? _last;
    final custom = _range.from != null;
    final chips = AdminFilterChips<int>(
      key: const Key('revenueRange'),
      values: kRevenueRanges,
      labels: {
        for (final d in kRevenueRanges)
          d: d == 0 ? 'Custom' : (d == 365 ? '1 year' : '$d days'),
      },
      selected: custom ? 0 : _range.days,
      onSelected: (d) => d == 0
          ? _pickRange()
          : setState(() => _range = (days: d, from: null, to: null)),
    );
    return AdminSectionList(
      onRefresh: _refresh,
      children: [
        AdminSectionHeader(
          section: AdminSection.revenue,
          summary: r == null
              ? null
              : '${r.from} to ${r.to} (UTC) · team accounts and test purchases left out',
          onRefresh: _refresh,
        ),
        chips,
        const SizedBox(height: AppSpace.sm),
        SizedBox(
          height: 3,
          child: async.isLoading && r != null
              ? const LinearProgressIndicator(
                  key: Key('revenueLoading'),
                  minHeight: 3,
                )
              : null,
        ),
        if (async.hasError && !async.isLoading)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.sm),
            child: InlineError(error: async.error!, onRetry: _refresh),
          ),
        if (r == null && !async.hasError)
          const Padding(
            padding: EdgeInsets.all(AppSpace.xl),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (r != null)
          AnimatedOpacity(
            duration: AppMotion.of(context, AppMotion.fast),
            opacity: async.isLoading ? 0.55 : 1,
            child: _RevenueBody(r: r),
          ),
      ],
    );
  }
}

String _change(num now, num before) {
  if (before == 0) return now == 0 ? '' : ' (new)';
  final pct = (now - before) / before.abs() * 100;
  return ' (${pct >= 0 ? '+' : ''}${pct.toStringAsFixed(0)}%)';
}

class _RevenueBody extends StatelessWidget {
  const _RevenueBody({required this.r});
  final AdminRevenue r;

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    String usd(num v) => formatUsd(v, locale);
    final cur = r.current;
    final prev = r.previous;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final rate = cur.trialsStarted == 0
        ? null
        : cur.trialsConverted / cur.trialsStarted;
    String vs(num now, num before, String Function(num) f) =>
        '${f(now)}${_change(now, before)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminStatStrip(
          stats: [
            AdminStat(
              key: const Key('revenueMrr'),
              label: 'MRR now',
              value: usd(r.mrrUsd),
              icon: LucideIcons.repeat,
              tone: r.mrrUsd > 0 ? AdminTone.positive : null,
            ),
            AdminStat(
              key: const Key('revenueArr'),
              label: 'ARR',
              value: usd(r.arrUsd),
              icon: LucideIcons.calendarRange,
            ),
            AdminStat(
              key: const Key('revenuePaying'),
              label: 'Paying subscriptions',
              value: r.payingSubscribers.humanizedCount(locale),
              icon: LucideIcons.users,
            ),
            AdminStat(
              label: 'On trial',
              value: r.trialing.humanizedCount(locale),
              icon: LucideIcons.hourglass,
            ),
          ],
        ),
        const SizedBox(height: AppSpace.sm),
        AdminStatStrip(
          stats: [
            AdminStat(
              key: const Key('revenueCharged'),
              label: 'Charged',
              value: vs(cur.grossUsd, prev.grossUsd, usd),
              icon: LucideIcons.wallet,
            ),
            AdminStat(
              label: 'Kept after fees',
              value: vs(cur.netUsd, prev.netUsd, usd),
              icon: LucideIcons.piggyBank,
            ),
            AdminStat(
              key: const Key('revenueRefunds'),
              label: 'Refunded',
              value: '${usd(cur.refundedUsd)} · ${cur.refunds}',
              icon: LucideIcons.undo2,
              tone: cur.refunds > 0 ? AdminTone.warning : null,
            ),
            AdminStat(
              key: const Key('revenueArpu'),
              label: 'Per paying person',
              value: cur.arpuUsd == null ? '–' : usd(cur.arpuUsd!),
              icon: LucideIcons.user,
            ),
          ],
        ),
        _Card(
          title: 'Subscribers',
          help:
              'Compared with the ${r.days} days before. A plan starts at its first paid charge.',
          child: Column(
            children: [
              AdminKeyValue(
                label: 'New',
                value: Text(
                  '${cur.newSubscribers} (before: ${prev.newSubscribers})',
                  key: const Key('revenueNew'),
                ),
              ),
              AdminKeyValue(
                label: 'Came back',
                value: Text('${cur.reactivated} (before: ${prev.reactivated})'),
              ),
              AdminKeyValue(
                label: 'Ended',
                value: Text(
                  '${cur.churned} (before: ${prev.churned})',
                  key: const Key('revenueChurned'),
                ),
              ),
              AdminKeyValue(
                label: 'Trials → paid',
                value: Text(
                  '${cur.trialsConverted} of ${cur.trialsStarted}${rate == null ? '' : ' (${(rate * 100).toStringAsFixed(0)}%)'}',
                  key: const Key('revenueTrials'),
                ),
              ),
              AdminKeyValue(
                label: 'MRR at the end of the period',
                value: Text(vs(cur.mrrEndUsd, prev.mrrEndUsd, usd)),
              ),
              AdminKeyValue(
                label: 'Free plans given · test purchases',
                value: Text('${r.compActive} · ${r.testActive}'),
              ),
              if (cur.unpricedCharges > 0)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpace.xs),
                  child: Text(
                    '${cur.unpricedCharges} charges wait for their net amount.',
                    style: muted,
                  ),
                ),
            ],
          ),
        ),
        _Card(
          title: 'MRR trend',
          help:
              'Estimated from when each plan started and ended; ${r.byDay.length > 90 ? 'weekly' : 'daily'}.',
          child: _MrrChart(days: r.byDay),
        ),
        _Card(
          title: 'By plan',
          child: _Rows(
            rows: [
              for (final p in r.byPlan)
                (
                  p.name,
                  '${p.subscribers} · ${usd(p.mrrUsd)} MRR · ${vs(p.grossUsd, p.previousGrossUsd, usd)} charged',
                  'revenuePlan-${p.planCode}',
                ),
            ],
          ),
        ),
        _Card(
          title: 'By store',
          child: _Rows(
            rows: [
              for (final s in r.bySource)
                (
                  _store(s.source_),
                  '${vs(s.grossUsd, s.previousGrossUsd, usd)} · ${s.charges} charges'
                      '${s.refundedUsd > 0 ? ' · ${usd(s.refundedUsd)} refunded' : ''}',
                  'revenueSource-${s.source_}',
                ),
              for (final k in r.byKind.where(
                (k) => k.kind != 'plan' && k.charges > 0,
              ))
                (
                  k.kind == 'pack' ? 'Credit packs' : 'Other',
                  vs(k.grossUsd, k.previousGrossUsd, usd),
                  'revenueKind-${k.kind}',
                ),
            ],
          ),
        ),
        _Card(
          title: 'By country',
          help: "The buyer's billing country, else where they first opened the app.",
          child: _Rows(
            limit: 10,
            rows: [
              for (final c in r.byCountry)
                (
                  c.country == 'unknown' ? 'Unknown' : c.country,
                  '${vs(c.grossUsd, c.previousGrossUsd, usd)} · ${c.payingUsers} paying',
                  'revenueCountry-${c.country}',
                ),
            ],
          ),
        ),
        _PromotionsCard(p: r.promotions),
      ],
    );
  }
}

String _store(String source) => switch (source) {
  'dodo' => 'Web (Dodo)',
  'app_store' => 'App Store',
  'google_play' => 'Google Play',
  _ => source,
};

class _PromotionsCard extends StatelessWidget {
  const _PromotionsCard({required this.p});
  final AdminRevenuePromotions p;

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    String usd(num v) => formatUsd(v, locale);
    final head = context.textTheme.labelMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    return _Card(
      key: const Key('revenuePromotions'),
      title: 'Promotions outcomes',
      help: 'Discount given is the list price minus what was charged.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Discount codes', style: head),
          _Rows(
            empty: 'No charge used a code in this period.',
            rows: [
              for (final c in p.codes)
                (
                  c.code,
                  '${usd(c.grossUsd)} from ${c.redeemers} · ${c.discountUsd == null ? '' : '${usd(c.discountUsd!)} off · '}'
                      '${c.retained} still paying',
                  'revenueCode-${c.code}',
                ),
            ],
          ),
          const Divider(height: AppSpace.lg),
          AdminKeyValue(
            label: 'Free plans → paid',
            value: Text(
              '${p.compsPaid} of ${p.compsStarted}'
              '${p.compsStarted == 0 ? '' : ' (${(p.compsPaid / p.compsStarted * 100).toStringAsFixed(0)}%)'}',
              key: const Key('revenueCompsPaid'),
            ),
          ),
          const Divider(height: AppSpace.lg),
          Text('Limit resets: started a plan within 14 days', style: head),
          _Rows(
            empty: 'No limit reset was used in this period.',
            rows: [
              for (final x in p.resets)
                (
                  x.name,
                  '${x.upgraded} of ${x.used}',
                  'revenueReset-${x.campaignId}',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Label and value lines, the first [limit] with "+N more" for the rest.
class _Rows extends StatefulWidget {
  const _Rows({required this.rows, this.limit, this.empty});
  final List<(String, String, String)> rows;
  final int? limit;
  final String? empty;

  @override
  State<_Rows> createState() => _RowsState();
}

class _RowsState extends State<_Rows> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final rows = widget.rows;
    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        child: Text(
          widget.empty ?? 'Nothing in this period.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }
    final limit = widget.limit;
    final shown = limit == null || _all ? rows : rows.take(limit).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (label, value, key) in shown)
          AdminKeyValue(key: Key(key), label: label, value: Text(value)),
        if (shown.length < rows.length)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => setState(() => _all = true),
              child: Text('+${rows.length - shown.length} more'),
            ),
          ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({super.key, required this.title, this.help, required this.child});
  final String title;
  final String? help;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: title),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (help != null) ...[
                Text(
                  help!,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpace.sm),
              ],
              child,
            ],
          ),
        ),
      ],
    );
  }
}

/// MRR by day, or by week (each week's last day) past 90 days.
class _MrrChart extends StatelessWidget {
  const _MrrChart({required this.days});
  final List<AdminRevenueDay> days;

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    final points = <AdminRevenueDay>[
      if (days.length > 90)
        for (var i = days.length - 1; i >= 0; i -= 7) days[i]
      else
        ...days,
    ];
    final ordered = days.length > 90 ? points.reversed.toList() : points;
    if (ordered.isEmpty) return const SizedBox.shrink();
    final peak = ordered.fold<double>(
      0,
      (m, d) => math.max(m, d.mrrUsd.toDouble()),
    );
    final top = peak <= 0 ? 1.0 : peak * 1.15;
    final color = context.colorScheme.primary;
    final axis = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontFeatures: AppText.tabular,
    );
    final every = (ordered.length / 6).ceil().clamp(1, 60);
    return SizedBox(
      key: const Key('revenueMrrChart'),
      height: 200,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: top,
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: context.appColors.hairline, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 48,
                getTitlesWidget: (v, meta) => v == meta.max
                    ? const SizedBox.shrink()
                    : Text(formatUsd(v, locale), style: axis, maxLines: 1),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                interval: 1,
                getTitlesWidget: (v, _) {
                  final i = v.round();
                  if (i != v ||
                      i < 0 ||
                      i >= ordered.length ||
                      (ordered.length - 1 - i) % every != 0) {
                    return const SizedBox.shrink();
                  }
                  final day = costDay(ordered[i].date);
                  return day == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            DateFormat.MMMd(locale).format(day),
                            style: axis,
                            maxLines: 1,
                          ),
                        );
                },
              ),
            ),
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (spots) => [
                for (final s in spots)
                  LineTooltipItem(
                    '${ordered[s.x.round()].date}\n${formatUsd(s.y, locale)} · ${ordered[s.x.round()].subscribers}',
                    context.textTheme.labelSmall ?? const TextStyle(),
                  ),
              ],
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [
                for (var i = 0; i < ordered.length; i++)
                  FlSpot(i.toDouble(), ordered[i].mrrUsd.toDouble()),
              ],
              color: color,
              barWidth: 2,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: color.withValues(alpha: 0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
