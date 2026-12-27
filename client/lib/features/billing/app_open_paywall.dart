import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/billing.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/router.dart';
import '../welcome/first_value_gate.dart';
import '../welcome/post_value_trial_sheet.dart';
import 'billing_screen.dart';
import 'paywall.dart';

const _kDefaultCooldownHours = 24;

String _appOpenLastMsKey(String orgId) => 'app_open_paywall_last_ms_v1_$orgId';

/// Frequency-capped Session 2+ `app_open` paywall launcher (CONVERSION-V2-PLAN D-702).
/// Matches the Stackwares winning pattern (RealWrite / NexBot / Orly / Baeble) without ever
/// interrupting Session 1 onboarding, active runs, or composer typing.
class AppOpenPaywallLauncher {
  AppOpenPaywallLauncher(this._ref);

  final Ref _ref;
  var _inFlight = false;

  void maybeLaunch({required bool clear}) {
    if (_inFlight || !_ref.mounted || !clear) return;
    if (!upsellsAllowed || PaywallState.active) return;
    if (FirstRunOverlayState.covered ||
        FirstRunOverlayState.activeRunInFlight ||
        FirstRunOverlayState.composerFocused ||
        FirstRunOverlayState.promptShownThisTurn) {
      return;
    }
    if (_ref.read(firstRunPaywallShownThisSessionProvider)) return;
    // Only launch starting Session 2+ (after first value was reached in a prior session).
    if (!_ref.read(firstValueReachedProvider)) return;
    final flags = _ref.read(remoteConfigProvider).value?.flags;
    final liteEnabled = flags?['lite_tier_enabled'] == true;
    final enabled = flags?['paywall_show_on_app_open'] ?? liteEnabled;
    if (!enabled) return;

    final org = _ref.read(currentOrgProvider);
    if (org == null || org.role == OrgRole.member) return;
    final billing = _ref.read(billingProvider).value;
    if (billing == null || !billing.enabled || billing.unlimited || billing.planCode != 'free') {
      return;
    }
    final catalog = _ref.read(planCatalogProvider).value;
    if (catalog == null || !catalog.enabled) return;

    final channels = purchaseChannels(
      platform: _ref.read(platformProvider),
      isWeb: kIsWeb,
      storefront: _ref.read(storefrontProvider).value,
    );
    if (channels.any((c) => c != PurchaseChannel.web)) {
      final products = _ref.read(storeProductsProvider);
      if (!products.hasValue || (products.value?.isEmpty ?? true)) return;
    }

    _inFlight = true;
    unawaited(_run(org.id));
  }

  Future<void> _run(String orgId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!_ref.mounted || PaywallState.active) return;
      final lastMs = prefs.getInt(_appOpenLastMsKey(orgId));
      final cooldownMs = const Duration(hours: _kDefaultCooldownHours).inMilliseconds;
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      if (lastMs != null && nowMs - lastMs < cooldownMs) return;

      final navCtx = _ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
      if (navCtx == null || !navCtx.mounted) return;
      if (FirstRunOverlayState.activeRunInFlight || FirstRunOverlayState.composerFocused) return;

      await prefs.setInt(_appOpenLastMsKey(orgId), nowMs);
      FirstRunOverlayState.promptShownThisTurn = true;
      if (!navCtx.mounted) return;
      await openPaywall(navCtx, source: 'app_open');
    } finally {
      _inFlight = false;
    }
  }
}

final appOpenPaywallLauncherProvider = Provider<AppOpenPaywallLauncher>(
  (ref) => AppOpenPaywallLauncher(ref),
);
