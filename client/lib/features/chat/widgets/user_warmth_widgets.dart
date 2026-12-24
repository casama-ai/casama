import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../core/country_warmth.dart';
import '../../../core/cultural_calendar.dart';
import '../../../core/user_warmth.dart';
import '../../../theme/app_tokens.dart';

/// Compact, warm regional appreciation banner for the paywall (USER-WARMTH-PLAN §2.3, D1/D2).
///
/// Designed to blend cleanly with the paywall's dark gold-on-obsidian surface or light theme.
class RegionalWarmthBanner extends StatelessWidget {
  const RegionalWarmthBanner({
    super.key,
    required this.country,
    required this.regionalPricingActive,
    this.accentColor = const Color(0xFFD6A84E),
    this.surfaceColor = const Color(0xFF1A1712),
    this.foregroundColor = Colors.white,
    this.mutedColor = const Color(0xFFC8C2B4),
  });

  final CountryWarmth country;
  final bool regionalPricingActive;
  final Color accentColor;
  final Color surfaceColor;
  final Color foregroundColor;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('paywallRegionalWarmthBanner'),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Text(country.flag, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  country.paywallBadge,
                  style: TextStyle(
                    color: foregroundColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  country.paywallNote(regionalPricingActive: regionalPricingActive),
                  style: TextStyle(
                    color: mutedColor,
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle, dismissible 1-line cultural or holiday greeting pill (USER-WARMTH-PLAN §3.4).
class CulturalGreetingPill extends StatelessWidget {
  const CulturalGreetingPill({
    super.key,
    required this.moment,
    required this.onDismiss,
  });

  final CulturalMoment moment;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      key: Key('culturalGreeting-${moment.id}'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(moment.emoji, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              moment.greeting,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 4),
          InkWell(
            key: Key('culturalGreetingDismiss-${moment.id}'),
            onTap: onDismiss,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Icon(LucideIcons.x, size: 14, color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

/// One-tap natural language / code-switching offer chip in empty chat (USER-WARMTH-PLAN §2.4).
class LanguageCodeSwitchChip extends StatelessWidget {
  const LanguageCodeSwitchChip({
    super.key,
    required this.country,
    required this.onAccept,
    required this.onDismiss,
  });

  final CountryWarmth country;
  final VoidCallback onAccept;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final offer = country.codeSwitchOffer;
    if (offer == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Container(
      key: Key('languageCodeSwitchChip-${country.code}'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(country.flag, style: const TextStyle(fontSize: 15)),
          const SizedBox(width: 8),
          Flexible(
            child: InkWell(
              key: Key('languageCodeSwitchAccept-${country.code}'),
              onTap: onAccept,
              borderRadius: BorderRadius.circular(6),
              child: Text(
                'I can chat in $offer — tap to set your style',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            key: Key('languageCodeSwitchDismiss-${country.code}'),
            onTap: onDismiss,
            borderRadius: BorderRadius.circular(999),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Icon(LucideIcons.x, size: 14, color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

/// Calm, guilt-free returning-user banner after >= 7 days away (USER-WARMTH-PLAN §3.3).
class WelcomeBackBanner extends StatelessWidget {
  const WelcomeBackBanner({
    super.key,
    required this.firstName,
    required this.onResume,
    required this.onStartFresh,
    required this.onDismiss,
  });

  final String? firstName;
  final VoidCallback onResume;
  final VoidCallback onStartFresh;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final name = firstName?.trim();
    final greeting = (name != null && name.isNotEmpty)
        ? 'Good to see you back, $name.'
        : 'Good to see you back.';
    return Container(
      key: const Key('welcomeBackBanner'),
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.sparkles, size: 18, color: scheme.primary),
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  greeting,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                key: const Key('welcomeBackDismiss'),
                icon: Icon(LucideIcons.x, size: 16, color: scheme.onSurfaceVariant),
                visualDensity: VisualDensity.compact,
                onPressed: onDismiss,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Want to pick up where we left off, or start fresh?',
            style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpace.sm),
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xs,
            children: [
              FilledButton.tonal(
                key: const Key('welcomeBackResume'),
                onPressed: onResume,
                child: const Text('Pick up where we left off'),
              ),
              TextButton(
                key: const Key('welcomeBackFresh'),
                onPressed: onStartFresh,
                child: const Text('Start fresh'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Transparent inline pill shown when a bot saves a personal or reply-style memory
/// (USER-WARMTH-PLAN §3.5). Gives the user immediate visibility and control.
class MemorySavedChip extends StatefulWidget {
  const MemorySavedChip({
    super.key,
    required this.about,
    required this.onEdit,
    required this.onForget,
  });

  /// `person` or `replies`.
  final String about;
  final VoidCallback onEdit;
  final VoidCallback onForget;

  @override
  State<MemorySavedChip> createState() => _MemorySavedChipState();
}

class _MemorySavedChipState extends State<MemorySavedChip> {
  static final _logged = <String>{};

  @override
  void initState() {
    super.initState();
    final key = '${widget.about}:${widget.key ?? hashCode}';
    if (_logged.add(key)) {
      Analytics.log('memory_chip_action', {
        'about': widget.about == 'replies' ? 'replies' : 'person',
        'action': 'shown',
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final about = widget.about == 'replies' ? 'replies' : 'person';
    final label = about == 'replies' ? 'Reply style saved' : 'Remembered';
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        children: [
          Container(
            key: Key('memorySavedChip-$about'),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.6)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.bookmarkCheck, size: 13, color: scheme.primary),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  ' · ',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                InkWell(
                  key: Key('memorySavedEdit-$about'),
                  onTap: () {
                    Analytics.log('memory_chip_action', {'about': about, 'action': 'edit'});
                    widget.onEdit();
                  },
                  child: Text(
                    'Edit',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  ' or ',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                InkWell(
                  key: Key('memorySavedForget-$about'),
                  onTap: () {
                    Analytics.log('memory_chip_action', {'about': about, 'action': 'forget'});
                    widget.onForget();
                  },
                  child: Text(
                    'forget',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Calm, dismissible value-based milestone card (USER-WARMTH-PLAN §4.1).
class ValueMilestoneCard extends StatelessWidget {
  const ValueMilestoneCard({
    super.key,
    required this.milestone,
    required this.onDismiss,
  });

  final ValueMilestoneId milestone;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      key: Key('valueMilestoneCard-${milestone.id}'),
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: scheme.primaryContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.partyPopper, size: 20, color: scheme.primary),
          const SizedBox(width: AppSpace.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  milestone.title,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  milestone.body,
                  style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          IconButton(
            key: Key('valueMilestoneDismiss-${milestone.id}'),
            icon: Icon(LucideIcons.x, size: 16, color: scheme.onSurfaceVariant),
            visualDensity: VisualDensity.compact,
            onPressed: onDismiss,
          ),
        ],
      ),
    );
  }
}
