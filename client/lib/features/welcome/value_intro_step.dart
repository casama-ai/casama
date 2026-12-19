import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/glow_button.dart';
import '../../ui/splash_scene.dart';
import '../chat/widgets/intro_video.dart' show showOnboardingReel;
import '../settings/name_step.dart';
import 'heard_from_step.dart';
import 'onboarding_reel_stage.dart';
import 'onboarding_stages.dart';

String _introPrefKey(String? scopeId) =>
    'onboarding_intro_done_v1_${scopeId ?? 'default'}';

String? _introUserId(Ref ref) {
  try {
    return ref.read(backendProvider).userId;
  } catch (_) {
    return null;
  }
}

class _ValueIntroDone extends Notifier<bool?> {
  @override
  bool? build() {
    if (ref.watch(signedInProvider).value != true) return true;
    final userId = _introUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    final scopeId = userId ?? orgId;
    if (scopeId == null) return null;
    unawaited(_load(userId: userId, orgId: orgId));
    return null;
  }

  Future<void> _load({required String? userId, required String? orgId}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentScope = _introUserId(ref) ?? ref.read(currentOrgProvider)?.id;
      if (!ref.mounted || currentScope != (userId ?? orgId) || state != null) {
        return;
      }
      final doneByUser =
          userId != null && (prefs.getBool(_introPrefKey(userId)) ?? false);
      final doneByOrg =
          orgId != null && (prefs.getBool(_introPrefKey(orgId)) ?? false);
      state = doneByUser || doneByOrg;
    } catch (_) {
      final currentScope = _introUserId(ref) ?? ref.read(currentOrgProvider)?.id;
      if (ref.mounted && currentScope == (userId ?? orgId) && state == null) {
        state = false;
      }
    }
  }

  Future<void> markDone() async {
    state = true;
    final userId = _introUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (userId != null) await prefs.setBool(_introPrefKey(userId), true);
      if (orgId != null) await prefs.setBool(_introPrefKey(orgId), true);
    } catch (_) {}
  }

  Future<void> resetForDebug() async {
    state = false;
    final userId = _introUserId(ref);
    final orgId = ref.read(currentOrgProvider)?.id;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (userId != null) await prefs.remove(_introPrefKey(userId));
      if (orgId != null) await prefs.remove(_introPrefKey(orgId));
    } catch (_) {}
  }
}

final _valueIntroDoneProvider = NotifierProvider<_ValueIntroDone, bool?>(
  _ValueIntroDone.new,
);

/// Resets the local Value Intro completion flag so debug builds can replay onboarding.
Future<void> resetValueIntroForDebug(WidgetRef ref) =>
    ref.read(_valueIntroDoneProvider.notifier).resetForDebug();

/// False while a brand-new user's intro completion preference is still loading.
final valueIntroKnownProvider = Provider<bool>((ref) {
  if (!ref.watch(signInFinishedProvider)) return true;
  if (!ref.watch(firstRunKnownProvider)) return false;
  if (!ref.watch(heardFromFirstRunProvider)) return true;
  if (ref.watch(nameStepNeededProvider) != false) return true;
  if (_introUserId(ref) == null && ref.watch(currentOrgProvider) == null) {
    return false;
  }
  return ref.watch(_valueIntroDoneProvider) != null;
});

/// True while the brand-new user should see the 3-card value-first intro before chat
/// (MONETIZATION-AND-ONBOARDING-PLAN §3.1, ONBOARDING-UX-PLAN D2). Keyed by `userId` so it can
/// show immediately while `startWelcome()` creates the personal workspace in parallel.
final valueIntroNeededProvider = Provider<bool>((ref) {
  if (!ref.watch(signInFinishedProvider)) return false;
  if (!ref.watch(heardFromFirstRunProvider)) return false;
  if (ref.watch(nameStepNeededProvider) != false) return false;
  if (_introUserId(ref) == null && ref.watch(currentOrgProvider) == null) {
    return false;
  }
  return ref.watch(_valueIntroDoneProvider) == false;
});

/// 3-card interactive visual product intro (< 15 seconds, always skippable) explaining what
/// makes Casama different from a plain chatbot before the user lands in chat.
///
/// Adapts across every screen size: scroll-safe full-bleed pager with live scroll-driven stage
/// parallax on phones, and an editorial two-pane frosted showcase on tablet/desktop (>= 820px).
/// Sits above `Router`'s navigator inside `_FirstRunSteps`, so it provides its own [Navigator]
/// for playing onboarding reels fullscreen over the intro cards.
class ValueIntroStep extends StatelessWidget {
  const ValueIntroStep({super.key});

  @override
  Widget build(BuildContext context) => Navigator(
    onGenerateRoute: (_) => PageRouteBuilder<void>(
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (_, _, _) => const _ValueIntroPage(),
    ),
  );
}

class _ValueIntroPage extends ConsumerStatefulWidget {
  const _ValueIntroPage();

  @override
  ConsumerState<_ValueIntroPage> createState() => _ValueIntroStepState();
}

class _ValueIntroStepState extends ConsumerState<_ValueIntroPage> {
  final _pages = PageController();
  var _page = 0;
  var _maxSeen = 1;
  var _reelsPlayed = 0;
  var _logged = false;
  var _done = false;
  var _wasWide = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_logged || !mounted) return;
      _logged = true;
      Analytics.log('onboarding_intro_viewed', {
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
      });
    });
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _finish({required bool skipped}) {
    if (_done) return;
    _done = true;
    Haptic.select();
    Analytics.log('onboarding_intro_completed', {
      'skipped': skipped,
      'slides_seen': _maxSeen,
      'reels_played': _reelsPlayed,
    });
    unawaited(ref.read(_valueIntroDoneProvider.notifier).markDone());
  }

  Future<void> _playReel(OnboardingReel reel, {required int cardIndex}) async {
    Haptic.select();
    final played = await showOnboardingReel(
      context,
      film: reel.filmUri,
      fallbackUrl: reel.fallbackUri,
      reelId: reel.id,
      cardIndex: cardIndex,
    );
    if (played && mounted) setState(() => _reelsPlayed += 1);
  }

  void _goTo(int index) {
    if (index < 0 || index > 2 || index == _page) return;
    Haptic.select();
    setState(() {
      _page = index;
      if (index + 1 > _maxSeen) _maxSeen = index + 1;
    });
    if (_pages.hasClients) {
      final duration = AppMotion.of(context, AppMotion.duration);
      if (duration == Duration.zero) {
        _pages.jumpToPage(index);
      } else {
        unawaited(
          _pages.animateToPage(
            index,
            duration: duration,
            curve: AppMotion.curve,
          ),
        );
      }
    }
  }

  void _next() {
    if (_page >= 2) {
      _finish(skipped: false);
      return;
    }
    _goTo(_page + 1);
  }

  OnboardingReel _reelFor(int index, {required bool wide}) => switch (index) {
    0 => wide ? kOnboardingComputerReelWide : kOnboardingComputerReelPortrait,
    1 => kOnboardingToolsReel,
    _ => kOnboardingAutopilotReel,
  };

  Widget _stageFor(
    int index,
    List<String> chips,
    double pageDelta, {
    required bool wide,
  }) {
    final fallback = switch (index) {
      0 => OnboardingComputerStage(chips: chips, pageDelta: pageDelta),
      1 => OnboardingToolsStage(pageDelta: pageDelta),
      _ => OnboardingAutopilotStage(chips: chips, pageDelta: pageDelta),
    };
    final reel = _reelFor(index, wide: wide);
    return OnboardingReelStage(
      cardIndex: index,
      reel: reel,
      fallback: fallback,
      onPlay: () => unawaited(_playReel(reel, cardIndex: index)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = context.colorScheme;
    final slides = [
      (
        LucideIcons.monitor,
        l10n.onboardingIntroSlide1Title,
        l10n.onboardingIntroSlide1Body,
        [
          l10n.onboardingIntroChipBrowser,
          l10n.onboardingIntroChipComputer,
          l10n.onboardingIntroChipDocs,
        ],
      ),
      (
        LucideIcons.plug,
        l10n.onboardingIntroSlide2Title,
        l10n.onboardingIntroSlide2Body,
        [l10n.onboardingIntroChipApprovals, 'Gmail', 'Calendar', 'GitHub', 'Slack'],
      ),
      (
        LucideIcons.clock,
        l10n.onboardingIntroSlide3Title,
        l10n.onboardingIntroSlide3Body,
        [
          l10n.onboardingIntroChipBrief,
          l10n.onboardingIntroChipPrice,
          l10n.onboardingIntroChipInbox,
        ],
      ),
    ];

    Widget chipRow(IconData icon, List<String> chips, WrapAlignment align) =>
        Wrap(
          alignment: align,
          spacing: AppSpace.xs,
          runSpacing: AppSpace.xs,
          children: [
            for (final chip in chips)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color:
                      (context.isDark
                              ? scheme.surfaceContainerHigh
                              : scheme.surfaceContainerLowest)
                          .withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: context.appColors.hairline),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 13, color: scheme.primary),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        chip,
                        softWrap: true,
                        style: context.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );

    Widget dotRow({MainAxisAlignment align = MainAxisAlignment.center}) => Row(
      mainAxisAlignment: align,
      children: [
        for (var i = 0; i < slides.length; i++)
          GestureDetector(
            key: Key('valueIntroDot-$i'),
            behavior: HitTestBehavior.opaque,
            onTap: () => _goTo(i),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: AnimatedContainer(
                duration: AppMotion.of(context, AppMotion.fast),
                curve: AppMotion.curve,
                width: _page == i ? 26 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _page == i
                      ? scheme.primary
                      : scheme.onSurfaceVariant.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
          ),
      ],
    );

    final ctaLabel = _page >= 2
        ? l10n.onboardingGetStarted
        : l10n.onboardingNext;

    return Scaffold(
      key: const Key('valueIntroStep'),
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
                final wide =
                    viewport.maxWidth >= 820 && viewport.maxHeight >= 520;
                if (!wide && _wasWide && _page > 0) {
                  // Re-sync the narrow PageView with _page after rotating or narrowing a window.
                  final target = _page;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted && _pages.hasClients && _pages.page?.round() != target) {
                      _pages.jumpToPage(target);
                    }
                  });
                }
                _wasWide = wide;
                if (wide) {
                  final (icon, title, body, chips) = slides[_page];
                  final cardSurface = context.isDark
                      ? scheme.surfaceContainer
                      : scheme.surfaceContainerLowest;
                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpace.xl),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1000),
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
                                  alpha: context.isDark ? 0.32 : 0.08,
                                ),
                                blurRadius: 36,
                                offset: const Offset(0, 14),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(AppSpace.xxl),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: SizedBox(
                                  height: 360,
                                  child: AnimatedSwitcher(
                                    duration: AppMotion.of(
                                      context,
                                      AppMotion.duration,
                                    ),
                                    switchInCurve: AppMotion.curve,
                                    switchOutCurve: Curves.easeIn,
                                    transitionBuilder: (child, anim) =>
                                        FadeTransition(
                                          opacity: anim,
                                          child: ScaleTransition(
                                            scale: Tween<double>(
                                              begin: 0.96,
                                              end: 1.0,
                                            ).animate(anim),
                                            child: child,
                                          ),
                                        ),
                                    child: KeyedSubtree(
                                      key: ValueKey('wideStage-$_page'),
                                      child: _stageFor(_page, chips, 0, wide: true),
                                    ),
                                  ),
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
                                    Row(
                                      children: [
                                        dotRow(align: MainAxisAlignment.start),
                                        const SizedBox(width: AppSpace.xs),
                                        Expanded(
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: Wrap(
                                              alignment: WrapAlignment.end,
                                              crossAxisAlignment: WrapCrossAlignment.center,
                                              spacing: AppSpace.xxs,
                                              children: [
                                                TextButton.icon(
                                                  key: const Key('valueIntroWatchOverview'),
                                                  style: TextButton.styleFrom(
                                                    visualDensity: VisualDensity.compact,
                                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                                  ),
                                                  onPressed: () => unawaited(
                                                    _playReel(kOnboardingOverviewReel, cardIndex: -1),
                                                  ),
                                                  icon: const Icon(LucideIcons.play, size: 14),
                                                  label: Text(
                                                    l10n.onboardingWatchOverview,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                TextButton(
                                                  key: const Key('valueIntroSkip'),
                                                  style: TextButton.styleFrom(
                                                    visualDensity: VisualDensity.compact,
                                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                                  ),
                                                  onPressed: () =>
                                                      _finish(skipped: true),
                                                  child: Text(l10n.onboardingSkip),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpace.lg),
                                    AnimatedSwitcher(
                                      duration: AppMotion.of(
                                        context,
                                        AppMotion.fast,
                                      ),
                                      child: Column(
                                        key: ValueKey('wideCopy-$_page'),
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            title,
                                            style: context
                                                .textTheme
                                                .headlineMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w900,
                                                  letterSpacing: -0.6,
                                                  height: 1.12,
                                                ),
                                          ),
                                          const SizedBox(height: AppSpace.sm),
                                          Text(
                                            body,
                                            style: context.textTheme.bodyLarge
                                                ?.copyWith(
                                                  color:
                                                      scheme.onSurfaceVariant,
                                                  height: 1.48,
                                                ),
                                          ),
                                          const SizedBox(height: AppSpace.lg),
                                          chipRow(
                                            icon,
                                            chips,
                                            WrapAlignment.start,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: AppSpace.xl),
                                    Row(
                                      children: [
                                        if (_page > 0) ...[
                                          OutlinedButton(
                                            key: const Key('valueIntroBack'),
                                            style: OutlinedButton.styleFrom(
                                              minimumSize: const Size(48, 52),
                                            ),
                                            onPressed: () => _goTo(_page - 1),
                                            child: const Icon(
                                              LucideIcons.arrowLeft,
                                              size: 18,
                                            ),
                                          ),
                                          const SizedBox(width: AppSpace.sm),
                                        ],
                                        Expanded(
                                          child: GlowButton(
                                            key: const Key('valueIntroNext'),
                                            style: FilledButton.styleFrom(
                                              minimumSize:
                                                  const Size.fromHeight(52),
                                              textStyle: context
                                                  .textTheme
                                                  .titleSmall
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                            ),
                                            onPressed: _next,
                                            child: Text(ctaLabel),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }

                // Compact / Phone layout: scroll-safe pager with live scroll parallax.
                final stageHeight = (viewport.maxHeight * 0.34).clamp(
                  190.0,
                  275.0,
                );
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.lg,
                        AppSpace.xs,
                        AppSpace.lg,
                        AppSpace.lg,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    key: const Key('valueIntroWatchOverview'),
                                    style: TextButton.styleFrom(
                                      visualDensity: VisualDensity.compact,
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                    ),
                                    onPressed: () => unawaited(
                                      _playReel(kOnboardingOverviewReel, cardIndex: -1),
                                    ),
                                    icon: const Icon(LucideIcons.play, size: 14),
                                    label: Text(
                                      l10n.onboardingWatchOverview,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ),
                              TextButton(
                                key: const Key('valueIntroSkip'),
                                style: TextButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                ),
                                onPressed: () => _finish(skipped: true),
                                child: Text(l10n.onboardingSkip),
                              ),
                            ],
                          ),
                          Expanded(
                            child: PageView.builder(
                              controller: _pages,
                              itemCount: slides.length,
                              onPageChanged: (i) {
                                setState(() {
                                  _page = i;
                                  if (i + 1 > _maxSeen) _maxSeen = i + 1;
                                });
                              },
                              itemBuilder: (context, i) {
                                final (icon, title, body, chips) = slides[i];
                                return SingleChildScrollView(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpace.xxs,
                                  ),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minHeight: (viewport.maxHeight - 180)
                                          .clamp(0.0, double.infinity),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: stageHeight,
                                          child: AnimatedBuilder(
                                            animation: _pages,
                                            builder: (context, _) {
                                              final currentPage =
                                                  _pages.hasClients &&
                                                      _pages
                                                          .position
                                                          .haveDimensions
                                                  ? (_pages.page ??
                                                        _page.toDouble())
                                                  : _page.toDouble();
                                              final delta = (i - currentPage)
                                                  .clamp(-1.0, 1.0);
                                              return _stageFor(i, chips, delta, wide: false);
                                            },
                                          ),
                                        ),
                                        const SizedBox(height: AppSpace.md),
                                        Text(
                                          title,
                                          textAlign: TextAlign.center,
                                          style: context.textTheme.headlineSmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.w900,
                                                letterSpacing: -0.5,
                                                height: 1.15,
                                              ),
                                        ),
                                        const SizedBox(height: AppSpace.xs),
                                        Text(
                                          body,
                                          textAlign: TextAlign.center,
                                          style: context.textTheme.bodyMedium
                                              ?.copyWith(
                                                color: scheme.onSurfaceVariant,
                                                height: 1.45,
                                              ),
                                        ),
                                        const SizedBox(height: AppSpace.md),
                                        chipRow(
                                          icon,
                                          chips,
                                          WrapAlignment.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: AppSpace.xs),
                          dotRow(),
                          const SizedBox(height: AppSpace.md),
                          GlowButton(
                            key: const Key('valueIntroNext'),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(52),
                              textStyle: context.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            onPressed: _next,
                            child: Text(ctaLabel),
                          ),
                        ],
                      ),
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
