import 'package:casama_sdk/casama_sdk.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/number_format.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';
import '../ui/admin_ui.dart';

/// Who costs what (docs/ADMIN-VISIBILITY-PLAN.md §4 item 2): cost per person who chatted in the
/// period, and per plan what its workspaces cost against what they paid.
class CostInsightsCard extends StatelessWidget {
  const CostInsightsCard({super.key, required this.insights});

  final AdminCostInsights insights;

  @override
  Widget build(BuildContext context) {
    final locale = context.l10n.localeName;
    final muted = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    final perUser = insights.costPerActiveUserUsd;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: AppCard(
        key: const Key('costInsights'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Who costs what',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpace.sm),
            AdminKeyValue(
              label: 'People who chatted',
              value: Text(insights.activeUsers.humanizedCount(locale)),
            ),
            AdminKeyValue(
              label: 'Cost per person who chatted',
              value: Text(
                perUser == null ? '–' : formatUsdFine(perUser, locale),
                key: const Key('costPerActiveUser'),
              ),
            ),
            if (insights.plans.isNotEmpty) ...[
              const Divider(height: AppSpace.lg),
              Text(
                'Margin by plan: what workspaces paid (after fees) minus what they cost',
                style: muted,
              ),
              const SizedBox(height: AppSpace.xs),
              for (final p in insights.plans)
                AdminKeyValue(
                  key: Key('costMargin-${p.planCode}'),
                  label: p.planCode,
                  value: Text(
                    '${formatUsd(p.netRevenueUsd, locale)} − ${formatUsd(p.costUsd, locale)} = '
                    '${formatUsd(p.marginUsd, locale)}',
                    style: TextStyle(
                      color: p.marginUsd < 0
                          ? adminToneColor(context, AdminTone.negative)
                          : null,
                      fontFeatures: AppText.tabular,
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
