import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/country_warmth.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/push.dart';
import '../../core/remote_config.dart';
import 'billing_screen.dart' show planCatalogProvider, storefrontProvider;
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/bottom_padding.dart';
import '../../ui/glow_button.dart';
import '../../ui/mascot.dart';

const _kDailyBriefDraft =
    'Set up an 8am daily brief for me — summarize what matters each morning and ping me when it is ready.';

/// Shows a calm post-trial / post-purchase activation sheet right after an upgrade so new
/// subscribers immediately lock in a Day-2 habit (daily brief or connecting an app) instead of
/// dropping back to an empty screen.
Future<void> showPostPurchaseActivation(
  BuildContext context, {
  required String planCode,
  required String planName,
  required bool isTrial,
  required int trialDays,
  required String source,
}) async {
  if (!context.mounted) return;
  Analytics.log('post_purchase_activation_shown', {
    'plan_code': planCode,
    'is_trial': isTrial,
    'trial_days': trialDays,
    'source': source,
  });
  final action = await showAdaptiveSheet<String>(
    context: context,
    builder: (_) => PostPurchaseActivationSheet(
      planCode: planCode,
      planName: planName,
      isTrial: isTrial,
      trialDays: trialDays,
    ),
  );
  if (action == null) {
    Analytics.log('post_purchase_activation_action', {
      'action': 'dismiss',
      'plan_code': planCode,
      'is_trial': isTrial,
    });
  }
}

/// True when [billing] has an active trialing subscription.
bool isTrialingBilling(BillingSummary? billing) =>
    billing?.subscriptions.any((s) => s.status == 'trialing') ?? false;

/// Computes remaining trial days from a [BillingSummary] when a trial just started.
int activeTrialDaysFromBilling(BillingSummary? billing) {
  if (billing == null) return 0;
  final trialing = billing.subscriptions
      .where((s) => s.status == 'trialing')
      .firstOrNull;
  final ends = trialing?.currentPeriodEnd;
  if (ends == null) return 0;
  final diff = ends.difference(DateTime.now().toUtc());
  if (diff.isNegative) return 0;
  return (diff.inHours / 24).ceil().clamp(1, 30);
}

class PostPurchaseActivationSheet extends ConsumerWidget {
  const PostPurchaseActivationSheet({
    super.key,
    required this.planCode,
    required this.planName,
    required this.isTrial,
    required this.trialDays,
  });

  final String planCode;
  final String planName;
  final bool isTrial;
  final int trialDays;

  void _finish(BuildContext context, String action, VoidCallback? navigate) {
    Haptic.select();
    Analytics.log('post_purchase_activation_action', {
      'action': action,
      'plan_code': planCode,
      'is_trial': isTrial,
    });
    Navigator.of(context).pop(action);
    navigate?.call();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final warmthOn = remoteFlag(ref, 'user_warmth_enabled', fallback: true);
    final countryCode = CountryWarmthCatalog.resolveCountry(
      storefrontCountry: ref.watch(storefrontProvider).value,
      serverCountry: ref.watch(planCatalogProvider).value?.country,
    );
    final country = warmthOn ? CountryWarmthCatalog.lookup(countryCode) : null;
    final headline = isTrial && trialDays > 0
        ? 'Your $trialDays-day free trial is live'
        : 'Welcome to $planName';
    final subhead = isTrial
        ? 'You now have higher daily limits, cloud computer time, and proactive routines. Cancel anytime in Billing.'
        : 'Your upgraded daily limits, cloud computer time, and proactive routines are ready to use.';
    final founderLine = country?.founderThankYouLine ??
        'Thank you for backing Casama — every subscription directly helps our small team build this for you. Hit support anytime; I read every note.';

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpace.xl,
        AppSpace.lg,
        AppSpace.xl,
        AppSpace.xl + BottomPadding.of(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const MascotImage(Mascot.starry, size: 72),
          const SizedBox(height: AppSpace.md),
          Text(
            headline,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          Text(
            subhead,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
          if (warmthOn) ...[
            const SizedBox(height: AppSpace.md),
            Container(
              key: const Key('postPurchaseFounderNote'),
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpace.md),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.7)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    founderLine,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '— Oliver, founder of Casama',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        key: const Key('postPurchaseReplyFounder'),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          final router = GoRouter.maybeOf(context);
                          _finish(context, 'reply_founder', () {
                            router?.push('/settings/support');
                          });
                        },
                        child: const Text('Say hi'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpace.lg),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'MAKE THE MOST OF YOUR PLAN',
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          SizedBox(
            width: double.infinity,
            child: GlowButton(
              onPressed: () {
                final bots = ref.read(botsProvider).value;
                final botId = bots != null && bots.isNotEmpty ? bots.first.id : null;
                final push = ref.read(pushProvider);
                if (push.needsAsk.value) {
                  unawaited(push.enable());
                }
                final router = GoRouter.maybeOf(context);
                _finish(context, 'setup_brief', () {
                  if (router == null) return;
                  final encoded = Uri.encodeQueryComponent(_kDailyBriefDraft);
                  if (botId != null) {
                    router.go('/bots/$botId/chat?draft=$encoded');
                  } else {
                    router.go('/quick-ask?text=$encoded');
                  }
                });
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.sunrise, size: 18),
                  SizedBox(width: AppSpace.sm),
                  Flexible(
                    child: Text(
                      'Set up my 8am daily brief',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpace.sm),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                final router = GoRouter.maybeOf(context);
                _finish(context, 'connect_apps', () {
                  router?.push('/settings/integrations');
                });
              },
              icon: const Icon(LucideIcons.plug, size: 18),
              label: const Text('Connect Gmail, Calendar or apps'),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          TextButton(
            onPressed: () => _finish(context, 'start_chat', null),
            child: const Text('Start chatting'),
          ),
        ],
      ),
    );
  }
}
