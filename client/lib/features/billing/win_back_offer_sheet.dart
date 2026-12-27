import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import 'billing_screen.dart';
import 'paywall.dart';

const _kWinBackCooldown = Duration(days: 7);
const _kWinBackMaxLifetime = 2;

String _winBackLastKey(String orgId) => 'win_back_last_ms_v1_$orgId';
String _winBackCountKey(String orgId) => 'win_back_count_v1_$orgId';

/// Shows the calm non-subscription 1-year pass / sale win-back offer after a Free user dismisses
/// the regular paywall (CONVERSION-V2-PLAN D-702). Respects Remote Config, 7-day cooldown, and
/// max-2 lifetime cap so it never nags.
Future<bool> maybeShowWinBackOffer(
  BuildContext context, {
  required String source,
}) async {
  if (!upsellsAllowed || source == 'win_back' || PaywallState.active) return false;
  if (!context.mounted) return false;
  final container = ProviderScope.containerOf(context, listen: false);
  final flags = container.read(remoteConfigProvider).value?.flags;
  if (flags?['paywall_dismiss_offer_enabled'] == false) return false;
  final org = container.read(currentOrgProvider);
  if (org == null || org.role == OrgRole.member) return false;
  final billing = container.read(billingProvider).value;
  if (billing == null || !billing.enabled || billing.unlimited || billing.planCode != 'free') {
    return false;
  }
  final catalog = container.read(planCatalogProvider).value;
  if (catalog == null || !catalog.enabled) return false;
  final offer = winBackOfferPlan(catalog.plans, tier: 'lite');
  if (offer == null) return false;

  final channels = purchaseChannels(
    platform: container.read(platformProvider),
    isWeb: kIsWeb,
    storefront: container.read(storefrontProvider).value,
  );
  final storeChannel = channels.any((c) => c != PurchaseChannel.web);
  final storeSource = container.read(storeProvider).source;
  final products = container.read(storeProductsProvider).value ?? const <String, StoreProduct>{};
  final storeProduct = storeChannel && storeSource != null
      ? products[offer.storeProductIds[storeSource]]
      : null;
  final canWeb = channels.contains(PurchaseChannel.web) && offer.web;
  if (storeProduct == null && !canWeb) return false;

  final prefs = await SharedPreferences.getInstance();
  final count = prefs.getInt(_winBackCountKey(org.id)) ?? 0;
  if (count >= _kWinBackMaxLifetime) return false;
  final lastMs = prefs.getInt(_winBackLastKey(org.id));
  if (lastMs != null &&
      DateTime.now().millisecondsSinceEpoch - lastMs < _kWinBackCooldown.inMilliseconds) {
    return false;
  }
  await prefs.setInt(_winBackLastKey(org.id), DateTime.now().millisecondsSinceEpoch);
  await prefs.setInt(_winBackCountKey(org.id), count + 1);
  if (!context.mounted) return false;

  final currency = storeProduct?.currencyCode ?? offer.priceCurrency ?? 'USD';
  final priceText =
      storeProduct?.price ??
      (offer.priceAmount != null
          ? offer.priceAmount!.toDouble().humanizedCurrency(
              context.l10n.localeName,
              currency,
              decimalDigits:
                  isZeroDecimalCurrency(currency) ||
                      offer.priceAmount!.toDouble() ==
                          offer.priceAmount!.toDouble().roundToDouble()
                  ? 0
                  : 2,
            )
          : (offer.priceLabel?.split(' / ').first.trim() ?? '\$19.99'));
  final isPrepaid = paywallOfferKindOf(offer.code) == 'prepaid_1time';

  Analytics.log('win_back_offer_shown', {
    'offer_plan': offer.code,
    'source': source,
    'price_currency': currency,
  });

  final bought = await showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => _WinBackOfferSheet(
      orgId: org.id,
      plan: offer,
      storeProduct: storeProduct,
      storeSource: storeSource,
      priceText: priceText,
      currency: currency,
      isPrepaid: isPrepaid,
    ),
  );
  return bought == true;
}

class _WinBackOfferSheet extends ConsumerStatefulWidget {
  const _WinBackOfferSheet({
    required this.orgId,
    required this.plan,
    required this.storeProduct,
    required this.storeSource,
    required this.priceText,
    required this.currency,
    required this.isPrepaid,
  });

  final String orgId;
  final Plan plan;
  final StoreProduct? storeProduct;
  final String? storeSource;
  final String priceText;
  final String currency;
  final bool isPrepaid;

  @override
  ConsumerState<_WinBackOfferSheet> createState() => _WinBackOfferSheetState();
}

class _WinBackOfferSheetState extends ConsumerState<_WinBackOfferSheet> {
  var _busy = false;
  var _acted = false;

  @override
  void dispose() {
    if (!_acted) {
      Analytics.log('win_back_offer_action', {
        'action': 'dismiss',
        'offer_plan': widget.plan.code,
        'reason': 'sheet_closed',
      });
    }
    super.dispose();
  }

  Future<void> _buy() async {
    if (_busy) return;
    setState(() => _busy = true);
    _acted = true;
    final offerKind = paywallOfferKindOf(widget.plan.code);
    Analytics.log('win_back_offer_action', {
      'action': 'buy',
      'offer_plan': widget.plan.code,
      'reason': 'accepted',
    });
    final productId = widget.storeProduct?.id ?? widget.plan.code;
    final store = widget.storeProduct != null ? (widget.storeSource ?? 'store') : 'dodo';
    unawaited(
      Analytics.capture('purchase_started', properties: {
        'store': store,
        'kind': 'subscription',
        'product_id': productId,
        'tier': paywallTierOf(widget.plan.code),
        'offer_kind': offerKind,
        'source': 'win_back',
        'price_currency': widget.currency,
        'localized': widget.currency != 'USD',
      }),
    );
    unawaited(
      ref.read(backendProvider).recordFunnelEvent(
        event: RecordFunnelEventRequestEventEnum.purchaseStarted,
        orgId: widget.orgId,
        source: 'win_back',
        detail: productId,
      ),
    );
    try {
      if (widget.storeProduct != null) {
        await ref.read(storeProvider).buy(widget.storeProduct!, orgId: widget.orgId);
      } else {
        final url = await ref.read(backendProvider).checkoutUrl(
              widget.orgId,
              planCode: widget.plan.code,
            );
        if (url != null) await ref.read(openUrlProvider)(url);
      }
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        showError(context, '$e');
      }
    }
  }

  void _keepFree() {
    _acted = true;
    Analytics.log('win_back_offer_action', {
      'action': 'dismiss',
      'offer_plan': widget.plan.code,
      'reason': 'keep_free',
    });
    Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.xs, AppSpace.lg, AppSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  widget.isPrepaid ? 'ONE-TIME PASS · NO AUTO-RENEWAL' : 'SPECIAL ANNUAL OFFER',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              widget.isPrepaid ? 'Prefer no subscription?' : 'Unlock a full year of Casama Lite',
              style: context.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              widget.isPrepaid
                  ? 'Pay once for 1 full year of Casama Lite — AI chat, image editing, pages, slides, and connected apps. No recurring billing.'
                  : 'Get 1 full year of Casama Lite at our best annual rate — AI chat, image editing, pages, slides, and connected apps.',
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: AppSpace.md),
            FilledButton.icon(
              key: const Key('winBackBuy'),
              onPressed: _busy ? null : _buy,
              icon: _busy
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(LucideIcons.sparkles, size: 18),
              label: Text(
                widget.isPrepaid
                    ? 'Get 1-Year Pass — ${widget.priceText}'
                    : 'Get Casama Lite — ${widget.priceText}',
              ),
            ),
            const SizedBox(height: AppSpace.xs),
            TextButton(
              key: const Key('winBackKeepFree'),
              onPressed: _busy ? null : _keepFree,
              child: const Text('Keep Free (refills daily)'),
            ),
          ],
        ),
      ),
    );
  }
}
