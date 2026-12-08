import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart' show SchedulerPhase;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/analytics.dart';
import '../../core/date_format.dart';
import '../../core/billing.dart';
import '../../core/haptics.dart';
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/outside_shell.dart';
import '../../ui/celebration.dart';
import '../../ui/effects.dart';
import '../../ui/form_sheet.dart';
import '../../ui/glow_button.dart';
import '../../ui/mascot.dart';
import '../../ui/painted_cover.dart';
import 'billing_screen.dart';
import 'plan_change_sheet.dart';
import 'purchase_terms.dart';
import '../testimonials/testimonials.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import 'setapp_membership.dart' show showSetappLimitNotice;

/// Tracks whether a [PaywallScreen] is currently mounted so first-run overlays and post-reply
/// prompts never stack on top of it.
class PaywallState {
  PaywallState._();

  static final isOpen = ValueNotifier<bool>(false);
  static var _openCount = 0;

  /// Synchronous read reflecting mounted [PaywallScreen] instances immediately.
  static bool get active => _openCount > 0;

  static void _sync() {
    final next = _openCount > 0;
    if (isOpen.value == next) return;
    final phase = WidgetsBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final current = _openCount > 0;
        if (isOpen.value != current) isOpen.value = current;
      });
    } else {
      isOpen.value = next;
    }
  }

  static void _enter() {
    _openCount++;
    _sync();
  }

  static void _exit() {
    if (_openCount > 0) _openCount--;
    _sync();
  }
}

NavigatorState _rootNavigatorOf(BuildContext context) {
  final ancestor = Navigator.maybeOf(context, rootNavigator: true);
  if (ancestor != null) return ancestor;
  // Callers using router.routerDelegate.navigatorKey.currentContext pass the Navigator's own
  // BuildContext, which findAncestorStateOfType skips unless we read its StatefulElement state.
  if (context is StatefulElement && context.state is NavigatorState) {
    return context.state as NavigatorState;
  }
  return Navigator.of(context, rootNavigator: true);
}

/// Opens the paywall over everything on screen, sheets and dialogs included, so it is never hidden
/// under the sheet that hit the limit. Closing it goes back to exactly where the person was (the
/// half-filled New bot sheet, say), ready to try again after upgrading. Returns true when the
/// workspace moved to a paid plan while it was open.
Future<bool> openPaywall(
  BuildContext context, {
  String? reason,
  String source = 'limit',
  String? tier,
  String? goalId,
}) async {
  // Setapp's rules forbid our own paywall: say what to do on a limit instead (docs/SETAPP-PLAN.md).
  if (!upsellsAllowed) {
    await showSetappLimitNotice(context, reason: reason, source: source);
    return false;
  }
  // Never stack two fullscreen paywalls on top of each other from a rapid double-tap.
  if (PaywallState.active) return false;
  final upgraded = await _rootNavigatorOf(context).push<bool>(
    MaterialPageRoute(
      fullscreenDialog: true,
      // Over the whole app, so it keeps clear of a folding phone's strip and fold itself (D-411).
      builder: (_) => OutsideShell(
        child: PaywallScreen(
          reason: reason,
          source: source,
          tier: tier,
          goalId: goalId,
        ),
      ),
    ),
  );
  return upgraded == true;
}

/// How often a plan bills. Weekly (D-432) is priced high on purpose: it anchors monthly and yearly.
enum PaywallPeriod { week, month, year }

PaywallPeriod? paywallPeriodOf(Plan p) => switch (p.interval.value) {
  'week' => PaywallPeriod.week,
  'month' => PaywallPeriod.month,
  'year' => PaywallPeriod.year,
  _ => null,
};

/// One paid tier: its weekly, monthly and yearly plans (`pro_weekly`, `pro`, `pro_yearly`), any of
/// which may be missing.
class PaywallTier {
  const PaywallTier(this.code, {this.monthly, this.yearly, this.weekly});
  final String code;
  final Plan? monthly;
  final Plan? yearly;
  final Plan? weekly;

  String get name => (monthly ?? yearly ?? weekly)!.name;

  Iterable<Plan> get plans => [?weekly, ?monthly, ?yearly];

  /// The plan this tier sells for [period], else the closest one it has.
  Plan? planFor(PaywallPeriod period) => switch (period) {
    PaywallPeriod.week => weekly ?? monthly ?? yearly,
    PaywallPeriod.month => monthly ?? yearly ?? weekly,
    PaywallPeriod.year => yearly ?? monthly ?? weekly,
  };

  /// The plan the server opens the paywall on, when it is one of this tier's (D-332).
  Plan? get serverDefault => plans.where((p) => p.paywallDefault == true).firstOrNull;
}

/// The paid plans grouped into tiers by base code (`x`, `x_weekly` and `x_yearly` share one), in
/// catalog order.
List<PaywallTier> paywallTiers(Iterable<Plan> plans) {
  final order = <String>[];
  final by = {for (final p in PaywallPeriod.values) p: <String, Plan>{}};
  for (final p in plans) {
    final period = paywallPeriodOf(p);
    if (period == null) continue;
    final code = paywallTierOf(p.code);
    if (!order.contains(code)) order.add(code);
    by[period]![code] = p;
  }
  return [
    for (final c in order)
      PaywallTier(
        c,
        weekly: by[PaywallPeriod.week]![c],
        monthly: by[PaywallPeriod.month]![c],
        yearly: by[PaywallPeriod.year]![c],
      ),
  ];
}

String paywallTierOf(String planCode) {
  for (final suffix in const ['_yearly', '_weekly']) {
    if (planCode.endsWith(suffix)) return planCode.substring(0, planCode.length - suffix.length);
  }
  return planCode;
}

/// The billing periods the paywall can offer, shortest first: those at least one tier sells.
List<PaywallPeriod> paywallPeriods(List<PaywallTier> tiers) => [
  for (final p in PaywallPeriod.values)
    if (tiers.any((t) => switch (p) {
      PaywallPeriod.week => t.weekly != null,
      PaywallPeriod.month => t.monthly != null,
      PaywallPeriod.year => t.yearly != null,
    }))
      p,
];

/// The tier the paywall opens on: the one just above the current plan. From Free, the tier of the
/// plan the server marks as the paywall's default (D-332), else Plus (the cheapest).
String? defaultPaywallTier(List<PaywallTier> tiers, String? currentPlan) {
  if (tiers.isEmpty) return null;
  final i = currentPlan == null ? -1 : tiers.indexWhere((t) => t.code == paywallTierOf(currentPlan));
  if (i < 0) {
    return (tiers.where((t) => t.serverDefault != null).firstOrNull ??
            tiers.where((t) => t.code == 'plus').firstOrNull ??
            tiers.first)
        .code;
  }
  return tiers[math.min(i + 1, tiers.length - 1)].code;
}

/// Whether the paywall opens on yearly: when the server's default plan is a yearly one (D-332).
/// Monthly otherwise, the smallest number up front.
bool defaultPaywallYearly(List<PaywallTier> tiers) => defaultPaywallPeriod(tiers) == PaywallPeriod.year;

/// The period the paywall opens on: the server's default plan's (D-332), else monthly. Never
/// weekly unless the server says so: weekly is there to be compared against (D-432).
PaywallPeriod defaultPaywallPeriod(List<PaywallTier> tiers) =>
    tiers.map((t) => t.serverDefault).nonNulls.firstOrNull?.let(paywallPeriodOf) ?? PaywallPeriod.month;

/// The tiers marked "Most popular": the ones the server marks (D-332). A server from before the
/// marks existed badges Pro.
Set<String> popularPaywallTiers(List<PaywallTier> tiers) {
  if (tiers.length < 2) return const {};
  final marked = tiers.expand((t) => t.plans).any((p) => p.paywallPopular != null);
  if (!marked) return tiers.any((t) => t.code == 'pro') ? const {'pro'} : const {};
  return {for (final t in tiers) if (t.plans.any((p) => p.paywallPopular == true)) t.code};
}

/// Casama's paid plans, sold with the mascots: who you get, what they can do, a tier and a billing
/// period to pick, and one button (D-236, D-244).
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({
    super.key,
    this.reason,
    this.source = 'limit',
    this.tier,
    this.goalId,
  });

  /// Why it opened, in the server's words ("Your plan allows 2 bots."). Shown as a small pill.
  final String? reason;
  final String source;

  /// The tier to open on (`pro` from the "Upgrade to Pro" banner), instead of the default one.
  final String? tier;

  /// Optional goal picked during onboarding (`morning_inbox`, `web_research`, `build_automate`,
  /// `personal_assistant`) to personalize the first-run hero (docs/ONBOARDING-UX-PLAN.md D12).
  final String? goalId;

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen>
    with WidgetsBindingObserver {
  late String? _tier = widget.tier;
  // Null until the person picks a period: then the server's default plan decides (D-332).
  PaywallPeriod? _pickedPeriod;
  var _busy = false;
  var _viewLogged = false;
  var _unavailableLogged = false;
  var _interacted = false;
  var _upgraded = false;
  int _lastTrialDays = 0;
  String? _startPlan;

  @override
  void initState() {
    super.initState();
    PaywallState._enter();
    WidgetsBinding.instance.addObserver(this);
    // Store purchases and restores are verified by the server as they arrive.
    ref.read(purchaseVerifierProvider);
    _startPlan = ref.read(billingProvider).value?.planCode;
    // A store that failed to list its products last time gets another try (D-248). Only where
    // there is a store (the web has none, so its list is always empty), and after this frame:
    // invalidating while the route builds throws in debug.
    final listed = ref.read(storeProductsProvider);
    if (ref.read(storeProvider).source != null &&
        (listed.hasError || (listed.value?.isEmpty ?? false))) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.invalidate(storeProductsProvider);
      });
    }
  }

  @override
  void dispose() {
    if (!_upgraded && _viewLogged) {
      unawaited(
        Analytics.capture(
          'paywall_dismiss',
          properties: {
            'source': widget.source,
            'interacted': _interacted,
            'trial_days': _lastTrialDays,
          },
        ),
      );
    }
    PaywallState._exit();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Back from web checkout in the browser: look again, so a finished checkout shows right away.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) ref.invalidate(billingProvider);
  }

  String get _orgId => ref.read(currentOrgProvider)!.id;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    await runGuarded(context, action);
    if (mounted) setState(() => _busy = false);
  }

  void _close() => Navigator.of(context).pop(false);

  // First-time Free -> Paid web checkouts go straight to Dodo checkout (CONVERSION-FUNNEL-PLAN §5.3)
  // so there is no extra confirmation round-trip before the checkout page; existing web subscribers
  // still see the proration preview and app-lock confirmation sheet (D-540).
  Future<void> _web(Plan p, {required bool existingSub}) => _run(() async {
    if (existingSub) {
      final outcome = await showPlanChangeSheet(
        context,
        ref,
        orgId: _orgId,
        planCode: p.code,
        planName: p.name,
      );
      if (outcome == PlanChangeOutcome.cancelled) return;
      _trackPurchaseStarted(store: 'dodo', productId: p.code);
      if (outcome == PlanChangeOutcome.changed) ref.invalidate(billingProvider);
      return;
    }
    _trackPurchaseStarted(store: 'dodo', productId: p.code);
    final url = await ref.read(backendProvider).checkoutUrl(_orgId, planCode: p.code);
    if (url != null) {
      await ref.read(openUrlProvider)(url);
    } else if (mounted) {
      ref.invalidate(billingProvider);
    }
  });

  void _trackPurchaseStarted({required String store, required String productId}) {
    unawaited(
      Analytics.capture(
        'purchase_started',
        properties: {
          'store': store,
          'kind': 'subscription',
          'product_id': productId,
          'source': widget.source,
        },
      ),
    );
    unawaited(
      ref.read(backendProvider).recordFunnelEvent(
        event: RecordFunnelEventRequestEventEnum.purchaseStarted,
        orgId: _orgId,
        source: widget.source,
        detail: productId,
      ),
    );
  }

  Future<void> _store(StoreProduct product) => _run(() {
    _trackPurchaseStarted(
      store: ref.read(storeProvider).source ?? 'store',
      productId: product.id,
    );
    return ref.read(storeProvider).buy(product, orgId: _orgId);
  });

  Future<void> _restore() => _run(() async {
    await ref.read(storeProvider).restore(orgId: _orgId);
    if (mounted) showSuccess(context, context.l10n.restoreStarted);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;

    // The plan changed to a paid one while the paywall was open: celebrate and go back.
    ref.listen(billingProvider, (_, next) {
      final code = next.value?.planCode;
      if (code == null) return;
      // Opened before billing loaded: the first answer is where they start, not an upgrade.
      if (_startPlan == null) {
        _startPlan = code;
        return;
      }
      if (code == _startPlan || code == 'free') return;
      _startPlan = code;
      _upgraded = true;
      showCelebration(context, l10n.paywallWelcomePlan(next.value!.planName), mascot: Mascot.starry);
      Navigator.of(context).pop(true);
    });
    // Say what happened to a store purchase that didn't simply go through (D-248).
    ref.listen(purchaseOutcomeProvider, (_, next) {
      final o = next.value;
      final text = o == null ? null : purchaseOutcomeText(l10n, o);
      if (text == null || !mounted) return;
      showToast(context, text, kind: o == PurchaseOutcome.restored ? ToastKind.success : ToastKind.info);
    });

    final billing = ref.watch(billingProvider).value;
    final catalog = ref.watch(planCatalogProvider).value;
    final products =
        ref.watch(storeProductsProvider).value ??
        const <String, StoreProduct>{};
    final storeTrials = ref.watch(storeTrialsProvider).value ?? const <String, int>{};
    final source = ref.watch(storeProvider).source;
    final channels = purchaseChannels(
      platform: ref.watch(platformProvider),
      isWeb: kIsWeb,
      storefront: ref.watch(storefrontProvider).value,
    );
    final org = ref.watch(currentOrgProvider);
    final isAdmin = org != null && org.role != OrgRole.member;
    final storeChannel = channels.any((c) => c != PurchaseChannel.web);

    // In a store with no web checkout, only plans the store sells are offered, so no tier or
    // period leads to a button that does nothing (D-248). Until the store answers, all show.
    // The Amazon build is store-only even before its store exists (no key yet): it never falls
    // back to web checkout, so with no products it says the store isn't showing plans.
    final storeOnly =
        storeChannel && !channels.contains(PurchaseChannel.web) && (source != null || channels.contains(PurchaseChannel.amazon));
    final sellable = (catalog?.plans ?? const <Plan>[]).where(
      (p) => !storeOnly || products.isEmpty || products[p.storeProductIds[source]] != null,
    );
    final tiers = paywallTiers(sellable);
    // No cards to show, and why: still loading, this server sells nothing, the catalog failed, or
    // the store gave no products (signed out of it, or it couldn't be reached). Never a blank page.
    final catalogState = ref.watch(planCatalogProvider);
    final productsState = ref.watch(storeProductsProvider);
    // Riverpod keeps retrying a failed load, and reads as loading meanwhile: only a first load with
    // no answer yet is "loading"; once something failed it says so (a retry that works fills in).
    bool waiting(AsyncValue<Object?> v) => !v.hasValue && !v.hasError;
    final storeGaveNothing = storeOnly && !waiting(productsState) && (productsState.hasError || products.isEmpty);
    final _Empty? empty = tiers.isNotEmpty && !storeGaveNothing
        ? null
        : waiting(catalogState) || (storeOnly && waiting(productsState))
        ? _Empty.loading
        : catalog?.enabled == false
        ? _Empty.notSold
        : tiers.isNotEmpty && storeGaveNothing
        ? _Empty.store
        : _Empty.failed;
    if (!_unavailableLogged && empty == _Empty.store) {
      _unavailableLogged = true;
      Analytics.log('paywall_unavailable', {'source': widget.source, 'reason': 'store_empty'});
    }
    final periods = paywallPeriods(tiers);
    final pickedPeriod = _pickedPeriod ?? defaultPaywallPeriod(tiers);
    // A period no tier sells (say weekly, before the store lists it) falls back to the default.
    final period = periods.contains(pickedPeriod) || periods.isEmpty
        ? pickedPeriod
        : periods.contains(PaywallPeriod.month) ? PaywallPeriod.month : periods.first;
    final popular = popularPaywallTiers(tiers);
    final tier =
        tiers.where((t) => t.code == _tier).firstOrNull ??
        tiers.where((t) => t.code == defaultPaywallTier(tiers, billing?.planCode)).firstOrNull;
    final selected = tier?.planFor(period);
    final selectedPeriod = selected == null ? null : paywallPeriodOf(selected);
    if (!_viewLogged && empty == null && selected != null) {
      _viewLogged = true;
      Analytics.log('paywall_view', {
        'source': widget.source,
        'paywall_kind': 'regular',
        'default_plan': selected.code,
        'default_period': (selectedPeriod ?? period).name,
        // The free trial the opening plan offers this person, 0 for none (PLUS-TRIAL-PLAN).
        'trial_days':
            offeredTrialDays(
              billing: billing,
              plan: selected,
              storeChannel: storeChannel,
              source: source,
              products: products,
              storeTrials: storeTrials,
            ) ??
            0,
      });
      unawaited(
        ref.read(backendProvider).recordFunnelEvent(
          event: RecordFunnelEventRequestEventEnum.paywallView,
          orgId: org?.id,
          source: widget.source,
          detail: selected.code,
        ),
      );
    }
    final yearly = selectedPeriod == PaywallPeriod.year;
    final weekly = selectedPeriod == PaywallPeriod.week;
    // A plan given free by Casama (docs/COMP-PLANS-PLAN.md) is the current plan until its last
    // week, when it can be bought to keep it; any other plan can be bought at any time.
    final comp = billing?.comp;
    final keepComp = comp != null && selected?.code == comp.planCode && !DateTime.now().isBefore(comp.keepFrom);
    final isCurrent = selected != null && selected.code == billing?.planCode && !keepComp;
    final free = catalog?.plans
        .where((p) => p.interval.value == 'none')
        .firstOrNull;
    final current = billing?.limits ?? free?.limits ?? const <String, num>{};

    StoreProduct? productFor(Plan p) {
      if (!storeChannel || source == null) return null;
      return products[p.storeProductIds[source]];
    }

    String? priceFor(Plan p) => productFor(p)?.price ?? p.priceLabel;

    // Days of free trial the store has confirmed for this person on a plan; null otherwise.
    int? storeTrialOf(Plan? p) {
      final product = p == null ? null : productFor(p);
      final paying = billing != null && billing.planCode != 'free';
      return product == null || paying ? null : storeTrials[product.id];
    }

    /// What a plan costs as a number: the store's own price, else the web price label. A store
    /// product without a number gives null, never the web's dollars beside the store's price.
    double? amountOf(Plan? p) {
      if (p == null) return null;
      final product = productFor(p);
      if (product != null) return product.amount;
      final m = RegExp(r'[0-9][0-9,]*(\.[0-9]+)?').firstMatch(p.priceLabel ?? '');
      return m == null ? null : double.tryParse(m.group(0)!.replaceAll(',', ''));
    }

    // The currency prices are in: the store's own, else the web's dollars.
    String currencyOf(Plan? p) {
      final product = p == null ? null : productFor(p);
      return product == null ? 'USD' : product.currencyCode ?? 'USD';
    }

    String money(double v, String code) =>
        v.humanizedCurrency(l10n.localeName, code, decimalDigits: v == v.roundToDouble() ? 0 : 2);

    // Months free and percent saved on yearly, worked out from the prices shown (store prices
    // differ by country).
    int monthsFreeOf(PaywallTier t) {
      final m = amountOf(t.monthly), y = amountOf(t.yearly);
      return m == null || y == null || m <= 0 ? 0 : (12 - y / m).round();
    }

    int savePercentOf(PaywallTier t) {
      final m = amountOf(t.monthly), y = amountOf(t.yearly);
      return m == null || y == null || m <= 0 ? 0 : ((1 - y / (12 * m)) * 100).floor();
    }

    final bestSave = tiers.fold(0, (best, t) => math.max(best, savePercentOf(t)));
    final hasBothPeriods = periods.length > 1;
    // Confirmed trial days for a tier on the currently picked period: works for BOTH web
    // (trialAvailable) and store channels (storeTrials confirmed by Play/App Store, App Store 3.1.2)
    // (MONETIZATION-AND-ONBOARDING-PLAN §1.2).
    int? trialDaysOf(PaywallTier t) {
      final plan = t.planFor(period);
      if (plan == null) return null;
      return offeredTrialDays(
        billing: billing,
        plan: plan,
        storeChannel: storeChannel,
        source: source,
        products: products,
        storeTrials: storeTrials,
      );
    }

    // What a monthly or yearly plan works out to per week, beside a tier that sells weekly, so the
    // weekly price reads as the expensive way to pay (D-432).
    String? perWeekOf(PaywallTier t, Plan plan) {
      if (t.weekly == null || paywallPeriodOf(plan) == PaywallPeriod.week) return null;
      final amount = amountOf(plan);
      if (amount == null) return null;
      final weeks = paywallPeriodOf(plan) == PaywallPeriod.year ? 52 : 52 / 12;
      return l10n.paywallPerWeekWorksOut(money(amount / weeks, currencyOf(plan)));
    }

    /// What one tier's card shows for the period picked: its price, how it is billed, and on a
    /// web yearly plan the monthly price it beats.
    _CardPrice? cardPrice(PaywallTier t) {
      final plan = t.planFor(period);
      if (plan == null) return null;
      final perWeek = perWeekOf(t, plan);
      final code = currencyOf(plan);
      final amount = amountOf(plan);
      final product = productFor(plan);
      // A store plan billed yearly leads with what is actually charged, the yearly price; the
      // per-month figure only follows it (App Store 3.1.2: the billed amount is the most prominent
      // price). No struck-through monthly price beside it either.
      final storeTrial = storeTrialOf(plan);
      if (plan.interval.value == 'year' && product != null) {
        return _CardPrice(
          plan: plan,
          big: product.price,
          suffix: l10n.paywallPerYearShort,
          billed: storeTrial != null
              ? l10n.paywallTrialThenYearly(storeTrial, product.price)
              : amount == null ? l10n.paywallBilledYearlyPlain : l10n.paywallWorksOutTo(money(amount / 12, code)),
          monthsFree: monthsFreeOf(t),
          perWeek: perWeek,
        );
      }
      // Web checkout: the yearly price per month, with the yearly total right under it.
      if (plan.interval.value == 'year') {
        final monthly = amountOf(t.monthly);
        return _CardPrice(
          plan: plan,
          // Without a number to divide, the price label stands as it is.
          big: amount == null ? (priceFor(plan) ?? '') : money(amount / 12, code),
          suffix: amount == null ? '' : l10n.paywallPerMonthShort,
          billed: amount == null ? l10n.paywallBilledYearlyPlain : l10n.paywallBilledYearly(money(amount, code)),
          was: monthly == null || amount == null || monthly * 12 <= amount ? null : money(monthly, code),
          monthsFree: monthsFreeOf(t),
          perWeek: perWeek,
        );
      }
      // Weekly: the price charged every week, nothing to divide (D-432).
      if (plan.interval.value == 'week') {
        return _CardPrice(
          plan: plan,
          big: product?.price ?? (amount == null ? (priceFor(plan) ?? '') : money(amount, code)),
          suffix: product != null || amount != null ? l10n.paywallPerWeekShort : '',
          billed: l10n.paywallBilledWeekly,
        );
      }
      return _CardPrice(
        plan: plan,
        big: productFor(plan)?.price ?? (amount == null ? (priceFor(plan) ?? '') : money(amount, code)),
        suffix: productFor(plan) != null || amount != null ? l10n.paywallPerMonthShort : '',
        billed: storeTrial != null
            ? l10n.paywallTrialThenMonthly(storeTrial, product!.price)
            : l10n.paywallBilledMonthly,
        perWeek: perWeek,
      );
    }

    // One subscription per workspace (D-248): someone who already pays changes plans where they
    // subscribed. A web subscriber is moved in place by web checkout; a store subscriber only in
    // that store (another store, or the web, would start a second subscription).
    final paidVia = billing != null && billing.planCode != 'free' && comp == null ? billing.source_.value : null;
    final storeSub = paidVia == 'app_store' || paidVia == 'google_play';
    final elsewhere = storeSub && paidVia != source;
    final webSub = paidVia == 'dodo';

    // A paying workspace picking its own tier's other period, or a smaller tier, is switching, not
    // upgrading: the button says so (D-248).
    final currentTier = billing == null ? null : paywallTierOf(billing.planCode);
    final tierRank = {for (final (i, t) in tiers.indexed) t.code: i};
    String? switchLabel;
    if (paidVia != null && selected != null && !isCurrent && currentTier != null) {
      final selectedTier = paywallTierOf(selected.code);
      if (selectedTier == currentTier) {
        switchLabel = l10n.paywallSwitchTo(
          yearly ? l10n.paywallYearly : weekly ? l10n.paywallWeekly : l10n.paywallMonthly,
        );
      } else if ((tierRank[selectedTier] ?? 0) < (tierRank[currentTier] ?? 0)) {
        switchLabel = l10n.paywallSwitchTo(tier!.name);
      }
    }

    // A first-time subscriber to a tier with a trial starts the trial; anyone else gets the plan.
    final selectedTrial = tier == null || paidVia != null ? null : trialDaysOf(tier);
    final startLabel = selectedTrial != null
        ? l10n.paywallStartTrial(selectedTrial)
        : l10n.paywallGetPlan(tier?.name ?? 'Pro');

    // What the main button does with the chosen plan: the store first, else web checkout.
    VoidCallback? buy;
    String buyLabel = l10n.paywallContinue;
    String? note;
    String? termsStore;
    int? storeTrial;
    if (isCurrent) {
      buyLabel = comp != null && comp.planCode == selected.code
          ? l10n.compFreeUntil(comp.endsAt.toLocal().formattedWeekdayDate(context))
          : l10n.currentPlan;
    } else if (selected != null && isAdmin) {
      final product = webSub ? null : productFor(selected);
      if (elsewhere) {
        note = l10n.subscribedThroughStoreNote(paidVia ?? '');
      } else if (product != null) {
        buy = () => _store(product);
        // The store decides who gets its intro offer: the button promises a trial only when the
        // store confirmed this person gets it, else only the price.
        storeTrial = paidVia == null ? storeTrials[product.id] : null;
        buyLabel = keepComp
            ? l10n.compKeepPlan(tier?.name ?? selected.name)
            : switchLabel ?? (storeTrial != null ? l10n.paywallStartFreeTrial : l10n.subscribeFor(product.price));
        termsStore = source;
      } else if (channels.contains(PurchaseChannel.web) && selected.web) {
        buy = () => _web(selected, existingSub: webSub);
        buyLabel = keepComp ? l10n.compKeepPlan(tier?.name ?? selected.name) : switchLabel ?? startLabel;
      } else if (webSub) {
        // Where web checkout may not be offered, the note says only where billing happens, never
        // where to go to pay (App Store 3.1.1, Google Play payments policy).
        note = channels.contains(PurchaseChannel.web) ? l10n.subscribedOnWebNote : l10n.subscribedOutsideAppNote;
      }
    }
    final webToo =
        selected != null &&
        !isCurrent &&
        isAdmin &&
        !storeSub &&
        !webSub &&
        productFor(selected) != null &&
        channels.contains(PurchaseChannel.web) &&
        selected.web;

    final activeTrialDays = termsStore == null ? selectedTrial : storeTrial;
    _lastTrialDays = activeTrialDays ?? 0;

    final (heroTitle, heroSubtitle) = _heroCopy(
      l10n,
      source: widget.source,
      planName: tier?.name ?? 'Plus',
      trialDays: activeTrialDays,
      goalId: widget.goalId,
    );

    return Scaffold(
      backgroundColor: scheme.surface,
      body: AbsorbPointer(
        absorbing: _busy,
        child: Stack(
          children: [
            const Positioned.fill(child: _Backdrop()),
            SafeArea(
              bottom: false,
              child: LayoutBuilder(
                builder: (context, viewport) {
                  // Wide windows lay the tiers side by side; tall ones keep the CTA with the cards
                  // and center the whole composition instead of leaving a void above a pinned bar.
                  final wide = viewport.maxWidth >= 760 && tiers.length > 1;
                  final inlineBuy = wide && viewport.maxHeight >= 660;
                  final isOnboardingOffer =
                      widget.source == 'onboarding_offer' ||
                      widget.source == 'post_value_offer';
                  final buyBar = _BuyBar(
                    label: isAdmin || isCurrent ? buyLabel : l10n.close,
                    onBuy: isCurrent ? null : (isAdmin ? buy : _close),
                    busy: _busy,
                    inline: inlineBuy,
                    hasTrial: activeTrialDays != null && activeTrialDays > 0,
                    onContinueFree: isOnboardingOffer && !isCurrent ? _close : null,
                    onWeb: webToo ? () => _web(selected, existingSub: webSub) : null,
                    terms: PurchaseTerms(
                      price: selected == null || isCurrent ? null : priceFor(selected),
                      yearly: yearly,
                      weekly: weekly,
                      store: termsStore,
                      priceHasPeriod: termsStore == null,
                      trialDays: activeTrialDays,
                    ),
                  );
                  return Column(
                    children: [
                      _TopBar(
                        onClose: _close,
                        // Anyone can restore: it only re-links purchases the store already has.
                        onRestore: storeChannel && source != null ? _restore : null,
                      ),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, box) {
                            // Short screens (a phone in landscape, a small window) skip the parade.
                            final parade = box.maxHeight >= 560;
                            Widget narrow(Widget child) => Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 520),
                                child: child,
                              ),
                            );
                            final cards = [
                              for (final t in tiers)
                                if (cardPrice(t) case final price?)
                                  _TierCard(
                                    key: Key('paywallTier-${t.code}'),
                                    tierCode: t.code,
                                    name: t.name,
                                    tagline: switch (t.code) {
                                      'plus' => l10n.paywallTaglinePlus,
                                      'pro' => l10n.paywallTaglinePro,
                                      'max' => l10n.paywallTaglineMax,
                                      _ => null,
                                    },
                                    facts: _facts(
                                      l10n,
                                      price.plan.limits,
                                      freeLimits: free?.limits,
                                      email: remoteFlag(ref, 'bot_email'),
                                    ),
                                    price: price,
                                    selected: t.code == tier?.code,
                                    current: currentTier == t.code && (paidVia != null || comp != null),
                                    popular: popular.contains(t.code),
                                    trial: trialDaysOf(t)?.let(l10n.trialDaysFree),
                                    vertical: wide,
                                    onTap: () {
                                      HapticsHelper.selection();
                                      _interacted = true;
                                      setState(() => _tier = t.code);
                                      final picked = t.planFor(period);
                                      if (picked != null) {
                                        Analytics.log('paywall_plan_select', {
                                          'plan': picked.code,
                                          'interval': picked.interval.value,
                                          'source': widget.source,
                                        });
                                        unawaited(
                                          ref.read(backendProvider).recordFunnelEvent(
                                            event: RecordFunnelEventRequestEventEnum.paywallPlanSelect,
                                            orgId: org?.id,
                                            source: widget.source,
                                            detail: picked.code,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                            ];
                            final children = <Widget>[
                              if (parade) ...[
                                const _MascotParade(),
                                const SizedBox(height: AppSpace.xs),
                              ],
                              if (widget.reason case final reason?
                                  when reason.isNotEmpty) ...[
                                Center(child: _ReasonPill(reason)),
                                const SizedBox(height: AppSpace.sm),
                              ],
                              narrow(
                                Text(
                                  heroTitle,
                                  key: const Key('paywallHeroTitle'),
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.6,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpace.xs),
                              narrow(
                                Text(
                                  heroSubtitle,
                                  key: const Key('paywallHeroSubtitle'),
                                  textAlign: TextAlign.center,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpace.lg),
                              if (empty != null)
                                narrow(
                                  _EmptyPlans(
                                    kind: empty,
                                    store: source,
                                    onRetry: () {
                                      ref.invalidate(planCatalogProvider);
                                      ref.invalidate(storeProductsProvider);
                                    },
                                  ),
                                )
                              else if (hasBothPeriods) ...[
                                Center(
                                  child: _PeriodToggle(
                                    periods: periods,
                                    period: period,
                                    saveBadge: bestSave >= 1 ? l10n.paywallSaveUpTo(bestSave) : null,
                                    onChanged: (v) {
                                      HapticsHelper.selection();
                                      _interacted = true;
                                      setState(() => _pickedPeriod = v);
                                      final picked = tier?.planFor(v);
                                      if (picked != null) {
                                        Analytics.log('paywall_plan_select', {
                                          'plan': picked.code,
                                          'interval': picked.interval.value,
                                          'source': widget.source,
                                        });
                                        unawaited(
                                          ref.read(backendProvider).recordFunnelEvent(
                                            event: RecordFunnelEventRequestEventEnum.paywallPlanSelect,
                                            orgId: org?.id,
                                            source: widget.source,
                                            detail: picked.code,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                ),
                                const SizedBox(height: AppSpace.md),
                              ],
                              if (empty != null)
                                const SizedBox.shrink()
                              else if (wide)
                                Center(
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(maxWidth: 980),
                                    child: IntrinsicHeight(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          for (final (i, c) in cards.indexed) ...[
                                            if (i > 0) const SizedBox(width: AppSpace.sm),
                                            Expanded(child: c),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                )
                              else
                                narrow(
                                  Semantics(
                                    container: true,
                                    label: l10n.plans,
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        for (final (i, c) in cards.indexed) ...[
                                          if (i > 0) const SizedBox(height: AppSpace.sm),
                                          c,
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              // Visual trial timeline: horizontal 3-column strip on wide desktop
                              // aligned with the tier cards; vertical 3-step timeline on phones.
                              if (empty == null &&
                                  !isCurrent &&
                                  selected != null &&
                                  activeTrialDays != null &&
                                  activeTrialDays > 0) ...[
                                const SizedBox(height: AppSpace.md),
                                Center(
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(maxWidth: wide ? 980 : 520),
                                    child: _TrialTimeline(
                                      planName: tier?.name ?? selected.name,
                                      trialDays: activeTrialDays,
                                      priceLabel: termsStore != null
                                          ? '${priceFor(selected) ?? ''}${yearly ? l10n.paywallPerYearShort : l10n.paywallPerMonthShort}'
                                          : (priceFor(selected) ?? ''),
                                      isStore: termsStore != null,
                                      horizontal: wide,
                                      trialDailyCap: selected.limits['trial_cloud_daily_usd'],
                                      paidDailyCap: selected.limits['cloud_daily_usd'],
                                    ),
                                  ),
                                ),
                              ],
                              // A quote from a real person, under the plans (D-545).
                              if (empty == null)
                                narrow(
                                  const TestimonialQuote(
                                    place: TestimonialPlace.appPaywall,
                                    padding: EdgeInsets.only(top: AppSpace.lg),
                                  ),
                                ),
                              // Compact Free vs Plan diff table on phones so people see the exact
                              // jump at a glance (MONETIZATION-AND-ONBOARDING-PLAN §2.3).
                              if (selected != null && !wide && empty == null) ...[
                                const SizedBox(height: AppSpace.lg),
                                narrow(
                                  _FreeVsPlanDiff(
                                    currentPlanName: billing?.planName ?? l10n.paywallDiffHeaderFree,
                                    planName: tier!.name,
                                    pro: selected.limits,
                                    current: current,
                                  ),
                                ),
                              ],
                              if (!isAdmin) ...[
                                const SizedBox(height: AppSpace.md),
                                narrow(
                                  FormNote(
                                    l10n.paywallAskAdmin,
                                    icon: LucideIcons.shieldCheck,
                                  ),
                                ),
                              ],
                              if (note != null) ...[
                                const SizedBox(height: AppSpace.md),
                                narrow(
                                  FormNote(
                                    note,
                                    key: const Key('paywallChannelNote'),
                                    icon: LucideIcons.info,
                                  ),
                                ),
                              ],
                              if (inlineBuy) ...[
                                const SizedBox(height: AppSpace.lg),
                                buyBar,
                              ],
                            ];
                            if (inlineBuy) {
                              return SingleChildScrollView(
                                padding: const EdgeInsets.fromLTRB(
                                  AppSpace.lg,
                                  0,
                                  AppSpace.lg,
                                  AppSpace.lg,
                                ),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                    minHeight: math.max(0, box.maxHeight - AppSpace.lg),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: children,
                                  ),
                                ),
                              );
                            }
                            return ListView(
                              padding: const EdgeInsets.fromLTRB(
                                AppSpace.lg,
                                0,
                                AppSpace.lg,
                                AppSpace.lg,
                              ),
                              children: children,
                            );
                          },
                        ),
                      ),
                      if (!inlineBuy) buyBar,
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dreamy nebula backdrop behind the paywall, following light and dark mode.
class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asset = context.isDark
        ? 'assets/scene/paywall-bg-dark.webp'
        : 'assets/scene/paywall-bg-light.webp';
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            asset,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            excludeFromSemantics: true,
            filterQuality: FilterQuality.medium,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: context.isDark ? 0.18 : 0.12),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onClose, this.onRestore});
  final VoidCallback onClose;
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.xs,
        vertical: AppSpace.xxs,
      ),
      child: Row(
        children: [
          IconButton(
            key: const Key('paywallClose'),
            tooltip: l10n.close,
            onPressed: onClose,
            style: IconButton.styleFrom(
              backgroundColor: context.colorScheme.surfaceContainerHigh
                  .withValues(alpha: 0.7),
            ),
            icon: const Icon(LucideIcons.x, size: 20),
          ),
          const Spacer(),
          if (onRestore != null)
            TextButton(
              key: const Key('paywallRestore'),
              onPressed: onRestore,
              child: Text(l10n.paywallRestore),
            ),
        ],
      ),
    );
  }
}

/// Five of the bots bobbing in an arc, Starry in the middle on a glowing halo.
class _MascotParade extends StatefulWidget {
  const _MascotParade();

  @override
  State<_MascotParade> createState() => _MascotParadeState();
}

class _MascotParadeState extends State<_MascotParade>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  // Left to right: who stands where, how big, and how far below the middle one.
  static const _cast = [
    (Mascot.shy, 54.0, 34.0),
    (Mascot.lovey, 74.0, 14.0),
    (Mascot.starry, 118.0, 0.0),
    (Mascot.giggly, 74.0, 14.0),
    (Mascot.cool, 54.0, 34.0),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Effects.decorative(context)) {
      if (!_float.isAnimating) _float.repeat();
    } else {
      _float.stop();
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final moving = Effects.decorative(context);
    return SizedBox(
      height: 124,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The halo behind the star of the show.
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  Color.lerp(
                    scheme.primary,
                    scheme.tertiary,
                    0.4,
                  )!.withValues(alpha: context.isDark ? 0.45 : 0.28),
                  scheme.primary.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          AnimatedBuilder(
            animation: _float,
            // Narrow phones shrink the parade rather than cutting off the outer bots.
            builder: (context, _) => FittedBox(
              fit: BoxFit.scaleDown,
              // The bottom pad makes room for the outer bots, drawn up to 38 px below the row, so
              // the scaled parade never reaches the title under it.
              child: Padding(
                padding: const EdgeInsets.only(bottom: 38),
                child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (i, (mascot, size, drop)) in _cast.indexed)
                    Padding(
                      padding: EdgeInsets.only(bottom: 18 - drop * 0.5),
                      child: Transform.translate(
                        offset: Offset(
                          0,
                          drop +
                              math.sin(_float.value * 2 * math.pi + i * 1.3) *
                                  (size > 100 ? 5 : 4),
                        ),
                        child: Transform.rotate(
                          angle: (i - 2) * 0.06,
                          child: MascotImage(
                            mascot,
                            size: size,
                            animate: moving,
                            semanticLabel: i == 2 ? mascot.label : null,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Why the paywall opened, in a small warning-tinted pill.
class _ReasonPill extends StatelessWidget {
  const _ReasonPill(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final warn = context.appColors.warning;
    return Container(
      key: const Key('paywallReason'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: warn.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: warn.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.lock, size: 14, color: warn),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tailors the paywall headline and subtitle to why the person opened it
/// (MONETIZATION-AND-ONBOARDING-PLAN §2.1).
(String, String) _heroCopy(
  AppLocalizations l10n, {
  required String source,
  required String planName,
  required int? trialDays,
  String? goalId,
}) {
  if (source == 'limit' || source == 'limit_offer' || source == 'credits_depleted' || source == 'credits_meter') {
    return (
      l10n.paywallHeroLimitTitle,
      trialDays != null && trialDays > 0
          ? l10n.paywallHeroLimitSubtitleTrial(planName, trialDays)
          : l10n.paywallHeroLimitSubtitle(planName),
    );
  }
  if (source == 'onboarding_offer' || source == 'post_value_offer') {
    return switch (goalId) {
      'morning_inbox' => (
        l10n.paywallHeroGoalMorningTitle,
        l10n.paywallHeroOnboardingSubtitle,
      ),
      'web_research' => (
        l10n.paywallHeroGoalResearchTitle,
        l10n.paywallHeroOnboardingSubtitle,
      ),
      'build_automate' => (
        l10n.paywallHeroGoalBuildTitle,
        l10n.paywallHeroOnboardingSubtitle,
      ),
      'personal_assistant' => (
        l10n.paywallHeroGoalOrganizeTitle,
        l10n.paywallHeroOnboardingSubtitle,
      ),
      _ => (l10n.paywallHeroOnboardingTitle, l10n.paywallHeroOnboardingSubtitle),
    };
  }
  if (source.startsWith('feature_')) {
    return (l10n.paywallHeroFeatureTitle(planName), l10n.paywallHeroDefaultSubtitle);
  }
  return (l10n.paywallHeroDefaultTitle, l10n.paywallHeroDefaultSubtitle);
}

/// Visual 3-step trial timeline ("How your free trial works"), shown only when a trial is
/// genuinely offered for the selected plan (web trialAvailable or store-confirmed storeTrials).
class _TrialTimeline extends StatelessWidget {
  const _TrialTimeline({
    required this.planName,
    required this.trialDays,
    required this.priceLabel,
    required this.isStore,
    this.horizontal = false,
    this.trialDailyCap,
    this.paidDailyCap,
  });

  final String planName;
  final int trialDays;
  final String priceLabel;
  final bool isStore;
  final bool horizontal;
  final num? trialDailyCap;
  final num? paidDailyCap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final positive = context.appColors.positive;
    String fmtUsd(num v) => v.humanizedCurrency(
      l10n.localeName,
      'USD',
      decimalDigits: v == v.roundToDouble() ? 0 : 2,
    );
    final steps = [
      (
        LucideIcons.sparkles,
        positive,
        l10n.paywallTimelineTodayTitle,
        l10n.paywallTimelineTodayBody(planName),
      ),
      if (trialDays >= 3)
        (
          LucideIcons.bellRing,
          scheme.primary,
          l10n.paywallTimelineMidTitle(trialDays - 1),
          isStore ? l10n.paywallTimelineMidBodyStore : l10n.paywallTimelineMidBodyWeb,
        ),
      (
        LucideIcons.calendarCheck,
        scheme.onSurfaceVariant,
        l10n.paywallTimelineEndTitle(trialDays),
        l10n.paywallTimelineEndBody(priceLabel),
      ),
    ];
    final showCapNote =
        trialDailyCap != null &&
        paidDailyCap != null &&
        trialDailyCap! > 0 &&
        paidDailyCap! > trialDailyCap!;

    return Container(
      key: const Key('paywallTrialTimeline'),
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: (context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest)
            .withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(AppRadius.card + 4),
        border: Border.all(color: positive.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.paywallTimelineTitle,
            style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpace.sm),
          if (horizontal)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, (icon, color, title, body)) in steps.indexed) ...[
                  if (i > 0) const SizedBox(width: AppSpace.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.14),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Icon(icon, size: 14, color: color),
                            ),
                            if (i < steps.length - 1) ...[
                              const SizedBox(width: AppSpace.xs),
                              Expanded(
                                child: Container(
                                  height: 2,
                                  color: context.appColors.hairline,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: AppSpace.xs),
                        Text(
                          title,
                          style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          body,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            )
          else
            for (final (i, (icon, color, title, body)) in steps.indexed)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Column(
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(icon, size: 14, color: color),
                          ),
                          if (i < steps.length - 1)
                            Expanded(
                              child: Container(
                                width: 2,
                                margin: const EdgeInsets.symmetric(vertical: 3),
                                color: context.appColors.hairline,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: i < steps.length - 1 ? AppSpace.sm : 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              body,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          if (showCapNote) ...[
            const SizedBox(height: AppSpace.sm),
            Text(
              l10n.paywallTimelineTrialCapNote(fmtUsd(trialDailyCap!), fmtUsd(paidDailyCap!)),
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Compact Current vs Selected Plan comparison table on mobile (MONETIZATION-AND-ONBOARDING-PLAN §2.3).
class _FreeVsPlanDiff extends StatelessWidget {
  const _FreeVsPlanDiff({
    required this.currentPlanName,
    required this.planName,
    required this.pro,
    required this.current,
  });

  final String currentPlanName;
  final String planName;
  final Map<String, num> pro;
  final Map<String, num> current;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final locale = l10n.localeName;
    String money(num v) => v.humanizedCurrency(
      locale,
      'USD',
      decimalDigits: v == v.roundToDouble() ? 0 : 2,
    );
    String count(num v) => v.humanizedCount(locale, decimalDigits: 0);

    final rows = <(String, String, String)>[
      if (pro['cloud_daily_usd'] case final v?)
        (
          l10n.paywallDiffDailyLimit,
          current['cloud_daily_usd'] != null ? '${money(current['cloud_daily_usd']!)}/day' : '—',
          '${money(v)}/day',
        ),
      (
        l10n.paywallDiffBots,
        current.isEmpty ? '—' : (current['max_bots']?.let(count) ?? l10n.unlimitedValue),
        pro['max_bots']?.let(count) ?? l10n.unlimitedValue,
      ),
      if (pro['computer_hours'] case final v?)
        (
          l10n.paywallDiffComputer,
          current['computer_hours']?.let((c) => l10n.paywallHours(count(c))) ?? '—',
          l10n.paywallHours(count(v)),
        ),
      if (pro['min_scan_hours'] case final v?)
        (
          l10n.paywallDiffCheckins,
          current['min_scan_hours'] != null ? l10n.paywallEveryHours(current['min_scan_hours']!.toInt()) : '—',
          l10n.paywallEveryHours(v.toInt()),
        ),
    ];

    return Container(
      key: const Key('paywallFreeVsPlanDiff'),
      decoration: BoxDecoration(
        color: (context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest)
            .withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(AppRadius.card + 4),
        border: Border.all(color: context.appColors.hairline),
      ),
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.sm),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.xs),
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Text(
                    l10n.paywallDiffHeaderFeature,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    currentPlanName,
                    textAlign: TextAlign.end,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    planName,
                    textAlign: TextAlign.end,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final (i, (label, freeVal, planVal)) in rows.indexed) ...[
            Divider(height: 1, color: context.appColors.hairline),
            Padding(
              padding: EdgeInsets.symmetric(vertical: i == rows.length - 1 ? 8 : 9),
              child: Row(
                children: [
                  Expanded(
                    flex: 5,
                    child: Text(
                      label,
                      style: context.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      freeVal,
                      textAlign: TextAlign.end,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        fontFeatures: AppText.tabular,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      planVal,
                      textAlign: TextAlign.end,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                        fontFeatures: AppText.tabular,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

extension<T extends Object> on T {
  R let<R>(R Function(T) f) => f(this);
}

/// One tier's price as its card shows it.
class _CardPrice {
  const _CardPrice({
    required this.plan,
    required this.big,
    required this.suffix,
    required this.billed,
    this.was,
    this.monthsFree = 0,
    this.perWeek,
  });

  /// The plan this card buys for the period picked.
  final Plan plan;

  /// The headline price: per month (a yearly price divided by 12), or the raw label.
  final String big;

  /// What follows [big]: "/mo", "/yr", or nothing when the label carries its own period.
  final String suffix;

  /// How it is charged: "$490 billed yearly", "Billed monthly".
  final String billed;

  /// The monthly price yearly beats, struck through.
  final String? was;
  final int monthsFree;

  /// "That's $3.46 a week": a monthly or yearly price next to a tier's weekly one (D-432).
  final String? perWeek;
}

/// Outcome-first headline facts for a plan (MONETIZATION-AND-ONBOARDING-PLAN §2.2):
/// lead with daily capacity, monthly task volume, cloud computer hours, and bots/proactive count
/// rather than raw API credit dollar pass-through.
@visibleForTesting
List<String> paywallFacts(
  AppLocalizations l10n,
  Map<String, num> limits, {
  Map<String, num>? freeLimits,
  bool email = false,
}) => _facts(l10n, limits, freeLimits: freeLimits, email: email);

List<String> _facts(
  AppLocalizations l10n,
  Map<String, num> limits, {
  Map<String, num>? freeLimits,
  bool email = false,
}) {
  String fmtUsd(num v) => v.humanizedCurrency(
    l10n.localeName,
    'USD',
    decimalDigits: v == v.roundToDouble() ? 0 : 2,
  );
  final daily = limits['cloud_daily_usd'];
  final freeDaily = freeLimits?['cloud_daily_usd'];
  final mult = (daily != null && freeDaily != null && freeDaily > 0)
      ? (daily / freeDaily).round()
      : null;
  final botsLabel = limits['max_bots'] != null
      ? l10n.limitBots(limits['max_bots']!.toInt())
      : l10n.limitBotsUnlimited;
  final proactive = limits['max_proactive_bots']?.toInt();

  return [
    if (daily != null && daily > 0)
      if (mult != null && mult >= 2)
        l10n.paywallFactDailyLimitMultiple(mult, fmtUsd(daily))
      else
        l10n.paywallFactDailyLimit(fmtUsd(daily)),
    if (limits['monthly_credits_usd'] case final v? when v > 0)
      l10n.paywallFactTasks(((v / 0.009) / 50).round() * 50),
    if (limits['computer_hours'] case final v?) l10n.paywallFactHours(v.toInt()),
    if (proactive != null && proactive > 1)
      '$botsLabel · ${l10n.paywallFactProactive(proactive)}'
    else
      botsLabel,
    if (limits['seats'] case final v? when v > 1) l10n.paywallPeople(v.toInt()),
    if (email && (limits['max_mail_addresses'] ?? 0) > 0) ...[
      l10n.botEmailPerkAddresses(limits['max_mail_addresses']!.toInt()),
      if ((limits['mail_new_day'] ?? 0) > 0) l10n.botEmailPerkWritesNew else l10n.botEmailPerkRepliesOnly,
    ],
  ];
}

/// Weekly | Monthly | Yearly as one pill, with what yearly saves riding on its segment.
class _PeriodToggle extends StatelessWidget {
  const _PeriodToggle({required this.periods, required this.period, required this.onChanged, this.saveBadge});
  final List<PaywallPeriod> periods;
  final PaywallPeriod period;
  final ValueChanged<PaywallPeriod> onChanged;
  final String? saveBadge;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    Widget half(PaywallPeriod p, String label, Key key) {
      final on = period == p;
      final isYearly = p == PaywallPeriod.year;
      return Semantics(
        button: true,
        selected: on,
        inMutuallyExclusiveGroup: true,
        child: GestureDetector(
          key: key,
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged(p),
          child: AnimatedContainer(
            duration: AppMotion.of(context, AppMotion.fast),
            curve: AppMotion.curve,
            constraints: const BoxConstraints(minHeight: 40),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: on ? scheme.onSurface : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                Text(
                  label,
                  style: context.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: on ? scheme.surface : scheme.onSurfaceVariant,
                  ),
                ),
                if (isYearly && saveBadge != null) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: context.appColors.positive.withValues(alpha: on ? 0.9 : 0.18),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      saveBadge!,
                      style: context.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: on ? Colors.white : context.appColors.positive,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    // Very narrow screens (or large text) shrink the pill rather than overflow it.
    return Semantics(
      container: true,
      label: l10n.paywallBillingPeriod,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: (context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerHigh).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: context.appColors.hairline),
        ),
        // Every segment as tall as the tallest one, each as wide as its label.
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final p in periods)
                half(
                  p,
                  switch (p) {
                    PaywallPeriod.week => l10n.paywallWeekly,
                    PaywallPeriod.month => l10n.paywallMonthly,
                    PaywallPeriod.year => l10n.paywallYearly,
                  },
                  Key('paywallInterval-${p.name}'),
                ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}

/// One tier to pick: name, who it suits, its price for the period picked and its headline numbers.
/// Stacked rows on phones; [vertical] columns side by side on wide windows.
class _TierCard extends StatelessWidget {
  const _TierCard({
    super.key,
    required this.tierCode,
    required this.name,
    required this.facts,
    required this.price,
    required this.selected,
    required this.onTap,
    this.tagline,
    this.current = false,
    this.popular = false,
    this.trial,
    this.vertical = false,
  });
  /// The tier (plus, pro, max), the same whichever period is picked; the plan's own code
  /// changes with the period (plus_yearly, plus_weekly).
  final String tierCode;
  final String name;
  final String? tagline;
  final List<String> facts;
  final _CardPrice price;
  final bool selected;
  final bool current;
  final bool popular;

  /// "7 days free" when this tier's trial is still open.
  final String? trial;
  final bool vertical;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final base = context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest;
    final muted = scheme.onSurfaceVariant;

    Widget pill(String text, {required Color color, bool filled = false}) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        text,
        style: context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: filled ? scheme.onPrimary : color,
        ),
      ),
    );

    final radio = AnimatedContainer(
      duration: AppMotion.of(context, AppMotion.fast),
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? scheme.primary : Colors.transparent,
        border: Border.all(color: selected ? scheme.primary : scheme.outline, width: 2),
      ),
      child: selected ? Icon(LucideIcons.check, size: 14, color: scheme.onPrimary) : null,
    );

    final heading = Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(name, style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
        if (current) pill(l10n.currentPlan, color: muted),
        if (popular && !current) pill(l10n.paywallMostPopular, color: scheme.primary, filled: true),
        if (trial != null && !current) pill(trial!, color: context.appColors.positive),
      ],
    );

    // Right-aligned only when it sits beside the name; under the name it lines up with the text.
    Widget priceBlock({required bool start}) => Column(
      key: Key('paywallPrice-${price.plan.code}'),
      crossAxisAlignment: start ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text.rich(
          TextSpan(
            children: [
              if (price.was case final was?)
                TextSpan(
                  text: '$was ',
                  style: context.textTheme.bodySmall?.copyWith(
                    color: muted,
                    decoration: TextDecoration.lineThrough,
                    fontFeatures: AppText.tabular,
                  ),
                ),
              TextSpan(
                text: price.big,
                style: (vertical ? context.textTheme.headlineSmall : context.textTheme.titleLarge)?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.4,
                  fontFeatures: AppText.tabular,
                ),
              ),
              if (price.suffix.isNotEmpty)
                TextSpan(
                  text: price.suffix,
                  style: context.textTheme.bodySmall?.copyWith(color: muted),
                ),
            ],
          ),
          textAlign: start ? TextAlign.start : TextAlign.end,
        ),
        Text(
          price.billed,
          textAlign: start ? TextAlign.start : TextAlign.end,
          style: context.textTheme.labelSmall?.copyWith(color: muted),
        ),
        if (price.perWeek case final perWeek?)
          Text(
            perWeek,
            key: Key('paywallPerWeek-${price.plan.code}'),
            textAlign: start ? TextAlign.start : TextAlign.end,
            style: context.textTheme.labelSmall?.copyWith(color: muted, fontFeatures: AppText.tabular),
          ),
        if (price.monthsFree >= 1)
          Text(
            l10n.paywallMonthsFree(price.monthsFree),
            textAlign: start ? TextAlign.start : TextAlign.end,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.appColors.positive,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );

    // A small painted object per plan (visuals/round-10): a star, a gem, a crown.
    final artAsset = paintedAsset('plan-$tierCode');
    Widget? art(double size) => artAsset == null
        ? null
        : ExcludeSemantics(
            child: PaintedCover(
              key: Key('paywallPlanArt-$tierCode'),
              size: size,
              seed: 'plan-$tierCode',
              asset: artAsset,
            ),
          );

    final taglineText = tagline == null
        ? null
        : Text(tagline!, style: context.textTheme.bodySmall?.copyWith(color: muted, height: 1.3));
    final factsText = Text(
      facts.join(' · '),
      key: Key('paywallFacts-$tierCode'),
      style: context.textTheme.bodySmall?.copyWith(
        color: selected ? scheme.onSurface : muted,
        fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
        height: 1.4,
      ),
    );

    final body = vertical
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [radio, const SizedBox(width: AppSpace.sm), Expanded(child: heading), ?art(48)]),
              if (taglineText != null) ...[const SizedBox(height: AppSpace.xs), taglineText],
              const SizedBox(height: AppSpace.md),
              priceBlock(start: true),
              const SizedBox(height: AppSpace.md),
              Divider(height: 1, color: context.appColors.hairline),
              const SizedBox(height: AppSpace.sm),
              for (final f in facts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(LucideIcons.check, size: 14, color: scheme.primary),
                      ),
                      const SizedBox(width: 6),
                      Expanded(child: Text(f, style: context.textTheme.bodySmall)),
                    ],
                  ),
                ),
            ],
          )
        // Phones: name and price share the top line; the numbers run the full width under them.
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.only(top: 2), child: radio),
              const SizedBox(width: AppSpace.sm),
              if (art(40) case final a?) ...[a, const SizedBox(width: AppSpace.sm)],
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final name = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        heading,
                        if (taglineText != null) ...[const SizedBox(height: 2), taglineText],
                      ],
                    );
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Narrow cards (small phones, large text) put the price under the name.
                        if (box.maxWidth < 280) ...[
                          name,
                          const SizedBox(height: AppSpace.xs),
                          Align(alignment: AlignmentDirectional.centerStart, child: priceBlock(start: true)),
                        ] else
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: name),
                              const SizedBox(width: AppSpace.sm),
                              Flexible(child: priceBlock(start: false)),
                            ],
                          ),
                        const SizedBox(height: AppSpace.xs),
                        if (selected) ...[
                          Divider(height: 1, color: context.appColors.hairline),
                          const SizedBox(height: AppSpace.xs),
                        ],
                        factsText,
                      ],
                    );
                  },
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.of(context, AppMotion.fast),
          curve: AppMotion.curve,
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: selected
                ? Color.alphaBlend(scheme.primary.withValues(alpha: context.isDark ? 0.16 : 0.07), base)
                : base.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(AppRadius.card + 4),
            border: Border.all(
              color: selected ? scheme.primary : context.appColors.hairline,
              width: selected ? 2 : 1,
            ),
            boxShadow: selected
                ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.16), blurRadius: 18, offset: const Offset(0, 6))]
                : null,
          ),
          child: body,
        ),
      ),
    );
  }
}

/// The one button, pinned to the bottom on compact screens or inline below the cards on large ones.
class _BuyBar extends StatelessWidget {
  const _BuyBar({
    required this.label,
    required this.onBuy,
    required this.busy,
    required this.terms,
    this.onWeb,
    this.onContinueFree,
    this.inline = false,
    this.hasTrial = false,
  });
  final String label;
  final VoidCallback? onBuy;
  final bool busy;

  /// Price, renewal and cancellation terms, with the Terms and Privacy links.
  final Widget terms;
  final VoidCallback? onWeb;
  final VoidCallback? onContinueFree;
  final bool inline;
  final bool hasTrial;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final content = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(
          padding: inline
              ? EdgeInsets.only(bottom: math.max(bottom, AppSpace.sm))
              : EdgeInsets.fromLTRB(
                  AppSpace.lg,
                  AppSpace.lg,
                  AppSpace.lg,
                  math.max(bottom, AppSpace.md),
                ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.xs),
                child: Text(
                  hasTrial ? context.l10n.paywallTrustTrial : context.l10n.paywallTrustPaid,
                  key: const Key('paywallReassurance'),
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              GlowButton(
                key: const Key('paywallBuy'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  textStyle: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                onPressed: busy ? null : onBuy,
                child: busy
                    ? SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: scheme.onPrimary,
                        ),
                      )
                    : Text(label),
              ),
              if (onWeb != null)
                TextButton(
                  key: const Key('paywallWeb'),
                  onPressed: onWeb,
                  child: Text(context.l10n.subscribeOnWeb),
                ),
              if (onContinueFree != null)
                TextButton(
                  key: const Key('paywallContinueFree'),
                  onPressed: busy ? null : onContinueFree,
                  child: Text(
                    context.l10n.paywallContinueFree,
                    style: TextStyle(color: scheme.onSurfaceVariant),
                  ),
                ),
              const SizedBox(height: AppSpace.xs),
              terms,
            ],
          ),
        ),
      ),
    );
    if (inline) return content;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            scheme.surface.withValues(alpha: 0),
            scheme.surface,
            scheme.surface,
          ],
          stops: const [0, 0.25, 1],
        ),
      ),
      child: content,
    );
  }
}

/// Why the paywall has no plan cards.
enum _Empty { loading, notSold, failed, store }

/// Stands in for the plan cards when there are none: a spinner while they load, otherwise what
/// went wrong and a way to try again.
class _EmptyPlans extends StatelessWidget {
  const _EmptyPlans({required this.kind, required this.store, required this.onRetry});
  final _Empty kind;
  final String? store;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    if (kind == _Empty.loading) {
      return const Padding(
        key: Key('paywallLoading'),
        padding: EdgeInsets.symmetric(vertical: AppSpace.xxl),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final (icon, title, body) = switch (kind) {
      _Empty.notSold => (LucideIcons.store, l10n.paywallNotSoldTitle, l10n.paywallNotSoldBody),
      _Empty.store => (
        LucideIcons.wifiOff,
        l10n.paywallStoreEmptyTitle(store ?? ''),
        l10n.paywallStoreEmptyBody(store ?? ''),
      ),
      _ => (LucideIcons.cloudOff, l10n.paywallPlansFailedTitle, l10n.paywallPlansFailedBody),
    };
    return Container(
      key: Key('paywallEmpty-${kind.name}'),
      padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.xl, AppSpace.lg, AppSpace.lg),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: scheme.onSurfaceVariant),
          const SizedBox(height: AppSpace.sm),
          Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpace.xxs),
          Text(
            body,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
          ),
          if (kind != _Empty.notSold) ...[
            const SizedBox(height: AppSpace.md),
            OutlinedButton.icon(
              key: const Key('paywallRetry'),
              onPressed: onRetry,
              icon: const Icon(LucideIcons.rotateCw, size: 18),
              label: Text(l10n.tryAgain),
            ),
          ],
        ],
      ),
    );
  }
}

/// Free-trial days this person would get on [plan] where they would buy it (D-249, PLUS-TRIAL-PLAN),
/// or null. In a store, only what the store has confirmed for them, and only from Free: the store
/// alone decides who gets its introductory offer (App Store 3.1.2). On web checkout, the plan's
/// own trial while their one trial is still unused.
int? offeredTrialDays({
  required BillingSummary? billing,
  required Plan plan,
  required bool storeChannel,
  required String? source,
  required Map<String, StoreProduct> products,
  required Map<String, int> storeTrials,
}) {
  if (storeChannel) {
    if (billing != null && billing.planCode != 'free') return null;
    final product = source == null ? null : products[plan.storeProductIds[source]];
    return product == null ? null : storeTrials[product.id];
  }
  if (billing?.trialAvailable != true) return null;
  final days = plan.limits['trial_days']?.toInt();
  return days == null || days <= 0 ? null : days;
}
