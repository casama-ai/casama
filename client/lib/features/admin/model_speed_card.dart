import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import '../../ui/motion.dart';
import 'ui/admin_ui.dart';

/// Chat model speed (FAST-BOTS-PLAN Phase 1): null when the server has no speed report (an older
/// server), so the card stays hidden.
final adminModelSpeedProvider = FutureProvider.autoDispose<ModelSpeed?>(
  (ref) => ref
      .watch(backendProvider)
      .adminModelSpeed()
      .then<ModelSpeed?>((s) => s, onError: (_) => null),
);

String _ms(int? ms) => ms == null
    ? '–'
    : ms >= 1000
    ? '${(ms / 1000).toStringAsFixed(1)}s'
    : '${ms}ms';

/// Green under half the slow line, amber up to it, red past it.
AdminTone _tone(int? ms, int slowMs) => ms == null
    ? AdminTone.neutral
    : ms > slowMs
    ? AdminTone.negative
    : ms > slowMs / 2
    ? AdminTone.warning
    : AdminTone.positive;

/// How fast chat replies start on the server's model key: time to first token and model step time
/// over the last hour and day, the prompt cache share, each serving host, and hosts the provider
/// guard is skipping because they were slow.
class ModelSpeedCard extends ConsumerWidget {
  const ModelSpeedCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ShowHide(child: _card(context, ref));

  Widget? _card(BuildContext context, WidgetRef ref) {
    final s = ref.watch(adminModelSpeedProvider).value;
    if (s == null) return null;
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final hour = s.hour;
    final day = s.day;
    final tone = _tone(hour.ttftP50Ms, s.slowMs);
    final muted = context.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
      fontFeatures: AppText.tabular,
    );
    final label = context.textTheme.labelMedium?.copyWith(
      color: scheme.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    );
    final cache = hour.cacheHitRate;
    return Column(
      key: const Key('modelSpeedCard'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.adminSpeedTitle),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hour.calls == 0)
                FormNote(
                  l10n.adminSpeedNoCalls,
                  key: const Key('modelSpeedNoCalls'),
                  icon: LucideIcons.hourglass,
                )
              else ...[
                Row(
                  children: [
                    Icon(
                      LucideIcons.gauge,
                      size: 18,
                      color: adminToneColor(context, tone),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Text(
                        l10n.adminSpeedFirstToken(
                          _ms(hour.ttftP50Ms),
                          _ms(hour.ttftP90Ms),
                        ),
                        key: const Key('modelSpeedFirstToken'),
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontFeatures: AppText.tabular,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.xs),
                Wrap(
                  spacing: AppSpace.md,
                  runSpacing: AppSpace.xs,
                  children: [
                    Text(l10n.adminSpeedLastHour(hour.calls), style: muted),
                    Text(
                      l10n.adminSpeedModel(
                        _ms(hour.modelP50Ms),
                        _ms(hour.modelP90Ms),
                      ),
                      style: muted,
                    ),
                    if (cache != null)
                      Text(
                        l10n.adminSpeedCache((cache * 100).round()),
                        style: muted,
                      ),
                    Text(l10n.adminSpeedSlowAt(_ms(s.slowMs)), style: muted),
                  ],
                ),
              ],
              if (day.calls > 0) ...[
                const SizedBox(height: AppSpace.xs),
                Text(
                  l10n.adminSpeedDay(
                    _ms(day.ttftP50Ms),
                    _ms(day.ttftP90Ms),
                    day.calls,
                  ),
                  key: const Key('modelSpeedDay'),
                  style: muted,
                ),
              ],
              if (s.providers.isNotEmpty) ...[
                const SizedBox(height: AppSpace.md),
                Divider(height: 1, color: colors.hairline),
                const SizedBox(height: AppSpace.md),
                Text(l10n.adminSpeedHosts, style: label),
                for (final p in s.providers)
                  _HostRow(host: p, slowMs: s.slowMs),
              ],
              if (s.ignored.isNotEmpty) ...[
                const SizedBox(height: AppSpace.md),
                Text(l10n.adminSpeedSkipped, style: label),
                const SizedBox(height: AppSpace.xs),
                for (final i in s.ignored)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.xxs),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          LucideIcons.circleSlash,
                          size: 14,
                          color: colors.warning,
                        ),
                        const SizedBox(width: AppSpace.xs),
                        Expanded(
                          child: Text(
                            i.strikes >= 3
                                ? l10n.adminSpeedSkipDay(
                                    i.provider,
                                    _ms(i.p50TtftMs),
                                    i.windowCalls,
                                  )
                                : l10n.adminSpeedSkip(
                                    i.provider,
                                    _ms(i.p50TtftMs),
                                    i.windowCalls,
                                    TimeOfDay.fromDateTime(
                                      DateTime.parse(i.until).toLocal(),
                                    ).format(context),
                                  ),
                            key: Key('modelSpeedSkip-${i.provider}'),
                            style: context.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpace.lg),
      ],
    );
  }
}

/// One serving host: its median time to first token over the hour and the day, with call counts.
class _HostRow extends StatelessWidget {
  const _HostRow({required this.host, required this.slowMs});
  final ModelSpeedProvidersInner host;
  final int slowMs;

  @override
  Widget build(BuildContext context) {
    final tone = _tone(host.ttftP501hMs ?? host.ttftP501dMs, slowMs);
    return Padding(
      key: Key('modelSpeedHost-${host.slug}'),
      padding: const EdgeInsets.only(top: AppSpace.xs),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: adminToneColor(context, tone),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Text(
              host.provider,
              style: context.textTheme.bodyMedium,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: AppSpace.sm),
          Text(
            context.l10n.adminSpeedHost(
              _ms(host.ttftP501hMs),
              host.calls1h,
              _ms(host.ttftP501dMs),
              host.calls1d,
            ),
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontFeatures: AppText.tabular,
            ),
          ),
        ],
      ),
    );
  }
}
