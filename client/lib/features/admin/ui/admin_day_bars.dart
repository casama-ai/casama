import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import 'admin_ui.dart';

/// One stacked series in [AdminDayBars]: a value per day, in the chart's day order.
class AdminDaySeries {
  const AdminDaySeries(this.label, this.color, this.values);
  final String label;
  final Color color;
  final List<int> values;
}

/// Colours for series that have no meaning of their own (abuse kinds and the like), in order.
List<Color> adminSeriesColors(BuildContext context) => [
  adminToneColor(context, AdminTone.info),
  adminToneColor(context, AdminTone.warning),
  adminToneColor(context, AdminTone.negative),
  adminToneColor(context, AdminTone.positive),
  context.colorScheme.tertiary,
  context.colorScheme.secondary,
  context.colorScheme.outline,
];

/// A small stacked bar chart of per-day counts (the last 30 days on the admin tabs), with a
/// legend and a tooltip per day. [days] are `YYYY-MM-DD`, oldest first.
class AdminDayBars extends StatelessWidget {
  const AdminDayBars({super.key, required this.days, required this.series, this.height = 140});

  final List<String> days;
  final List<AdminDaySeries> series;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    int at(AdminDaySeries s, int i) => i < s.values.length ? s.values[i] : 0;
    final totals = [for (var i = 0; i < days.length; i++) series.fold<int>(0, (n, s) => n + at(s, i))];
    final peak = totals.fold<int>(0, math.max);
    final step = peak <= 4 ? 1.0 : (peak / 4).ceilToDouble();
    final top = peak <= 0 ? 1.0 : (peak / step).ceil() * step;
    final axis = context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant);
    final tip = context.textTheme.labelMedium!.copyWith(color: scheme.onInverseSurface, height: 1.4);
    String short(String day) =>
        day.length >= 10 ? '${int.parse(day.substring(5, 7))}/${int.parse(day.substring(8, 10))}' : day;
    final every = (days.length / 6).ceil().clamp(1, 31);
    final chart = LayoutBuilder(
      builder: (context, box) {
        final slot = (box.maxWidth - 32) / math.max(days.length, 1);
        final width = (slot * 0.66).clamp(2.0, 18.0);
        return BarChart(
          BarChartData(
            maxY: top,
            alignment: BarChartAlignment.spaceAround,
            borderData: FlBorderData(show: false),
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: step,
              getDrawingHorizontalLine: (_) => FlLine(color: context.appColors.hairline, strokeWidth: 1),
            ),
            titlesData: FlTitlesData(
              topTitles: const AxisTitles(),
              rightTitles: const AxisTitles(),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 28,
                  interval: step,
                  getTitlesWidget: (v, _) => Text('${v.round()}', style: axis),
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 20,
                  interval: 1,
                  getTitlesWidget: (v, _) {
                    final i = v.round();
                    if (i != v || i < 0 || i >= days.length || (days.length - 1 - i) % every != 0) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(short(days[i]), style: axis),
                    );
                  },
                ),
              ),
            ),
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (_) => scheme.inverseSurface,
                fitInsideHorizontally: true,
                fitInsideVertically: true,
                getTooltipItem: (group, _, _, _) => BarTooltipItem(
                  '${days[group.x]}  ${totals[group.x]}',
                  tip.copyWith(fontWeight: FontWeight.w700),
                  textAlign: TextAlign.start,
                  children: [
                    for (final s in series)
                      if (at(s, group.x) > 0) TextSpan(text: '\n${s.label}  ${at(s, group.x)}', style: tip),
                  ],
                ),
              ),
            ),
            barGroups: [
              for (var i = 0; i < days.length; i++)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: totals[i].toDouble(),
                      width: width,
                      color: Colors.transparent,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(math.min(3, width / 2))),
                      rodStackItems: _stack(i, at),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
    final legend = context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          container: true,
          image: true,
          label: 'Chart of ${days.length} days: ${series.map((s) => s.label).join(', ')}',
          child: ExcludeSemantics(
            child: SizedBox(height: height, child: chart),
          ),
        ),
        const SizedBox(height: AppSpace.xs),
        Wrap(
          spacing: AppSpace.md,
          runSpacing: AppSpace.xxs,
          children: [
            for (final s in series)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: s.color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  Text('${s.label} ${s.values.fold<int>(0, (n, v) => n + v)}', style: legend),
                ],
              ),
          ],
        ),
      ],
    );
  }

  List<BarChartRodStackItem> _stack(int i, int Function(AdminDaySeries, int) at) {
    final out = <BarChartRodStackItem>[];
    var from = 0.0;
    for (final s in series) {
      final v = at(s, i);
      if (v <= 0) continue;
      out.add(BarChartRodStackItem(from, from + v, s.color));
      from += v;
    }
    return out;
  }
}

/// "42 min", "5.5 h", "3.2 days": a duration in minutes for a stat tile.
String adminMinutesLabel(num? minutes) {
  if (minutes == null) return '–';
  if (minutes < 90) return '${minutes.round()} min';
  final h = minutes / 60;
  if (h < 48) return '${h.toStringAsFixed(h < 10 ? 1 : 0)} h';
  final d = h / 24;
  return '${d.toStringAsFixed(d < 10 ? 1 : 0)} days';
}
