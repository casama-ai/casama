import 'dart:async';
import 'dart:io' show Directory, File;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

import '../../core/analytics.dart';
import '../../core/backend.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/form_sheet.dart';
import '../chat/media/media_kind.dart';
import '../referrals/invite_friends.dart' show referralProvider;
import 'run_reel_recorder.dart';

/// Share a Replay (SHARE-GROWTH-PLAN #4): a flip-book of the kept frames, Wide or Tall, a reminder
/// that it shows the bot's screen, then Make Video → the server's MP4 in the app's player → Share
/// or Save. A server without a job box (503) or a device without a video player shares the last
/// picture instead. Nothing is shared without being seen first (§3.4).
Future<void> showRunReelSheet(BuildContext context, ReelTake take, {SharePlace place = SharePlace.runEnd}) => showAdaptiveSheet<void>(
  context: context,
  dialogMaxWidth: 520,
  builder: (_) => RunReelSheet(take: take, place: place),
);

/// The app can show the video it gets back: a video player and a file to play it from (not the
/// web, Windows or Linux, nor under `flutter test`).
bool get reelPlayerAvailable => !kIsWeb && inlineVideoSupported && mediaPluginsAvailable;

/// What `run_reel_failed` says for a [RunReelException] code (catalog values).
String reelFailReason(String code) => switch (code) {
  'too_few_frames' => 'too_few_frames',
  'too_large' => 'too_large',
  'bad_frame' => 'upload_failed',
  'reel_limit' => 'limit',
  'reels_unavailable' => 'unavailable',
  'offline' => 'offline',
  'cancelled' => 'cancelled',
  _ => 'render_failed',
};

enum _Stage { setup, sending, rendering, ready, failed, picture }

class RunReelSheet extends ConsumerStatefulWidget {
  const RunReelSheet({super.key, required this.take, this.place = SharePlace.runEnd, this.playerAvailable, this.playerBuilder});

  final ReelTake take;
  final SharePlace place;

  /// Tests: whether a player is there ([reelPlayerAvailable] when null), and what plays the video.
  final bool? playerAvailable;
  final Widget Function(Uint8List mp4, ReelOrientation orientation)? playerBuilder;

  @override
  ConsumerState<RunReelSheet> createState() => _RunReelSheetState();
}

class _RunReelSheetState extends ConsumerState<RunReelSheet> {
  late final List<Uint8List> _frames = [for (final f in widget.take.frames) f.bytes];
  late final Uint8List? _poster = widget.take.bestFrame;
  late final String _bot = widget.take.botName;
  var _orientation = ReelOrientation.wide;
  var _stage = _Stage.setup;
  var _progress = 0.0;
  String? _error;
  Uint8List? _video;
  RunReelCancel? _cancel;

  bool get _busy => _stage == _Stage.sending || _stage == _Stage.rendering;

  @override
  void initState() {
    super.initState();
    if (!(widget.playerAvailable ?? reelPlayerAvailable)) {
      _stage = _Stage.picture;
      Analytics.log('run_reel_failed', {'reason': 'unavailable'});
    }
  }

  @override
  void dispose() {
    // Closed while it was being made: give up (logged as cancelled where the call ends).
    _cancel?.cancel();
    super.dispose();
  }

  Future<void> _make() async {
    final cancel = _cancel = RunReelCancel();
    final orientation = _orientation;
    final clock = Stopwatch()..start();
    setState(() {
      _stage = _Stage.sending;
      _progress = 0;
      _error = null;
    });
    unawaited(HapticsHelper.selection());
    Analytics.log('run_reel_requested', {'orientation': orientation.name, 'frames': _frames.length});
    try {
      final mp4 = await ref
          .read(backendProvider)
          .makeRunReel(
            _frames,
            orientation,
            cancel: cancel,
            onProgress: (p) {
              if (!mounted || cancel.cancelled) return;
              setState(() {
                _progress = p;
                if (p >= 1) _stage = _Stage.rendering;
              });
            },
          );
      if (cancel.cancelled) throw const RunReelException('cancelled');
      Analytics.log('run_reel_ready', {'orientation': orientation.name, 'seconds': clock.elapsed.inSeconds});
      // Made: the frames have done their job and leave memory.
      ref.read(runReelRecorderProvider).consume(widget.take);
      if (!mounted) return;
      unawaited(Haptic.confirm());
      setState(() {
        _video = mp4;
        _stage = _Stage.ready;
      });
    } on RunReelException catch (e) {
      Analytics.log('run_reel_failed', {'reason': reelFailReason(e.code)});
      if (!mounted) return;
      setState(() {
        if (e.code == 'cancelled') {
          _stage = _Stage.setup;
        } else if (e.code == 'reels_unavailable') {
          _stage = _Stage.picture;
        } else {
          _stage = _Stage.failed;
          _error = e.code;
        }
      });
    } catch (_) {
      Analytics.log('run_reel_failed', {'reason': 'render_failed'});
      if (mounted) {
        setState(() {
          _stage = _Stage.failed;
          _error = 'failed';
        });
      }
    } finally {
      if (identical(_cancel, cancel)) _cancel = null;
    }
  }

  String _shareText() {
    final l10n = context.l10n;
    final link = ref.read(referralProvider).value?.link;
    return link == null || link.isEmpty ? l10n.runReelShareTextNoLink(_bot) : l10n.runReelShareText(_bot, link);
  }

  Future<void> _share(BuildContext anchor) async {
    final video = _video;
    if (video == null) return;
    const name = 'casama-replay.mp4';
    await shareTracked(
      kind: ShareKind.runReel,
      place: widget.place,
      text: _shareText(),
      files: [XFile.fromData(video, name: name, mimeType: 'video/mp4')],
      names: const [name],
      origin: shareOrigin(anchor),
    );
  }

  Future<void> _sharePicture(BuildContext anchor) async {
    final poster = _poster;
    if (poster == null) return;
    final png = poster.length > 3 && poster[0] == 0x89 && poster[1] == 0x50;
    final name = 'casama-replay.${png ? 'png' : 'jpg'}';
    await shareTracked(
      kind: ShareKind.runReel,
      place: widget.place,
      text: _shareText(),
      files: [XFile.fromData(poster, name: name, mimeType: png ? 'image/png' : 'image/jpeg')],
      names: [name],
      origin: shareOrigin(anchor),
    );
  }

  Future<void> _save() async {
    final video = _video;
    if (video == null) return;
    const name = 'casama-replay.mp4';
    Object? saved;
    try {
      saved = await FilePicker.saveFile(fileName: name, bytes: video, mimeType: 'video/mp4');
    } catch (_) {
      saved = null;
    }
    logDirectShare(kind: ShareKind.runReel, place: widget.place, target: 'save', sent: saved != null);
    if (saved != null && mounted) showSuccess(context, context.l10n.savedFile(name));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final privacy = _PrivacyLine(text: l10n.runReelPrivacy(_bot));
    return switch (_stage) {
      _Stage.ready => Builder(
        builder: (anchor) => FormSheet(
          key: const Key('runReelReady'),
          icon: LucideIcons.clapperboard,
          title: l10n.runReelReady,
          subtitle: l10n.runReelSubtitle(_bot),
          submitLabel: l10n.runReelShare,
          submitIcon: LucideIcons.share2,
          submitKey: const Key('runReelShare'),
          onSubmit: () => unawaited(_share(anchor)),
          cancelLabel: l10n.runReelSave,
          onCancel: () => unawaited(_save()),
          children: [
            _Stagebox(
              orientation: _orientation,
              child: widget.playerBuilder?.call(_video!, _orientation) ?? _ReelPlayer(mp4: _video!, poster: _poster),
            ),
            privacy,
          ],
        ),
      ),
      _Stage.picture => Builder(
        builder: (anchor) => FormSheet(
          key: const Key('runReelPicture'),
          icon: LucideIcons.image,
          title: l10n.runReelOffer,
          subtitle: l10n.runReelUnavailable,
          submitLabel: l10n.runReelSharePicture,
          submitIcon: LucideIcons.share2,
          submitKey: const Key('runReelSharePicture'),
          onSubmit: _poster == null ? null : () => unawaited(_sharePicture(anchor)),
          children: [
            _Stagebox(
              orientation: ReelOrientation.wide,
              child: _poster == null ? const SizedBox.shrink() : Image.memory(_poster, fit: BoxFit.contain, gaplessPlayback: true),
            ),
            privacy,
          ],
        ),
      ),
      _ => Builder(
        builder: (anchor) {
          final limit = _error == 'reel_limit';
          return FormSheet(
            key: Key('runReel-${_stage.name}'),
            icon: LucideIcons.clapperboard,
            title: l10n.runReelOffer,
            subtitle: l10n.runReelSubtitle(_bot),
            submitLabel: switch (_stage) {
              _Stage.failed when limit => l10n.runReelSharePicture,
              _Stage.failed => l10n.runReelTryAgain,
              _ => l10n.runReelMake,
            },
            submitIcon: limit ? LucideIcons.share2 : LucideIcons.film,
            submitKey: const Key('runReelMake'),
            onSubmit: _busy ? null : (limit ? () => unawaited(_sharePicture(anchor)) : () => unawaited(_make())),
            onCancel: _busy
                ? () {
                    _cancel?.cancel();
                    Navigator.of(context).maybePop();
                  }
                : null,
            children: [
              _Stagebox(
                orientation: _orientation,
                overlay: _busy ? _Progress(sending: _stage == _Stage.sending, progress: _progress) : null,
                label: l10n.runReelMoments(_frames.length),
                child: _FlipBook(frames: _frames, playing: !_busy, dim: _busy),
              ),
              Center(
                child: SegmentedButton<ReelOrientation>(
                  key: const Key('runReelShape'),
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: ReelOrientation.wide, icon: const Icon(LucideIcons.rectangleHorizontal, size: 16), label: Text(l10n.runReelWide)),
                    ButtonSegment(value: ReelOrientation.tall, icon: const Icon(LucideIcons.rectangleVertical, size: 16), label: Text(l10n.runReelTall)),
                  ],
                  selected: {_orientation},
                  onSelectionChanged: _busy
                      ? null
                      : (s) {
                          unawaited(HapticsHelper.selection());
                          setState(() => _orientation = s.first);
                        },
                ),
              ),
              if (_stage == _Stage.failed) _ErrorLine(key: const Key('runReelError'), code: _error ?? 'failed'),
              privacy,
            ],
          );
        },
      ),
    };
  }
}

/// The video's frame: 16:9 across the sheet, or 9:16 up to a comfortable height, on near-black
/// with the shape easing between the two.
class _Stagebox extends StatelessWidget {
  const _Stagebox({required this.orientation, required this.child, this.overlay, this.label});
  final ReelOrientation orientation;
  final Widget child;
  final Widget? overlay;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final maxW = box.maxWidth;
        final wide = orientation == ReelOrientation.wide;
        final h = wide ? maxW * 9 / 16 : (maxW * 16 / 9).clamp(0.0, 340.0);
        final w = wide ? maxW : h * 9 / 16;
        return Center(
          child: AnimatedContainer(
            duration: AppMotion.of(context, AppMotion.duration),
            curve: AppMotion.curve,
            width: w,
            height: h,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: const Color(0xFF0B0B10),
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(color: context.appColors.hairline),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: context.isDark ? 0.4 : 0.14),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                child,
                ?overlay,
                if (label != null && overlay == null)
                  PositionedDirectional(
                    start: AppSpace.xs,
                    bottom: AppSpace.xs,
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(AppRadius.pill)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(LucideIcons.film, size: 12, color: Colors.white),
                            const SizedBox(width: 4),
                            Text(
                              label!,
                              style: context.textTheme.labelSmall?.copyWith(color: Colors.white, fontFeatures: AppText.tabular),
                            ),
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
    );
  }
}

/// The kept frames played as a flip-book at about seven a second, with a thin bar showing where
/// it is. With Reduce Motion on it holds the last frame.
class _FlipBook extends StatefulWidget {
  const _FlipBook({required this.frames, this.playing = true, this.dim = false});
  final List<Uint8List> frames;
  final bool playing;
  final bool dim;

  @override
  State<_FlipBook> createState() => _FlipBookState();
}

class _FlipBookState extends State<_FlipBook> {
  /// At most this many frames in the preview, picked evenly, so it loops in a few seconds.
  static const _most = 48;
  late final List<Uint8List> _shown = _pick(widget.frames);
  var _i = 0;
  Timer? _timer;

  static List<Uint8List> _pick(List<Uint8List> all) {
    if (all.length <= _most) return all;
    return [for (var k = 0; k < _most; k++) all[(k * (all.length - 1) / (_most - 1)).round()]];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(_FlipBook old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final reduce = MediaQuery.disableAnimationsOf(context);
    final run = widget.playing && !reduce && _shown.length > 1;
    if (!run) {
      _timer?.cancel();
      _timer = null;
      if (reduce) _i = _shown.length - 1;
      return;
    }
    _timer ??= Timer.periodic(const Duration(milliseconds: 140), (_) {
      if (mounted) setState(() => _i = (_i + 1) % _shown.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_shown.isEmpty) return const SizedBox.shrink();
    final i = _i.clamp(0, _shown.length - 1);
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedOpacity(
          opacity: widget.dim ? 0.45 : 1,
          duration: AppMotion.fast,
          child: Image.memory(_shown[i], key: const Key('runReelFlipBook'), fit: BoxFit.contain, gaplessPlayback: true),
        ),
        if (_shown.length > 1 && !widget.dim)
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: (i + 1) / _shown.length,
              child: Container(height: 2, color: Colors.white.withValues(alpha: 0.7)),
            ),
          ),
      ],
    );
  }
}

/// Over the dimmed flip-book while it's made: how much was sent, then a spinner while the server
/// makes the video.
class _Progress extends StatelessWidget {
  const _Progress({required this.sending, required this.progress});
  final bool sending;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(
                key: const Key('runReelProgress'),
                value: sending && progress > 0 ? progress : null,
                strokeWidth: 3,
                color: Colors.white,
                backgroundColor: Colors.white.withValues(alpha: 0.18),
              ),
            ),
            const SizedBox(height: AppSpace.sm),
            AnimatedSwitcher(
              duration: AppMotion.fast,
              child: Text(
                sending ? l10n.runReelSending : l10n.runReelRendering,
                key: ValueKey(sending),
                textAlign: TextAlign.center,
                style: context.textTheme.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrivacyLine extends StatelessWidget {
  const _PrivacyLine({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      key: const Key('runReelPrivacy'),
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.xs + 2),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: context.isDark ? 0.5 : 0.7),
        borderRadius: BorderRadius.circular(AppRadius.row),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(LucideIcons.shieldCheck, size: 16, color: scheme.primary),
          ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Text(text, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.4)),
          ),
        ],
      ),
    );
  }
}

class _ErrorLine extends StatelessWidget {
  const _ErrorLine({super.key, required this.code});
  final String code;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final limit = code == 'reel_limit';
    final text = switch (code) {
      'reel_limit' => l10n.runReelLimit,
      'offline' => l10n.runReelOffline,
      'reels_busy' => l10n.runReelBusy,
      _ => l10n.runReelFailed,
    };
    final tint = limit ? scheme.tertiary : scheme.error;
    return Row(
      children: [
        Icon(limit ? LucideIcons.hourglass : LucideIcons.circleAlert, size: 16, color: tint),
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: Text(text, style: context.textTheme.bodyMedium?.copyWith(color: tint)),
        ),
      ],
    );
  }
}

/// The finished video, looping silently in the app's player; a tap pauses or plays it. Shows the
/// last frame until the player is ready, or if it can't start.
class _ReelPlayer extends StatefulWidget {
  const _ReelPlayer({required this.mp4, required this.poster});
  final Uint8List mp4;
  final Uint8List? poster;

  @override
  State<_ReelPlayer> createState() => _ReelPlayerState();
}

class _ReelPlayerState extends State<_ReelPlayer> {
  VideoPlayerController? _c;
  File? _file;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final dir = Directory('${(await getTemporaryDirectory()).path}/casama');
      await dir.create(recursive: true);
      final file = _file = File('${dir.path}/replay-${DateTime.now().millisecondsSinceEpoch}.mp4');
      await file.writeAsBytes(widget.mp4, flush: true);
      final c = VideoPlayerController.file(file);
      await c.initialize().timeout(const Duration(seconds: 15));
      if (!mounted) {
        await c.dispose();
        return;
      }
      await c.setLooping(true);
      await c.setVolume(0);
      setState(() => _c = c);
      await c.play();
    } catch (_) {
      // The poster stays.
    }
  }

  @override
  void dispose() {
    unawaited(_c?.dispose());
    final f = _file;
    if (f != null) unawaited(f.delete().then((_) {}, onError: (_) {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    if (c == null || !c.value.isInitialized) {
      return Stack(
        fit: StackFit.expand,
        children: [
          if (widget.poster != null) Image.memory(widget.poster!, fit: BoxFit.contain, gaplessPlayback: true),
          const Center(
            child: SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white)),
          ),
        ],
      );
    }
    return GestureDetector(
      key: const Key('runReelPlayer'),
      onTap: () => setState(() => c.value.isPlaying ? c.pause() : c.play()),
      child: Center(
        child: AspectRatio(aspectRatio: c.value.aspectRatio, child: VideoPlayer(c)),
      ),
    );
  }
}

/// "Share a Replay" under a finished reply whose run kept enough frames: a pill with the last
/// frame as its thumbnail. Opens [showRunReelSheet].
class RunReelOfferChip extends ConsumerStatefulWidget {
  const RunReelOfferChip({super.key, required this.take});
  final ReelTake take;

  @override
  ConsumerState<RunReelOfferChip> createState() => _RunReelOfferChipState();
}

class _RunReelOfferChipState extends ConsumerState<RunReelOfferChip> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(runReelRecorderProvider).markOffered(widget.take);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final l10n = context.l10n;
    final thumb = widget.take.bestFrame;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: AppMotion.of(context, AppMotion.duration),
      curve: AppMotion.curve,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, (1 - t) * 6), child: child),
      ),
      child: Tooltip(
        message: l10n.runReelOfferHint(widget.take.botName),
        child: Material(
          color: scheme.surfaceContainerHigh,
          shape: StadiumBorder(side: BorderSide(color: context.appColors.hairline)),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            key: const Key('runReelOffer'),
            onTap: () {
              unawaited(HapticsHelper.selection());
              unawaited(showRunReelSheet(context, widget.take));
            },
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(5, 5, 14, 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(color: const Color(0xFF0B0B10), borderRadius: BorderRadius.circular(AppRadius.pill)),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (thumb != null) Image.memory(thumb, fit: BoxFit.cover, gaplessPlayback: true, cacheWidth: 90),
                        ColoredBox(color: Colors.black.withValues(alpha: 0.35)),
                        const Icon(LucideIcons.play, size: 14, color: Colors.white),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpace.xs),
                  Text(l10n.runReelOffer, style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
