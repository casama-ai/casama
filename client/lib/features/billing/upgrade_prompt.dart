import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/client_tuning.dart';
import '../../core/billing.dart';
import '../../core/providers.dart';
import '../../core/router.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import 'billing_screen.dart';
import 'paywall.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import '../welcome/first_value_gate.dart' show FirstRunOverlayState;
import '../welcome/heard_from_step.dart' show heardFromFirstRunProvider;
import 'setapp_membership.dart' show showSetappLimitNotice;

/// Opens a calm, contextual sheet when a person taps a paid feature (4th bot, 2nd proactive bot,
/// faster check-ins, 2nd computer, custom domain, outbound mail — docs/CONVERSION-FUNNEL-PLAN.md §6).
/// Never shown unprompted.
Future<void> showUpgradePrompt(
  BuildContext context, {
  required String feature,
  required String title,
  required String description,
  required String planName,
  String? tier,
}) async {
  // Setapp members never see a plan sheet (docs/SETAPP-PLAN.md).
  if (!upsellsAllowed) {
    await showSetappLimitNotice(context, reason: description, source: 'feature_$feature');
    return;
  }
  Analytics.log('upgrade_prompt_shown', {'feature': feature, 'plan': planName});
  final acted = await showAdaptiveSheet<bool>(
    context: context,
    dialogMaxWidth: 440,
    builder: (ctx) {
      final scheme = ctx.colorScheme;
      return Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.xl, AppSpace.sm, AppSpace.xl, AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(LucideIcons.sparkles, size: 22, color: scheme.primary),
                const SizedBox(width: AppSpace.sm),
                Expanded(
                  child: Text(
                    title,
                    style: ctx.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              description,
              style: ctx.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            const SizedBox(height: AppSpace.xs),
            Text(
              ctx.l10n.upgradePromptIncludedIn(planName),
              style: ctx.textTheme.labelLarge?.copyWith(color: scheme.primary),
            ),
            const SizedBox(height: AppSpace.lg),
            Consumer(
              builder: (context, ref, _) {
                final billing = ref.watch(billingProvider).value;
                final catalog = ref.watch(planCatalogProvider).value;
                final tiers = paywallTiers(catalog?.plans ?? const <Plan>[]);
                final targetCode = tier ?? defaultPaywallTier(tiers, billing?.planCode);
                final targetPlan = tiers
                    .where((t) => t.code == targetCode)
                    .firstOrNull
                    ?.planFor(PaywallPeriod.month);
                final channels = purchaseChannels(
                  platform: ref.watch(platformProvider),
                  isWeb: kIsWeb,
                  storefront: ref.watch(storefrontProvider).value,
                );
                final trialDays = targetPlan == null
                    ? null
                    : offeredTrialDays(
                        billing: billing,
                        plan: targetPlan,
                        storeChannel: channels.any((c) => c != PurchaseChannel.web),
                        source: ref.watch(storeProvider).source,
                        products: ref.watch(storeProductsProvider).value ?? const <String, StoreProduct>{},
                        storeTrials: ref.watch(storeTrialsProvider).value ?? const <String, int>{},
                      );
                final ctaLabel = trialDays != null && trialDays > 0
                    ? ctx.l10n.upgradePromptTryTier(planName, trialDays)
                    : ctx.l10n.seePlans;
                return FilledButton.icon(
                  key: Key('upgradePromptSeePlans-$feature'),
                  onPressed: () {
                    Analytics.log('upgrade_prompt_action', {
                      'feature': feature,
                      'action': 'see_plans',
                    });
                    Navigator.of(ctx).pop(true);
                  },
                  icon: const Icon(LucideIcons.gem, size: 18),
                  label: Text(ctaLabel),
                );
              },
            ),
            const SizedBox(height: AppSpace.xs),
            TextButton(
              key: Key('upgradePromptDismiss-$feature'),
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(ctx.l10n.notNow),
            ),
          ],
        ),
      );
    },
  );
  if (acted == true && context.mounted) {
    await openPaywall(context, reason: title, source: 'feature_$feature', tier: tier);
  } else {
    Analytics.log('upgrade_prompt_action', {'feature': feature, 'action': 'dismiss'});
  }
}

/// Tracks distinct days a workspace has typed on this device so we can ask "What would you pay
/// for?" once after they've used Casama on 2+ days (docs/CONVERSION-FUNNEL-PLAN.md §6).
///
/// Scoped per workspace (`scopeId`) so signing into a brand-new account on a device previously used
/// by another account starts fresh at 0 days.
class PayFeedbackTracker {
  PayFeedbackTracker._();

  static String _daysKey(String scopeId) => 'casama.payFeedback.typedDays.v2.$scopeId';
  static String _askedKey(String scopeId) => 'casama.payFeedback.asked.v2.$scopeId';

  static Future<int> recordTypedToday({required String scopeId, DateTime? now}) async {
    final prefs = await SharedPreferences.getInstance();
    final today = (now ?? DateTime.now().toUtc()).toIso8601String().substring(0, 10);
    final key = _daysKey(scopeId);
    final days = (prefs.getStringList(key) ?? const <String>[]).toSet()..add(today);
    await prefs.setStringList(key, days.toList());
    return days.length;
  }

  static Future<bool> shouldAsk({required String scopeId}) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_askedKey(scopeId)) == true) return false;
    final days = prefs.getStringList(_daysKey(scopeId)) ?? const <String>[];
    return days.length >= ClientTuning.payFeedbackMinDays;
  }

  static Future<void> markAsked({required String scopeId}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_askedKey(scopeId), true);
  }
}

/// One-time in-app question ("What would you pay for?") for people who typed on 2+ days
/// (docs/CONVERSION-FUNNEL-PLAN.md §6). Answers go straight to Admin -> Feedback.
Future<void> showPayFeedbackSheet(
  BuildContext context,
  Ref ref, {
  required String scopeId,
}) async {
  Analytics.log('pay_feedback_shown');
  await PayFeedbackTracker.markAsked(scopeId: scopeId);
  if (!context.mounted) return;
  final controller = TextEditingController();
  final answer = await showAdaptiveSheet<String>(
    context: context,
    dialogMaxWidth: 440,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.xl, AppSpace.sm, AppSpace.xl, AppSpace.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            ctx.l10n.payFeedbackTitle,
            style: ctx.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            ctx.l10n.payFeedbackPrompt,
            style: ctx.textTheme.bodyMedium?.copyWith(
              color: ctx.colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: AppSpace.md),
          TextField(
            key: const Key('payFeedbackInput'),
            controller: controller,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.newline,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: ctx.l10n.payFeedbackHint,
            ),
          ),
          const SizedBox(height: AppSpace.md),
          FilledButton(
            key: const Key('payFeedbackSubmit'),
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: Text(ctx.l10n.send),
          ),
          const SizedBox(height: AppSpace.xs),
          TextButton(
            key: const Key('payFeedbackDismiss'),
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(ctx.l10n.notNow),
          ),
        ],
      ),
    ),
  );
  controller.dispose();
  if (answer != null && answer.isNotEmpty) {
    Analytics.log('pay_feedback_submitted', {'action': 'submitted'});
    try {
      await ref.read(backendProvider).sendFeedback(
        FeedbackRequest(
          orgId: ref.read(currentOrgProvider)?.id,
          kind: FeedbackKind.idea,
          // l10n-ok: English category prefix for Admin -> Feedback
          message: '[What would you pay for?] $answer',
        ),
      );
    } catch (_) {}
  } else {
    Analytics.log('pay_feedback_submitted', {'action': 'dismissed'});
  }
}

/// Triggers [showPayFeedbackSheet] once after a finished reply for Free workspace admins who have
/// typed on 2+ distinct days (docs/CONVERSION-FUNNEL-PLAN.md §6).
class PayFeedbackAsk {
  PayFeedbackAsk(this._ref, {this.delay = const Duration(seconds: 3)});

  final Ref _ref;
  final Duration delay;
  var _inFlight = false;

  Future<bool> moment({
    required bool Function() stillIdle,
    bool anotherShown = false,
  }) async {
    if (anotherShown || _inFlight || !_ref.mounted) return false;
    // Never interrupt a brand-new account's first run or an open paywall / onboarding cover.
    if (_ref.read(heardFromFirstRunProvider)) return false;
    if (PaywallState.active || FirstRunOverlayState.covered) return false;
    final org = _ref.read(currentOrgProvider);
    if (org == null || org.role == OrgRole.member) return false;
    final billing = _ref.read(billingProvider).value;
    if (billing == null ||
        !billing.enabled ||
        billing.unlimited ||
        billing.planCode != 'free' ||
        billing.comp != null) {
      return false;
    }
    if (!await PayFeedbackTracker.shouldAsk(scopeId: org.id)) return false;
    if (!_ref.mounted) return false;
    _inFlight = true;
    try {
      if (delay > Duration.zero) await Future<void>.delayed(delay);
      if (!_ref.mounted ||
          !stillIdle() ||
          _ref.read(heardFromFirstRunProvider) ||
          PaywallState.active ||
          FirstRunOverlayState.covered) {
        return false;
      }
      final ctx = _ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
      if (ctx == null || !ctx.mounted) return false;
      await showPayFeedbackSheet(ctx, _ref, scopeId: org.id);
      return true;
    } catch (_) {
      return false;
    } finally {
      _inFlight = false;
    }
  }
}

final payFeedbackAskProvider = Provider<PayFeedbackAsk>((ref) => PayFeedbackAsk(ref));
