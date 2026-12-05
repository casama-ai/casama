import 'package:flutter/foundation.dart'
    show TargetPlatform, Uint8List, defaultTargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/bot_cursor.dart';
import '../../ui/glow_button.dart';
import '../../ui/live_frames.dart';
import '../../ui/motion.dart';
import '../live/live_surface_chrome.dart';
import 'app_browser_ask.dart';
import 'app_browser_controller.dart';
import 'app_browser_flag.dart';
import 'app_browser_glow.dart';
import 'app_browser_linux.dart';
import 'app_browser_view.dart';

// The parts of the in-app browser that the full view (AppBrowserScreen) and the side panel on wide
// windows (AppBrowserPanel) share, so the two can't drift apart (APP-BROWSER-PANEL-PLAN §4.1,
// UNIFIED-LIVE-BROWSER-PLAN §2).

/// The site with its lock and, optionally while the bot works, "(bot) is working".
class AppBrowserSiteTitle extends StatelessWidget {
  const AppBrowserSiteTitle({
    super.key,
    required this.session,
    this.compact = false,
    this.showSubtitle = false,
  });
  final AppBrowserSession session;

  /// The panel's smaller header.
  final bool compact;

  /// Legacy two-line subtitle; off in the unified header where [AppBrowserStatusBadge] +
  /// [AppBrowserControlDock] carry the bot's status cleanly.
  final bool showSubtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = session;
    final scheme = context.colorScheme;
    final colors = context.appColors;
    final site = s.host ?? (s.title.isNotEmpty ? s.title : '');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (site.isNotEmpty)
              Tooltip(
                message: s.secure
                    ? l10n.appBrowserSecure
                    : l10n.appBrowserNotSecure,
                child: Icon(
                  s.secure ? LucideIcons.lock : LucideIcons.lockOpen,
                  key: Key(s.secure ? 'appBrowserLock' : 'appBrowserNoLock'),
                  size: compact ? 13 : 15,
                  color: s.secure ? scheme.onSurfaceVariant : colors.negative,
                ),
              ),
            if (site.isNotEmpty) const SizedBox(width: 6),
            Flexible(
              child: Text(
                site.isEmpty ? appBrowserTitleFor(l10n) : site,
                key: const Key('appBrowserSite'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: compact
                    ? context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      )
                    : context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
              ),
            ),
          ],
        ),
        if (showSubtitle &&
            (s.phase == AppBrowserPhase.working ||
                s.phase == AppBrowserPhase.asking))
          Shimmer(
            color: scheme.onSurface,
            band: 0.35,
            duration: const Duration(milliseconds: 1100),
            child: Text(
              l10n.appBrowserWorking(s.run?.botName ?? ''),
              key: const Key('appBrowserBot'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

/// Compact capsule status badge for the In-App Browser header, matching [LiveViewScreen]'s pill.
class AppBrowserStatusBadge extends StatelessWidget {
  const AppBrowserStatusBadge({
    super.key,
    required this.session,
    this.ownerLabel,
    this.hideDone = false,
  });

  final AppBrowserSession session;

  /// When another bot owns the shared browser, prefix the status pill with its name so the user
  /// never mistakes it for the open chat's bot.
  final String? ownerLabel;

  /// Hide a finished run's "Done" badge when the finished run belonged to a different chat.
  final bool hideDone;

  String _withOwner(String label) {
    final owner = ownerLabel?.trim();
    if (owner == null || owner.isEmpty) return label;
    return '$owner · $label';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    if (session.person && !session.botActive) return const SizedBox.shrink();

    return switch (session.phase) {
      AppBrowserPhase.working => LiveStatusBadge(
        key: const Key('appBrowserStatus'),
        color: colors.working,
        label: _withOwner(l10n.liveStatusWorking),
        glow: true,
        shimmer: true,
        tooltip: l10n.appBrowserWorking(session.run?.botName ?? ''),
      ),
      AppBrowserPhase.asking || AppBrowserPhase.yourTurn => LiveStatusBadge(
        key: const Key('appBrowserStatus'),
        color: colors.waiting,
        label: _withOwner(l10n.appBrowserYourTurn),
        tooltip: session.handoffReason,
      ),
      AppBrowserPhase.tookOver => LiveStatusBadge(
        key: const Key('appBrowserStatus'),
        color: colors.positive,
        label: _withOwner(l10n.liveStatusInControl),
        tooltip: l10n.appBrowserPaused(session.run?.botName ?? ''),
      ),
      AppBrowserPhase.away when session.run != null => LiveStatusBadge(
        key: const Key('appBrowserStatus'),
        color: scheme.outline,
        label: _withOwner(l10n.paused),
      ),
      AppBrowserPhase.idle when session.doneRun != null && !hideDone => LiveStatusBadge(
        key: const Key('appBrowserStatus'),
        color: colors.positive,
        label: _withOwner(l10n.taskDone),
      ),
      _ => const SizedBox.shrink(),
    };
  }
}

/// Unified bottom control dock for [AppBrowserScreen] and [AppBrowserPanel], matching
/// [LiveViewScreen]'s bottom dock layout and button placement.
class AppBrowserControlDock extends ConsumerWidget {
  const AppBrowserControlDock({
    super.key,
    required this.session,
    required this.controller,
    this.compact = false,
    this.embedded = false,
    this.person = false,
    this.addressOpen = false,
    this.onToggleAddress,
    this.onFindInPage,
    this.onToggleDesktop,
    this.desktopModeOn = false,
    this.onAllowSite,
    this.onStop,
  });

  final AppBrowserSession session;
  final AppBrowserController controller;
  final bool compact;
  final bool embedded;
  final bool person;
  final bool addressOpen;
  final VoidCallback? onToggleAddress;
  final VoidCallback? onFindInPage;
  final VoidCallback? onToggleDesktop;
  final bool desktopModeOn;
  final VoidCallback? onAllowSite;
  final VoidCallback? onStop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final s = session;
    final held = s.phase == AppBrowserPhase.tookOver ||
        s.phase == AppBrowserPhase.yourTurn;
    final placement = embedded ? 'panel' : 'full';
    final runBotId = s.run?.botId ?? s.doneRun?.botId;
    final bot = runBotId != null && runBotId.isNotEmpty
        ? ref.watch(botProvider(runBotId))
        : null;
    final botName = s.run?.botName ?? s.doneRun?.botName ?? bot?.name ?? '';

    void takeControl() {
      Haptic.tap();
      Analytics.log('live_control_action', {
        'surface': 'app_browser',
        'placement': placement,
        'action': 'take_control',
      });
      controller.takeOver();
    }

    void handBack() {
      Haptic.confirm();
      Analytics.log('live_control_action', {
        'surface': 'app_browser',
        'placement': placement,
        'action': 'hand_back',
      });
      controller.handBack();
    }

    void stopBot() {
      Haptic.press();
      Analytics.log('live_control_action', {
        'surface': 'app_browser',
        'placement': placement,
        'action': 'stop',
      });
      if (onStop != null) {
        onStop!();
      } else {
        controller.stopBot();
      }
    }

    // 1. User holds control (Take Control / Your turn): quick tools on left, Hand Back on right.
    if (held) {
      final isYourTurn = s.phase == AppBrowserPhase.yourTurn;
      final handBackBtn = isYourTurn
          ? GlowButton.icon(
              key: const Key('appBrowserHandBack'),
              onPressed: handBack,
              icon: const Icon(LucideIcons.undo2Dir, size: 17),
              label: Text(
                l10n.handBack,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          : FilledButton.tonalIcon(
              key: const Key('appBrowserHandBack'),
              onPressed: handBack,
              style: compact
                  ? FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      visualDensity: VisualDensity.compact,
                    )
                  : null,
              icon: const Icon(LucideIcons.undo2Dir, size: 17),
              label: Text(
                l10n.handBack,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
      return LiveControlDock(
        compact: compact,
        children: [
          if (onFindInPage != null)
            LiveDockToolButton(
              key: const Key('appBrowserDockFind'),
              icon: LucideIcons.search,
              tooltip: context.l10n.appBrowserFindInPage,
              compact: compact,
              onPressed: onFindInPage,
            ),
          if (onToggleDesktop != null)
            LiveDockToolButton(
              key: const Key('appBrowserDockDesktop'),
              icon: LucideIcons.monitor,
              tooltip: context.l10n.appBrowserRequestDesktopSite,
              selected: desktopModeOn,
              compact: compact,
              onPressed: onToggleDesktop,
            ),
          if (embedded)
            LiveDockToolButton(
              key: const Key('appBrowserStop'),
              icon: LucideIcons.square,
              tooltip: l10n.stop,
              compact: compact,
              foregroundColor: colors.negative,
              onPressed: stopBot,
            ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: handBackBtn,
            ),
          ),
        ],
      );
    }

    // 2. Bot is actively working/asking: avatar + status on left, primary Take Control on right.
    if (s.botActive) {
      return LiveControlDock(
        compact: compact,
        children: [
          if (bot != null)
            BotAvatar(
              name: bot.name,
              avatar: bot.avatarUrl,
              size: 20,
              animate: false,
            )
          else
            Icon(
              LucideIcons.globe,
              size: 18,
              color: colors.working,
            ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Shimmer(
              color: context.colorScheme.onSurface,
              band: 0.35,
              duration: const Duration(milliseconds: 1100),
              child: Text(
                l10n.appBrowserWorking(botName),
                key: const Key('appBrowserBot'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          if (embedded) ...[
            const SizedBox(width: AppSpace.xs),
            IconButton(
              key: const Key('appBrowserStop'),
              tooltip: l10n.stop,
              color: colors.negative,
              visualDensity: VisualDensity.compact,
              icon: const Icon(LucideIcons.square, size: 17),
              onPressed: stopBot,
            ),
          ],
          const SizedBox(width: AppSpace.xs),
          GlowButton.icon(
            key: const Key('appBrowserTakeOver'),
            onPressed: takeControl,
            icon: const Icon(LucideIcons.hand, size: 17),
            label: Text(l10n.takeControl),
          ),
        ],
      );
    }

    // 3. Manual Sign In to a Site mode (person: true): Let My Bots Use This Site CTA.
    if (person) {
      final allowed = s.host != null && controller.siteAllowed(s.host!);
      return LiveControlDock(
        compact: compact,
        children: [
          if (allowed) ...[
            Icon(
              LucideIcons.check,
              size: 18,
              color: scheme.primary,
            ),
            const SizedBox(width: AppSpace.xs),
            Expanded(
              child: Text(
                l10n.appBrowserSiteAdded(s.host!),
                key: const Key('appBrowserSiteAllowed'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodyMedium,
              ),
            ),
          ] else
            Expanded(
              child: FilledButton.icon(
                key: const Key('appBrowserAllowSite'),
                onPressed: s.host == null ? null : onAllowSite,
                icon: const Icon(LucideIcons.check, size: 18),
                label: Text(l10n.appBrowserAllowSite),
              ),
            ),
        ],
      );
    }

    // 4. Idle / post-run interactive browsing (page stays open beside chat or in full view).
    final hostAllowed = s.host != null && controller.siteAllowed(s.host!);
    return LiveControlDock(
      compact: compact,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: s.doneRun != null ? colors.positive : scheme.outline,
          ),
        ),
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: Text(
            s.doneRun != null
                ? l10n.appBrowserDone(botName)
                : l10n.liveStatusInteractive,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (s.host != null && !hostAllowed && onAllowSite != null) ...[
          const SizedBox(width: AppSpace.xs),
          Flexible(
            child: Tooltip(
              message: '${l10n.appBrowserAllowSite} (${s.host!})',
              child: FilledButton.tonalIcon(
                key: const Key('appBrowserAllowSite'),
                onPressed: onAllowSite,
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                ),
                icon: const Icon(LucideIcons.check, size: 15),
                label: Text(
                  l10n.appBrowserAllowSite,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ] else if (onToggleAddress != null) ...[
          const SizedBox(width: AppSpace.xs),
          FilledButton.tonalIcon(
            key: const Key('appBrowserToggleAddress'),
            onPressed: onToggleAddress,
            style: FilledButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            ),
            icon: Icon(
              addressOpen ? LucideIcons.x : LucideIcons.globe,
              size: 15,
            ),
            label: Text(l10n.appBrowserAddress),
          ),
        ],
      ],
    );
  }
}

/// The page: the "paused", "Your turn" or "away" banner, the web area, the bot's cursor over it
/// and, with [showAsk], the ask over the bottom of the page.
class AppBrowserPageArea extends ConsumerWidget {
  const AppBrowserPageArea({
    super.key,
    this.showAsk = true,
    this.cursorSize = BotCursorSize.large,
    this.frozen = false,
    this.showBannerAction = false,
  });

  /// The panel leaves the ask to the card at the bottom of the chat beside it, so it isn't shown
  /// twice.
  final bool showAsk;
  final BotCursorSize cursorSize;

  /// A picture of the page in place of the page, while the panel's edge is dragged: on a Mac the
  /// page's native view takes the mouse as soon as the pointer crosses it.
  final bool frozen;

  /// Off by default because [AppBrowserControlDock] always carries the primary Hand Back button
  /// at the bottom of the screen/panel, avoiding duplicate Hand Back controls.
  final bool showBannerAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final s = ref.watch(appBrowserProvider);
    final controller = ref.read(appBrowserProvider.notifier);
    final colors = context.appColors;
    final bot = s.run?.botName ?? '';
    void handBack() {
      Haptic.confirm();
      controller.handBack();
    }

    final handoffMessage = (s.handoffReason ?? '').trim().isNotEmpty
        ? s.handoffReason!.trim()
        : (s.host != null
              ? l10n.browserHandBackWaitingSite(s.host!)
              : l10n.browserHandBackWaiting);
    final yourTurnBanner = s.phase == AppBrowserPhase.yourTurn
        ? AppBrowserBanner(
            key: const Key('appBrowserYourTurn'),
            color: colors.waiting,
            icon: LucideIcons.hand,
            title: bot.isNotEmpty
                ? '${l10n.appBrowserYourTurn} · $bot'
                : l10n.appBrowserYourTurn,
            message: handoffMessage,
            action: showBannerAction
                ? FilledButton.tonalIcon(
                    key: const Key('appBrowserHandBackBanner'),
                    onPressed: handBack,
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                    ),
                    icon: const Icon(LucideIcons.undo2Dir, size: 15),
                    label: Text(l10n.appBrowserHandBack),
                  )
                : null,
          )
        : null;
    final banner = switch (s.phase) {
      AppBrowserPhase.tookOver => AppBrowserBanner(
        key: const Key('appBrowserPausedBanner'),
        color: colors.working,
        icon: LucideIcons.pause,
        title: l10n.appBrowserPaused(bot),
        action: showBannerAction
            ? TextButton(
                key: const Key('appBrowserHandBackBanner'),
                onPressed: handBack,
                child: Text(l10n.appBrowserHandBack),
              )
            : null,
      ),
      AppBrowserPhase.away when s.run != null => AppBrowserBanner(
        color: context.colorScheme.onSurfaceVariant,
        icon: LucideIcons.circlePause,
        title: l10n.appBrowserAway,
      ),
      _ => null,
    };
    final ask = showAsk ? s.ask : null;
    // Keep "Your turn" hand-off instructions above the native web area in the Column so macOS,
    // Linux, and Windows native WebViews never cover the banner (Mac build 134 U3).
    final pageStack = Stack(
      fit: StackFit.expand,
      children: [
        if (frozen)
          const _PagePicture(key: Key('appBrowserFrozen'))
        else
          ref.watch(appBrowserWebAreaProvider)(context),
        // The bot's cursor, drawn by the app above the page (BOT-CURSOR-PLAN §5). It takes
        // no touches, so the page still gets every one. On Linux the live page is a GTK
        // layer above Flutter, so native draws it there instead; this one only shows over
        // the page's picture.
        ValueListenableBuilder<bool>(
          valueListenable: AppBrowserLinuxLive.showing,
          builder: (context, nativeCursor, _) =>
              ValueListenableBuilder<Size?>(
                valueListenable: AppBrowserLinuxLive.pictureOf,
                builder: (context, pictureOf, _) => BotCursor(
                  controller: controller.cursor,
                  // Over a Wayland picture of the whole page, fitted like the picture.
                  fit: pictureOf == null
                      ? BotCursorFits.points
                      : (at, of, box) => BotCursorFits.contain(
                          Alignment.topCenter,
                        )(at, pictureOf, box),
                  size: cursorSize,
                  label: s.run?.botName,
                  reportsArea: true,
                  drift: ref.watch(appBrowserGlowMotionProvider),
                  visible: !((defaultTargetPlatform == TargetPlatform.linux ||
                          defaultTargetPlatform == TargetPlatform.windows) &&
                      nativeCursor),
                ),
              ),
        ),
        if (banner != null)
          Positioned(
            top: AppSpace.sm,
            left: AppSpace.sm,
            right: AppSpace.sm,
            child: IgnorePointer(
              ignoring: !showBannerAction,
              child: Material(
                color: context.colorScheme.surface.withValues(alpha: 0.94),
                elevation: 2,
                borderRadius: BorderRadius.circular(12),
                clipBehavior: Clip.antiAlias,
                child: banner,
              ),
            ),
          ),
        if (ask != null)
          Positioned(
            left: AppSpace.sm,
            right: AppSpace.sm,
            bottom: AppSpace.sm,
            child: Material(
              type: MaterialType.transparency,
              child: AppBrowserAskCard(ask: ask),
            ),
          ),
      ],
    );
    return AppBrowserDriveGlow(
      child: yourTurnBanner == null
          ? pageStack
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Material(
                  color: context.colorScheme.surface,
                  child: yourTurnBanner,
                ),
                Divider(height: 1, thickness: 1, color: colors.hairline),
                Expanded(child: pageStack),
              ],
            ),
    );
  }
}

/// The page as it was when this appeared (one picture, not a live one).
class _PagePicture extends ConsumerStatefulWidget {
  const _PagePicture({super.key});

  @override
  ConsumerState<_PagePicture> createState() => _PagePictureState();
}

class _PagePictureState extends ConsumerState<_PagePicture> {
  Uint8List? _bytes;
  final _frames = LiveFrames();

  @override
  void initState() {
    super.initState();
    ref.read(appBrowserProvider.notifier).picture().then((b) {
      if (mounted && b != null) setState(() => _bytes = b);
    });
  }

  @override
  void dispose() {
    _frames.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = _bytes;
    if (b == null) return const SizedBox.expand();
    return Image(
      image: _frames.track(MemoryImage(b)),
      fit: BoxFit.cover,
      alignment: Alignment.topLeft,
      gaplessPlayback: true,
    );
  }
}

class AppBrowserBanner extends StatelessWidget {
  const AppBrowserBanner({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });
  final Color color;
  final IconData icon;
  final String title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsetsDirectional.fromSTEB(
      AppSpace.md,
      AppSpace.xs,
      AppSpace.xs,
      AppSpace.xs,
    ),
    color: color.withValues(alpha: 0.14),
    child: Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: AppSpace.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if ((message ?? '').isNotEmpty)
                Text(message!, style: context.textTheme.bodySmall),
            ],
          ),
        ),
        ?action,
      ],
    ),
  );
}
