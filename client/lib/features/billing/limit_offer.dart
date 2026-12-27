import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/billing.dart';
import '../../core/providers.dart';
import 'billing_screen.dart';
import 'paywall.dart';
import '../../core/distribution.dart' show upsellsAllowed;

/// Limit codes whose card names the next plan (docs/LIMIT-MOMENT-PLAN.md §2A, CONVERSION-V2-PLAN
/// D-702), and the plan limit each one is about.
const limitOfferKeys = {
  'cloud_daily_cap': 'cloud_daily_usd',
  'max_steps': 'max_steps',
  'max_steps_exceeded': 'max_steps',
  'out_of_credits': 'monthly_credits_usd',
  'budget_exceeded': 'monthly_credits_usd',
  'computer_hours_exceeded': 'computer_hours',
  'plan_required': 'monthly_credits_usd',
};

/// What the next plan changes for the limit a run just hit, and what it costs a month.
@immutable
class LimitOffer {
  const LimitOffer({
    required this.tier,
    required this.planCode,
    required this.planName,
    required this.limitKey,
    required this.from,
    required this.to,
    this.price,
    this.priceHasPeriod = false,
    this.trialDays,
  });

  /// The paywall tier to open on (`plus`).
  final String tier;
  final String planCode;
  final String planName;

  /// `cloud_daily_usd` or `max_steps`.
  final String limitKey;
  final num from;
  final num to;

  /// The monthly price as the person would pay it: the store's own price on a store build, the web
  /// label otherwise; null when it can't be said honestly (a store with no product for the plan).
  final String? price;

  /// The web label already says the period (`$15 / month`); a store price (`$14.99`) doesn't.
  final bool priceHasPeriod;

  /// Free-trial days this person gets on the plan where they would buy it, or null
  /// (PLUS-TRIAL-PLAN): the card then says "Try Plus free for 3 days".
  final int? trialDays;

  bool get daily => limitKey == 'cloud_daily_usd';
}

/// The plan offered for [code], or null when the card should stay as it was: not a limit with an
/// offer, not a server that sells plans, not someone who can buy (members), the plans or the
/// person's billing not loaded, or no plan above theirs that raises this limit.
LimitOffer? limitOfferFor(WidgetRef ref, String code) {
  final key = limitOfferKeys[code];
  if (key == null || !upsellsAllowed) return null;
  final billing = ref.watch(billingProvider).value;
  if (billing == null || !billing.enabled || billing.unlimited) return null;
  // A store test purchase (D-512): any plan bought with that account is also a test purchase and
  // keeps the same tester limits, so offering one would promise a limit it never gets.
  if (billing.sandbox == true) return null;
  final org = ref.watch(currentOrgProvider);
  if (org == null || org.role == OrgRole.member) return null;
  final catalog = ref.watch(planCatalogProvider).value;
  if (catalog == null || !catalog.enabled) return null;

  final tiers = paywallTiers(catalog.plans);
  if (tiers.isEmpty) return null;
  final current = tiers.indexWhere(
    (t) => t.code == paywallTierOf(billing.planCode),
  );
  // Computer hours require Plus or higher (Lite has 0 computer hours, D-702).
  final PaywallTier? next = code == 'computer_hours_exceeded'
      ? tiers.where((t) {
          final hrs = t.planFor(PaywallPeriod.month)?.limits['computer_hours'] ??
              t.planFor(PaywallPeriod.year)?.limits['computer_hours'] ??
              0;
          final curHrs = billing.limits['computer_hours'] ?? 0;
          return hrs > curHrs;
        }).firstOrNull
      : current < 0
      ? tiers
            .where((t) => t.code == defaultPaywallTier(tiers, billing.planCode))
            .firstOrNull
      : current + 1 < tiers.length
      ? tiers[current + 1]
      : null;
  final plan = next?.planFor(PaywallPeriod.month) ?? next?.planFor(PaywallPeriod.year);
  if (next == null || plan == null) {
    return null;
  }

  final from = billing.limits[key] ?? 0;
  final to = plan.limits[key];
  if (to == null || (code != 'plan_required' && to <= from)) return null;
  final price = _monthlyPrice(ref, plan);
  final channels = purchaseChannels(
    platform: ref.watch(platformProvider),
    isWeb: kIsWeb,
    storefront: ref.watch(storefrontProvider).value,
  );
  final trialDays = offeredTrialDays(
    billing: billing,
    plan: plan,
    storeChannel: channels.any((c) => c != PurchaseChannel.web),
    source: ref.watch(storeProvider).source,
    products: ref.watch(storeProductsProvider).value ?? const <String, StoreProduct>{},
    storeTrials: ref.watch(storeTrialsProvider).value ?? const <String, int>{},
  );

  return LimitOffer(
    tier: next.code,
    planCode: plan.code,
    planName: plan.name,
    limitKey: key,
    from: from,
    to: to,
    price: price?.$1,
    priceHasPeriod: price?.$2 ?? false,
    trialDays: trialDays,
  );
}

/// Whether [limitOfferFor] may still change its answer for [code]: the billing summary or the
/// plan catalog hasn't loaded yet. The card waits for this before it logs what it showed.
bool limitOfferPending(WidgetRef ref, String code) {
  if (!upsellsAllowed || !limitOfferKeys.containsKey(code)) return false;
  bool waiting(AsyncValue<Object?> v) => !v.hasValue && !v.hasError;
  return waiting(ref.watch(billingProvider)) ||
      waiting(ref.watch(planCatalogProvider));
}

/// The paywall's own rule (D-248, App Store 3.1.1): in a store, the store's price; where web checkout
/// is offered, the web label; in a store with no web checkout and no product for the plan, nothing.
/// The price, and whether it already names the period.
(String, bool)? _monthlyPrice(WidgetRef ref, Plan plan) {
  final channels = purchaseChannels(
    platform: ref.watch(platformProvider),
    isWeb: kIsWeb,
    storefront: ref.watch(storefrontProvider).value,
  );
  final source = ref.watch(storeProvider).source;
  final storeChannel = channels.any((c) => c != PurchaseChannel.web);
  if (storeChannel && source != null) {
    final products =
        ref.watch(storeProductsProvider).value ??
        const <String, StoreProduct>{};
    final product = products[plan.storeProductIds[source]];
    if (product != null) return (product.price, false);
    if (!channels.contains(PurchaseChannel.web)) return null;
  }
  final label = plan.priceLabel;
  return label == null ? null : (label, true);
}
