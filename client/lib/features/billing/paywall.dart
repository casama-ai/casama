import 'dart:async';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart' show SchedulerPhase;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../../core/country_warmth.dart';
import '../../core/date_format.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../../core/haptics.dart';
import '../../core/number_format.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/remote_content.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../ui/celebration.dart';
import '../../ui/mascot.dart';
import '../../ui/outside_shell.dart';
import '../testimonials/testimonials.dart';
import '../chat/widgets/user_warmth_widgets.dart';
import 'billing_screen.dart';
import 'legacy_paywall.dart';
import 'paywall_tier_icons.dart';
import 'plan_change_sheet.dart';
import 'post_purchase_activation.dart';
import 'purchase_terms.dart' show casamaPrivacyUrl, casamaTermsUrl;
import 'setapp_membership.dart' show showSetappLimitNotice;
import 'win_back_offer_sheet.dart' show maybeShowWinBackOffer;

export 'legacy_paywall.dart' show LegacyPaywallScreen;

/// Tracks whether a [PaywallScreen] (or [LegacyPaywallScreen]) is currently mounted so first-run
/// overlays and post-reply prompts never stack on top of it.
class PaywallState {
  PaywallState._();

  static final isOpen = ValueNotifier<bool>(false);
  static var _openCount = 0;

  /// Synchronous read reflecting mounted paywall instances immediately.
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

  /// Internal lifecycle hook shared with [LegacyPaywallScreen].
  static void enter() {
    _openCount++;
    _sync();
  }

  /// Internal lifecycle hook shared with [LegacyPaywallScreen].
  static void exit() {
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

/// Viewport width at or above which the redesigned paywall opens in a centered elevated dialog
/// instead of taking over the full window.
const _kPaywallDialogBreakpoint = 760.0;

/// Opens the paywall over everything on screen, sheets and dialogs included, so it is never hidden
/// under the sheet that hit the limit. On large screens (>= 760 px wide) the new paywall opens in
/// a centered dark dialog; on phones it opens fullscreen. Pass `legacy: true` to open the previous
/// mascot-parade paywall temporarily kept in [LegacyPaywallScreen]. Returns true when the
/// workspace moved to a paid plan while it was open.
Future<bool> openPaywall(
  BuildContext context, {
  String? reason,
  String source = 'limit',
  String? tier,
  String? goalId,
  bool legacy = false,
}) async {
  // Setapp's rules forbid our own paywall: say what to do on a limit instead (docs/SETAPP-PLAN.md).
  if (!upsellsAllowed) {
    await showSetappLimitNotice(context, reason: reason, source: source);
    return false;
  }
  // Never stack two paywalls on top of each other from a rapid double-tap.
  if (PaywallState.active) return false;
  final nav = _rootNavigatorOf(context);
  final size = MediaQuery.maybeSizeOf(context) ?? MediaQuery.sizeOf(nav.context);
  final showDialog = !legacy && size.width >= _kPaywallDialogBreakpoint;
  final startPlan = ProviderScope.containerOf(nav.context, listen: false)
      .read(billingProvider)
      .value
      ?.planCode;
  bool finish(bool? upgraded, {Future<bool?>? routeCompleted}) {
    final ctx = nav.context;
    if (upgraded != true) {
      // D-702: offer the calm 1-year non-subscription pass / sale after a Free user dismisses.
      // Wait for the route exit transition + one frame so PaywallScreen.dispose() has called
      // PaywallState.exit() before the win-back sheet checks PaywallState.active.
      if (ctx.mounted && source != 'win_back') {
        final effectivePlan =
            startPlan ??
            ProviderScope.containerOf(ctx, listen: false)
                .read(billingProvider)
                .value
                ?.planCode;
        if (effectivePlan == 'free') {
          unawaited(() async {
            if (routeCompleted != null) await routeCompleted;
            if (!ctx.mounted) return;
            final frame = Completer<void>();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!frame.isCompleted) frame.complete();
            });
            WidgetsBinding.instance.ensureVisualUpdate();
            await frame.future;
            if (!ctx.mounted) return;
            await maybeShowWinBackOffer(ctx, source: source);
          }());
        }
      }
      return false;
    }
    if (ctx.mounted) {
      final container = ProviderScope.containerOf(ctx, listen: false);
      final billing = container.read(billingProvider).value;
      final isTrial = isTrialingBilling(billing);
      if (billing != null &&
          billing.planCode != 'free' &&
          (startPlan == 'free' || isTrial)) {
        unawaited(
          showPostPurchaseActivation(
            ctx,
            planCode: billing.planCode,
            planName: billing.planName,
            isTrial: isTrial,
            trialDays: activeTrialDaysFromBilling(billing),
            source: source,
          ),
        );
      }
    }
    return true;
  }
  if (showDialog) {
    final route = RawDialogRoute<bool>(
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      barrierLabel: MaterialLocalizations.of(nav.context).modalBarrierDismissLabel,
      transitionDuration: MediaQuery.disableAnimationsOf(nav.context)
          ? Duration.zero
          : const Duration(milliseconds: 220),
      transitionBuilder: (ctx, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
      pageBuilder: (dialogContext, _, _) {
        final viewport = MediaQuery.sizeOf(dialogContext);
        final maxHeight = math.min(860.0, viewport.height * 0.92);
        final theme = _CasamaPaywallTheme.of(dialogContext);
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              key: const Key('paywallDialog'),
              constraints: BoxConstraints(
                maxWidth: 560,
                maxHeight: math.max(420, maxHeight),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.background,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: theme.border, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: theme.isDark ? 0.58 : 0.22),
                      blurRadius: 42,
                      offset: const Offset(0, 18),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(23),
                  child: PaywallScreen(
                    reason: reason,
                    source: source,
                    tier: tier,
                    goalId: goalId,
                    inDialog: true,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
    final upgraded = await nav.push<bool>(route);
    return finish(upgraded, routeCompleted: route.completed);
  }
  final route = MaterialPageRoute<bool>(
    fullscreenDialog: true,
    // Over the whole app, so it keeps clear of a folding phone's strip and fold itself (D-411).
    builder: (_) => OutsideShell(
      child: legacy
          ? LegacyPaywallScreen(
              reason: reason,
              source: source,
              tier: tier,
              goalId: goalId,
            )
          : PaywallScreen(
              reason: reason,
              source: source,
              tier: tier,
              goalId: goalId,
            ),
    ),
  );
  final upgraded = await nav.push<bool>(route);
  return finish(upgraded, routeCompleted: route.completed);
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

/// Offer kind for a plan code (`regular`, `sale`, `prepaid_1time`; D-702).
String paywallOfferKindOf(String planCode) {
  final c = planCode.toLowerCase();
  if (c.contains('_1time')) return 'prepaid_1time';
  if (c.contains('_sale')) return 'sale';
  return 'regular';
}

/// Picks the best dismiss win-back offer plan (prefers 1-time prepaid annual, falls back to sale).
Plan? winBackOfferPlan(Iterable<Plan> plans, {String tier = 'lite'}) {
  Plan? prepaid;
  Plan? sale;
  for (final p in plans) {
    if (paywallTierOf(p.code) != tier) continue;
    final kind = paywallOfferKindOf(p.code);
    if (kind == 'prepaid_1time') prepaid ??= p;
    if (kind == 'sale') sale ??= p;
  }
  return prepaid ?? sale;
}

/// The paid plans grouped into tiers by base code (`x`, `x_weekly` and `x_yearly` share one), in
/// catalog order. Special win-back/prepaid offers (`_1time`, `_sale`) stay out of regular tiers.
List<PaywallTier> paywallTiers(Iterable<Plan> plans) {
  final order = <String>[];
  final by = {for (final p in PaywallPeriod.values) p: <String, Plan>{}};
  for (final p in plans) {
    if (paywallOfferKindOf(p.code) != 'regular') continue;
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
  for (final suffix in const [
    '_1time_yearly',
    '_yearly_sale',
    '_1time_monthly',
    '_monthly_sale',
    '_1time_weekly',
    '_weekly_sale',
    '_yearly',
    '_weekly',
  ]) {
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

/// The period the paywall opens on for one tier's plans, given in display order: the first plan
/// with a free trial for this person, else the first plan (Weekly; D-673).
PaywallPeriod paywallOpeningPeriod(
  List<(PaywallPeriod, Plan)> plans, {
  required int? Function(Plan plan) trialDays,
}) {
  for (final (period, plan) in plans) {
    if ((trialDays(plan) ?? 0) > 0) return period;
  }
  return plans.firstOrNull?.$1 ?? PaywallPeriod.week;
}

/// The tiers marked "Most popular": the ones the server marks (D-332). A server from before the
/// marks existed badges Pro.
Set<String> popularPaywallTiers(List<PaywallTier> tiers) {
  if (tiers.length < 2) return const {};
  final marked = tiers.expand((t) => t.plans).any((p) => p.paywallPopular != null);
  if (!marked) return tiers.any((t) => t.code == 'pro') ? const {'pro'} : const {};
  return {for (final t in tiers) if (t.plans.any((p) => p.paywallPopular == true)) t.code};
}

/// ISO 4217 currencies conventionally formatted without fractional digits.
const _zeroDecimalCurrencies = {
  'BIF',
  'CLP',
  'DJF',
  'GNF',
  'HUF',
  'IDR',
  'ISK',
  'JPY',
  'KMF',
  'KRW',
  'MGA',
  'PYG',
  'RWF',
  'TWD',
  'UGX',
  'VND',
  'VUV',
  'XAF',
  'XOF',
  'XPF',
};

/// True when [currencyCode] is normally displayed with 0 decimal places (e.g. JPY, KRW, VND).
bool isZeroDecimalCurrency(String currencyCode) =>
    _zeroDecimalCurrencies.contains(currencyCode.toUpperCase());

/// Outcome-first headline facts for a plan (MONETIZATION-AND-ONBOARDING-PLAN §2.2):
/// lead with daily capacity, monthly task volume, cloud computer hours, and bots/proactive count
/// rather than raw API credit dollar pass-through.
List<String> paywallFacts(
  AppLocalizations l10n,
  Map<String, num> limits, {
  Map<String, num>? freeLimits,
  bool email = false,
  String? tierCode,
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
  final computerHours = limits['computer_hours']?.toInt() ?? 0;
  final isZeroComputerPaid =
      computerHours <= 0 &&
      (tierCode == 'lite' ||
          (limits['monthly_credits_usd'] != null && limits['monthly_credits_usd']! >= 0.8));

  return [
    if (daily != null && daily > 0)
      if (mult != null && mult >= 2)
        l10n.paywallFactDailyLimitMultiple(mult, fmtUsd(daily))
      else
        l10n.paywallFactDailyLimit(fmtUsd(daily)),
    if (limits['monthly_credits_usd'] case final v? when v > 0)
      l10n.paywallFactTasks(((v / 0.009) / 50).round() * 50),
    if (computerHours > 0) l10n.paywallFactHours(computerHours),
    if (isZeroComputerPaid) ...[
      'AI image creation & editing',
      'Casama Pages, slides & file tools',
    ],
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

/// Adaptive Casama brand palette (Orchid, Rose, Periwinkle) for light and dark themes.
@immutable
class _CasamaPaywallTheme {
  const _CasamaPaywallTheme({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.foreground,
    required this.secondaryText,
    required this.accent,
    required this.accentLight,
    required this.accentDeep,
    required this.ctaGradient,
    required this.ctaForeground,
    required this.border,
    required this.toolbarButtonBg,
    required this.toolbarButtonFg,
    required this.wallpaperAsset,
    required this.heroVideoAsset,
    required this.heroPosterAsset,
    required this.heroScrimTop,
    required this.headlineShadow,
    required this.subheadlineShadow,
    required this.savingsBadgeColors,
  });

  static const light = _CasamaPaywallTheme(
    brightness: Brightness.light,
    background: Color(0xFFFCF3FB),
    surface: Color(0xD8FFFFFF),
    surfaceRaised: Color(0xFFF5E8F7),
    foreground: Color(0xFF201A1E),
    secondaryText: Color(0xFF5E5262),
    accent: Color(0xFF9C3A9E),
    accentLight: Color(0xFFB8407F),
    accentDeep: Color(0xFF5562CF),
    ctaGradient: [Color(0xFF9C3A9E), Color(0xFFB8407F), Color(0xFF5562CF)],
    ctaForeground: Colors.white,
    border: Color(0xFFE3CEE8),
    toolbarButtonBg: Color(0x18201A1E),
    toolbarButtonFg: Color(0xFF201A1E),
    wallpaperAsset: 'assets/scene/paywall-bg-light.webp',
    heroVideoAsset: 'assets/video/paywall-hero-light.mp4',
    heroPosterAsset: 'assets/video/paywall-hero-light-poster.jpg',
    heroScrimTop: Color(0x45FCF3FB),
    headlineShadow: Shadow(color: Color(0x99FCF3FB), blurRadius: 10),
    subheadlineShadow: Shadow(color: Color(0x88FCF3FB), blurRadius: 8),
    savingsBadgeColors: [Color(0xFFB8407F), Color(0xFF8C2F90)],
  );

  static const dark = _CasamaPaywallTheme(
    brightness: Brightness.dark,
    background: Color(0xFF140F17),
    surface: Color(0xD4231A29),
    surfaceRaised: Color(0xFF32243B),
    foreground: Color(0xFFF7F1F8),
    secondaryText: Color(0xFFCBBDD2),
    accent: Color(0xFFC459C7),
    accentLight: Color(0xFFF2B0EC),
    accentDeep: Color(0xFF6366F1),
    ctaGradient: [Color(0xFFB94BC0), Color(0xFFD64B93), Color(0xFF5D69E0)],
    ctaForeground: Colors.white,
    border: Color(0xFF4B3757),
    toolbarButtonBg: Color(0x24FFFFFF),
    toolbarButtonFg: Colors.white,
    wallpaperAsset: 'assets/scene/paywall-bg-dark.webp',
    heroVideoAsset: 'assets/video/paywall-hero.mp4',
    heroPosterAsset: 'assets/video/paywall-hero-poster.jpg',
    heroScrimTop: Colors.black45,
    headlineShadow: Shadow(color: Colors.black54, blurRadius: 12),
    subheadlineShadow: Shadow(color: Colors.black45, blurRadius: 8),
    savingsBadgeColors: [Color(0xFF9C3A9E), Color(0xFF6B2270)],
  );

  static _CasamaPaywallTheme of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color foreground;
  final Color secondaryText;
  final Color accent;
  final Color accentLight;
  final Color accentDeep;
  final List<Color> ctaGradient;
  final Color ctaForeground;
  final Color border;
  final Color toolbarButtonBg;
  final Color toolbarButtonFg;
  final String wallpaperAsset;
  final String heroVideoAsset;
  final String heroPosterAsset;
  final Color heroScrimTop;
  final Shadow headlineShadow;
  final Shadow subheadlineShadow;
  final List<Color> savingsBadgeColors;

  bool get isDark => brightness == Brightness.dark;
  double get cornerRadius => 20;

  ThemeData toTheme(BuildContext context) {
    final parentText = Theme.of(context).textTheme;
    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      fontFamily: parentText.bodyMedium?.fontFamily,
    );
    final scheme = isDark
        ? ColorScheme.dark(
            primary: accent,
            onPrimary: ctaForeground,
            secondary: accentLight,
            onSecondary: ctaForeground,
            tertiary: accentDeep,
            surface: surface,
            onSurface: foreground,
            surfaceContainerHigh: surface,
            surfaceContainerHighest: surfaceRaised,
            onSurfaceVariant: secondaryText,
            outline: border,
            outlineVariant: border,
          )
        : ColorScheme.light(
            primary: accent,
            onPrimary: ctaForeground,
            secondary: accentLight,
            onSecondary: ctaForeground,
            tertiary: accentDeep,
            surface: surface,
            onSurface: foreground,
            surfaceContainerHigh: surface,
            surfaceContainerHighest: surfaceRaised,
            onSurfaceVariant: secondaryText,
            outline: border,
            outlineVariant: border,
          );
    return base.copyWith(
      scaffoldBackgroundColor: background,
      colorScheme: scheme,
    );
  }
}

/// Core-style Casama paywall: muted looping video hero header, dark gold-on-obsidian palette,
/// staggered entrance, compact tier selector, trial toggle (Android/web/desktop only), trial
/// timeline, stacked plan cards with "BEST VALUE" ribbon + "Save N%" badge + "More plans",
/// live testimonials carousel, legal links + disclosure, and sticky stadium-pill gradient CTA
/// (docs/PAYWALL-CORE-REDESIGN-PLAN.md).
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({
    super.key,
    this.reason,
    this.source = 'limit',
    this.tier,
    this.goalId,
    this.inDialog = false,
  });

  /// Why it opened, in the server's words ("Your plan allows 2 bots."). Shown as a small pill.
  final String? reason;
  final String source;

  /// The tier to open on (`pro` from the "Upgrade to Pro" banner), instead of the default one.
  final String? tier;

  /// Optional goal picked during onboarding (`morning_inbox`, `web_research`, `build_automate`,
  /// `personal_assistant`) to personalize the first-run hero (docs/ONBOARDING-UX-PLAN.md D12).
  final String? goalId;

  /// True when presented inside a centered dialog on large screens.
  final bool inDialog;

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const _maxVisiblePlans = 2;

  late final AnimationController _entranceController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 820),
  );
  var _entranceStarted = false;

  /// Sources that require Plus or higher (cloud computer, voice call, AI video; D-702).
  static const _plusOnlySources = {
    'computer',
    'computer_hours',
    'feature_computers',
    'voice_call',
    'media_video',
  };

  late String? _tier =
      widget.tier ?? (_plusOnlySources.contains(widget.source) ? 'plus' : null);
  PaywallPeriod? _pickedPeriod;
  var _showAllPlans = false;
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
    PaywallState.enter();
    WidgetsBinding.instance.addObserver(this);
    // Store purchases and restores are verified by the server as they arrive.
    ref.read(purchaseVerifierProvider);
    _startPlan = ref.read(billingProvider).value?.planCode;
    final listed = ref.read(storeProductsProvider);
    if (ref.read(storeProvider).source != null &&
        (listed.hasError || (listed.value?.isEmpty ?? false))) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ref.invalidate(storeProductsProvider);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _entranceController.value = 1;
      _entranceStarted = true;
    } else if (!_entranceStarted) {
      _entranceStarted = true;
      unawaited(_entranceController.forward());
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
    PaywallState.exit();
    WidgetsBinding.instance.removeObserver(this);
    _entranceController.dispose();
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

  /// The currency a plan's price shows in: the store's, else the web's (USD or Dodo's local one).
  static String _priceCurrency(Plan p, String? source, Map<String, StoreProduct> products) {
    final product = source == null ? null : products[p.storeProductIds[source]];
    return product?.currencyCode ?? (product == null ? p.priceCurrency : null) ?? 'USD';
  }

  void _close() {
    if (_busy) return;
    Navigator.of(context).pop(false);
  }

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
      _trackPurchaseStarted(
        store: 'dodo',
        productId: p.code,
        currency: p.priceCurrency ?? 'USD',
        planCode: p.code,
      );
      if (outcome == PlanChangeOutcome.changed) ref.invalidate(billingProvider);
      return;
    }
    _trackPurchaseStarted(
      store: 'dodo',
      productId: p.code,
      currency: p.priceCurrency ?? 'USD',
      planCode: p.code,
    );
    final url = await ref.read(backendProvider).checkoutUrl(_orgId, planCode: p.code);
    if (url != null) {
      await ref.read(openUrlProvider)(url);
    } else if (mounted) {
      ref.invalidate(billingProvider);
    }
  });

  void _trackPurchaseStarted({
    required String store,
    required String productId,
    String currency = 'USD',
    String? planCode,
  }) {
    final warmthOn = remoteFlag(ref, 'user_warmth_enabled', fallback: true);
    final countryCode = CountryWarmthCatalog.resolveCountry(
      storefrontCountry: ref.read(storefrontProvider).value,
      serverCountry: ref.read(planCatalogProvider).value?.country,
    );
    final countryPersonalized = warmthOn && CountryWarmthCatalog.lookup(countryCode) != null;
    final resolvedTier = planCode != null ? paywallTierOf(planCode) : _tier;
    final offerKind = planCode != null ? paywallOfferKindOf(planCode) : 'regular';
    unawaited(
      Analytics.capture(
        'purchase_started',
        properties: {
          'store': store,
          'kind': 'subscription',
          'product_id': productId,
          'tier': ?resolvedTier,
          'offer_kind': offerKind,
          'source': widget.source,
          'price_currency': currency,
          'localized': currency != 'USD',
          'country_personalized': countryPersonalized,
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

  Future<void> _store(StoreProduct product, {String? planCode}) => _run(() {
    _trackPurchaseStarted(
      store: ref.read(storeProvider).source ?? 'store',
      productId: product.id,
      currency: product.currencyCode ?? 'USD',
      planCode: planCode,
    );
    return ref.read(storeProvider).buy(product, orgId: _orgId);
  });

  Future<void> _restore() => _run(() async {
    await ref.read(storeProvider).restore(orgId: _orgId);
    if (mounted) showSuccess(context, context.l10n.restoreStarted);
  });

  Widget _reveal({
    required double start,
    required double end,
    required Widget child,
  }) {
    final opacity = _entranceController.drive(
      CurveTween(curve: Interval(start, end, curve: Curves.easeOutCubic)),
    );
    final offset = opacity.drive(
      Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero),
    );
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(position: offset, child: child),
    );
  }

  double _heroHeight(BuildContext context, double availableHeight) {
    if (widget.inDialog) {
      return (availableHeight * 0.30).clamp(150.0, 230.0);
    }
    final viewport = MediaQuery.sizeOf(context).height;
    final height = viewport.isFinite && viewport > 0 ? viewport * 0.35 : 320.0;
    return height.clamp(120.0, 440.0);
  }

  void _logPlanSelect(Plan picked, String? orgId) {
    Analytics.log('paywall_plan_select', {
      'plan': picked.code,
      'interval': picked.interval.value,
      'source': widget.source,
    });
    unawaited(
      ref.read(backendProvider).recordFunnelEvent(
        event: RecordFunnelEventRequestEventEnum.paywallPlanSelect,
        orgId: orgId,
        source: widget.source,
        detail: picked.code,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final t = _CasamaPaywallTheme.of(context);

    // The plan changed to a paid one while the paywall was open: celebrate and go back.
    ref.listen(billingProvider, (_, next) {
      final code = next.value?.planCode;
      if (code == null) return;
      if (_startPlan == null) {
        _startPlan = code;
        return;
      }
      if (code == _startPlan || code == 'free') return;
      _startPlan = code;
      _upgraded = true;
      showCelebration(
        context,
        l10n.paywallWelcomePlan(next.value!.planName),
        mascot: Mascot.starry,
      );
      Navigator.of(context).pop(true);
    });
    // Say what happened to a store purchase that didn't simply go through (D-248).
    ref.listen(purchaseOutcomeProvider, (_, next) {
      final o = next.value;
      final text = o == null ? null : purchaseOutcomeText(l10n, o);
      if (text == null || !mounted) return;
      showToast(
        context,
        text,
        kind: o == PurchaseOutcome.restored ? ToastKind.success : ToastKind.info,
      );
    });

    final billing = ref.watch(billingProvider).value;
    final catalog = ref.watch(planCatalogProvider).value;
    final products =
        ref.watch(storeProductsProvider).value ?? const <String, StoreProduct>{};
    final storeTrials =
        ref.watch(storeTrialsProvider).value ?? const <String, int>{};
    final source = ref.watch(storeProvider).source;
    final platform = ref.watch(platformProvider);
    final isApplePlatform =
        !kIsWeb && (platform == TargetPlatform.iOS || platform == TargetPlatform.macOS);
    final channels = purchaseChannels(
      platform: platform,
      isWeb: kIsWeb,
      storefront: ref.watch(storefrontProvider).value,
    );
    final org = ref.watch(currentOrgProvider);
    final isAdmin = org != null && org.role != OrgRole.member;
    final storeChannel = channels.any((c) => c != PurchaseChannel.web);

    final storeOnly =
        storeChannel &&
        !channels.contains(PurchaseChannel.web) &&
        (source != null || channels.contains(PurchaseChannel.amazon));
    // Remote switch `lite_tier_enabled` (D-702): hides Lite until store/Dodo SKUs are verified live,
    // unless the workspace is already on Lite.
    final liteEnabled =
        remoteFlag(ref, 'lite_tier_enabled', fallback: false) ||
        paywallTierOf(billing?.planCode ?? '') == 'lite';
    final sellable = (catalog?.plans ?? const <Plan>[]).where(
      (p) =>
          (liteEnabled || paywallTierOf(p.code) != 'lite') &&
          (!storeOnly || products.isEmpty || products[p.storeProductIds[source]] != null),
    );
    final tiers = paywallTiers(sellable);

    final catalogState = ref.watch(planCatalogProvider);
    final productsState = ref.watch(storeProductsProvider);
    bool waiting(AsyncValue<Object?> v) => !v.hasValue && !v.hasError;
    final storeGaveNothing =
        storeOnly && !waiting(productsState) && (productsState.hasError || products.isEmpty);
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

    final tier =
        tiers.where((item) => item.code == _tier).firstOrNull ??
        tiers.where((item) => item.code == defaultPaywallTier(tiers, billing?.planCode)).firstOrNull;

    // Remote switch `paywall_weekly_first` (off by default per D-702: Annual first, matching
    // Stackwares winners where 75-85% of revenue is Annual).
    final weeklyFirst = remoteFlag(ref, 'paywall_weekly_first', fallback: false);
    final tierPlans = <(PaywallPeriod, Plan)>[
      if (weeklyFirst) ...[
        if (tier?.weekly case final w?) (PaywallPeriod.week, w),
        if (tier?.yearly case final y?) (PaywallPeriod.year, y),
        if (tier?.monthly case final m?) (PaywallPeriod.month, m),
      ] else ...[
        if (tier?.yearly case final y?) (PaywallPeriod.year, y),
        if (tier?.weekly case final w?) (PaywallPeriod.week, w),
        if (tier?.monthly case final m?) (PaywallPeriod.month, m),
      ],
    ];
    final availablePeriods = [for (final entry in tierPlans) entry.$1];
    final paying = billing != null && billing.planCode != 'free' && billing.comp == null;
    // Someone who already has a plan in this tier (paid or free from Casama) opens on it.
    final ownCodes = {?billing?.planCode, ?billing?.comp?.planCode};
    final ownPeriod = tierPlans.where((e) => ownCodes.contains(e.$2.code)).firstOrNull?.$1;
    final catalogDefaultPeriod = (catalog?.plans ?? const <Plan>[])
        .where((p) => p.paywallDefault == true)
        .firstOrNull
        ?.let(paywallPeriodOf);
    final defaultPeriod = weeklyFirst
        ? ownPeriod ?? paywallOpeningPeriod(
            tierPlans,
            trialDays: (plan) => paying
                ? null
                : offeredTrialDays(
                    billing: billing,
                    plan: plan,
                    storeChannel: storeChannel,
                    source: source,
                    products: products,
                    storeTrials: storeTrials,
                  ),
          )
        : ownPeriod ??
            (tiers.any((t) => t.serverDefault != null)
                ? defaultPaywallPeriod(tiers)
                : (catalogDefaultPeriod ?? defaultPaywallPeriod(tiers)));
    final pickedPeriod = _pickedPeriod ?? defaultPeriod;
    final period = availablePeriods.contains(pickedPeriod) || availablePeriods.isEmpty
        ? pickedPeriod
        : availablePeriods.contains(PaywallPeriod.year)
        ? PaywallPeriod.year
        : availablePeriods.first;

    final selected = tier?.planFor(period);
    final selectedPeriod = selected == null ? null : paywallPeriodOf(selected);

    final warmthOn = remoteFlag(ref, 'user_warmth_enabled', fallback: true);
    final resolvedCountryCode = CountryWarmthCatalog.resolveCountry(
      storefrontCountry: ref.watch(storefrontProvider).value,
      serverCountry: catalog?.country,
    );
    final countryWarmth = warmthOn ? CountryWarmthCatalog.lookup(resolvedCountryCode) : null;
    final viewCurrency = selected == null
        ? 'USD'
        : _priceCurrency(selected, storeChannel ? source : null, products);
    final regionalPricingActive =
        (catalog?.regionalPricing == true) ||
        (storeChannel && (countryWarmth?.pppTier == true) && viewCurrency != 'USD');

    // Store apps wait for the store's trial answer, so the opening plan logged is the one shown.
    final trialsKnown = !storeChannel || !waiting(ref.watch(storeTrialsProvider));
    if (!_viewLogged && empty == null && selected != null && trialsKnown) {
      _viewLogged = true;
      Analytics.log('paywall_view', {
        'source': widget.source,
        'paywall_kind': 'regular',
        if (tier != null) 'default_tier': tier.code,
        'default_plan': selected.code,
        'default_period': (selectedPeriod ?? period).name,
        'price_currency': viewCurrency,
        'localized': viewCurrency != 'USD',
        'country_personalized': countryWarmth != null,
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
      if (countryWarmth != null) {
        Analytics.log('paywall_regional_banner_shown', {
          'country_code': countryWarmth.code,
          'ppp_tier': countryWarmth.pppTier,
          'currency': viewCurrency,
          'source': widget.source,
        });
      }
      unawaited(
        ref.read(backendProvider).recordFunnelEvent(
          event: RecordFunnelEventRequestEventEnum.paywallView,
          orgId: org?.id,
          source: widget.source,
          detail: selected.code,
        ),
      );
    }

    final comp = billing?.comp;
    final keepComp =
        comp != null && selected?.code == comp.planCode && !DateTime.now().isBefore(comp.keepFrom);
    final isCurrent = selected != null && selected.code == billing?.planCode && !keepComp;
    final free = catalog?.plans.where((p) => p.interval.value == 'none').firstOrNull;

    StoreProduct? productFor(Plan p) {
      if (!storeChannel || source == null) return null;
      return products[p.storeProductIds[source]];
    }

    String? rawPriceFor(Plan p) => productFor(p)?.price ?? p.priceLabel;

    double? amountOf(Plan? p) {
      if (p == null) return null;
      final product = productFor(p);
      if (product != null) return product.amount;
      // Web: Dodo's price in the buyer's currency when the server has one (DODO-LOCALIZATION-PLAN).
      if (p.priceAmount != null) return p.priceAmount!.toDouble();
      final m = RegExp(r'[0-9][0-9,]*(\.[0-9]+)?').firstMatch(p.priceLabel ?? '');
      return m == null ? null : double.tryParse(m.group(0)!.replaceAll(',', ''));
    }

    String currencyOf(Plan? p) {
      final product = p == null ? null : productFor(p);
      if (product == null) return p?.priceCurrency ?? 'USD';
      return product.currencyCode ?? 'USD';
    }

    String money(double v, String code, {int? decimalDigits}) => v.humanizedCurrency(
      l10n.localeName,
      code,
      decimalDigits:
          decimalDigits ??
          (isZeroDecimalCurrency(code) || v == v.roundToDouble() ? 0 : 2),
    );

    String zeroMoney(Plan p) => money(0, currencyOf(p), decimalDigits: 0);

    /// Localized billing price with core period suffix ("$390/year", "$39/month", "$12/week").
    String billingPriceOf(Plan p) {
      final product = productFor(p);
      final pPeriod = paywallPeriodOf(p);
      final basePrice = product?.price ??
          (amountOf(p) != null
              ? money(amountOf(p)!, currencyOf(p))
              : (p.priceLabel ?? ''));
      if (basePrice.isEmpty) return '';
      if (basePrice.contains('/')) return basePrice.replaceAll(' / ', '/');
      return switch (pPeriod) {
        PaywallPeriod.year => l10n.paywallCorePricePerYear(basePrice),
        PaywallPeriod.month => l10n.paywallCorePricePerMonth(basePrice),
        PaywallPeriod.week => l10n.paywallCorePricePerWeek(basePrice),
        null => basePrice,
      };
    }

    /// Per-week comparison price ("$7.50/week") for monthly and yearly plans (core_paywall_flutter).
    String? comparisonWeeklyPrice(Plan p) {
      final pPeriod = paywallPeriodOf(p);
      if (pPeriod == null || pPeriod == PaywallPeriod.week) return null;
      final amount = amountOf(p);
      if (amount == null || amount <= 0) return null;
      final days = pPeriod == PaywallPeriod.year ? 365.0 : 365.0 / 12.0;
      final perWeek = (amount / days) * 7.0;
      final code = currencyOf(p);
      return l10n.paywallCorePricePerWeek(
        money(perWeek, code, decimalDigits: isZeroDecimalCurrency(code) ? 0 : 2),
      );
    }

    int? savingsPercentFor(PaywallTier currentTierObj, Plan p) {
      if (paywallPeriodOf(p) != PaywallPeriod.year) return null;
      final m = amountOf(currentTierObj.monthly);
      final y = amountOf(p);
      if (m == null || y == null || m <= 0) return null;
      final pct = ((1 - y / (12 * m)) * 100).floor();
      return pct >= 10 ? pct : null;
    }

    final paidVia =
        billing != null && billing.planCode != 'free' && comp == null ? billing.source_.value : null;
    final storeSub = paidVia == 'app_store' || paidVia == 'google_play';
    final elsewhere = storeSub && paidVia != source;
    final webSub = paidVia == 'dodo';

    int? trialDaysForPlan(Plan? p) {
      if (p == null || paidVia != null) return null;
      return offeredTrialDays(
        billing: billing,
        plan: p,
        storeChannel: storeChannel,
        source: source,
        products: products,
        storeTrials: storeTrials,
      );
    }

    final activeTrialDays = trialDaysForPlan(selected);
    _lastTrialDays = activeTrialDays ?? 0;

    // Trial toggle eligibility (Android/web/desktop only, never iOS/macOS).
    final trialPlansInTier = [
      for (final entry in tierPlans)
        if ((trialDaysForPlan(entry.$2) ?? 0) > 0) entry,
    ];
    final nonTrialPlansInTier = [
      for (final entry in tierPlans)
        if ((trialDaysForPlan(entry.$2) ?? 0) == 0) entry,
    ];
    final showTrialToggle =
        !isApplePlatform &&
        empty == null &&
        paidVia == null &&
        trialPlansInTier.isNotEmpty;
    final trialEnabled = (activeTrialDays ?? 0) > 0;
    final canSwitchTrial =
        !_busy && trialPlansInTier.isNotEmpty && nonTrialPlansInTier.isNotEmpty;

    // Switching / upgrade / core CTA copy.
    final currentTierCode = billing == null ? null : paywallTierOf(billing.planCode);
    final tierRank = {for (final (i, item) in tiers.indexed) item.code: i};
    String? switchLabel;
    if (paidVia != null && selected != null && !isCurrent && currentTierCode != null) {
      final selectedTier = paywallTierOf(selected.code);
      if (selectedTier == currentTierCode) {
        switchLabel = l10n.paywallSwitchTo(
          selectedPeriod == PaywallPeriod.year
              ? l10n.paywallYearly
              : selectedPeriod == PaywallPeriod.week
              ? l10n.paywallWeekly
              : l10n.paywallMonthly,
        );
      } else if ((tierRank[selectedTier] ?? 0) < (tierRank[currentTierCode] ?? 0)) {
        switchLabel = l10n.paywallSwitchTo(tier!.name);
      }
    }

    // Core CTA label:
    // - Free trial plan: "Start N-Day Free Trial" (or "Start Free Trial")
    // - Paid plan: "Continue"
    // - Existing subscriber / comp / current plan states preserved.
    VoidCallback? buy;
    String buyLabel = l10n.paywallContinue;
    String? note;
    String? termsStore;
    if (isCurrent) {
      buyLabel = comp != null && comp.planCode == selected.code
          ? l10n.compFreeUntil(comp.endsAt.toLocal().formattedWeekdayDate(context))
          : l10n.currentPlan;
    } else if (selected != null && isAdmin) {
      final product = webSub ? null : productFor(selected);
      final coreStartLabel = activeTrialDays != null && activeTrialDays > 0
          ? l10n.paywallCoreStartTrial(activeTrialDays)
          : l10n.paywallContinue;
      if (elsewhere) {
        note = l10n.subscribedThroughStoreNote(paidVia ?? '');
      } else if (product != null) {
        buy = () => _store(product, planCode: selected.code);
        buyLabel = keepComp
            ? l10n.compKeepPlan(tier?.name ?? selected.name)
            : switchLabel ?? coreStartLabel;
        termsStore = source;
      } else if (channels.contains(PurchaseChannel.web) && selected.web) {
        buy = () => _web(selected, existingSub: webSub);
        buyLabel = keepComp
            ? l10n.compKeepPlan(tier?.name ?? selected.name)
            : switchLabel ?? coreStartLabel;
      } else if (webSub) {
        note = channels.contains(PurchaseChannel.web)
            ? l10n.subscribedOnWebNote
            : l10n.subscribedOutsideAppNote;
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

    final selectedBillingPrice = selected == null ? '' : billingPriceOf(selected);
    final String? ctaSubtext = selected == null || isCurrent || selectedBillingPrice.isEmpty
        ? null
        : activeTrialDays != null && activeTrialDays > 0
        ? l10n.paywallCoreCtaTrialTerms(zeroMoney(selected), selectedBillingPrice)
        : l10n.paywallCoreCtaRenewingTerms(selectedBillingPrice);

    final includesComputer =
        selected == null || (selected.limits['computer_hours'] ?? 0) > 0;
    final (heroTitle, heroSubtitle) = _heroCopy(
      l10n,
      source: widget.source,
      planName: tier?.name ?? 'Plus',
      trialDays: activeTrialDays,
      goalId: widget.goalId,
      includesComputer: includesComputer,
    );

    final benefits = selected == null
        ? const <String>[]
        : paywallFacts(
            l10n,
            selected.limits,
            freeLimits: free?.limits,
            email: remoteFlag(ref, 'bot_email'),
            tierCode: tier?.code,
          );

    final isOnboardingOffer =
        widget.source == 'onboarding_offer' || widget.source == 'post_value_offer';
    final openUrl = ref.read(openUrlProvider);

    // Core subscription disclosure text.
    final String? disclosureText;
    if (selected == null || selectedBillingPrice.isEmpty) {
      disclosureText = null;
    } else {
      final charge = activeTrialDays != null && activeTrialDays > 0
          ? l10n.paywallCoreDisclosureTrialCharge(activeTrialDays, selectedBillingPrice)
          : l10n.paywallCoreDisclosurePurchaseCharge(selectedBillingPrice);
      final cancellation = l10n.paywallCoreCancelStore(termsStore ?? 'web');
      disclosureText =
          '${l10n.paywallCoreDisclosureFreeTier} ${l10n.paywallCoreDisclosure(charge, selectedBillingPrice, cancellation)}';
    }

    return Theme(
      data: t.toTheme(context),
      child: Scaffold(
        backgroundColor: t.background,
        body: PopScope<Object?>(
          canPop: !_busy,
          child: AbsorbPointer(
            absorbing: _busy,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final heroHeight = _heroHeight(context, constraints.maxHeight);
                final visiblePlans = _visiblePlans(tierPlans, selected);
                final collapsible = tierPlans.length > _maxVisiblePlans;
                final featuredPlanCode = tier?.yearly?.code ?? tierPlans.firstOrNull?.$2.code;

                return Stack(
                  children: [
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              t.wallpaperAsset,
                              key: const Key('paywallWallpaper'),
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                              excludeFromSemantics: true,
                              filterQuality: FilterQuality.medium,
                              errorBuilder: (_, _, _) => ColoredBox(color: t.background),
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: t.background.withValues(alpha: t.isDark ? 0.24 : 0.16),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: _CoreVideoHero(
                        asset: t.heroVideoAsset,
                        posterAsset: t.heroPosterAsset,
                        theme: t,
                        height: heroHeight,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: heroHeight,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                t.heroScrimTop,
                                Colors.transparent,
                                t.background.withValues(alpha: t.isDark ? 0.72 : 0.65),
                                t.background.withValues(alpha: t.isDark ? 0.94 : 0.88),
                              ],
                              stops: const [0, 0.36, 0.82, 1],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SafeArea(
                      top: !widget.inDialog,
                      bottom: false,
                      child: Column(
                        children: [
                          _reveal(
                            start: 0,
                            end: 0.36,
                            child: SizedBox(
                              height: 58,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    _ToolbarButton(
                                      key: const Key('paywallClose'),
                                      tooltip: l10n.close,
                                      icon: Icons.close_rounded,
                                      theme: t,
                                      onTap: _busy ? null : _close,
                                    ),
                                    const Spacer(),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                              child: Center(
                                child: ConstrainedBox(
                                  constraints: const BoxConstraints(maxWidth: 560),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      SizedBox(height: heroHeight * (widget.inDialog ? 0.56 : 0.48)),
                                      if (widget.reason case final reason? when reason.isNotEmpty) ...[
                                        _reveal(
                                          start: 0,
                                          end: 0.35,
                                          child: Align(
                                            alignment: AlignmentDirectional.centerStart,
                                            child: _ReasonPill(reason, theme: t),
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                      ],
                                      _reveal(
                                        start: 0,
                                        end: 0.4,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              heroTitle,
                                              key: const Key('paywallHeroTitle'),
                                              style: TextStyle(
                                                color: t.foreground,
                                                fontWeight: FontWeight.w900,
                                                fontSize: widget.inDialog ? 30 : 34,
                                                height: 1.05,
                                                letterSpacing: -0.6,
                                                shadows: [t.headlineShadow],
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              heroSubtitle,
                                              key: const Key('paywallHeroSubtitle'),
                                              style: TextStyle(
                                                color: t.foreground,
                                                fontSize: 14,
                                                height: 1.45,
                                                fontWeight: FontWeight.w500,
                                                shadows: [t.subheadlineShadow],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (countryWarmth != null) ...[
                                        const SizedBox(height: 12),
                                        _reveal(
                                          start: 0.15,
                                          end: 0.5,
                                          child: RegionalWarmthBanner(
                                            country: countryWarmth,
                                            regionalPricingActive: regionalPricingActive,
                                            accentColor: t.accent,
                                            surfaceColor: t.surface,
                                            foregroundColor: t.foreground,
                                            mutedColor: t.secondaryText,
                                          ),
                                        ),
                                      ],
                                      if (benefits.isNotEmpty) ...[
                                        const SizedBox(height: 15),
                                        for (final entry in benefits.indexed)
                                          _reveal(
                                            start: 0.1 + 0.36 * (entry.$1 / benefits.length),
                                            end: math.min(
                                              1.0,
                                              0.1 + 0.36 * (entry.$1 / benefits.length) + 0.3,
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(bottom: 6),
                                              child: _BenefitRow(text: entry.$2, theme: t),
                                            ),
                                          ),
                                      ],
                                      const SizedBox(height: 15),
                                      if (empty != null)
                                        _reveal(
                                          start: 0.4,
                                          end: 0.85,
                                          child: _EmptyPlans(
                                            kind: empty,
                                            store: source,
                                            theme: t,
                                            onRetry: () {
                                              ref.invalidate(planCatalogProvider);
                                              ref.invalidate(storeProductsProvider);
                                            },
                                          ),
                                        )
                                      else ...[
                                        if (tiers.length > 1) ...[
                                          _reveal(
                                            start: 0.35,
                                            end: 0.7,
                                            child: _TierSelector(
                                              tiers: tiers,
                                              selectedCode: tier?.code,
                                              currentCode:
                                                  (paidVia != null || comp != null)
                                                      ? currentTierCode
                                                      : null,
                                              theme: t,
                                              onChanged: (code) {
                                                HapticsHelper.selection();
                                                _interacted = true;
                                                setState(() => _tier = code);
                                                final nextTier = tiers
                                                    .where((item) => item.code == code)
                                                    .firstOrNull;
                                                final picked = nextTier?.planFor(period);
                                                if (picked != null) _logPlanSelect(picked, org?.id);
                                              },
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                        ] else if (tier != null)
                                          SizedBox.shrink(key: Key('paywallTier-${tier.code}')),
                                        if (showTrialToggle)
                                          _reveal(
                                            start: 0.4,
                                            end: 0.74,
                                            child: _TrialToggle(
                                              key: const Key('paywall-trial-toggle'),
                                              enabled: trialEnabled,
                                              canSwitch: canSwitchTrial,
                                              label: trialEnabled
                                                  ? l10n.paywallCoreTrialToggleOn
                                                  : l10n.paywallCoreTrialToggleOff,
                                              theme: t,
                                              onChanged: (value) {
                                                HapticsHelper.selection();
                                                _interacted = true;
                                                final target = value
                                                    ? trialPlansInTier.firstOrNull
                                                    : nonTrialPlansInTier.firstOrNull;
                                                if (target == null) return;
                                                setState(() {
                                                  _pickedPeriod = target.$1;
                                                  if (value &&
                                                      !visiblePlans.any(
                                                        (e) => e.$2.code == target.$2.code,
                                                      )) {
                                                    _showAllPlans = true;
                                                  }
                                                });
                                                Analytics.log('paywall_trial_toggled', {
                                                  'enabled': value,
                                                  'source': widget.source,
                                                });
                                                _logPlanSelect(target.$2, org?.id);
                                              },
                                            ),
                                          ),
                                        _reveal(
                                          start: 0.45,
                                          end: 0.8,
                                          child: _MaybeAnimatedSize(
                                            child: !isCurrent &&
                                                    selected != null &&
                                                    activeTrialDays != null &&
                                                    activeTrialDays > 0
                                                ? _CoreTrialTimeline(
                                                    key: const Key('paywallTrialTimeline'),
                                                    trialDays: activeTrialDays,
                                                    billingPrice: selectedBillingPrice,
                                                    theme: t,
                                                  )
                                                : const SizedBox(width: double.infinity),
                                          ),
                                        ),
                                        _reveal(
                                          start: 0.52,
                                          end: 0.95,
                                          child: Column(
                                            key: const Key('paywall-plan-list'),
                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                            children: [
                                              for (final entry in visiblePlans.indexed) ...[
                                                if (entry.$1 > 0) const SizedBox(height: 8),
                                                _CorePlanCard(
                                                  key: Key('paywallInterval-${entry.$2.$1.name}'),
                                                  planCode: entry.$2.$2.code,
                                                  index: entry.$1,
                                                  title: switch (entry.$2.$1) {
                                                    PaywallPeriod.year => l10n.paywallYearly,
                                                    PaywallPeriod.month => l10n.paywallMonthly,
                                                    PaywallPeriod.week => l10n.paywallWeekly,
                                                  },
                                                  billingPrice: billingPriceOf(entry.$2.$2),
                                                  unitPrice: comparisonWeeklyPrice(entry.$2.$2),
                                                  trialDays: trialDaysForPlan(entry.$2.$2),
                                                  selected: entry.$2.$2.code == selected?.code,
                                                  featured: entry.$2.$2.code == featuredPlanCode,
                                                  savingsPercent: tier == null
                                                      ? null
                                                      : savingsPercentFor(tier, entry.$2.$2),
                                                  theme: t,
                                                  onTap: () {
                                                    HapticsHelper.selection();
                                                    _interacted = true;
                                                    setState(() => _pickedPeriod = entry.$2.$1);
                                                    _logPlanSelect(entry.$2.$2, org?.id);
                                                  },
                                                ),
                                              ],
                                              if (collapsible &&
                                                  (_showAllPlans ||
                                                      visiblePlans.length < tierPlans.length))
                                                Center(
                                                  child: TextButton(
                                                    key: const Key('paywall-more-plans'),
                                                    onPressed: () {
                                                      final next = !_showAllPlans;
                                                      setState(() => _showAllPlans = next);
                                                      Analytics.log('paywall_more_plans_toggled', {
                                                        'expanded': next,
                                                        'source': widget.source,
                                                      });
                                                    },
                                                    style: TextButton.styleFrom(
                                                      foregroundColor: t.secondaryText,
                                                      visualDensity: VisualDensity.compact,
                                                    ),
                                                    child: Text(
                                                      _showAllPlans
                                                          ? l10n.paywallCoreFewerPlans
                                                          : l10n.paywallCoreMorePlans,
                                                      style: const TextStyle(
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w700,
                                                        decoration: TextDecoration.underline,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                      if (!isAdmin) ...[
                                        const SizedBox(height: 12),
                                        _DarkNoteCard(
                                          text: l10n.paywallAskAdmin,
                                          icon: LucideIcons.shieldCheck,
                                          theme: t,
                                        ),
                                      ],
                                      if (note != null) ...[
                                        const SizedBox(height: 12),
                                        _DarkNoteCard(
                                          key: const Key('paywallChannelNote'),
                                          text: note,
                                          icon: LucideIcons.info,
                                          theme: t,
                                        ),
                                      ],
                                      if (empty == null) ...[
                                        const SizedBox(height: 14),
                                        if (countryWarmth != null)
                                          Padding(
                                            padding: const EdgeInsets.only(bottom: 8),
                                            child: Text(
                                              '${countryWarmth.flag} ${countryWarmth.socialProofLine}',
                                              key: const Key('paywallCountrySocialProof'),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: t.secondaryText,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        _reveal(
                                          start: 0.36,
                                          end: 0.75,
                                          child: _CoreReviewCarousel(theme: t),
                                        ),
                                      ],
                                      const SizedBox(height: 12),
                                      _reveal(
                                        start: 0.62,
                                        end: 1.0,
                                        child: Wrap(
                                          key: const Key('purchaseTerms'),
                                          alignment: WrapAlignment.center,
                                          crossAxisAlignment: WrapCrossAlignment.center,
                                          spacing: 14,
                                          children: [
                                            _CoreLink(
                                              key: const Key('privacyPolicy'),
                                              text: l10n.paywallCorePrivacy,
                                              color: t.secondaryText,
                                              onTap: () =>
                                                  openUrl(remoteLink('privacy', casamaPrivacyUrl)),
                                            ),
                                            _CoreLink(
                                              key: const Key('termsOfUse'),
                                              text: l10n.paywallCoreTerms,
                                              color: t.secondaryText,
                                              onTap: () =>
                                                  openUrl(remoteLink('terms', casamaTermsUrl)),
                                            ),
                                            if (storeChannel && source != null)
                                              _CoreLink(
                                                key: const Key('paywallRestore'),
                                                text: l10n.paywallRestore,
                                                color: t.secondaryText,
                                                onTap: _busy ? null : _restore,
                                              ),
                                          ],
                                        ),
                                      ),
                                      if (disclosureText != null) ...[
                                        const SizedBox(height: 8),
                                        Text(
                                          disclosureText,
                                          key: const Key('paywall-subscription-disclosure'),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: t.secondaryText,
                                            fontSize: 12,
                                            height: 1.5,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          _CorePurchaseArea(
                            theme: t,
                            label: isAdmin || isCurrent ? buyLabel : l10n.close,
                            subtext: ctaSubtext,
                            busy: _busy,
                            enabled: empty == null &&
                                (isCurrent ? false : (isAdmin ? buy != null : true)),
                            onPressed: isCurrent ? null : (isAdmin ? buy : _close),
                            onWeb: webToo ? () => _web(selected, existingSub: webSub) : null,
                            onContinueFree: isOnboardingOffer && !isCurrent ? _close : null,
                            inDialog: widget.inDialog,
                            reveal: _reveal,
                            priceLabel: selected == null ? null : rawPriceFor(selected),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  List<(PaywallPeriod, Plan)> _visiblePlans(
    List<(PaywallPeriod, Plan)> plans,
    Plan? selected,
  ) {
    if (_showAllPlans || plans.length <= _maxVisiblePlans) return plans;
    final head = plans.take(_maxVisiblePlans).toList();
    if (selected != null && !head.any((e) => e.$2.code == selected.code)) {
      final match = plans.where((e) => e.$2.code == selected.code).firstOrNull;
      if (match != null) head.add(match);
    }
    return head;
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
  bool includesComputer = true,
}) {
  if (source == 'limit' ||
      source == 'limit_offer' ||
      source == 'credits_depleted' ||
      source == 'credits_meter') {
    return (
      l10n.paywallHeroLimitTitle,
      trialDays != null && trialDays > 0
          ? l10n.paywallHeroLimitSubtitleTrial(planName, trialDays)
          : l10n.paywallHeroLimitSubtitle(planName),
    );
  }
  if (!includesComputer) {
    const liteSubtitle =
        'Create and edit AI images, build live Casama Pages and slides, and run 5 bots with 6× more daily room.';
    if (source.startsWith('feature_')) {
      return (l10n.paywallHeroFeatureTitle(planName), liteSubtitle);
    }
    return ('Everyday AI, images & apps', liteSubtitle);
  }
  if (source == 'onboarding_offer' || source == 'post_value_offer') {
    return switch (goalId) {
      'morning_inbox' => (l10n.paywallHeroGoalMorningTitle, l10n.paywallHeroOnboardingSubtitle),
      'web_research' => (l10n.paywallHeroGoalResearchTitle, l10n.paywallHeroOnboardingSubtitle),
      'build_automate' => (l10n.paywallHeroGoalBuildTitle, l10n.paywallHeroOnboardingSubtitle),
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

class _CoreVideoHero extends StatefulWidget {
  const _CoreVideoHero({
    required this.asset,
    required this.posterAsset,
    required this.theme,
    required this.height,
  });

  final String asset;
  final String posterAsset;
  final _CasamaPaywallTheme theme;
  final double height;

  @override
  State<_CoreVideoHero> createState() => _CoreVideoHeroState();
}

class _CoreVideoHeroState extends State<_CoreVideoHero> with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  bool _failed = false;
  bool? _motionDisabled;
  int _epoch = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_init());
  }

  @override
  void didUpdateWidget(covariant _CoreVideoHero oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.asset != widget.asset) {
      final prev = _controller;
      _controller = null;
      _failed = false;
      if (prev != null) unawaited(prev.dispose());
      unawaited(_init());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final motionDisabled = MediaQuery.disableAnimationsOf(context);
    if (_motionDisabled == motionDisabled) return;
    _motionDisabled = motionDisabled;
    final controller = _controller;
    if (controller == null) return;
    unawaited(motionDisabled ? controller.pause() : controller.play());
  }

  Future<void> _init() async {
    final epoch = ++_epoch;
    VideoPlayerController? controller;
    try {
      controller = VideoPlayerController.asset(
        widget.asset,
        videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
      );
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      if (!mounted || epoch != _epoch) {
        await controller.dispose();
        return;
      }
      _controller = controller;
      if (!MediaQuery.disableAnimationsOf(context)) {
        await controller.play();
      }
      if (mounted) setState(() {});
    } catch (_) {
      if (identical(_controller, controller)) _controller = null;
      try {
        await controller?.dispose();
      } catch (_) {}
      if (mounted && epoch == _epoch) setState(() => _failed = true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final controller = _controller;
    if (state == AppLifecycleState.resumed && _motionDisabled != true && controller != null) {
      unawaited(controller.play());
    } else if (controller?.value.isPlaying ?? false) {
      unawaited(controller!.pause());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return SizedBox(
      key: const Key('paywallVideoHero'),
      height: widget.height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            widget.posterAsset,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            excludeFromSemantics: true,
            errorBuilder: (_, _, _) => DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -1),
                  radius: 1.2,
                  colors: [
                    widget.theme.accent.withValues(alpha: 0.25),
                    widget.theme.accentDeep.withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          if (!_failed && controller?.value.isInitialized == true)
            FittedBox(
              fit: BoxFit.cover,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: controller!.value.size.width,
                height: controller.value.size.height,
                child: VideoPlayer(controller),
              ),
            ),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.theme,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final _CasamaPaywallTheme theme;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 44,
    height: 44,
    child: IconButton.filledTonal(
      tooltip: tooltip,
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: theme.toolbarButtonBg,
        foregroundColor: theme.toolbarButtonFg,
      ),
    ),
  );
}

class _ReasonPill extends StatelessWidget {
  const _ReasonPill(this.text, {required this.theme});
  final String text;
  final _CasamaPaywallTheme theme;

  @override
  Widget build(BuildContext context) => Container(
    key: const Key('paywallReason'),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: theme.surface.withValues(alpha: 0.88),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: theme.accent.withValues(alpha: 0.45)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(LucideIcons.lock, size: 14, color: theme.accentLight),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              color: theme.foreground,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({required this.text, required this.theme});
  final String text;
  final _CasamaPaywallTheme theme;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 1),
        child: SizedBox(
          width: 18,
          child: Icon(Icons.check_rounded, color: theme.accentLight, size: 17),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          text,
          style: TextStyle(
            color: theme.foreground,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}

/// Compact adaptive segmented tier switcher (Plus | Pro | Max) with custom visual tier icons.
class _TierSelector extends StatelessWidget {
  const _TierSelector({
    required this.tiers,
    required this.selectedCode,
    required this.currentCode,
    required this.theme,
    required this.onChanged,
  });

  final List<PaywallTier> tiers;
  final String? selectedCode;
  final String? currentCode;
  final _CasamaPaywallTheme theme;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      color: theme.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: theme.border),
    ),
    child: Row(
      children: [
        for (final tier in tiers)
          Expanded(
            child: Semantics(
              button: true,
              selected: tier.code == selectedCode,
              inMutuallyExclusiveGroup: true,
              child: GestureDetector(
                key: Key('paywallTier-${tier.code}'),
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(tier.code),
                child: AnimatedContainer(
                  duration: _motionDuration(context, 160),
                  padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
                  decoration: BoxDecoration(
                    gradient: tier.code == selectedCode
                        ? LinearGradient(colors: theme.ctaGradient)
                        : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PaywallTierIcon(
                        tierCode: tier.code,
                        selected: tier.code == selectedCode,
                        brightness: theme.brightness,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          tier.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: tier.code == selectedCode
                                ? theme.ctaForeground
                                : theme.secondaryText,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      if (currentCode == tier.code) ...[
                        const SizedBox(width: 5),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: tier.code == selectedCode
                                ? theme.ctaForeground
                                : theme.accentLight,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class _TrialToggle extends StatelessWidget {
  const _TrialToggle({
    super.key,
    required this.enabled,
    required this.canSwitch,
    required this.label,
    required this.theme,
    required this.onChanged,
  });

  final bool enabled;
  final bool canSwitch;
  final String label;
  final _CasamaPaywallTheme theme;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsetsDirectional.only(start: 10, end: 3, top: 2, bottom: 2),
    decoration: BoxDecoration(
      color: theme.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: theme.border),
    ),
    child: Row(
      children: [
        Icon(Icons.hourglass_bottom_rounded, size: 18, color: theme.accentLight),
        const SizedBox(width: 8),
        Expanded(
          child: AnimatedSwitcher(
            duration: _motionDuration(context, 180),
            layoutBuilder: (currentChild, previousChildren) => Stack(
              alignment: Alignment.centerLeft,
              children: [...previousChildren, ?currentChild],
            ),
            transitionBuilder: (child, animation) =>
                FadeTransition(opacity: animation, child: child),
            child: Text(
              label,
              key: ValueKey(label),
              style: TextStyle(color: theme.foreground, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        Switch.adaptive(
          value: enabled,
          onChanged: canSwitch ? onChanged : null,
          activeThumbColor: theme.accent,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ],
    ),
  );
}

/// Compact core_paywall_flutter free-trial timeline: Today + Day N billing.
class _CoreTrialTimeline extends StatelessWidget {
  const _CoreTrialTimeline({
    super.key,
    required this.trialDays,
    required this.billingPrice,
    required this.theme,
  });

  final int trialDays;
  final String billingPrice;
  final _CasamaPaywallTheme theme;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rows = <(IconData, String, String)>[
      (Icons.lock_open_rounded, l10n.paywallCoreTimelineToday, l10n.paywallCoreTimelineTodayBody),
      (
        Icons.calendar_today_rounded,
        l10n.paywallCoreTimelineDay(trialDays),
        l10n.paywallCoreTimelineBillingBody(billingPrice),
      ),
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, row) in rows.indexed) ...[
              if (index > 0) const SizedBox(height: 5),
              Row(
                children: [
                  Icon(row.$1, size: 14, color: theme.accentLight),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: row.$2,
                            style: TextStyle(
                              color: theme.foreground,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextSpan(
                            text: '  ${row.$3}',
                            style: TextStyle(color: theme.secondaryText),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CorePlanCard extends StatelessWidget {
  const _CorePlanCard({
    super.key,
    required this.planCode,
    required this.index,
    required this.title,
    required this.billingPrice,
    required this.unitPrice,
    required this.trialDays,
    required this.selected,
    required this.featured,
    required this.savingsPercent,
    required this.theme,
    required this.onTap,
  });

  final String planCode;
  final int index;
  final String title;
  final String billingPrice;
  final String? unitPrice;
  final int? trialDays;
  final bool selected;
  final bool featured;
  final int? savingsPercent;
  final _CasamaPaywallTheme theme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasTrial = trialDays != null && trialDays! > 0;
    final badge = featured && savingsPercent != null && savingsPercent! >= 10
        ? l10n.paywallCoreSavePercent(savingsPercent!)
        : null;
    final secondary = TextStyle(color: theme.secondaryText, fontSize: 12);
    final calculated = secondary.copyWith(fontWeight: FontWeight.w900);
    final accent = TextStyle(
      color: theme.accentLight,
      fontSize: 12,
      fontWeight: FontWeight.w700,
    );
    final trailing = hasTrial
        ? l10n.paywallCoreTrialFreeShort(trialDays!)
        : l10n.paywallCoreCancelAnytime;

    List<InlineSpan> detail({required bool oneLine}) => [
      if (unitPrice != null) ...[
        TextSpan(text: unitPrice, style: calculated),
        TextSpan(text: oneLine ? ' · ' : '\n', style: secondary),
      ],
      TextSpan(text: trailing, style: hasTrial ? accent : secondary),
    ];

    final card = AnimatedContainer(
      duration: _motionDuration(context, 160),
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(14, featured ? 16 : 14, 14, 14),
      decoration: BoxDecoration(
        color: selected
            ? Color.alphaBlend(
                theme.accent.withValues(alpha: theme.isDark ? 0.22 : 0.10),
                theme.surface,
              )
            : theme.surface,
        borderRadius: BorderRadius.circular(theme.cornerRadius),
        border: Border.all(
          color: selected ? theme.accent : theme.border,
          width: selected ? 2 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            height: 22,
            child: AnimatedSwitcher(
              duration: _motionDuration(context, 170),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(
                selected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                key: ValueKey(selected ? 'plan-selected' : 'plan-unselected'),
                size: 22,
                color: selected ? theme.accentLight : theme.secondaryText,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: theme.foreground, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final oneLine = TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: detail(oneLine: true),
                    );
                    final painter = TextPainter(
                      text: oneLine,
                      maxLines: 1,
                      textDirection: Directionality.of(context),
                      textScaler: MediaQuery.textScalerOf(context),
                    )..layout(maxWidth: constraints.maxWidth);
                    final fits = !painter.didExceedMaxLines;
                    painter.dispose();
                    return Text.rich(
                      TextSpan(children: detail(oneLine: fits)),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  billingPrice,
                  key: Key('paywallPrice-$planCode'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: theme.foreground,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                if (badge != null) ...[
                  const SizedBox(height: 4),
                  _CorePlanBadge(
                    label: badge,
                    colors: theme.savingsBadgeColors,
                    foreground: theme.ctaForeground,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    return Semantics(
      button: true,
      selected: selected,
      label: [
        if (featured) l10n.paywallCoreBestValue,
        title,
        billingPrice,
      ].join(', '),
      child: Padding(
        padding: EdgeInsets.only(top: featured ? 10 : 0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(theme.cornerRadius),
                child: card,
              ),
            ),
            if (featured)
              PositionedDirectional(
                top: -10,
                start: 46,
                child: IgnorePointer(
                  child: ExcludeSemantics(
                    child: Container(
                      key: const Key('paywall-featured-ribbon'),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: theme.ctaGradient),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        l10n.paywallCoreBestValue.toUpperCase(),
                        maxLines: 1,
                        style: TextStyle(
                          color: theme.ctaForeground,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CorePlanBadge extends StatelessWidget {
  const _CorePlanBadge({
    required this.label,
    required this.colors,
    required this.foreground,
  });

  final String label;
  final List<Color> colors;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
        boxShadow: [
          BoxShadow(
            color: colors.last.withValues(alpha: 0.28),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: foreground, fontSize: 13.5, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _CorePurchaseArea extends StatelessWidget {
  const _CorePurchaseArea({
    required this.theme,
    required this.label,
    required this.subtext,
    required this.busy,
    required this.enabled,
    required this.onPressed,
    required this.onWeb,
    required this.onContinueFree,
    required this.inDialog,
    required this.reveal,
    required this.priceLabel,
  });

  final _CasamaPaywallTheme theme;
  final String label;
  final String? subtext;
  final bool busy;
  final bool enabled;
  final VoidCallback? onPressed;
  final VoidCallback? onWeb;
  final VoidCallback? onContinueFree;
  final bool inDialog;
  final Widget Function({required double start, required double end, required Widget child}) reveal;
  final String? priceLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bottomInset = inDialog ? 0.0 : MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.background.withValues(alpha: theme.isDark ? 0.92 : 0.90),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: theme.isDark ? 0.38 : 0.08),
            blurRadius: 18,
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 12, 20, math.max(bottomInset, 20)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                reveal(
                  start: 0.48,
                  end: 0.86,
                  child: SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: theme.ctaGradient),
                        borderRadius: BorderRadius.circular(999),
                        boxShadow: [
                          BoxShadow(
                            color: theme.accent.withValues(alpha: 0.32),
                            blurRadius: 18,
                            offset: const Offset(0, 7),
                          ),
                        ],
                      ),
                      child: FilledButton(
                        key: const Key('paywallBuy'),
                        onPressed: enabled && !busy ? onPressed : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: theme.ctaForeground,
                          disabledBackgroundColor: Colors.transparent,
                          disabledForegroundColor: theme.ctaForeground.withValues(alpha: 0.6),
                          shadowColor: Colors.transparent,
                          shape: const StadiumBorder(),
                        ),
                        child: AnimatedSwitcher(
                          duration: _motionDuration(context, 180),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(opacity: animation, child: child),
                          child: busy
                              ? SizedBox.square(
                                  key: const Key('paywall-purchase-progress'),
                                  dimension: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: theme.ctaForeground,
                                  ),
                                )
                              : Text(
                                  label,
                                  key: ValueKey(label),
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w900,
                                    color: theme.ctaForeground,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (subtext != null && subtext!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  reveal(
                    start: 0.56,
                    end: 0.93,
                    child: AnimatedSwitcher(
                      duration: _motionDuration(context, 180),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Row(
                        key: ValueKey(subtext),
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              subtext!,
                              key: const Key('paywall-cta-terms'),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: theme.foreground.withValues(alpha: 0.82),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (onWeb != null) ...[
                  const SizedBox(height: 4),
                  TextButton(
                    key: const Key('paywallWeb'),
                    onPressed: busy ? null : onWeb,
                    style: TextButton.styleFrom(
                      foregroundColor: theme.secondaryText,
                      visualDensity: VisualDensity.compact,
                    ),
                    child: Text(
                      l10n.subscribeOnWeb,
                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
                if (onContinueFree != null) ...[
                  const SizedBox(height: 2),
                  TextButton(
                    key: const Key('paywallContinueFree'),
                    onPressed: busy ? null : onContinueFree,
                    style: TextButton.styleFrom(
                      foregroundColor: theme.secondaryText,
                      visualDensity: VisualDensity.compact,
                    ),
                    child: Text(
                      l10n.paywallContinueFree,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Core-style review carousel wired to Casama's live [testimonialsProvider].
class _CoreReviewCarousel extends ConsumerStatefulWidget {
  const _CoreReviewCarousel({required this.theme});
  final _CasamaPaywallTheme theme;

  @override
  ConsumerState<_CoreReviewCarousel> createState() => _CoreReviewCarouselState();
}

class _CoreReviewCarouselState extends ConsumerState<_CoreReviewCarousel> {
  static const _middlePage = 10000;
  PageController? _pages;
  Timer? _timer;
  int _index = 0;
  int _count = 0;
  bool? _autoAdvanceEnabled;

  void _sync(int count) {
    final enabled = count > 1 && !MediaQuery.disableAnimationsOf(context);
    if (_count != count) {
      _count = count;
      _pages?.dispose();
      final start = count < 2 ? 0 : _middlePage - _middlePage % count;
      _index = start;
      _pages = count == 0 ? null : PageController(initialPage: start);
      _autoAdvanceEnabled = null;
    }
    if (_autoAdvanceEnabled == enabled) return;
    _autoAdvanceEnabled = enabled;
    _timer?.cancel();
    _timer = null;
    if (!enabled) return;
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      final controller = _pages;
      if (!mounted || controller == null || !controller.hasClients || _count < 2) return;
      _index++;
      controller.animateToPage(
        _index,
        duration: _motionDuration(context, 420),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pages?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = testimonialLocaleTag(Localizations.localeOf(context));
    final items = ref.watch(
      testimonialsProvider((place: TestimonialPlace.appPaywall, locale: locale)),
    ).value ?? const <PublicTestimonial>[];
    if (items.length < kMinTestimonials) {
      _timer?.cancel();
      _timer = null;
      return const SizedBox.shrink();
    }
    _sync(items.length);
    final t = widget.theme;
    return Container(
      key: const Key('paywall-reviews'),
      height: 112,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.cornerRadius),
        border: Border.all(color: t.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: PageView.builder(
        controller: _pages,
        onPageChanged: (index) => _index = index,
        itemBuilder: (context, index) {
          final review = items[index % items.length];
          final stars = (review.rating ?? 5).clamp(0, 5);
          final initial = review.nameShown.trim().isEmpty
              ? '•'
              : review.nameShown.trim().substring(0, 1).toUpperCase();
          final incentive = (review.incentiveNote ?? '').trim();
          final subtitle = [
            if (incentive.isNotEmpty) incentive,
            if ((review.roleShown ?? '').trim().isNotEmpty) review.roleShown!.trim(),
            if (review.translated == true) context.l10n.cardTranslation,
          ].join(' · ');
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: t.surfaceRaised,
                    foregroundColor: t.foreground,
                    child: Text(initial, style: const TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          review.nameShown,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: t.foreground, fontWeight: FontWeight.w700),
                        ),
                        Semantics(
                          label: '$stars/5',
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (var i = 0; i < stars; i++)
                                Icon(Icons.star_rounded, size: 14, color: t.accentLight),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      child: Text(
                        review.quote,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: t.foreground.withValues(alpha: 0.88),
                          fontSize: 12,
                          height: 1.3,
                        ),
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: t.secondaryText, fontSize: 11),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CoreLink extends StatelessWidget {
  const _CoreLink({super.key, required this.text, required this.color, required this.onTap});
  final String text;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: onTap,
    style: TextButton.styleFrom(
      foregroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      visualDensity: VisualDensity.compact,
    ),
    child: Text(text, style: const TextStyle(fontSize: 11)),
  );
}

class _DarkNoteCard extends StatelessWidget {
  const _DarkNoteCard({
    super.key,
    required this.text,
    required this.icon,
    required this.theme,
  });

  final String text;
  final IconData icon;
  final _CasamaPaywallTheme theme;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: theme.surface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: theme.border),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: theme.accentLight),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: theme.secondaryText, fontSize: 12.5, height: 1.4),
          ),
        ),
      ],
    ),
  );
}

enum _Empty { loading, notSold, store, failed }

class _EmptyPlans extends StatelessWidget {
  const _EmptyPlans({
    required this.kind,
    required this.store,
    required this.theme,
    required this.onRetry,
  });

  final _Empty kind;
  final String? store;
  final _CasamaPaywallTheme theme;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (kind == _Empty.loading) {
      return const Padding(
        key: Key('paywallLoading'),
        padding: EdgeInsets.symmetric(vertical: 26),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final (icon, title, body, retry) = switch (kind) {
      _Empty.notSold => (
        LucideIcons.packageX,
        l10n.paywallNotSoldTitle,
        l10n.paywallNotSoldBody,
        false,
      ),
      _Empty.store => (
        LucideIcons.store,
        l10n.paywallStoreEmptyTitle(store ?? ''),
        l10n.paywallStoreEmptyBody(store ?? ''),
        true,
      ),
      _Empty.failed => (
        LucideIcons.cloudOff,
        l10n.paywallPlansFailedTitle,
        l10n.paywallPlansFailedBody,
        true,
      ),
      _Empty.loading => throw StateError('handled'),
    };
    return Container(
      key: Key('paywallEmpty-${kind.name}'),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(theme.cornerRadius),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 28, color: theme.accentLight),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.foreground, fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(color: theme.secondaryText, fontSize: 13, height: 1.4),
          ),
          if (retry) ...[
            const SizedBox(height: 12),
            TextButton.icon(
              key: const Key('paywallRetry'),
              onPressed: onRetry,
              icon: const Icon(LucideIcons.refreshCw, size: 15),
              label: Text(l10n.tryAgain),
            ),
          ],
        ],
      ),
    );
  }
}

class _MaybeAnimatedSize extends StatelessWidget {
  const _MaybeAnimatedSize({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? child
      : AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: child,
        );
}

Duration _motionDuration(BuildContext context, int milliseconds) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : Duration(milliseconds: milliseconds);

extension<T> on T {
  R let<R>(R Function(T) f) => f(this);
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
