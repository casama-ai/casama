import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

import '../../../core/analytics.dart';
import '../../../core/link_browser.dart';
import '../../../core/providers.dart';
import '../../../core/remote_config.dart';
import '../../../core/remote_content.dart';
import '../../../core/telemetry.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';
import '../media/media_kind.dart';
import 'intro_film_manifest.dart';

/// The intro film (D-390, D-459), played in the app's own player: no ads, no suggestions, no
/// Shorts feed after it. Every address is a remote link (D-372), changed in Admin → App settings
/// without a release; these are the fallbacks.
///
/// - `intro_video`: the 16:9 film. `intro_video_vertical`: the 9:16 cut for upright phones; when
///   it isn't set, phones use `intro_video` too.
/// - `intro_video_youtube` / `intro_video_youtube_vertical`: "Watch on YouTube" in the player.
///
/// A film link that isn't a video file (`.mp4`, `.m4v`, `.mov`, `.webm`, `.m3u8`), say a YouTube
/// page, opens in the browser instead, so any https link set there works.
const kIntroFilmUrl = 'https://casama.ai/assets/film/casama-film-v10-16x9.mp4';
const kIntroFilmVerticalUrl =
    'https://casama.ai/assets/film/casama-film-v10-9x16.mp4';
const kIntroYoutubeUrl = 'https://www.youtube.com/watch?v=QCdp2VIByDs';
const kIntroYoutubeVerticalUrl = 'https://www.youtube.com/shorts/sJCxBlKYgKk';

/// Localized cuts of the film (docs/HERO-FILM-L10N-PLAN.md §4.3): `<base>/<locale>/<file>`.
/// The list of languages comes from `<base>/manifest.json` at run time (intro_film_manifest.dart);
/// [kIntroFilmLocales] is the built-in fallback until it's read, or when it isn't valid.
const kIntroFilmMediaBase = 'https://media.casama.ai/film';
const kIntroFilmVersion = 'v10';

/// Keep in sync with the film block in packages/formats/src/reels.json (a test checks it).
const kIntroFilmLocales = {
  'es', 'pt', 'ja', 'ko', 'zh', 'de', 'fr', 'it', 'nl', 'pl', 'ru', 'tr', 'id', 'vi', 'zh-hant', 'ar', 'hi', 'th',
};
const kIntroFilmWideFile = 'casama-film-v10-16x9.mp4';
const kIntroFilmTallFile = 'casama-film-v10-9x16.mp4';

/// The film's language code for [locale]: the language in lower case, except Traditional
/// Chinese (script Hant, or Taiwan, Hong Kong, Macau), which is `zh-hant`.
String introFilmLocaleCode(Locale locale) {
  final lang = locale.languageCode.toLowerCase();
  if (lang == 'zh') {
    final script = locale.scriptCode?.toLowerCase();
    final region = locale.countryCode?.toUpperCase();
    if (script == 'hant' || const {'TW', 'HK', 'MO'}.contains(region)) {
      return 'zh-hant';
    }
  }
  return lang;
}

/// The localized cut for [locale], or null when there is none (English and every language
/// without a cut keep the English film). [enabled] defaults to the manifest's list, else the
/// built-in one ([introFilmLocales]).
String? introFilmLocale(Locale? locale, {Set<String>? enabled}) {
  if (locale == null) return null;
  final code = introFilmLocaleCode(locale);
  return (enabled ?? introFilmLocales).contains(code) ? code : null;
}

/// A phone held upright gets the 9:16 cut; everything else 16:9 (casama.ai's film dialog rule).
bool introUpright(Size screen) =>
    screen.height > screen.width && screen.width <= 600;

/// The film for this screen, in [locale]'s language when a localized cut exists.
Uri introFilmUri(Size screen, {Locale? locale, Set<String>? enabled}) {
  final loc = introFilmLocale(locale, enabled: enabled);
  if (loc != null) {
    final file = introUpright(screen) ? kIntroFilmTallFile : kIntroFilmWideFile;
    return Uri.parse('$kIntroFilmMediaBase/$loc/$file');
  }
  return introUpright(screen)
      ? remoteUri(
          'intro_video_vertical',
          remoteLink('intro_video', kIntroFilmVerticalUrl),
        )
      : remoteUri('intro_video', kIntroFilmUrl);
}

/// What the player tries after [filmLocale]'s cut failed to load: the English [english] film
/// once, or null (English failed too, or it already was English), when the error shows.
Uri? introFilmFallback({
  required String filmLocale,
  required Uri film,
  required Uri english,
}) => filmLocale == 'en' || film == english ? null : english;

/// The film on YouTube, for this screen.
Uri introYoutubeUri(Size screen) => introUpright(screen)
    ? remoteUri(
        'intro_video_youtube_vertical',
        remoteLink('intro_video_youtube', kIntroYoutubeVerticalUrl),
      )
    : remoteUri('intro_video_youtube', kIntroYoutubeUrl);

bool _isVideoFile(Uri uri) {
  final path = uri.path.toLowerCase();
  return const [
    '.mp4',
    '.m4v',
    '.mov',
    '.webm',
    '.m3u8',
  ].any(path.endsWith);
}

/// Overrides player availability in tests so [showOnboardingReel] exercises the in-app route.
@visibleForTesting
bool? introPlayerAvailableOverride;

/// Whether the app's player can take [film]: a video file, on a platform with a player (not
/// Windows or Linux). Anything else opens in the browser.
bool introPlaysInApp(Uri film, {bool? playerAvailable}) =>
    _isVideoFile(film) &&
    (playerAvailable ??
        introPlayerAvailableOverride ??
        (inlineVideoSupported && mediaPluginsAvailable));

/// The link to open in the external browser when [showIntroFilm] cannot play in-app.
/// Direct video files fall back to the YouTube film (so Windows and Linux don't open a raw
/// `.mp4` URL); non-video remote links (such as a custom page or YouTube URL) open as configured.
/// A [locale] with a localized cut opens casama.ai's page in that language at the film instead,
/// since the YouTube film is English.
Uri introBrowserUri(Size screen, {Uri? film, Uri? youtube, Locale? locale}) {
  final loc = introFilmLocale(locale);
  if (loc != null) return Uri.parse('https://casama.ai/$loc/#film');
  final target = film ?? introFilmUri(screen);
  return _isVideoFile(target) ? (youtube ?? introYoutubeUri(screen)) : target;
}

/// Marks the empty-chat [IntroVideoTile] as completed so a person who already watched a reel or
/// overview during onboarding doesn't see a duplicate video banner in empty chat.
Future<void> markIntroVideoWatched() async {
  try {
    await (await SharedPreferences.getInstance()).setBool('introVideo.done', true);
  } catch (_) {}
}

/// Plays a specific onboarding reel (`k1`, `a1`, `g3`, `b1`, `b2`) in [IntroFilmPlayer] on
/// supported platforms (iOS, Android, macOS, Web), or opens [fallbackUrl] in the browser on
/// Windows/Linux (docs/ONBOARDING-UX-PLAN.md D3/D5).
Future<bool> showOnboardingReel(
  BuildContext context, {
  required Uri film,
  required Uri fallbackUrl,
  required String reelId,
  required int cardIndex,
}) async {
  final inApp = introPlaysInApp(film);
  Analytics.log('onboarding_reel_played', {
    'reel_id': reelId,
    'card_index': cardIndex,
    'player': inApp ? 'app' : 'browser',
    'platform': Telemetry.platformName,
  });
  if (!inApp) {
    final opened = await openWebLink(fallbackUrl);
    if (opened) unawaited(markIntroVideoWatched());
    return opened;
  }
  final played = await Navigator.of(context).push<bool>(
    PageRouteBuilder<bool>(
      opaque: true,
      transitionDuration: AppMotion.duration,
      reverseTransitionDuration: AppMotion.duration,
      pageBuilder: (_, _, _) => IntroFilmPlayer(film: film, youtube: fallbackUrl),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
  if (played == true) unawaited(markIntroVideoWatched());
  return played ?? false;
}

/// Plays the film, in the app's player or (see [introPlaysInApp]) the browser. Says whether it
/// got going, so the empty-chat row stays when it couldn't (offline, say).
Future<bool> showIntroFilm(BuildContext context, String surface) async {
  final screen = MediaQuery.sizeOf(context);
  final locale = Localizations.localeOf(context);
  // The saved list comes back at once; a slow manifest doesn't hold the tap up for long.
  await loadIntroFilmManifest().timeout(
    const Duration(milliseconds: 1500),
    onTimeout: () {},
  );
  if (!context.mounted) return false;
  final filmLocale = introFilmLocale(locale) ?? 'en';
  final film = introFilmUri(screen, locale: locale);
  if (!introPlaysInApp(film)) {
    Analytics.log('intro_video_opened', {
      'surface': surface,
      'player': 'browser',
      'film_locale': filmLocale,
    });
    return openWebLink(introBrowserUri(screen, film: film, locale: locale));
  }
  Analytics.log('intro_video_opened', {
    'surface': surface,
    'player': 'app',
    'film_locale': filmLocale,
  });
  final played = await Navigator.of(context, rootNavigator: true).push<bool>(
    PageRouteBuilder<bool>(
      opaque: true,
      transitionDuration: AppMotion.duration,
      reverseTransitionDuration: AppMotion.duration,
      pageBuilder: (_, _, _) => IntroFilmPlayer(
        film: film,
        youtube: introYoutubeUri(screen),
        filmLocale: filmLocale,
        english: filmLocale == 'en' ? null : introFilmUri(screen),
      ),
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    ),
  );
  return played ?? false;
}

/// The film full screen on black: tap for the controls, a scrubber, sound, and at the end Replay
/// and Watch on YouTube. Esc closes and Space pauses on a keyboard. Pops true once it played.
class IntroFilmPlayer extends StatefulWidget {
  const IntroFilmPlayer({
    super.key,
    required this.film,
    required this.youtube,
    this.filmLocale = 'en',
    this.english,
    this.controllerFor,
  });
  final Uri film;
  final Uri youtube;

  /// The film's language for analytics: a localized cut's code, or `en`.
  final String filmLocale;

  /// The English film, tried once when a localized [film] fails to load.
  final Uri? english;

  /// Tests pass a player of their own.
  final VideoPlayerController Function(Uri film)? controllerFor;

  @override
  State<IntroFilmPlayer> createState() => _IntroFilmPlayerState();
}

class _IntroFilmPlayerState extends State<IntroFilmPlayer> {
  VideoPlayerController? _c;
  var _failed = false;
  var _ended = false;
  var _controls = true;
  var _played = false;
  Timer? _hide;

  /// How far they got, for analytics (0 to 100).
  var _furthest = 0;

  /// What plays now: the localized cut, or English after it failed.
  late Uri _film = widget.film;
  late String _filmLocale = widget.filmLocale;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final old = _c;
    _c = null;
    await old?.dispose();
    if (_failed || _ended) {
      setState(() {
        _failed = false;
        _ended = false;
      });
    }
    final c =
        widget.controllerFor?.call(_film) ??
        VideoPlayerController.networkUrl(_film);
    try {
      await c.initialize().timeout(const Duration(seconds: 20));
    } catch (e) {
      final english = widget.english;
      final fallback = english == null
          ? null
          : introFilmFallback(
              filmLocale: _filmLocale,
              film: _film,
              english: english,
            );
      Analytics.log('intro_video_failed', {
        'film_locale': _filmLocale,
        'reason': e is TimeoutException ? 'timeout' : 'load_error',
        'platform': Telemetry.platformName,
        'fallback': fallback != null,
      });
      await c.dispose();
      if (!mounted) return;
      if (fallback != null) {
        // The localized cut failed: play the English film instead, once.
        _film = fallback;
        _filmLocale = 'en';
        return _load();
      }
      setState(() => _failed = true);
      return;
    }
    if (!mounted) {
      await c.dispose();
      return;
    }
    c.addListener(_tick);
    setState(() {
      _c = c;
      _played = true;
    });
    try {
      await c.play();
    } catch (_) {
      // A browser that lost the tap on the way here only plays muted; the sound button turns it on.
      await c.setVolume(0);
      try {
        await c.play();
      } catch (_) {}
    }
    _scheduleHide();
  }

  void _tick() {
    final c = _c;
    if (c == null || !mounted) return;
    final v = c.value;
    final total = v.duration.inMilliseconds;
    if (total > 0) {
      final pct = (v.position.inMilliseconds * 100 / total).round().clamp(
        0,
        100,
      );
      if (pct > _furthest) _furthest = pct;
    }
    final ended =
        total > 0 && !v.isPlaying && v.position.inMilliseconds >= total - 300;
    if (ended != _ended) {
      setState(() {
        _ended = ended;
        if (ended) _controls = true;
      });
    } else {
      setState(() {});
    }
  }

  void _scheduleHide() {
    _hide?.cancel();
    _hide = Timer(const Duration(milliseconds: 2500), () {
      if (mounted && (_c?.value.isPlaying ?? false)) {
        setState(() => _controls = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _controls = !_controls);
    if (_controls) _scheduleHide();
  }

  Future<void> _playPause() async {
    final c = _c;
    if (c == null) return;
    if (_ended) {
      await c.seekTo(Duration.zero);
      await c.play();
    } else if (c.value.isPlaying) {
      await c.pause();
      _hide?.cancel();
      setState(() => _controls = true);
      return;
    } else {
      await c.play();
    }
    _scheduleHide();
  }

  Future<void> _toggleSound() async {
    final c = _c;
    if (c == null) return;
    await c.setVolume(c.value.volume > 0 ? 0 : 1);
    _scheduleHide();
  }

  void _close() => Navigator.of(context).pop(_played);

  Future<void> _youtube() async {
    Analytics.log('intro_video_youtube', const {});
    await _c?.pause();
    await openWebLink(widget.youtube);
  }

  @override
  void dispose() {
    _hide?.cancel();
    Analytics.log('intro_video_closed', {
      'percent': _furthest,
      'played': _played,
      'film_locale': _filmLocale,
    });
    _c?.removeListener(_tick);
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = _c;
    final playing = c?.value.isPlaying ?? false;
    final muted = (c?.value.volume ?? 1) == 0;
    Widget round(
      IconData icon,
      String tip,
      VoidCallback onTap, {
      Key? key,
      double size = 22,
    }) => IconButton(
      key: key,
      tooltip: tip,
      onPressed: onTap,
      icon: Icon(icon, size: size, color: Colors.white),
      style: IconButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.45),
      ),
    );
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _close,
        const SingleActivator(LogicalKeyboardKey.space): _playPause,
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              if (c != null) ...[
                Center(
                  child: AspectRatio(
                    aspectRatio: c.value.aspectRatio > 0
                        ? c.value.aspectRatio
                        : 16 / 9,
                    child: VideoPlayer(c),
                  ),
                ),
                // Its own layer over the picture: on the web the video element takes taps given
                // to a parent.
                Positioned.fill(
                  child: GestureDetector(
                    key: const Key('introFilmSurface'),
                    behavior: HitTestBehavior.opaque,
                    onTap: _toggleControls,
                  ),
                ),
              ] else if (_failed)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpace.xl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: AppSpace.md,
                      children: [
                        const Icon(
                          LucideIcons.wifiOff,
                          size: 36,
                          color: Colors.white70,
                        ),
                        Text(
                          l10n.introVideoFailed,
                          key: const Key('introFilmFailed'),
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Wrap(
                          spacing: AppSpace.sm,
                          runSpacing: AppSpace.sm,
                          alignment: WrapAlignment.center,
                          children: [
                            FilledButton(
                              key: const Key('introFilmRetry'),
                              onPressed: _load,
                              child: Text(l10n.tryAgain),
                            ),
                            OutlinedButton(
                              key: const Key('introFilmYoutube'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white54),
                              ),
                              onPressed: _youtube,
                              child: Text(l10n.introVideoOnYoutube),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              else
                const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              // The controls: fade out while it plays, back on a tap, a pause or the end.
              if (c != null)
                IgnorePointer(
                  ignoring: !_controls,
                  child: AnimatedOpacity(
                    opacity: _controls ? 1 : 0,
                    duration: AppMotion.duration,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          // The end buttons sit low, so the film's last frame (its title) stays clear.
                          alignment: _ended
                              ? const Alignment(0, 0.78)
                              : Alignment.center,
                          child: _ended
                              ? Wrap(
                                  spacing: AppSpace.sm,
                                  runSpacing: AppSpace.sm,
                                  alignment: WrapAlignment.center,
                                  children: [
                                    FilledButton.icon(
                                      key: const Key('introFilmReplay'),
                                      onPressed: _playPause,
                                      icon: const Icon(
                                        LucideIcons.rotateCcw,
                                        size: 18,
                                      ),
                                      label: Text(l10n.introVideoReplay),
                                    ),
                                    OutlinedButton.icon(
                                      key: const Key('introFilmYoutube'),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        backgroundColor: Colors.black
                                            .withValues(alpha: 0.45),
                                        side: const BorderSide(
                                          color: Colors.white54,
                                        ),
                                      ),
                                      onPressed: _youtube,
                                      icon: const Icon(
                                        LucideIcons.externalLink,
                                        size: 16,
                                      ),
                                      label: Text(l10n.introVideoOnYoutube),
                                    ),
                                  ],
                                )
                              : round(
                                  playing
                                      ? LucideIcons.pause
                                      : LucideIcons.play,
                                  playing ? l10n.pause : l10n.playMedia,
                                  _playPause,
                                  key: const Key('introFilmPlayPause'),
                                  size: 32,
                                ),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: SafeArea(
                            top: false,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                AppSpace.md,
                                0,
                                AppSpace.md,
                                AppSpace.md,
                              ),
                              child: VideoProgressIndicator(
                                c,
                                allowScrubbing: true,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                colors: VideoProgressColors(
                                  playedColor: Colors.white,
                                  bufferedColor: Colors.white38,
                                  backgroundColor: Colors.white12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              // Close and sound stay reachable always (sound only once there's a player).
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpace.sm),
                    child: Row(
                      children: [
                        round(
                          LucideIcons.x,
                          l10n.close,
                          _close,
                          key: const Key('introFilmClose'),
                        ),
                        const Spacer(),
                        if (c != null)
                          round(
                            muted ? LucideIcons.volumeOff : LucideIcons.volume2,
                            muted ? l10n.videoUnmute : l10n.videoMute,
                            _toggleSound,
                            key: const Key('introFilmSound'),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One optional row in a new person's empty chats: "See how Casama works". It goes once the film
/// played, they closed the row, or they've had a few chats with this bot. `intro_video` in remote
/// flags turns it off everywhere.
class IntroVideoTile extends ConsumerStatefulWidget {
  const IntroVideoTile({super.key, required this.botId});
  final String botId;

  @override
  ConsumerState<IntroVideoTile> createState() => _IntroVideoTileState();
}

class _IntroVideoTileState extends ConsumerState<IntroVideoTile> {
  static const _prefKey = 'introVideo.done';

  /// Unknown until the saved choice is read, so the row doesn't flash in and out.
  bool? _done;

  @override
  void initState() {
    super.initState();
    unawaited(loadIntroFilmManifest());
    SharedPreferences.getInstance()
        .then((p) {
          if (mounted) setState(() => _done = p.getBool(_prefKey) ?? false);
        })
        .catchError((_) {
          if (mounted) setState(() => _done = false);
        });
  }

  Future<void> _finish() async {
    if (mounted) setState(() => _done = true);
    try {
      await (await SharedPreferences.getInstance()).setBool(_prefKey, true);
    } catch (_) {}
  }

  Future<void> _open() async {
    // Only a film that got going takes the row away; a failed start (offline) leaves it.
    if (await showIntroFilm(context, 'empty_chat')) await _finish();
  }

  @override
  Widget build(BuildContext context) {
    if (_done != false || !remoteFlag(ref, 'intro_video', fallback: true)) {
      return const SizedBox.shrink();
    }
    final chats = ref.watch(conversationsProvider(widget.botId)).value?.length;
    if (chats == null || chats >= 3) return const SizedBox.shrink();
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: AppCard(
        key: const Key('introVideo'),
        onTap: _open,
        radius: AppRadius.tile,
        padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, 10, 4, 10),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(LucideIcons.play, size: 16, color: scheme.onPrimary),
            ),
            const SizedBox(width: AppSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.introVideoTitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                  Text(
                    l10n.introVideoSubtitle,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              key: const Key('dismissIntroVideo'),
              tooltip: l10n.dismiss,
              icon: Icon(
                LucideIcons.x,
                size: 16,
                color: scheme.onSurfaceVariant,
              ),
              visualDensity: VisualDensity.compact,
              onPressed: () {
                Analytics.log('intro_video_dismissed', {
                  'film_locale':
                      introFilmLocale(Localizations.localeOf(context)) ?? 'en',
                });
                _finish();
              },
            ),
          ],
        ),
      ),
    );
  }
}
