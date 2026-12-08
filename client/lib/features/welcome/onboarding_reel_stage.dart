import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';

/// Base URL for Casama's R2-hosted onboarding & product reels (`packages/formats/src/reels.json`).
const kOnboardingReelsBase = 'https://media.casama.ai/reels';

/// Metadata for a single onboarding reel preview (poster-first, tap-to-play).
class OnboardingReel {
  const OnboardingReel({
    required this.id,
    required this.file,
    required this.posterWebp,
    required this.durationSeconds,
    required this.fallbackHref,
  });

  final String id;
  final String file;
  final String posterWebp;
  final int durationSeconds;
  final String fallbackHref;

  Uri get filmUri => Uri.parse('$kOnboardingReelsBase/$file');
  String get posterUrl => '$kOnboardingReelsBase/$posterWebp';
  Uri get fallbackUri => Uri.parse(fallbackHref);
}

/// 60-second flagship overview ("The shift: chatbots answer, agents do").
const kOnboardingOverviewReel = OnboardingReel(
  id: 'k1',
  file: 'k1-v1.mp4',
  posterWebp: 'k1-v1-poster.webp',
  durationSeconds: 60,
  fallbackHref: 'https://casama.ai/download',
);

/// Card 1 (portrait phone): real browser hotel booking + approval (26 s, 9:16).
const kOnboardingComputerReelPortrait = OnboardingReel(
  id: 'a1',
  file: 'a1-v2.mp4',
  posterWebp: 'a1-v2-poster.webp',
  durationSeconds: 26,
  fallbackHref: 'https://docs.casama.ai/guide/live-cards',
);

/// Card 1 (wide desktop/tablet): sandboxed bot computer walkthrough (45 s, 16:9).
const kOnboardingComputerReelWide = OnboardingReel(
  id: 'g3',
  file: 'g3-v1.mp4',
  posterWebp: 'g3-v1-poster.webp',
  durationSeconds: 45,
  fallbackHref: 'https://docs.casama.ai/guide/computers',
);

/// Card 2: inbox triage + hard approval card (26 s, 9:16).
const kOnboardingToolsReel = OnboardingReel(
  id: 'b1',
  file: 'b1-v2.mp4',
  posterWebp: 'b1-v2-poster.webp',
  durationSeconds: 26,
  fallbackHref: 'https://docs.casama.ai/guide/bot-email',
);

/// Card 3: 6 AM morning brief routine on autopilot (26 s, 9:16).
const kOnboardingAutopilotReel = OnboardingReel(
  id: 'b2',
  file: 'b2-v1.mp4',
  posterWebp: 'b2-v1-poster.webp',
  durationSeconds: 26,
  fallbackHref: 'https://docs.casama.ai/guide/routines',
);

/// Poster-first real-product preview stage for [ValueIntroStep] (docs/ONBOARDING-UX-PLAN.md D3).
///
/// Renders [fallback] immediately so first paint is 0 ms with zero layout shift, fades in the
/// ~38 KB WebP reel poster once loaded (or stays on [fallback] offline / in tests), and overlays
/// a calm `▶ Watch Xs demo` pill that opens [IntroFilmPlayer] on tap.
class OnboardingReelStage extends StatelessWidget {
  const OnboardingReelStage({
    super.key,
    required this.cardIndex,
    required this.reel,
    required this.fallback,
    required this.onPlay,
  });

  final int cardIndex;
  final OnboardingReel reel;
  final Widget fallback;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final l10n = context.l10n;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.card + 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPlay,
        child: Stack(
          fit: StackFit.expand,
          children: [
          fallback,
          Positioned.fill(
            child: Image.network(
              reel.posterUrl,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              frameBuilder: (context, child, frame, wasSync) {
                if (wasSync) return child;
                return AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  child: child,
                );
              },
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
          // Subtle bottom gradient so the Watch demo pill stays legible over bright posters.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 76,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0),
                      Colors.black.withValues(alpha: 0.42),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: AppSpace.sm,
            child: Center(
              child: Material(
                color: (context.isDark ? scheme.surfaceContainerHigh : Colors.black)
                    .withValues(alpha: 0.78),
                shape: StadiumBorder(
                  side: BorderSide(
                    color: Colors.white.withValues(alpha: 0.24),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  key: Key('valueIntroPlay-$cardIndex'),
                  onTap: onPlay,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.play,
                          size: 14,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Text(
                            l10n.onboardingWatchDemo(reel.durationSeconds),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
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
