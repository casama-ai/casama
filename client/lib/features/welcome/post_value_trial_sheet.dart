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
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/glow_button.dart';
import '../../ui/motion.dart';
import '../billing/billing_screen.dart';
import '../billing/paywall.dart';
import '../settings/name_step.dart';
import 'first_value_gate.dart';
import 'heard_from_step.dart';
import 'onboarding_stages.dart';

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
    final prefs = await SharedPreferences.getInstance();
    if (!ref.mounted) return;
    state = prefs.getBool(_offerPrefKey(scopeId)) ?? false;
  }

  Future<void> markShown() async {
    state = true;
    final scopeId = ref.read(currentOrgProvider)?.id;
    if (scopeId == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_offerPrefKey(scopeId), true);
  }
}

final _postValueOfferDoneProvider =
    NotifierProvider<_PostValueOfferDone, bool?>(_PostValueOfferDone.new);

/// Remote-configurable timing for the first-run Plus trial offer:
/// `after_first_value` (default), `before_chat`, or `off`.
String resolveOnboardingPaywallTiming(Map<String, bool>? flags) {
  if (flags?['onboarding_paywall_off'] == true) return 'off';
  if (flags?['onboarding_paywall_before_chat'] == true) return 'before_chat';
  return 'after_first_value';
}

/// True when the dismissible first-run Plus trial offer should appear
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

/// Dismissible first-run Plus trial offer shown once after the user experiences their first reply
/// (or at the end of onboarding if `onboarding_paywall_before_chat` is enabled).
///
/// Matches the Paywall's dreamy nebula backdrop with a radiant animated [PostValueHeroStage],
/// scroll-safe phone layout, and an editorial two-pane card on tablet/desktop (>= 800px).
class PostValueTrialSheet extends ConsumerStatefulWidget {
  const PostValueTrialSheet({super.key});

  @override
  ConsumerState<PostValueTrialSheet> createState() =>
      _PostValueTrialSheetState();
}

class _PostValueTrialSheetState extends ConsumerState<PostValueTrialSheet> {
  var _logged = false;

  int? _plusTrialDays(WidgetRef ref) {
    final billing = ref.watch(billingProvider).value;
    final catalog = ref.watch(planCatalogProvider).value;
    final tiers = paywallTiers(catalog?.plans ?? const <Plan>[]);
    final plusPlan = tiers
        .where((t) => t.code == 'plus')
        .firstOrNull
        ?.planFor(PaywallPeriod.month);
    if (plusPlan == null) return null;
    final channels = purchaseChannels(
      platform: ref.watch(platformProvider),
      isWeb: kIsWeb,
      storefront: ref.watch(storefrontProvider).value,
    );
    return offeredTrialDays(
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
  }

  void _dismiss(int trialDays) {
    Haptic.select();
    Analytics.log('post_value_trial_offer_action', {
      'action': 'dismiss',
      'trial_days': trialDays,
    });
    unawaited(ref.read(_postValueOfferDoneProvider.notifier).markShown());
  }

  Future<void> _startTrial(int? trialDays) async {
    Haptic.select();
    final hasTrial = trialDays != null && trialDays > 0;
    Analytics.log('post_value_trial_offer_action', {
      'action': hasTrial ? 'start_trial' : 'see_plans',
      'trial_days': trialDays ?? 0,
    });
    final timing = resolveOnboardingPaywallTiming(
      ref.read(remoteConfigProvider).value?.flags,
    );
    final source = timing == 'before_chat'
        ? 'onboarding_offer'
        : 'post_value_offer';
    await ref.read(_postValueOfferDoneProvider.notifier).markShown();
    if (!mounted) return;
    await openPaywall(context, source: source, tier: 'plus');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final trialDays = _plusTrialDays(ref);
    final hasTrial = trialDays != null && trialDays > 0;

    if (!_logged) {
      _logged = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Analytics.log('post_value_trial_offer_shown', {
          'timing': resolveOnboardingPaywallTiming(
            ref.read(remoteConfigProvider).value?.flags,
          ),
          'trial_days': trialDays ?? 0,
          'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
        });
      });
    }

    final bullets = [
      (
        LucideIcons.zap,
        hasTrial
            ? l10n.postValueOfferBullet1
            : l10n.postValueOfferBullet1NoTrial,
      ),
      (LucideIcons.monitor, l10n.postValueOfferBullet2),
      (LucideIcons.bot, l10n.postValueOfferBullet3),
    ];

    final backdropAsset = context.isDark
        ? 'assets/scene/paywall-bg-dark.webp'
        : 'assets/scene/paywall-bg-light.webp';
    final cardSurface = context.isDark
        ? scheme.surfaceContainer
        : scheme.surfaceContainerLowest;

    Widget bulletsCard = Container(
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: cardSurface.withValues(alpha: context.isDark ? 0.88 : 0.94),
        borderRadius: BorderRadius.circular(AppRadius.card + 4),
        border: Border.all(color: context.appColors.hairline),
      ),
      child: Column(
        children: [
          for (final (i, (icon, text)) in bullets.indexed) ...[
            if (i > 0)
              Divider(height: AppSpace.lg, color: context.appColors.hairline),
            Entrance(
              delay: Duration(milliseconds: 90 + i * 65),
              offset: const Offset(0, 0.06),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    alignment: Alignment.center,
                    child: Icon(icon, size: 17, color: scheme.primary),
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Text(
                      text,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.35,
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

    Widget ctaBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpace.xs),
          child: Text(
            hasTrial ? l10n.paywallTrustTrial : l10n.paywallTrustPaid,
            textAlign: TextAlign.center,
            style: context.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        GlowButton(
          key: const Key('postValueOfferPrimary'),
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(54),
            textStyle: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          onPressed: () => unawaited(_startTrial(trialDays)),
          child: Text(
            hasTrial
                ? l10n.postValueOfferPrimaryTrial(trialDays)
                : l10n.postValueOfferPrimary,
          ),
        ),
        const SizedBox(height: AppSpace.xs),
        TextButton(
          key: const Key('postValueOfferSecondary'),
          onPressed: () => _dismiss(trialDays ?? 0),
          child: Text(l10n.postValueOfferSecondary),
        ),
      ],
    );

    return Scaffold(
      key: const Key('postValueTrialSheet'),
      backgroundColor: scheme.surface,
      body: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  backdropAsset,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  excludeFromSemantics: true,
                  filterQuality: FilterQuality.medium,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surface.withValues(
                      alpha: context.isDark ? 0.24 : 0.16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, viewport) {
                final wide =
                    viewport.maxWidth >= 800 && viewport.maxHeight >= 500;
                if (wide) {
                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpace.xl),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Container(
                          decoration: BoxDecoration(
                            color: cardSurface.withValues(
                              alpha: context.isDark ? 0.86 : 0.92,
                            ),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: context.appColors.hairline,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(
                                  alpha: context.isDark ? 0.34 : 0.09,
                                ),
                                blurRadius: 36,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(AppSpace.xxl),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(
                                    key: const Key('postValueOfferClose'),
                                    tooltip: l10n.close,
                                    onPressed: () => _dismiss(trialDays ?? 0),
                                    style: IconButton.styleFrom(
                                      backgroundColor: scheme
                                          .surfaceContainerHigh
                                          .withValues(alpha: 0.7),
                                    ),
                                    icon: const Icon(LucideIcons.x, size: 18),
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          height: 220,
                                          child: PostValueHeroStage(
                                            multiplierLabel: '20x',
                                            hasTrial: hasTrial,
                                          ),
                                        ),
                                        const SizedBox(height: AppSpace.sm),
                                        Entrance(
                                          child: Text(
                                            l10n.postValueOfferTitle,
                                            textAlign: TextAlign.center,
                                            style: context
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: -0.5,
                                                  height: 1.15,
                                                ),
                                          ),
                                        ),
                                        const SizedBox(height: AppSpace.xs),
                                        Entrance(
                                          delay: const Duration(
                                            milliseconds: 50,
                                          ),
                                          child: Text(
                                            hasTrial
                                                ? l10n.postValueOfferSubtitle(
                                                    trialDays,
                                                  )
                                                : l10n.postValueOfferSubtitleNoTrial,
                                            textAlign: TextAlign.center,
                                            style: context.textTheme.bodyMedium
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                  height: 1.4,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: AppSpace.xxl),
                                  Expanded(
                                    flex: 5,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        bulletsCard,
                                        const SizedBox(height: AppSpace.lg),
                                        ctaBlock,
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }

                // Compact / Phone layout: scroll-safe (never overflows on 360x640 or 2.0x text).
                final heroHeight = (viewport.maxHeight * 0.25).clamp(
                  155.0,
                  210.0,
                );
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpace.lg,
                            AppSpace.xs,
                            AppSpace.md,
                            0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                key: const Key('postValueOfferClose'),
                                tooltip: l10n.close,
                                onPressed: () => _dismiss(trialDays ?? 0),
                                style: IconButton.styleFrom(
                                  backgroundColor: scheme.surfaceContainerHigh
                                      .withValues(alpha: 0.7),
                                ),
                                icon: const Icon(LucideIcons.x, size: 18),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpace.lg,
                              0,
                              AppSpace.lg,
                              AppSpace.md,
                            ),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: (viewport.maxHeight - 210).clamp(
                                  0.0,
                                  double.infinity,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    height: heroHeight,
                                    child: PostValueHeroStage(
                                      multiplierLabel: '20x',
                                      hasTrial: hasTrial,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpace.sm),
                                  Entrance(
                                    child: Text(
                                      l10n.postValueOfferTitle,
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.headlineSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: -0.5,
                                            height: 1.15,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpace.xs),
                                  Entrance(
                                    delay: const Duration(milliseconds: 45),
                                    child: Text(
                                      hasTrial
                                          ? l10n.postValueOfferSubtitle(
                                              trialDays,
                                            )
                                          : l10n.postValueOfferSubtitleNoTrial,
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                            height: 1.4,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpace.lg),
                                  bulletsCard,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpace.lg,
                            AppSpace.xs,
                            AppSpace.lg,
                            AppSpace.md,
                          ),
                          child: ctaBlock,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
