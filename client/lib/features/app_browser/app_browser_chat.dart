import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/background_tickers.dart' show desktopWindowShown;
import '../../core/haptics.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/screen_tile.dart';
import '../../ui/shell_layout.dart';
import '../chat/widgets/screen_card.dart' show screenCardWidth;
import 'app_browser_ask.dart';
import 'app_browser_background.dart';
import 'app_browser_controller.dart';
import 'app_browser_flag.dart';
import 'app_browser_panel.dart' show appBrowserInPanelProvider;
import 'app_browser_settings.dart' show openAppBrowser, openAppBrowserByHand;
import '../../ui/decode_size.dart';
import '../../ui/live_frames.dart';

/// The phone browser over a phone chat (plan §4, SCREEN-CARD-PLAN): while a bot works on this
/// phone from this chat, the floating card shows the page (a picture a second; a tap opens it full
/// size), and an ask waits as a card at the bottom so it can be answered without opening it.
class AppBrowserChatOverlay extends ConsumerStatefulWidget {
  const AppBrowserChatOverlay({
    super.key,
    required this.conversationId,
    required this.layout,
    required this.running,
  });
  final String? conversationId;

  /// Whether the chat has a reply in progress. When it stops, the bot's use of the phone is over.
  final bool running;
  final LayoutSize layout;

  @override
  ConsumerState<AppBrowserChatOverlay> createState() =>
      _AppBrowserChatOverlayState();
}

class _AppBrowserChatOverlayState extends ConsumerState<AppBrowserChatOverlay> {
  /// Read only when the phone browser is on, so a chat without it never starts one.
  AppBrowserController? _controller;

  /// The run whose card the person hid; it comes back for the next run.
  String? _hiddenRun;

  @override
  void initState() {
    super.initState();
    // Back on a chat whose run worked in the browser while another chat was in front (a computer
    // keeps it, IN-APP-BROWSER-PLAN §4): when its reply has ended meanwhile, so has the run.
    final conv = widget.conversationId;
    if (!widget.running && conv != null && kAppBrowserCode && ref.read(appBrowserOnProvider)) {
      final c = ref.read(appBrowserProvider.notifier);
      final s = ref.read(appBrowserProvider);
      if (s.run?.conversationId == conv && s.botActive) {
        Future.microtask(() => c.runOver(conv));
      }
    }
  }

  @override
  void didUpdateWidget(AppBrowserChatOverlay old) {
    super.didUpdateWidget(old);
    final left = old.conversationId;
    // After this frame: a provider can't change while the tree builds.
    final c = _controller;
    if (c != null && left != widget.conversationId) {
      Future.microtask(() => c.leftChat(left));
      // Switching back to a chat whose run ended while another chat was in front on desktop:
      // end its working state right away instead of waiting for desktopIdle.
      final conv = widget.conversationId;
      if (!widget.running && conv != null && kAppBrowserCode && ref.read(appBrowserOnProvider)) {
        final s = ref.read(appBrowserProvider);
        if (s.run?.conversationId == conv && s.botActive) {
          Future.microtask(() => c.runOver(conv));
        }
      }
    } else if (c != null && old.running && !widget.running) {
      Future.microtask(() => c.runOver(widget.conversationId));
    }
  }

  @override
  void dispose() {
    // Leaving the chat stops the bot's use of the phone (plan §5).
    final left = widget.conversationId;
    final c = _controller;
    if (c != null) Future.microtask(() => c.leftChat(left));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!kAppBrowserCode || !ref.watch(appBrowserOnProvider)) {
      return const SizedBox.shrink();
    }
    _controller ??= ref.read(appBrowserProvider.notifier);
    final s = ref.watch(appBrowserProvider);
    final here =
        widget.conversationId != null &&
        s.run?.conversationId == widget.conversationId;
    final showBrowser = here && (s.botActive || s.phase == AppBrowserPhase.away);
    if (!showBrowser) {
      return const SizedBox.shrink();
    }
    final ask = s.ask;
    final tileState = switch (s.phase) {
      AppBrowserPhase.working => ScreenTileState.watching,
      AppBrowserPhase.asking ||
      AppBrowserPhase.yourTurn => ScreenTileState.needsYou,
      AppBrowserPhase.tookOver => ScreenTileState.held,
      _ => ScreenTileState.stale,
    };
    // On a Mac the page waits laid out at the window's size, so its picture is landscape; a
    // phone-shaped card would leave its lower half empty.
    final aspect = !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS
        ? 16 / 10
        : 10 / 14;
    // The side panel beside the chat shows the page itself (APP-BROWSER-PANEL-PLAN §2.3).
    final inPanel = ref.watch(appBrowserInPanelProvider) > 0;
    return Stack(
      children: [
        if (_hiddenRun != s.run?.id && !inPanel)
          LayoutBuilder(
            builder: (context, box) => ScreenTileCorner(
              width: screenCardWidth(box.maxWidth, widget.layout),
              aspectRatio: aspect,
              child: ScreenTile(
                key: const Key('appBrowserTile'),
                picture: _LivePicture(
                  live:
                      s.phase == AppBrowserPhase.working ||
                      s.phase == AppBrowserPhase.asking,
                ),
                state: tileState,
                botName: s.run?.botName ?? '',
                aspectRatio: aspect,
                onTap: () => widget.layout == LayoutSize.desktop
                    ? openAppBrowserByHand(context, ref, botId: s.run?.botId)
                    : openAppBrowser(context, botId: s.run?.botId),
                onClose: () => setState(() => _hiddenRun = s.run?.id),
              ),
            ),
          ),
        if (ask != null && ask.conversationId == widget.conversationId)
          Positioned(
            left: AppSpace.sm,
            right: AppSpace.sm,
            bottom: AppSpace.sm,
            child: AppBrowserAskCard(ask: ask),
          ),
      ],
    );
  }
}

/// Thin in-flow status bar at the top of a chat (above the message list and PiP tile, matching
/// [CallReturnBar]) for three in-app browser states:
/// 1. Android away summary after background browsing finished.
/// 2. Keep-open / keep-going notice while a bot actively browses on iOS or Android.
/// 3. Quick "Finished on `<host>` · Open" bar after a bot finishes, so the person can reopen the
///    page in one tap without the PiP covering the bot's reply.
class AppBrowserChatBar extends ConsumerWidget {
  const AppBrowserChatBar({
    super.key,
    required this.conversationId,
    required this.layout,
  });

  final String? conversationId;
  final LayoutSize layout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conv = conversationId;
    if (!kAppBrowserCode || conv == null || !ref.watch(appBrowserOnProvider)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final s = ref.watch(appBrowserProvider);
    final awaySummary = ref.watch(appBrowserAwaySummaryProvider);
    final inPanel = ref.watch(appBrowserInPanelProvider) > 0;

    if (awaySummary != null && awaySummary.conversationId == conv) {
      return _BrowserStatusStrip(
        key: const Key('appBrowserAwaySummary'),
        icon: LucideIcons.globe,
        text: l10n.appBrowserAwaySummary(awaySummary.botName, awaySummary.steps),
        tone: _BrowserBarTone.accent,
        actionLabel: l10n.appBrowserOpenAction,
        onTap: () {
          Haptic.select();
          Analytics.log('app_browser_chat_bar_action', {
            'state': 'away_summary',
            'action': 'open',
            'system': ?appBrowserSystem,
          });
          ref.read(appBrowserAwaySummaryProvider.notifier).clear(conv);
          unawaited(
            openAppBrowserByHand(
              context,
              ref,
              botId: s.run?.botId ?? s.doneRun?.botId,
              trigger: 'chat_bar',
            ),
          );
        },
        onDismiss: () {
          Analytics.log('app_browser_chat_bar_action', {
            'state': 'away_summary',
            'action': 'dismiss',
            'system': ?appBrowserSystem,
          });
          ref.read(appBrowserAwaySummaryProvider.notifier).clear(conv);
        },
      );
    }

    final isAndroid = !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final activeHere = s.run?.conversationId == conv && s.botActive;

    if (activeHere && (isAndroid || isIos)) {
      final keepGoingOn =
          isAndroid && kAppBrowserBg && ref.watch(appBrowserKeepGoingProvider);
      final notifOn =
          ref
              .read(appBrowserProvider.notifier)
              .backgroundService
              ?.background
              .notificationsEnabled ??
          true;
      final botLabel = (s.run?.botName.isNotEmpty == true)
          ? s.run!.botName
          : 'Casama';
      final text = keepGoingOn
          ? (notifOn
                ? l10n.appBrowserKeepGoingHint(botLabel)
                : l10n.appBrowserKeepGoingHintNoNotif(botLabel))
          : l10n.appBrowserKeepOpen(botLabel);
      return _BrowserStatusStrip(
        key: const Key('appBrowserBackgroundHint'),
        icon: LucideIcons.globe,
        text: text,
        tone: _BrowserBarTone.subtle,
        actionLabel: l10n.appBrowserOpenAction,
        onTap: () {
          Haptic.select();
          Analytics.log('app_browser_chat_bar_action', {
            'state': 'working',
            'action': 'open',
            'system': ?appBrowserSystem,
          });
          unawaited(openAppBrowser(context, botId: s.run?.botId));
        },
      );
    }

    final doneRun = s.doneRun;
    final host = s.host;
    if (!s.botActive &&
        !inPanel &&
        doneRun != null &&
        doneRun.conversationId == conv &&
        host != null) {
      return _BrowserStatusStrip(
        key: const Key('appBrowserDoneBar'),
        icon: LucideIcons.globe,
        text: l10n.appBrowserDoneBar(host),
        tone: _BrowserBarTone.positive,
        actionLabel: l10n.appBrowserOpenAction,
        dismissKey: const Key('appBrowserDoneBarDismiss'),
        onTap: () {
          Haptic.select();
          Analytics.log('app_browser_chat_bar_action', {
            'state': 'done',
            'action': 'open',
            'system': ?appBrowserSystem,
          });
          ref.read(appBrowserProvider.notifier).dismissDone();
          unawaited(
            openAppBrowserByHand(
              context,
              ref,
              botId: doneRun.botId,
              trigger: 'chat_bar',
            ),
          );
        },
        onDismiss: () {
          Analytics.log('app_browser_chat_bar_action', {
            'state': 'done',
            'action': 'dismiss',
            'system': ?appBrowserSystem,
          });
          ref.read(appBrowserProvider.notifier).dismissDone();
        },
      );
    }

    return const SizedBox.shrink();
  }
}

/// The page as a picture, fetched once a second while [live] (one platform view is enough).
class _LivePicture extends ConsumerStatefulWidget {
  const _LivePicture({required this.live});
  final bool live;

  @override
  ConsumerState<_LivePicture> createState() => _LivePictureState();
}

class _LivePictureState extends ConsumerState<_LivePicture> {
  Uint8List? _bytes;
  final _frames = LiveFrames();
  Timer? _tick;
  var _busy = false;

  @override
  void initState() {
    super.initState();
    // Linux and Windows cards refresh about twice a second while the bot works (their live page is a
    // native layer over the window, so the card shows pictures: LINUX-BROWSER-PLAN §4.2,
    // WINDOWS-BROWSER-PLAN §4.2).
    final period = !kIsWeb &&
            (defaultTargetPlatform == TargetPlatform.linux ||
                defaultTargetPlatform == TargetPlatform.windows)
        ? const Duration(milliseconds: 500)
        : const Duration(seconds: 1);
    _tick = Timer.periodic(period, (_) => _grab());
    _grab();
  }

  Future<void> _grab() async {
    // Nobody sees the card while the Mac window is closed or minimised (build 128 R1).
    if (_busy || (!widget.live && _bytes != null) || !desktopWindowShown.value) return;
    _busy = true;
    final b = await ref.read(appBrowserProvider.notifier).picture();
    _busy = false;
    if (mounted && b != null) setState(() => _bytes = b);
  }

  @override
  void dispose() {
    _tick?.cancel();
    _frames.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = _bytes;
    if (b == null) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, box) => Image(
        image: _frames.track(widthDecode(context, MemoryImage(b), width: box.maxWidth)),
        key: const Key('appBrowserPicture'),
        // The page's full width, top first: on a Mac a page waits laid out at the window's size, so
        // a wide picture filling the narrow card would lose both sides.
        fit: BoxFit.fitWidth,
        alignment: Alignment.topCenter,
        gaplessPlayback: true,
      ),
    );
  }
}

enum _BrowserBarTone { subtle, accent, positive }

/// Slim in-flow strip at the top of chat (matches [CallReturnBar]'s spacing and full-width feel)
/// so browser notices and reopen actions never float over messages or the PiP tile.
class _BrowserStatusStrip extends StatelessWidget {
  const _BrowserStatusStrip({
    super.key,
    required this.icon,
    required this.text,
    required this.tone,
    required this.actionLabel,
    required this.onTap,
    this.onDismiss,
    this.dismissKey,
  });

  final IconData icon;
  final String text;
  final _BrowserBarTone tone;
  final String actionLabel;
  final VoidCallback onTap;
  final VoidCallback? onDismiss;
  final Key? dismissKey;

  @override
  Widget build(BuildContext context) {
    final cs = context.colorScheme;
    final colors = context.appColors;
    final (bg, accent, fg) = switch (tone) {
      _BrowserBarTone.subtle => (
        cs.surfaceContainerHigh,
        cs.onSurfaceVariant,
        cs.onSurfaceVariant,
      ),
      _BrowserBarTone.accent => (
        cs.secondaryContainer,
        cs.onSecondaryContainer,
        cs.onSecondaryContainer,
      ),
      _BrowserBarTone.positive => (
        colors.positive.withValues(alpha: 0.14),
        colors.positive,
        cs.onSurface,
      ),
    };
    return Material(
      color: bg,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpace.md,
            8,
            onDismiss != null ? AppSpace.xs : AppSpace.md,
            8,
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: accent),
              const SizedBox(width: AppSpace.sm),
              Expanded(
                child: Text(
                  text,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: fg,
                    fontWeight: tone == _BrowserBarTone.subtle
                        ? FontWeight.w500
                        : FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpace.xs),
              Text(
                actionLabel,
                style: context.textTheme.labelMedium?.copyWith(
                  color: tone == _BrowserBarTone.subtle ? cs.primary : accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (onDismiss != null) ...[
                const SizedBox(width: 2),
                IconButton(
                  key: dismissKey,
                  icon: Icon(LucideIcons.x, size: 14, color: fg),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  onPressed: onDismiss,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
