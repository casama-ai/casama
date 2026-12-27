import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../core/billing.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../billing/limit_offer.dart';
import '../../billing/out_of_credits.dart';
import '../../billing/paywall.dart';
import '../chat_controller.dart';
import 'chat_look.dart';
import '../../../core/distribution.dart' show upsellsAllowed;

/// Error codes that should render as a calm, plain limit card instead of a raw failure notice
/// (docs/CONVERSION-FUNNEL-PLAN.md §5).
const limitCardCodes = {
  'max_steps',
  'max_steps_exceeded',
  'budget_exceeded',
  'cloud_daily_cap',
  'out_of_credits',
  'computer_hours_exceeded',
  'quota_exceeded',
  'plan_limit',
  'plan_required',
};

final _shownLimitCards = <String>{};

/// A clear, calm explanation card when a run stops on a plan or usage limit: what happened, when
/// the limit resets in the person's own time zone, "Keep going" where it works, and "See plans".
class LimitCard extends ConsumerWidget {
  const LimitCard({
    super.key,
    required this.entry,
    required this.canKeepGoing,
    this.onKeepGoing,
    this.canRetry = false,
    this.onRetry,
  });

  final NoticeEntry entry;
  final bool canKeepGoing;
  final VoidCallback? onKeepGoing;
  final bool canRetry;
  final VoidCallback? onRetry;

  String _title(String code, {required bool testPurchase, required bool zeroComputerHours}) => switch (code) {
    'max_steps' || 'max_steps_exceeded' => 'Paused at this run\'s step limit',
    'cloud_daily_cap' when testPurchase => 'Reached today\'s tester limit',
    'cloud_daily_cap' => 'You\'ve been on a roll today — reached today\'s free limit',
    'out_of_credits' || 'budget_exceeded' => 'You\'ve been on a roll — out of credits for now',
    'computer_hours_exceeded' when zeroComputerHours => 'Cloud computers come with Plus',
    'computer_hours_exceeded' => 'Reached this month\'s computer hours',
    'plan_required' => 'Included on a paid plan',
    _ => 'Reached your plan limit',
  };

  String? _resetLine(BuildContext context, String code, DateTime? dailyResetsAt, {String? billingPlanCode}) {
    if (dailyResetsAt != null &&
        (code == 'cloud_daily_cap' || code == 'budget_exceeded')) {
      final local = DateFormat.jm(context.l10n.localeName).format(dailyResetsAt.toLocal());
      return 'Resets at $local in your time zone. Your conversation and draft are saved right where you left off.';
    }
    if (code == 'max_steps' || code == 'max_steps_exceeded') {
      return upsellsAllowed
          ? 'Your conversation and progress are saved right where you left off. Tap Keep going to continue, or upgrade for longer runs.'
          : 'Your conversation and progress are saved right where you left off. Tap Keep going to continue.';
    }
    if (code == 'out_of_credits') {
      if (dailyResetsAt != null && billingPlanCode == 'free') {
        final local = DateFormat.jm(context.l10n.localeName).format(dailyResetsAt.toLocal());
        return upsellsAllowed
            ? 'Your next free daily refill arrives at $local in your time zone, or upgrade now to keep going.'
            : 'Your next free daily refill arrives at $local in your time zone, or add a model key to keep going.';
      }
      return upsellsAllowed
          ? 'Your conversation and draft are saved. Upgrade or add credits to pick right back up.'
          : 'Your conversation and draft are saved. Add a model key or use a local model to pick right back up.';
    }
    if (code == 'plan_required') {
      return upsellsAllowed
          ? 'Upgrade to unlock this feature on Casama Cloud, or add your own model key in Settings.'
          : 'Add a model key or use a local model in Settings to use this feature.';
    }
    return null;
  }

  /// "Try Plus free for 3 days" when this person gets a trial (PLUS-TRIAL-PLAN), else "Get Plus".
  static String _getLabel(BuildContext context, LimitOffer o) => o.trialDays != null
      ? context.l10n.limitOfferTry(o.planName, o.trialDays!)
      : context.l10n.limitOfferGet(o.planName);

  /// $5, $0.25: cents only when there are any.
  static String _usd(BuildContext context, num v) => NumberFormat.simpleCurrency(
    locale: context.l10n.localeName,
    name: 'USD',
    decimalDigits: v == v.roundToDouble() ? 0 : 2,
  ).format(v);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = entry.errorCode ?? 'plan_limit';
    // The next plan, named on the card (docs/LIMIT-MOMENT-PLAN.md §2A).
    final offer = limitOfferFor(ref, code);
    final runKey = '${entry.refId ?? entry.text}|$code';
    final billing = ref.watch(billingProvider).value;
    // A store test purchase's daily cap (D-512): buying any plan with that account is another test
    // purchase with the same cap, so the card offers no upgrade, only what resets and when.
    final testPurchase = billing?.sandbox == true;
    final testerCap = testPurchase && code == 'cloud_daily_cap';
    final zeroComputerHours = (billing?.limits['computer_hours'] ?? 0) == 0;
    if (!limitOfferPending(ref, code) && _shownLimitCards.add(runKey)) {
      Analytics.log('limit_card_shown', {
        'code': code,
        'surface': 'chat',
        'offer': offer?.planCode ?? 'none',
        if (offer != null) 'tier': offer.tier,
        'trial_days': offer?.trialDays ?? 0,
        'test_purchase': testPurchase,
      });
    }
    final scheme = context.colorScheme;
    final reset = _resetLine(context, code, billing?.daily?.resetsAt, billingPlanCode: billing?.planCode);
    final showKeepGoing = canKeepGoing && onKeepGoing != null;
    final showRetry = canRetry && onRetry != null;

    void seePlans() {
      Analytics.log('limit_card_action', {'code': code, 'action': 'see_plans'});
      if (code == 'out_of_credits') {
        openOutOfCredits(context);
      } else {
        openPaywall(
          context,
          reason: entry.text,
          source: 'limit_offer',
          tier: offer?.tier ?? 'plus',
        );
      }
    }

    void getPlan(LimitOffer o) {
      Analytics.log('limit_card_action', {
        'code': code,
        'action': 'get_plan',
        'plan': o.planCode,
        'trial_days': o.trialDays ?? 0,
      });
      openPaywall(context, reason: entry.text, source: 'limit_offer', tier: o.tier);
    }

    return ChatLook.constrain(
      Container(
        key: Key('limitCard-$code'),
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: AppSpace.xs),
        padding: const EdgeInsets.all(AppSpace.md),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: AppRadius.cardAll,
          border: Border.all(color: context.appColors.hairline),
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.gauge, size: 18, color: scheme.primary),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  _title(code, testPurchase: testPurchase, zeroComputerHours: zeroComputerHours),
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            entry.text,
            style: context.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          if (reset != null) ...[
            const SizedBox(height: 4),
            Text(
              reset,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
          if (offer != null) ...[
            const SizedBox(height: AppSpace.sm),
            _OfferLine(
              text: offer.daily
                  ? context.l10n.limitOfferDaily(offer.planName, _usd(context, offer.to), _usd(context, offer.from))
                  : offer.limitKey == 'max_steps'
                  ? context.l10n.limitOfferSteps(offer.planName, offer.to.toInt(), offer.from.toInt())
                  : offer.limitKey == 'computer_hours'
                  ? '${offer.planName} includes ${offer.to.toInt()} cloud computer hours a month'
                  : offer.limitKey == 'monthly_credits_usd'
                  ? '${offer.planName} includes ${_usd(context, offer.to)} in monthly credits to keep going'
                  : 'Unlock with ${offer.planName}',
              price: offer.price == null
                  ? null
                  : offer.priceHasPeriod
                  ? offer.price!
                  : context.l10n.limitOfferPerMonth(offer.price!),
            ),
          ],
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              if (showKeepGoing)
                FilledButton.icon(
                  key: const Key('noticeKeepGoing'),
                  onPressed: () {
                    Analytics.log('limit_card_action', {'code': code, 'action': 'keep_going'});
                    onKeepGoing?.call();
                  },
                  icon: const Icon(LucideIcons.play, size: 16),
                  label: Text(context.l10n.keepGoing),
                ),
              if (offer != null) ...[
                // The daily cap: getting the plan is the way on. The step limit: Keep going stays first.
                if (showKeepGoing)
                  FilledButton.tonalIcon(
                    key: const Key('limitOfferGet'),
                    onPressed: () => getPlan(offer),
                    icon: const Icon(LucideIcons.sparkles, size: 16),
                    label: Text(_getLabel(context, offer)),
                  )
                else
                  FilledButton.icon(
                    key: const Key('limitOfferGet'),
                    onPressed: () => getPlan(offer),
                    icon: const Icon(LucideIcons.sparkles, size: 16),
                    label: Text(_getLabel(context, offer)),
                  ),
                TextButton(
                  key: const Key('noticeFix'),
                  onPressed: seePlans,
                  child: Text(context.l10n.limitOfferSeeAll),
                ),
              ] else if (testerCap)
                ...const <Widget>[]
              else if (showKeepGoing)
                OutlinedButton.icon(
                  key: const Key('noticeFix'),
                  onPressed: seePlans,
                  icon: const Icon(LucideIcons.sparkles, size: 16),
                  label: Text(upsellsAllowed ? context.l10n.seePlans : context.l10n.setappAddKey),
                )
              else
                FilledButton.tonalIcon(
                  key: const Key('noticeFix'),
                  onPressed: seePlans,
                  icon: const Icon(LucideIcons.sparkles, size: 16),
                  label: Text(upsellsAllowed ? context.l10n.seePlans : context.l10n.setappAddKey),
                ),
              if (showRetry)
                TextButton.icon(
                  key: const Key('noticeRetry'),
                  onPressed: onRetry,
                  icon: const Icon(LucideIcons.rotateCw, size: 16),
                  label: Text(showKeepGoing ? context.l10n.startOver : context.l10n.retry),
                ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}

/// What the next plan gives for this limit, and its monthly price.
class _OfferLine extends StatelessWidget {
  const _OfferLine({required this.text, this.price});

  final String text;
  final String? price;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      key: const Key('limitOffer'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.xs),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: context.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, height: 1.35),
          ),
          if (price != null)
            Text(
              price!,
              key: const Key('limitOfferPrice'),
              style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}
