import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/page.dart';

/// What a Setapp member sees where everyone else sees the paywall (docs/SETAPP-PLAN.md). Setapp's
/// rules forbid our own paywall, trial, purchase or "upgrade" button, so a limit never sells
/// anything: it says the free Cloud allowance is used up and points at what costs Casama nothing and
/// has no limit (a model key, a local model, your own sandbox or server).
///
/// [source] is where the limit was hit (`limit`, `credits_depleted`, `own_provider_required`,
/// `feature_bots`...), the same names the paywall's `source` uses, so the funnel reads the same.
Future<void> showSetappLimitNotice(BuildContext context, {String? reason, String source = 'limit'}) async {
  Analytics.log('setapp_limit_notice_shown', {'source': source});
  var action = 'dismiss';
  await showAdaptiveSheet<void>(
    context: context,
    dialogMaxWidth: 440,
    builder: (ctx) {
      final l10n = ctx.l10n;
      final scheme = ctx.colorScheme;
      final trimmed = reason?.trim() ?? '';
      void go(String name, String route) {
        action = name;
        Navigator.of(ctx).pop();
        GoRouter.of(context).push(route);
      }

      return Padding(
        key: const Key('setappLimitNotice'),
        padding: const EdgeInsets.fromLTRB(AppSpace.xl, AppSpace.sm, AppSpace.xl, AppSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(LucideIcons.gauge, size: 22, color: scheme.primary),
                const SizedBox(width: AppSpace.sm),
                Expanded(
                  child: Text(l10n.setappLimitTitle, style: ctx.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.sm),
            Text(
              // The reason the server gave is shown first only when it is short and has no plan talk
              // of its own; otherwise the calm default line.
              trimmed.isNotEmpty && trimmed.length <= 140 && !_sellsAPlan(trimmed) ? l10n.setappLimitBodyReason(trimmed) : l10n.setappLimitBody,
              style: ctx.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
            ),
            const SizedBox(height: AppSpace.lg),
            FilledButton.icon(
              key: const Key('setappAddKey'),
              onPressed: () => go('add_key', '/settings/keys'),
              icon: const Icon(LucideIcons.keyRound, size: 18),
              label: Text(l10n.setappAddKey),
            ),
            const SizedBox(height: AppSpace.xs),
            TextButton(key: const Key('setappLimitDismiss'), onPressed: () => Navigator.of(ctx).pop(), child: Text(l10n.notNow)),
          ],
        ),
      );
    },
  );
  Analytics.log('setapp_limit_notice_action', {'source': source, 'action': action});
}

final _planTalk = RegExp(r'upgrad|plan|subscri|\bpro\b|\bplus\b|\bmax\b|price|buy|purchase|trial', caseSensitive: false);

/// Whether a server message talks about plans or buying, which a Setapp build never repeats.
bool _sellsAPlan(String text) => _planTalk.hasMatch(text);

/// Settings → Billing in the Setapp build: the membership, what it includes, and the ways to go
/// further that cost nothing. No prices, plans, packs, trial or checkout.
class SetappMembershipScreen extends StatefulWidget {
  const SetappMembershipScreen({super.key});

  @override
  State<SetappMembershipScreen> createState() => _SetappMembershipScreenState();
}

class _SetappMembershipScreenState extends State<SetappMembershipScreen> {
  @override
  void initState() {
    super.initState();
    Analytics.log('setapp_membership_opened', {'source': 'settings'});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Text(text, style: context.textTheme.bodyMedium?.copyWith(height: 1.4)),
          ),
        ],
      ),
    );
    return SubPage(
      title: l10n.setappMembershipTitle,
      backFallback: '/settings',
      children: [
        AppCard(
          key: const Key('setappMembershipCard'),
          padding: const EdgeInsets.all(AppSpace.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.setappMembershipIntro, style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.45)),
              const SizedBox(height: AppSpace.md),
              Text(l10n.setappIncludedTitle, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: AppSpace.xs),
              line(LucideIcons.cpu, l10n.setappIncludedLocal),
              line(LucideIcons.keyRound, l10n.setappIncludedKeys),
              line(LucideIcons.box, l10n.setappIncludedSandbox),
              line(LucideIcons.server, l10n.setappIncludedServer),
              line(LucideIcons.cloud, l10n.setappIncludedCloud),
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        Wrap(
          spacing: AppSpace.xs,
          runSpacing: AppSpace.xs,
          children: [
            FilledButton.icon(
              key: const Key('setappMembershipKeys'),
              onPressed: () {
                Analytics.log('setapp_membership_action', {'action': 'add_key'});
                context.push('/settings/keys');
              },
              icon: const Icon(LucideIcons.keyRound, size: 18),
              label: Text(l10n.setappAddKey),
            ),
            OutlinedButton.icon(
              key: const Key('setappMembershipSandbox'),
              onPressed: () {
                Analytics.log('setapp_membership_action', {'action': 'own_sandbox'});
                context.push('/settings/sandbox-provider');
              },
              icon: const Icon(LucideIcons.box, size: 18),
              label: Text(l10n.setappOwnSandbox),
            ),
            OutlinedButton.icon(
              key: const Key('setappMembershipServer'),
              onPressed: () {
                Analytics.log('setapp_membership_action', {'action': 'own_server'});
                context.push('/settings/move');
              },
              icon: const Icon(LucideIcons.server, size: 18),
              label: Text(l10n.setappOwnServer),
            ),
          ],
        ),
      ],
    );
  }
}
