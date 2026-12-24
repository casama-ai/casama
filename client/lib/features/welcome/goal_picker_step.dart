import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/country_warmth.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/motion.dart';
import '../../ui/painted_cover.dart';
import '../../ui/splash_scene.dart';
import '../settings/name_step.dart';
import 'heard_from_step.dart';

String _goalPrefKey(String? scopeId) =>
    'onboarding_goal_v1_${scopeId ?? 'default'}';

String? _goalUserId(Ref ref) {
  try {
    return ref.read(backendProvider).userId;
  } catch (_) {
    return null;
  }
}

/// First-run goals a new user can pick in one tap to personalize starter cards
/// (MONETIZATION-AND-ONBOARDING-PLAN §3.1).
enum OnboardingGoal {
  morningInbox('morning_inbox'),
  webResearch('web_research'),
  buildAutomate('build_automate'),
  personalAssistant('personal_assistant');

  const OnboardingGoal(this.id);
  final String id;

  static OnboardingGoal? fromId(String? id) {
    for (final g in values) {
      if (g.id == id) return g;
    }
    return null;
  }
}

class OnboardingGoalNotifier extends Notifier<String?> {
  @override
  String? build() {
    if (ref.watch(signedInProvider).value != true) return 'skip';
    final userId = _goalUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    if (userId == null && orgId == null) return null;
    unawaited(_load(userId: userId, orgId: orgId));
    return null;
  }

  Future<void> _load({required String? userId, required String? orgId}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentScope = _goalUserId(ref) ?? ref.read(currentOrgProvider)?.id;
      if (!ref.mounted || currentScope != (userId ?? orgId) || state != null) {
        return;
      }
      final byUser = userId != null ? prefs.getString(_goalPrefKey(userId)) : null;
      final byOrg = orgId != null ? prefs.getString(_goalPrefKey(orgId)) : null;
      state = (byUser != null && byUser.isNotEmpty)
          ? byUser
          : (byOrg != null && byOrg.isNotEmpty)
          ? byOrg
          : '';
    } catch (_) {
      final currentScope = _goalUserId(ref) ?? ref.read(currentOrgProvider)?.id;
      if (ref.mounted && currentScope == (userId ?? orgId) && state == null) {
        state = '';
      }
    }
  }

  Future<void> select(String goalId) async {
    state = goalId;
    final userId = _goalUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (userId != null) await prefs.setString(_goalPrefKey(userId), goalId);
      if (orgId != null) await prefs.setString(_goalPrefKey(orgId), goalId);
    } catch (_) {}
  }

  Future<void> resetForDebug() async {
    state = '';
    final userId = _goalUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (userId != null) await prefs.remove(_goalPrefKey(userId));
      if (orgId != null) await prefs.remove(_goalPrefKey(orgId));
    } catch (_) {}
  }
}

/// Persisted goal id (`morning_inbox`, `web_research`, `build_automate`, `personal_assistant`,
/// `skip`), empty string when not picked yet, or null while loading.
final onboardingGoalProvider =
    NotifierProvider<OnboardingGoalNotifier, String?>(
      OnboardingGoalNotifier.new,
    );

/// False while a brand-new user's onboarding goal preference is still loading.
final goalPickerKnownProvider = Provider<bool>((ref) {
  if (!ref.watch(signInFinishedProvider)) return true;
  if (!ref.watch(firstRunKnownProvider)) return false;
  if (!ref.watch(heardFromFirstRunProvider)) return true;
  if (ref.watch(nameStepNeededProvider) != false) return true;
  if (_goalUserId(ref) == null && ref.watch(currentOrgProvider) == null) {
    return false;
  }
  return ref.watch(onboardingGoalProvider) != null;
});

/// True while a brand-new user should see the 1-tap Goal Picker right after the Value Intro.
final goalPickerNeededProvider = Provider<bool>((ref) {
  if (!ref.watch(signInFinishedProvider)) return false;
  if (!ref.watch(heardFromFirstRunProvider)) return false;
  if (ref.watch(nameStepNeededProvider) != false) return false;
  if (_goalUserId(ref) == null && ref.watch(currentOrgProvider) == null) {
    return false;
  }
  final v = ref.watch(onboardingGoalProvider);
  return v != null && v.isEmpty;
});

/// Rich starter card definition tailored to the user's chosen first-run goal.
class GoalStarter {
  const GoalStarter({
    required this.icon,
    required this.emoji,
    required this.id,
    required this.prompt,
    required this.capabilityKey,
    this.requiresConnection = false,
  });

  final IconData icon;
  final String emoji;

  /// Stable id of this card's copy (its title and subtitle live in app_en.arb).
  final String id;
  final String prompt;
  final String capabilityKey;
  final bool requiresConnection;

  String title(AppLocalizations l10n) => switch (id) {
    'gmail' => l10n.goalStarterGmailTitle,
    'calendar' => l10n.goalStarterCalendarTitle,
    'github' => l10n.goalStarterGithubTitle,
    'slack' => l10n.goalStarterSlackTitle,
    'notion' => l10n.goalStarterNotionTitle,
    'drive' => l10n.goalStarterDriveTitle,
    'morningBrief' => l10n.goalStarterMorningBriefTitle,
    'planWeek' => l10n.goalStarterPlanWeekTitle,
    'newsBrief' => l10n.goalStarterNewsBriefTitle,
    'compareHeadphones' => l10n.goalStarterCompareHeadphonesTitle,
    'priceDrop' => l10n.goalStarterPriceDropTitle,
    'localAi' => l10n.goalStarterLocalAiTitle,
    'portfolioSite' => l10n.goalStarterPortfolioSiteTitle,
    'launchDeck' => l10n.goalStarterLaunchDeckTitle,
    'watchSite' => l10n.goalStarterWatchSiteTitle,
    'topPriorities' => l10n.goalStarterTopPrioritiesTitle,
    'weekendGetaway' => l10n.goalStarterWeekendGetawayTitle,
    'billsDeliveries' => l10n.goalStarterBillsDeliveriesTitle,
    _ => '',
  };

  String subtitle(AppLocalizations l10n) => switch (id) {
    'gmail' => l10n.goalStarterGmailSubtitle,
    'calendar' => l10n.goalStarterCalendarSubtitle,
    'github' => l10n.goalStarterGithubSubtitle,
    'slack' => l10n.goalStarterSlackSubtitle,
    'notion' => l10n.goalStarterNotionSubtitle,
    'drive' => l10n.goalStarterDriveSubtitle,
    'morningBrief' => l10n.goalStarterMorningBriefSubtitle,
    'planWeek' => l10n.goalStarterPlanWeekSubtitle,
    'newsBrief' => l10n.goalStarterNewsBriefSubtitle,
    'compareHeadphones' => l10n.goalStarterCompareHeadphonesSubtitle,
    'priceDrop' => l10n.goalStarterPriceDropSubtitle,
    'localAi' => l10n.goalStarterLocalAiSubtitle,
    'portfolioSite' => l10n.goalStarterPortfolioSiteSubtitle,
    'launchDeck' => l10n.goalStarterLaunchDeckSubtitle,
    'watchSite' => l10n.goalStarterWatchSiteSubtitle,
    'topPriorities' => l10n.goalStarterTopPrioritiesSubtitle,
    'weekendGetaway' => l10n.goalStarterWeekendGetawaySubtitle,
    'billsDeliveries' => l10n.goalStarterBillsDeliveriesSubtitle,
    _ => '',
  };
}

/// Connected-app starter cards unlocked dynamically when the bot actually has those apps attached.
List<GoalStarter> connectedAppStartersFor(Set<String> connectedAppIds) {
  final out = <GoalStarter>[];
  if (connectedAppIds.contains('gmail')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.mail,
        emoji: '📧',
        id: 'gmail',
        prompt:
            'Check my important unread emails in Gmail, summarize what needs attention, and draft quick replies for me.',
        capabilityKey: 'connects_gmail',
        requiresConnection: true,
      ),
    );
  }
  if (connectedAppIds.contains('google_calendar')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.calendar,
        emoji: '📅',
        id: 'calendar',
        prompt:
            'Check my Google Calendar for this week, summarize what is coming up, and suggest how to block focus time.',
        capabilityKey: 'google_calendar',
        requiresConnection: true,
      ),
    );
  }
  if (connectedAppIds.contains('github')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.gitBranch,
        emoji: '💻',
        id: 'github',
        prompt:
            'Check my open GitHub issues and pull requests, summarize what needs my attention, and suggest next steps.',
        capabilityKey: 'connects_github',
        requiresConnection: true,
      ),
    );
  }
  if (connectedAppIds.contains('slack')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.messageSquare,
        emoji: '💬',
        id: 'slack',
        prompt:
            'Check my recent Slack messages, summarize what I missed, and list any action items for me.',
        capabilityKey: 'daily_routine',
        requiresConnection: true,
      ),
    );
  }
  if (connectedAppIds.contains('notion')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.fileText,
        emoji: '📝',
        id: 'notion',
        prompt:
            'Search my recent Notion pages and summarize my open tasks and key notes.',
        capabilityKey: 'deep_research',
        requiresConnection: true,
      ),
    );
  }
  if (connectedAppIds.contains('google_drive')) {
    out.add(
      const GoalStarter(
        icon: LucideIcons.folderOpen,
        emoji: '📁',
        id: 'drive',
        prompt:
            'Check my recent Google Drive files and summarize the most important updates.',
        capabilityKey: 'deep_research',
        requiresConnection: true,
      ),
    );
  }
  return out;
}

/// Zero-setup starter cards that work immediately with 0 connected apps (never hit an OAuth wall).
List<GoalStarter> _zeroSetupStartersFor(String? goalId) => switch (goalId) {
  'morning_inbox' => const [
    GoalStarter(
      icon: LucideIcons.sun,
      emoji: '☀️',
      id: 'morningBrief',
      prompt:
          'Set up a daily 8 AM morning brief for me with weather, top priorities, and anything I should prep for.',
      capabilityKey: 'daily_routine',
    ),
    GoalStarter(
      icon: LucideIcons.calendarCheck,
      emoji: '📅',
      id: 'planWeek',
      prompt:
          'Build a clear, realistic plan for my week — ask me my top 3 priorities and time-block my days.',
      capabilityKey: 'smart_reminders',
    ),
    GoalStarter(
      icon: LucideIcons.globe,
      emoji: '🌐',
      id: 'newsBrief',
      prompt:
          'Open a live browser and brief me on today’s top tech and world headlines in 5 quick bullets.',
      capabilityKey: 'live_browser',
    ),
  ],
  'web_research' => const [
    GoalStarter(
      icon: LucideIcons.globe,
      emoji: '🌐',
      id: 'compareHeadphones',
      prompt:
          'Open a real browser and compare the top 3 noise-cancelling headphones under \$300 with current prices.',
      capabilityKey: 'live_browser',
    ),
    GoalStarter(
      icon: LucideIcons.tag,
      emoji: '🏷️',
      id: 'priceDrop',
      prompt:
          'Help me set up a daily price watch on a product or flight so you alert me when it drops.',
      capabilityKey: 'price_watch',
    ),
    GoalStarter(
      icon: LucideIcons.search,
      emoji: '🔍',
      id: 'localAi',
      prompt:
          'Research the latest developments in local AI models this month and give me a clean executive summary.',
      capabilityKey: 'deep_research',
    ),
  ],
  'build_automate' => const [
    GoalStarter(
      icon: LucideIcons.rocket,
      emoji: '🚀',
      id: 'portfolioSite',
      prompt:
          'Build and publish a clean one-page portfolio website for me on your cloud computer.',
      capabilityKey: 'live_website',
    ),
    GoalStarter(
      icon: LucideIcons.presentation,
      emoji: '📊',
      id: 'launchDeck',
      prompt:
          'Create a 5-slide presentation outlining a 90-day product launch plan and share it with me.',
      capabilityKey: 'slides_pdf',
    ),
    GoalStarter(
      icon: LucideIcons.clock,
      emoji: '⏰',
      id: 'watchSite',
      prompt:
          'Set up a daily routine to check a webpage or changelog and message me whenever something important changes.',
      capabilityKey: 'daily_routine',
    ),
  ],
  'personal_assistant' => const [
    GoalStarter(
      icon: LucideIcons.listChecks,
      emoji: '✅',
      id: 'topPriorities',
      prompt:
          'Help me sort out my top 3 priorities for today and set reminders so nothing slips.',
      capabilityKey: 'smart_reminders',
    ),
    GoalStarter(
      icon: LucideIcons.plane,
      emoji: '✈️',
      id: 'weekendGetaway',
      prompt:
          'Find live flight and hotel options for a 3-day weekend getaway next month and compare them.',
      capabilityKey: 'live_browser',
    ),
    GoalStarter(
      icon: LucideIcons.package,
      emoji: '📦',
      id: 'billsDeliveries',
      prompt:
          'Set up a routine to remind me of upcoming bills and track my deliveries.',
      capabilityKey: 'daily_routine',
    ),
  ],
  _ => const [],
};

/// Connection-aware starter cards for [goalId]:
/// - With 0 connected apps: 100% zero-setup tasks so every tap works immediately.
/// - Once apps are attached to this bot: upgrades up to 2 slots with live connected-app tasks.
List<GoalStarter> goalStartersFor(
  String? goalId, {
  Set<String> connectedAppIds = const {},
  String? countryCode,
}) {
  final base = _zeroSetupStartersFor(goalId);
  List<GoalStarter> picked;
  if (connectedAppIds.isEmpty) {
    picked = base;
  } else {
    final connected = connectedAppStartersFor(connectedAppIds);
    if (connected.isEmpty) {
      picked = base;
    } else {
      final fallback = base.isNotEmpty
          ? base
          : _zeroSetupStartersFor(OnboardingGoal.personalAssistant.id);
      picked = <GoalStarter>[...connected.take(2)];
      for (final card in fallback) {
        if (picked.length >= 3) break;
        picked.add(card);
      }
    }
  }
  if (countryCode == null) return picked;
  return [
    for (final s in picked)
      GoalStarter(
        id: s.id,
        emoji: s.emoji,
        icon: s.icon,
        prompt: CountryWarmthCatalog.localizeCurrencyExamples(
          s.prompt,
          countryCode: countryCode,
        ),
        capabilityKey: s.capabilityKey,
      ),
  ];
}

/// Capability badge keys matching each starter prompt in [starterTasksForGoal]
/// (docs/ONBOARDING-UX-PLAN.md D6).
List<String> starterCapabilityKeysForGoal(String? goalId) => [
  for (final s in goalStartersFor(goalId)) s.capabilityKey,
];

/// Starter prompt pairs (emoji, prompt) tailored to the user's chosen first-run goal.
List<(String, String)> starterTasksForGoal(String? goalId) => [
  for (final s in goalStartersFor(goalId)) (s.emoji, s.prompt),
];

/// Single-tap goal picker (< 10 seconds, skippable) that immediately personalizes the empty chat.
/// Renders over Casama's continuous painted [SplashScene] with bundled painted covers, a
/// single-column list on compact phones, and an interactive 2x2 bento grid on tablet/desktop.
class GoalPickerStep extends ConsumerStatefulWidget {
  const GoalPickerStep({super.key});

  @override
  ConsumerState<GoalPickerStep> createState() => _GoalPickerStepState();
}

class _GoalPickerStepState extends ConsumerState<GoalPickerStep> {
  String? _hovered;
  String? _picked;

  void _select(String goalId) {
    if (_picked != null) return;
    Haptic.select();
    setState(() => _picked = goalId);
    Analytics.log('onboarding_goal_selected', {'goal_id': goalId});
    unawaited(ref.read(onboardingGoalProvider.notifier).select(goalId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = context.colorScheme;
    final choices = [
      (
        OnboardingGoal.morningInbox.id,
        'cat-work',
        LucideIcons.sunrise,
        l10n.onboardingGoalMorningTitle,
        l10n.onboardingGoalMorningBody,
      ),
      (
        OnboardingGoal.webResearch.id,
        'cat-research',
        LucideIcons.globe,
        l10n.onboardingGoalResearchTitle,
        l10n.onboardingGoalResearchBody,
      ),
      (
        OnboardingGoal.buildAutomate.id,
        'cat-build',
        LucideIcons.code,
        l10n.onboardingGoalBuildTitle,
        l10n.onboardingGoalBuildBody,
      ),
      (
        OnboardingGoal.personalAssistant.id,
        'cat-life',
        LucideIcons.listChecks,
        l10n.onboardingGoalOrganizeTitle,
        l10n.onboardingGoalOrganizeBody,
      ),
    ];

    Widget buildCard(
      int index,
      (String, String, IconData, String, String) choice, {
      required bool wide,
    }) {
      final (id, artName, icon, title, body) = choice;
      final hovered = _hovered == id;
      final selected = _picked == id;
      final surface = context.isDark
          ? scheme.surfaceContainer
          : scheme.surfaceContainerLowest;
      final card = MouseRegion(
        onEnter: (_) => setState(() => _hovered = id),
        onExit: (_) {
          if (_hovered == id) setState(() => _hovered = null);
        },
        child: AnimatedScale(
          scale: selected
              ? 0.98
              : hovered
              ? 1.015
              : 1.0,
          duration: AppMotion.of(context, AppMotion.fast),
          curve: AppMotion.curve,
          child: Material(
            key: Key('goalChoice-$id'),
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.card + 4),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _select(id),
              child: AnimatedContainer(
                duration: AppMotion.of(context, AppMotion.fast),
                curve: AppMotion.curve,
                padding: EdgeInsets.all(wide ? AppSpace.lg : AppSpace.md),
                decoration: BoxDecoration(
                  color: selected || hovered
                      ? Color.alphaBlend(
                          scheme.primary.withValues(
                            alpha: context.isDark ? 0.16 : 0.08,
                          ),
                          surface.withValues(alpha: 0.94),
                        )
                      : surface.withValues(alpha: context.isDark ? 0.88 : 0.92),
                  borderRadius: BorderRadius.circular(AppRadius.card + 4),
                  border: Border.all(
                    color: selected || hovered
                        ? scheme.primary
                        : context.appColors.hairline,
                    width: selected || hovered ? 1.8 : 1,
                  ),
                  boxShadow: hovered || selected
                      ? [
                          BoxShadow(
                            color: scheme.primary.withValues(alpha: 0.14),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ]
                      : null,
                ),
                child: wide
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PaintedCover(
                                size: 64,
                                seed: artName,
                                asset: paintedAsset(artName),
                                icon: icon,
                              ),
                              const Spacer(),
                              AnimatedContainer(
                                duration: AppMotion.of(context, AppMotion.fast),
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: selected || hovered
                                      ? scheme.primary
                                      : scheme.surfaceContainerHigh,
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  selected
                                      ? LucideIcons.check
                                      : LucideIcons.arrowRight,
                                  size: 15,
                                  color: selected || hovered
                                      ? scheme.onPrimary
                                      : scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpace.md),
                          Text(
                            title,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            body,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          PaintedCover(
                            size: 52,
                            seed: artName,
                            asset: paintedAsset(artName),
                            icon: icon,
                          ),
                          const SizedBox(width: AppSpace.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: context.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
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
                          const SizedBox(width: AppSpace.xs),
                          Icon(
                            selected
                                ? LucideIcons.check
                                : LucideIcons.chevronRight,
                            size: 18,
                            color: selected
                                ? scheme.primary
                                : scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      );
      return Entrance(
        delay: Duration(milliseconds: 50 + index * 55),
        offset: const Offset(0, 0.05),
        child: card,
      );
    }

    return Scaffold(
      key: const Key('goalPickerStep'),
      backgroundColor: scheme.surface,
      body: Stack(
        fit: StackFit.expand,
        children: [
          SplashScene(
            brightness: theme.brightness,
            background: theme.scaffoldBackgroundColor,
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surface.withValues(
                  alpha: context.isDark ? 0.72 : 0.78,
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, viewport) {
                final wide = viewport.maxWidth >= 680;
                final maxWidth = wide ? 820.0 : 520.0;
                return Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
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
                              TextButton(
                                key: const Key('goalPickerSkip'),
                                onPressed: () => _select('skip'),
                                child: Text(l10n.onboardingSkip),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpace.lg,
                              AppSpace.sm,
                              AppSpace.lg,
                              AppSpace.xl,
                            ),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: (viewport.maxHeight - 104).clamp(
                                  0.0,
                                  double.infinity,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Entrance(
                                    child: Text(
                                      l10n.onboardingGoalTitle,
                                      textAlign: TextAlign.center,
                                      style:
                                          (wide
                                                  ? context
                                                        .textTheme
                                                        .headlineMedium
                                                  : context
                                                        .textTheme
                                                        .headlineSmall)
                                              ?.copyWith(
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: -0.6,
                                                height: 1.12,
                                              ),
                                    ),
                                  ),
                                  const SizedBox(height: AppSpace.xs),
                                  Entrance(
                                    delay: const Duration(milliseconds: 40),
                                    child: Text(
                                      l10n.onboardingGoalSubtitle,
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: scheme.onSurfaceVariant,
                                            height: 1.4,
                                          ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: wide ? AppSpace.xl : AppSpace.lg,
                                  ),
                                  if (wide) ...[
                                    IntrinsicHeight(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Expanded(
                                            child: buildCard(
                                              0,
                                              choices[0],
                                              wide: true,
                                            ),
                                          ),
                                          const SizedBox(width: AppSpace.md),
                                          Expanded(
                                            child: buildCard(
                                              1,
                                              choices[1],
                                              wide: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: AppSpace.md),
                                    IntrinsicHeight(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Expanded(
                                            child: buildCard(
                                              2,
                                              choices[2],
                                              wide: true,
                                            ),
                                          ),
                                          const SizedBox(width: AppSpace.md),
                                          Expanded(
                                            child: buildCard(
                                              3,
                                              choices[3],
                                              wide: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ] else
                                    for (final (i, c) in choices.indexed) ...[
                                      if (i > 0)
                                        const SizedBox(height: AppSpace.sm),
                                      buildCard(i, c, wide: false),
                                    ],
                                ],
                              ),
                            ),
                          ),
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
