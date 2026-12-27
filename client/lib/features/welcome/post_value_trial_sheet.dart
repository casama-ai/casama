import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/router.dart';
import '../billing/billing_screen.dart';
import '../billing/paywall.dart';
import '../settings/name_step.dart';
import 'first_value_gate.dart';
import 'goal_picker_step.dart' show onboardingGoalProvider;
import 'heard_from_step.dart';

String _offerPrefKey(String? scopeId) =>
    'post_value_offer_shown_v1_${scopeId ?? 'default'}';

class _PostValueOfferDone extends Notifier<bool?> {
  @override
  bool? build() {
    if (ref.watch(signedInProvider).value != true) return true;
    final scopeId = ref.watch(currentOrgProvider)?.id;
    if (scopeId == null) return null;
    unawaited(_load(scopeId));
    return null;
  }

  Future<void> _load(String scopeId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted || ref.read(currentOrgProvider)?.id != scopeId || state != null) {
        return;
      }
      state = prefs.getBool(_offerPrefKey(scopeId)) ?? false;
    } catch (_) {
      if (ref.mounted && ref.read(currentOrgProvider)?.id == scopeId && state == null) {
        state = false;
      }
    }
  }

  Future<void> markShown() async {
    state = true;
    final scopeId = ref.read(currentOrgProvider)?.id;
    if (scopeId == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_offerPrefKey(scopeId), true);
  }

  Future<void> resetForDebug() async {
    state = false;
    final scopeId = ref.read(currentOrgProvider)?.id;
    if (scopeId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_offerPrefKey(scopeId));
    } catch (_) {}
  }
}

final _postValueOfferDoneProvider =
    NotifierProvider<_PostValueOfferDone, bool?>(_PostValueOfferDone.new);

/// Tracks whether the first-run paywall already opened in this session so closing it returns the
/// person directly to chat instead of chaining secondary onboarding covers behind it.
class _FirstRunPaywallShownThisSession extends Notifier<bool> {
  @override
  bool build() {
    ref.watch(signedInProvider);
    return false;
  }

  void mark() => state = true;
  void reset() => state = false;
}

final firstRunPaywallShownThisSessionProvider =
    NotifierProvider<_FirstRunPaywallShownThisSession, bool>(
      _FirstRunPaywallShownThisSession.new,
    );

/// Resets the local first-run paywall flags so debug builds can replay onboarding end-to-end.
Future<void> resetPostValueOfferForDebug(WidgetRef ref) async {
  ref.read(firstRunPaywallShownThisSessionProvider.notifier).reset();
  await ref.read(_postValueOfferDoneProvider.notifier).resetForDebug();
}

/// Remote-configurable timing for the first-run Plus trial offer:
/// `after_first_value` (default), `before_chat`, or `off`.
String resolveOnboardingPaywallTiming(Map<String, bool>? flags) {
  if (flags?['onboarding_paywall_off'] == true) return 'off';
  if (flags?['onboarding_paywall_before_chat'] == true) return 'before_chat';
  return 'after_first_value';
}

/// True when the dismissible first-run Plus trial offer should open the real [PaywallScreen]
/// (MONETIZATION-AND-ONBOARDING-PLAN §3.1).
final postValueOfferNeededProvider = Provider<bool>((ref) {
  if (!upsellsAllowed) return false;
  if (!ref.watch(signInFinishedProvider)) return false;
  if (!ref.watch(heardFromFirstRunProvider)) return false;
  if (ref.watch(nameStepNeededProvider) != false) return false;
  if (ref.watch(_postValueOfferDoneProvider) != false) return false;
  final org = ref.watch(currentOrgProvider);
  if (org == null || org.role == OrgRole.member) return false;
  final billing = ref.watch(billingProvider).value;
  if (billing == null ||
      !billing.enabled ||
      billing.unlimited ||
      billing.planCode != 'free') {
    return false;
  }
  final catalog = ref.watch(planCatalogProvider);
  if (!catalog.hasValue || catalog.value?.enabled != true) return false;
  final channels = purchaseChannels(
    platform: ref.watch(platformProvider),
    isWeb: kIsWeb,
    storefront: ref.watch(storefrontProvider).value,
  );
  if (channels.any((c) => c != PurchaseChannel.web)) {
    final products = ref.watch(storeProductsProvider);
    final trials = ref.watch(storeTrialsProvider);
    if ((!products.hasValue && !products.hasError) ||
        (!trials.hasValue && !trials.hasError)) {
      return false;
    }
  }
  final timing = resolveOnboardingPaywallTiming(
    ref.watch(remoteConfigProvider).value?.flags,
  );
  if (timing == 'off') return false;
  if (timing == 'after_first_value' && !ref.watch(firstValueReachedProvider)) {
    return false;
  }
  return true;
});

/// Returns the confirmed default tier trial length in days (Lite yearly/monthly when
/// `lite_tier_enabled`, else Plus monthly), or null when no trial is offered.
int? plusOfferTrialDays(Ref ref) {
  final billing = ref.read(billingProvider).value;
  final catalog = ref.read(planCatalogProvider).value;
  final liteEnabled =
      ref.read(remoteConfigProvider).value?.flags['lite_tier_enabled'] == true;
  final targetTier = liteEnabled ? 'lite' : 'plus';
  final tiers = paywallTiers(catalog?.plans ?? const <Plan>[]);
  final tierObj = tiers.where((t) => t.code == targetTier).firstOrNull;
  final targetPlan = liteEnabled
      ? (tierObj?.planFor(PaywallPeriod.year) ?? tierObj?.planFor(PaywallPeriod.month))
      : tierObj?.planFor(PaywallPeriod.month);
  if (targetPlan == null) return null;
  final channels = purchaseChannels(
    platform: ref.read(platformProvider),
    isWeb: kIsWeb,
    storefront: ref.read(storefrontProvider).value,
  );
  return offeredTrialDays(
    billing: billing,
    plan: targetPlan,
    storeChannel: channels.any((c) => c != PurchaseChannel.web),
    source: ref.read(storeProvider).source,
    products:
        ref.read(storeProductsProvider).value ??
        const <String, StoreProduct>{},
    storeTrials:
        ref.read(storeTrialsProvider).value ?? const <String, int>{},
  );
}

/// Launches the real [PaywallScreen] once on a new Free account's first run (after a brief beat
/// following their first bot reply by default, or right after onboarding when
/// `onboarding_paywall_before_chat` is enabled).
///
/// Opens directly on `routerProvider`'s root navigator rather than inside `_FirstRunSteps` (which
/// sits above `Router`'s navigator), so checkout, celebration, and close work identically to every
/// other paywall entry point and never unmount mid-tap.
class FirstRunPaywallLauncher {
  FirstRunPaywallLauncher(
    this._ref, {
    this.afterValueDelay = const Duration(seconds: 5),
  });

  final Ref _ref;
  final Duration afterValueDelay;
  var _scheduled = false;

  void maybeLaunch({required bool preChatClear}) {
    if (_scheduled || !_ref.mounted || !preChatClear) return;
    if (PaywallState.active) return;
    if (!_ref.read(postValueOfferNeededProvider)) return;
    final timing = resolveOnboardingPaywallTiming(
      _ref.read(remoteConfigProvider).value?.flags,
    );
    if (timing == 'off') return;
    _scheduled = true;
    unawaited(_run(timing));
  }

  Future<void> _run(String timing) async {
    try {
      final delay = timing == 'after_first_value'
          ? afterValueDelay
          : Duration.zero;
      if (delay > Duration.zero) await Future<void>.delayed(delay);
      if (!_ref.mounted || PaywallState.active) return;
      // Never interrupt the user mid-typing or while a second run is already in flight
      // (docs/ONBOARDING-UX-PLAN.md D12): defer cleanly until the next idle completion.
      if (timing == 'after_first_value' &&
          (FirstRunOverlayState.activeRunInFlight ||
              FirstRunOverlayState.composerFocused)) {
        return;
      }
      if (!_ref.read(postValueOfferNeededProvider)) return;
      final navCtx =
          _ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
      if (navCtx == null || !navCtx.mounted) return;
      final trialDays = plusOfferTrialDays(_ref);
      final hasTrial = trialDays != null && trialDays > 0;
      final source = timing == 'before_chat'
          ? 'onboarding_offer'
          : 'post_value_offer';
      final goalId = _ref.read(onboardingGoalProvider);
      FirstRunOverlayState.promptShownThisTurn = true;
      _ref.read(firstRunPaywallShownThisSessionProvider.notifier).mark();
      await _ref.read(_postValueOfferDoneProvider.notifier).markShown();
      if (!_ref.mounted || !navCtx.mounted) return;
      Analytics.log('post_value_trial_offer_shown', {
        'timing': timing,
        'trial_days': trialDays ?? 0,
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
      });
      final liteEnabled =
          _ref.read(remoteConfigProvider).value?.flags['lite_tier_enabled'] == true;
      final upgraded = await openPaywall(
        navCtx,
        source: source,
        tier: liteEnabled ? 'lite' : 'plus',
        goalId: goalId,
      );
      Analytics.log('post_value_trial_offer_action', {
        'action': upgraded
            ? (hasTrial ? 'start_trial' : 'see_plans')
            : 'dismiss',
        'trial_days': trialDays ?? 0,
      });
    } finally {
      _scheduled = false;
    }
  }
}

final firstRunPaywallLauncherProvider = Provider<FirstRunPaywallLauncher>(
  (ref) => FirstRunPaywallLauncher(ref),
);
