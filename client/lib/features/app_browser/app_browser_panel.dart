import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/bot_cursor.dart';
import '../../ui/labeled_icon_button.dart';
import '../../ui/shell_layout.dart' show sidePanelDraggingProvider;
import '../chat/chat_controller.dart';
import '../live/live_surface_chrome.dart';
import 'app_browser_controller.dart';
import 'app_browser_flag.dart';
import 'app_browser_menu.dart';
import 'app_browser_pane.dart';
import 'app_browser_prefs.dart';
import 'app_browser_settings.dart' show openAppBrowser;

// The in-app browser in the side panel on wide windows (APP-BROWSER-PANEL-PLAN,
// UNIFIED-LIVE-BROWSER-PLAN): shows the live page with the same unified chrome & bottom control
// dock as embedded LiveViewScreen, and stays open beside Chat after a bot run finishes.

/// The run and page on which the person chose "Show computer" in the panel (§2.5). The panel goes
/// back to the page when the run moves to another page, or needs the person.
class AppBrowserPanelComputer extends Notifier<(String, String?)?> {
  @override
  (String, String?)? build() => null;
  void choose(String runId, String? url) => state = (runId, url);
  void clear() => state = null;
}

final appBrowserPanelComputerProvider =
    NotifierProvider<AppBrowserPanelComputer, (String, String?)?>(
      AppBrowserPanelComputer.new,
    );

/// How many side panels show the page now. While one does, the chat's floating card steps aside
/// (§2.3).
class AppBrowserInPanel extends Notifier<int> {
  @override
  int build() => 0;
  // Called a moment after the panel comes or goes, when the whole scope may be gone too.
  void add() {
    if (ref.mounted) state++;
  }

  void remove() {
    if (ref.mounted) state = state > 0 ? state - 1 : 0;
  }
}

final appBrowserInPanelProvider = NotifierProvider<AppBrowserInPanel, int>(
  AppBrowserInPanel.new,
);

/// Whether a bot from chat [conversationId] is using the in-app browser now.
bool _browserRunHere(AppBrowserSession s, String? conversationId) =>
    conversationId != null &&
    s.run?.conversationId == conversationId &&
    (s.botActive || s.phase == AppBrowserPhase.away);

/// Whether the side panel beside chat [conversationId] shows the in-app browser (§2.1, §2.5).
final panelShowsAppBrowserProvider = Provider.family<bool, String?>((
  ref,
  conversationId,
) {
  if (!kAppBrowserCode ||
      conversationId == null ||
      !ref.watch(appBrowserOnProvider)) {
    return false;
  }
  final s = ref.watch(appBrowserProvider);
  if (!_browserRunHere(s, conversationId)) return false;
  final chose = ref.watch(appBrowserPanelComputerProvider);
  final needsYou =
      s.phase == AppBrowserPhase.asking || s.phase == AppBrowserPhase.yourTurn;
  return !(chose != null &&
      chose.$1 == s.run!.id &&
      chose.$2 == s.url &&
      !needsYou);
});

/// Whether the side panel beside the chat with [botId] shows the in-app browser now. The shell
/// leaves out the panel's frosted blur while it does: macOS doesn't place the page's native view
/// inside a backdrop blur, so the page would be missing from the panel.
final sidePaneShowsAppBrowserProvider = Provider.family<bool, String?>((
  ref,
  botId,
) {
  if (!kAppBrowserCode || botId == null || !ref.watch(appBrowserOnProvider)) {
    return false;
  }
  final conversationId = ref.watch(
    chatControllerProvider(botId).select((c) => c.conversationId),
  );
  return ref.watch(panelShowsAppBrowserProvider(conversationId));
});

/// What the side panel beside the chat with [botId] shows: [computer], or the in-app browser while
/// a bot from this chat uses it. Used by the two-pane split layout; Desktop uses [SidePanelTabs]
/// with an explicit `Browser | Computer | Made Here` stage.
class AppBrowserSidePane extends ConsumerWidget {
  const AppBrowserSidePane({
    super.key,
    required this.botId,
    required this.computer,
  });
  final String? botId;
  final Widget computer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = botId;
    if (!kAppBrowserCode || id == null || !ref.watch(appBrowserOnProvider)) {
      return computer;
    }
    if (ref.watch(sidePaneShowsAppBrowserProvider(id))) {
      return AppBrowserPanel(
        key: const Key('appBrowserPanel'),
        botId: id,
        showComputerSwitch: true,
      );
    }
    final conversationId = ref.watch(
      chatControllerProvider(id).select((c) => c.conversationId),
    );
    // The person chose the computer during the run: one tap goes back to the page.
    final here = _browserRunHere(ref.watch(appBrowserProvider), conversationId);
    return Column(
      children: [
        if (here)
          Material(
            type: MaterialType.transparency,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.xs,
                AppSpace.xs,
                AppSpace.xs,
                0,
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  key: const Key('appBrowserPanelBack'),
                  onPressed: ref
                      .read(appBrowserPanelComputerProvider.notifier)
                      .clear,
                  icon: const Icon(LucideIcons.globe, size: 16),
                  label: Text(appBrowserTitleFor(context.l10n)),
                ),
              ),
            ),
          ),
        Expanded(child: computer),
      ],
    );
  }
}

/// The page in the side panel: unified compact header, contextual browser nav bar while controlling
/// or browsing manually, the live page area, and the unified bottom [AppBrowserControlDock].
class AppBrowserPanel extends ConsumerStatefulWidget {
  const AppBrowserPanel({
    super.key,
    this.botId,
    this.conversationId,
    this.showComputerSwitch = false,
  });

  final String? botId;
  final String? conversationId;

  /// True in the 2-pane split layout where there is no top `Browser | Computer | Made Here` bar.
  final bool showComputerSwitch;

  @override
  ConsumerState<AppBrowserPanel> createState() => _AppBrowserPanelState();
}

class _AppBrowserPanelState extends ConsumerState<AppBrowserPanel> {
  late final AppBrowserInPanel _shown;
  final _address = TextEditingController();
  final _addressFocus = FocusNode();
  var _showOtherBotPage = false;

  @override
  void didUpdateWidget(AppBrowserPanel old) {
    super.didUpdateWidget(old);
    if (old.botId != widget.botId || old.conversationId != widget.conversationId) {
      _showOtherBotPage = false;
    }
  }

  @override
  void initState() {
    super.initState();
    _shown = ref.read(appBrowserInPanelProvider.notifier);
    Future.microtask(_shown.add);
    _addressFocus.addListener(() {
      if (_addressFocus.hasFocus || !mounted) return;
      final url = ref.read(appBrowserProvider).url;
      if (url != null && url != 'about:blank') _address.text = url;
    });
    final url = ref.read(appBrowserProvider).url;
    if (url != null && url != 'about:blank') _address.text = url;
  }

  @override
  void dispose() {
    unawaited(Future.microtask(_shown.remove));
    _address.dispose();
    _addressFocus.dispose();
    super.dispose();
  }

  Future<void> _go(String text) async {
    _addressFocus.unfocus();
    final ok = await ref.read(appBrowserProvider.notifier).loadForPerson(text);
    if (!ok && mounted) {
      showWarning(context, context.l10n.appBrowserAddressRefused);
    }
  }

  Future<void> _allowSite() async {
    final host = await runGuarded(
      context,
      ref.read(appBrowserProvider.notifier).allowCurrentSite,
    );
    if (host != null && mounted) {
      setState(() {});
      showSuccess(context, context.l10n.appBrowserSiteAdded(host));
    }
  }

  Future<void> _toggleDesktop(AppBrowserSession s) async {
    final prefs = ref.read(appBrowserPrefsProvider);
    final notifier = ref.read(appBrowserPrefsProvider.notifier);
    final controller = ref.read(appBrowserProvider.notifier);
    final host = appBrowserHostOf(s.url);
    final next = !prefs.effectiveDesktopMode(host);
    Haptic.toggle(next);
    if (host != null) {
      await notifier.updateSite(host, (v) => v.copyWith(desktopMode: next));
    } else {
      await notifier.update((p) => p.copyWith(desktopMode: next));
    }
    await controller.applyConfig(host: host);
    await controller.reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = ref.watch(appBrowserProvider);
    final controller = ref.read(appBrowserProvider.notifier);
    final prefs = ref.watch(appBrowserPrefsProvider);
    final host = appBrowserHostOf(s.url);
    final desktopOn = prefs.effectiveDesktopMode(host);

    ref.listen(appBrowserProvider.select((v) => v.url), (_, url) {
      if (url != null && url != 'about:blank' && !_addressFocus.hasFocus) {
        _address.text = url;
      }
    });

    // Mirror AppBrowserScreen: if the run's chat is not in front (e.g. switched chats on desktop),
    // its overlay isn't watching `running`, so listen to the run's bot here and end the working
    // state (stopping shimmer, cursor drift, and glow) as soon as the run finishes.
    final run = s.run;
    if (run != null && run.botId.isNotEmpty && run.conversationId != null) {
      ref.listen(
        chatControllerProvider(run.botId).select(
          (c) => c.conversationId == run.conversationId && c.running,
        ),
        (was, now) {
          if ((was ?? false) && !now) {
            Future.microtask(() => controller.runOver(run.conversationId));
          }
        },
      );
    }

    final sessionRun = s.run ?? s.doneRun;
    final sessionBotId = sessionRun?.botId;
    final sessionBotName = sessionRun?.botName.trim() ?? '';
    final sessionConvId = sessionRun?.conversationId;
    final isOtherBot =
        sessionRun != null &&
        ((widget.conversationId != null &&
                sessionConvId != null &&
                sessionConvId != widget.conversationId) ||
            (widget.botId != null &&
                sessionBotId != null &&
                sessionBotId.isNotEmpty &&
                sessionBotId != widget.botId));
    final hideOtherBotDone = isOtherBot && !s.botActive && !_showOtherBotPage;
    final dockSession = hideOtherBotDone ? s.copyWith(clearDone: true) : s;

    void openOwningChat() {
      if (sessionBotId == null || sessionBotId.isEmpty) return;
      final router = GoRouter.maybeOf(context);
      if (router == null) return;
      Analytics.log('stage_owner_chat_opened', {'surface': 'browser'});
      final path = sessionConvId != null && sessionConvId.isNotEmpty
          ? '/bots/$sessionBotId/chat?c=$sessionConvId'
          : '/bots/$sessionBotId/chat';
      router.go(path);
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            AppSpace.md,
            AppSpace.xs,
            AppSpace.xs,
            AppSpace.xs,
          ),
          child: Row(
            children: [
              Expanded(
                child: AppBrowserSiteTitle(
                  session: hideOtherBotDone
                      ? const AppBrowserSession()
                      : s,
                  compact: true,
                ),
              ),
              const SizedBox(width: AppSpace.xs),
              AppBrowserStatusBadge(
                session: s,
                ownerLabel: isOtherBot && s.botActive && sessionBotName.isNotEmpty
                    ? sessionBotName
                    : null,
                hideDone: hideOtherBotDone,
              ),
              LabeledIconButton(
                key: const Key('appBrowserPanelMore'),
                label: l10n.appBrowserOptions,
                icon: LucideIcons.ellipsis,
                iconSize: 18,
                onPressed: () =>
                    showAppBrowserQuickMenu(context, ref, s, controller),
              ),
              LabeledIconButton(
                key: const Key('appBrowserPanelFull'),
                label: l10n.liveExpand,
                icon: LucideIcons.maximize2,
                iconSize: 18,
                onPressed: () {
                  Analytics.log('live_focus_toggled', {
                    'surface': 'app_browser',
                    'expanded': true,
                  });
                  openAppBrowser(
                    context,
                    person: !s.botActive && s.doneRun == null,
                    botId: widget.botId ?? s.run?.botId ?? s.doneRun?.botId,
                    fromPanel: true,
                  );
                },
              ),
              if (widget.showComputerSwitch)
                LabeledIconButton(
                  key: const Key('appBrowserPanelComputer'),
                  label: l10n.showComputer,
                  icon: LucideIcons.monitor,
                  iconSize: 18,
                  onPressed: s.run == null
                      ? null
                      : () => ref
                            .read(appBrowserPanelComputerProvider.notifier)
                            .choose(s.run!.id, s.url),
                ),
            ],
          ),
        ),
        if (isOtherBot && s.botActive && sessionBotName.isNotEmpty)
          _OtherBotBrowserBanner(
            key: const Key('appBrowserOtherBotBanner'),
            botName: sessionBotName,
            needsYou: s.phase == AppBrowserPhase.asking ||
                s.phase == AppBrowserPhase.yourTurn,
            reason: s.ask != null
                ? (s.ask!.kind == AppBrowserAskKind.site &&
                          (s.ask!.host ?? '').isNotEmpty
                      ? l10n.appBrowserOtherBotWantsSite(s.ask!.host!)
                      : s.ask!.reason)
                : s.handoffReason,
            onOpenChat: sessionBotId != null && sessionBotId.isNotEmpty
                ? openOwningChat
                : null,
          ),
        SizedBox(
          height: 2,
          child: s.loading ? const LinearProgressIndicator(minHeight: 2) : null,
        ),
        LiveBrowserToolbar(
          key: const Key('appBrowserPanelNavBar'),
          backKey: const Key('appBrowserBack'),
          forwardKey: const Key('appBrowserForward'),
          reloadKey: const Key('appBrowserReload'),
          addressKey: const Key('appBrowserAddress'),
          onBack: s.canGoBack ? controller.back : null,
          onForward: s.canGoForward ? controller.forward : null,
          onReload: s.url == null ? null : controller.reload,
          onStopLoading: controller.stopLoading,
          loading: s.loading,
          addressController: _address,
          addressFocus: _addressFocus,
          onAddressSubmitted: _go,
        ),
        Divider(height: 1, thickness: 1, color: context.appColors.hairline),
        // A strip beside the page for the panel's resize handle: on a Mac the page's native view
        // takes every click over it, so a handle drawn over the page can't be grabbed.
        Expanded(
          child: hideOtherBotDone ||
                  (!s.botActive && (s.url == null || s.url == 'about:blank'))
              ? Center(
                  key: const Key('appBrowserPanelEmpty'),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpace.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.globe,
                          size: 28,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: AppSpace.sm),
                        Text(
                          appBrowserTitleFor(l10n),
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpace.xxs),
                        Text(
                          hideOtherBotDone && sessionBotName.isNotEmpty
                              ? (s.host != null
                                    ? l10n.appBrowserLastUsedByOn(
                                        sessionBotName,
                                        s.host!,
                                      )
                                    : l10n.appBrowserLastUsedBy(sessionBotName))
                              : l10n.appBrowserAddress,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (hideOtherBotDone && sessionBotName.isNotEmpty) ...[
                          const SizedBox(height: AppSpace.sm),
                          Wrap(
                            spacing: AppSpace.xs,
                            runSpacing: AppSpace.xs,
                            alignment: WrapAlignment.center,
                            children: [
                              if (sessionBotId != null &&
                                  sessionBotId.isNotEmpty)
                                FilledButton.tonal(
                                  key: const Key('appBrowserOpenOwnerChat'),
                                  onPressed: openOwningChat,
                                  child: Text(
                                    l10n.appBrowserOpenBotChat(sessionBotName),
                                  ),
                                ),
                              if (s.url != null && s.url != 'about:blank')
                                OutlinedButton(
                                  key: const Key('appBrowserShowOtherPage'),
                                  onPressed: () =>
                                      setState(() => _showOtherBotPage = true),
                                  child: Text(l10n.appBrowserShowPage),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsetsDirectional.only(start: 12),
                  child: AppBrowserPageArea(
                    showAsk: false,
                    cursorSize: BotCursorSize.large,
                    frozen: ref.watch(sidePanelDraggingProvider),
                  ),
                ),
        ),
        AppBrowserControlDock(
          session: dockSession,
          controller: controller,
          compact: true,
          embedded: true,
          onToggleDesktop: () => unawaited(_toggleDesktop(s)),
          desktopModeOn: desktopOn,
          onAllowSite: _allowSite,
          onStop: () {
            controller.stopBot();
            final bid = widget.botId ?? s.run?.botId;
            if (bid != null && bid.isNotEmpty) {
              unawaited(
                runGuarded(
                  context,
                  () => ref.read(chatControllerProvider(bid).notifier).cancel(),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}

/// Banner shown when the shared in-app browser is currently being driven by a bot from another
/// chat, so the user always knows whose work they are looking at (Windows U6, Mac U2, Linux U7).
class _OtherBotBrowserBanner extends StatelessWidget {
  const _OtherBotBrowserBanner({
    super.key,
    required this.botName,
    required this.needsYou,
    this.reason,
    this.onOpenChat,
  });

  final String botName;
  final bool needsYou;
  final String? reason;
  final VoidCallback? onOpenChat;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accent = needsYou ? colors.waiting : colors.working;
    final subtitle = (reason ?? '').trim();
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpace.md,
        AppSpace.xs,
        AppSpace.xs,
        AppSpace.xs,
      ),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        border: Border(
          top: BorderSide(color: colors.hairline),
          bottom: BorderSide(color: accent.withValues(alpha: 0.3)),
        ),
      ),
      child: Row(
        children: [
          Icon(
            needsYou ? LucideIcons.hand : LucideIcons.globe,
            size: 15,
            color: accent,
          ),
          const SizedBox(width: AppSpace.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  needsYou
                      ? context.l10n.appBrowserOtherBotNeedsYou(botName)
                      : context.l10n.appBrowserOtherBotUsing(botName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          if (onOpenChat != null)
            TextButton(
              key: const Key('appBrowserOpenOwnerChat'),
              onPressed: onOpenChat,
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: Text(context.l10n.inAppAlertOpen),
            ),
        ],
      ),
    );
  }
}
