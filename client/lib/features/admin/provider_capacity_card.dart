import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'capacity_card.dart' show adminCapacityProvider, CapacityShowAll;
import 'ui/admin_ui.dart';

String _ms(int ms) =>
    ms >= 1000 ? '${(ms / 1000).toStringAsFixed(1)}s' : '${ms}ms';

String _usd(num v) => '\$${v.toStringAsFixed(2)}';

/// How often each provider alarm level pushes, in minutes; null = once (matches the server).
const _repeatMin = {70: null, 80: 30, 90: 15, 95: 5, 100: 5};

/// A cloud computer provider (InstaBox) in Admin → Server capacity (PROVIDER-MONITORING-PLAN):
/// start quotas, machines, credit, refused starts, start times and its alarm with Snooze.
class ProviderCapacityCard extends ConsumerStatefulWidget {
  const ProviderCapacityCard({super.key, required this.provider});
  final ProviderCapacity provider;

  @override
  ConsumerState<ProviderCapacityCard> createState() =>
      _ProviderCapacityCardState();
}

class _ProviderCapacityCardState extends ConsumerState<ProviderCapacityCard> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    Analytics.capture(
      'admin_provider_card_viewed',
      properties: {
        'provider': widget.provider.provider,
        'level': widget.provider.alarm.level,
      },
    );
  }

  String _time(String iso) =>
      TimeOfDay.fromDateTime(DateTime.parse(iso).toLocal()).format(context);

  Future<void> _snooze(int minutes) async {
    setState(() => _busy = true);
    final a = await runGuarded(
      context,
      () => ref
          .read(backendProvider)
          .snoozeProviderAlarm(widget.provider.provider, minutes),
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
    final p = widget.provider;
    final s = p.latest;
    final colors = context.appColors;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      key: Key('providerCard-${p.provider}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.adminProviderTitle(p.name)),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (p.alarm.level > 0) ...[
                _alarm(context, p),
                const SizedBox(height: AppSpace.md),
              ],
              if (s == null)
                FormNote(l10n.adminProviderNoData)
              else ...[
                Text(
                  l10n.adminProviderPlan(s.tier ?? '?', s.running ?? 0),
                  style: context.textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpace.sm),
                if (s.startsHourMax != null && s.startsHourMax! > 0)
                  _QuotaBar(
                    key: const Key('providerStartsHour'),
                    label: l10n.adminProviderStartsHour(
                      s.startsHourUsed ?? 0,
                      s.startsHourMax!,
                    ),
                    used: s.startsHourUsed ?? 0,
                    max: s.startsHourMax!,
                  ),
                if (s.startsDayMax != null && s.startsDayMax! > 0)
                  _QuotaBar(
                    key: const Key('providerStartsDay'),
                    label: l10n.adminProviderStartsDay(
                      s.startsDayUsed ?? 0,
                      s.startsDayMax!,
                    ),
                    used: s.startsDayUsed ?? 0,
                    max: s.startsDayMax!,
                  ),
                if (s.machinesMax != null && s.machinesMax! > 0)
                  _QuotaBar(
                    label: l10n.adminProviderMachines(
                      s.machines ?? 0,
                      s.machinesMax!,
                    ),
                    used: s.machines ?? 0,
                    max: s.machinesMax!,
                  ),
                if (s.creditRemainingUsd != null)
                  Text(
                    l10n.adminProviderCredit(
                      _usd(s.creditRemainingUsd!),
                      _usd(s.costUsd ?? 0),
                    ),
                    key: const Key('providerCredit'),
                    style: muted,
                  ),
                if (s.extraStartsAllowed == true) ...[
                  const SizedBox(height: AppSpace.xs),
                  Text(l10n.adminProviderExtraStarts, style: muted),
                ],
              ],
              const SizedBox(height: AppSpace.sm),
              Text(
                l10n.adminProviderRefusals(
                  p.refusals24h.fold(0, (a, r) => a + r.count),
                  p.refusals7d,
                ),
                key: const Key('providerRefusals'),
                style: muted?.copyWith(
                  color: p.refusals7d > 0 ? colors.negative : null,
                ),
              ),
              CapacityShowAll(
                toggleKey: const Key('providerRefusalsAll'),
                count: p.refusals24h.length,
                limit: 5,
                builder: (context, shown) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final r in p.refusals24h.take(shown))
                      Text(
                        l10n.adminProviderRefusalRow(r.reason, r.result, r.count),
                        style: muted,
                      ),
                  ],
                ),
              ),
              if (p.days.any((d) => d.peakHourPct != null || d.peakDayPct != null)) ...[
                const SizedBox(height: AppSpace.sm),
                Text(
                  'Busiest share of the start quota, by day',
                  style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.onSurfaceVariant, fontWeight: FontWeight.w600),
                ),
                // Newest first; the hourly and daily quota's highest share that day.
                CapacityShowAll(
                  key: const Key('providerPeaks'),
                  toggleKey: const Key('providerPeaksAll'),
                  count: p.days.length,
                  limit: 7,
                  builder: (context, shown) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final d in p.days.reversed.take(shown))
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Row(
                            children: [
                              SizedBox(width: 92, child: Text(d.day, style: muted)),
                              Expanded(
                                child: AdminMeter(
                                  fraction: ((d.peakHourPct ?? d.peakDayPct ?? 0) / 100).clamp(0.0, 1.0),
                                  height: 6,
                                ),
                              ),
                              const SizedBox(width: AppSpace.sm),
                              Text(
                                [
                                  if (d.peakHourPct != null) 'hour ${d.peakHourPct}%',
                                  if (d.peakDayPct != null) 'day ${d.peakDayPct}%',
                                ].join(' · '),
                                style: muted?.copyWith(fontFeatures: AppText.tabular),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              if (p.startTimes7d.isNotEmpty) ...[
                const SizedBox(height: AppSpace.sm),
                for (final t in p.startTimes7d)
                  Text(
                    l10n.adminProviderStartTimes(
                      t.provider == p.provider
                          ? p.name
                          : 'Docker', // l10n-ok: product name
                      _ms(t.p50Ms),
                      _ms(t.p90Ms),
                      t.count,
                    ),
                    style: muted,
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
      ],
    );
  }

  Widget _alarm(BuildContext context, ProviderCapacity p) {
    final l10n = context.l10n;
    final level = p.alarm.level;
    final color = adminToneColor(
      context,
      level >= 90 ? AdminTone.negative : AdminTone.warning,
    );
    final every = _repeatMin[level];
    final until = p.alarm.snoozedUntil;
    final snoozed =
        until != null && DateTime.parse(until).isAfter(DateTime.now());
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Container(
      key: const Key('providerAlarm'),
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
                  level >= 100
                      ? l10n.adminProviderAlarmFull(p.name)
                      : l10n.adminProviderAlarm(p.name, level),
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
            style: muted,
          ),
          if (every != null) ...[
            const SizedBox(height: AppSpace.sm),
            Wrap(
              spacing: AppSpace.sm,
              runSpacing: AppSpace.xs,
              children: [
                OutlinedButton.icon(
                  key: const Key('providerSnoozeHour'),
                  onPressed: _busy ? null : () => _snooze(60),
                  icon: const Icon(LucideIcons.bellOff, size: 16),
                  label: Text(l10n.adminCapacitySnoozeHour),
                ),
                OutlinedButton.icon(
                  key: const Key('providerSnoozeTwoHours'),
                  onPressed: _busy ? null : () => _snooze(120),
                  icon: const Icon(LucideIcons.bellOff, size: 16),
                  label: Text(l10n.adminProviderSnoozeTwoHours),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _QuotaBar extends StatelessWidget {
  const _QuotaBar({
    super.key,
    required this.label,
    required this.used,
    required this.max,
  });
  final String label;
  final int used;
  final int max;

  @override
  Widget build(BuildContext context) {
    final share = (used / max).clamp(0.0, 1.0);
    final colors = context.appColors;
    final color = share >= 0.9
        ? colors.negative
        : share >= 0.7
        ? colors.warning
        : context.colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: context.textTheme.bodyMedium),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: share,
              minHeight: 6,
              color: color,
              backgroundColor: context.colorScheme.surfaceContainerHighest,
            ),
          ),
        ],
      ),
    );
  }
}
