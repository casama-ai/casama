import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import 'billing_screen.dart';
import 'paywall.dart';

/// Calm header pill for active Free users (MONETIZATION-AND-ONBOARDING-PLAN §4.1).
///
/// Hidden on paid/comp plans, Setapp (`!upsellsAllowed`), non-admin members, and empty chats
/// before the user has sent their first message. Turns amber when >= 75% of the daily cloud cap
/// is used.
class UsageTrialPill extends ConsumerWidget {
  const UsageTrialPill({
    super.key,
    required this.hasMessages,
    this.compact = false,
  });

  final bool hasMessages;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!upsellsAllowed || !hasMessages) return const SizedBox.shrink();
    final billing = ref.watch(billingProvider).value;
    if (billing == null ||
        !billing.enabled ||
        billing.unlimited ||
        billing.planCode != 'free') {
      return const SizedBox.shrink();
    }
    final org = ref.watch(currentOrgProvider);
    if (org == null || org.role == OrgRole.member) {
      return const SizedBox.shrink();
    }

    final catalog = ref.watch(planCatalogProvider).value;
    if (catalog == null || !catalog.enabled) return const SizedBox.shrink();
    final tiers = paywallTiers(catalog.plans);
    final plusPlan = tiers
        .where((t) => t.code == 'plus')
        .firstOrNull
        ?.planFor(PaywallPeriod.month);
    final channels = purchaseChannels(
      platform: ref.watch(platformProvider),
      isWeb: kIsWeb,
      storefront: ref.watch(storefrontProvider).value,
    );
    final trialDays = plusPlan == null
        ? null
        : offeredTrialDays(
            billing: billing,
            plan: plusPlan,
            storeChannel: channels.any((c) => c != PurchaseChannel.web),
            source: ref.watch(storeProvider).source,
            products:
                ref.watch(storeProductsProvider).value ??
                const <String, StoreProduct>{},
            storeTrials:
                ref.watch(storeTrialsProvider).value ?? const <String, int>{},
          );
    final hasTrial = trialDays != null && trialDays > 0;

    final daily = billing.daily;
    final cap = daily?.capUsd.toDouble() ?? 0;
    final used = daily?.usedUsd.toDouble() ?? 0;
    final pct = cap > 0 ? ((used / cap) * 100).clamp(0, 100).round() : 0;
    final nearCap = cap > 0 && pct >= 75;

    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final accent = nearCap ? context.appColors.warning : scheme.primary;
    final label = nearCap && !compact
        ? (hasTrial
              ? l10n.usagePillNearCap(pct)
              : l10n.usagePillNearCapNoTrial(pct))
        : (hasTrial ? l10n.usagePillTryPlus : l10n.usagePillUpgrade);

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 4),
      child: Material(
        key: const Key('usageTrialPill'),
        color: accent.withValues(alpha: nearCap ? 0.16 : 0.10),
        shape: StadiumBorder(
          side: BorderSide(
            color: accent.withValues(alpha: nearCap ? 0.45 : 0.25),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Haptic.select();
            Analytics.log('usage_pill_tapped', {
              'daily_pct': pct,
              'trial_days': trialDays ?? 0,
            });
            unawaited(openPaywall(context, source: 'usage_pill', tier: 'plus'));
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  nearCap ? LucideIcons.gauge : LucideIcons.sparkles,
                  size: 13,
                  color: accent,
                ),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    fontFeatures: AppText.tabular,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
