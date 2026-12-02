import 'dart:async';

import 'package:flutter/services.dart' show KeyDownEvent, LogicalKeyboardKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/analytics.dart';
import '../../core/haptics.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/shell_header.dart';
import '../chat/chat_controller.dart';
import '../live/live_activity_tray.dart';
import '../live/live_surface_chrome.dart';
import 'app_browser_controller.dart';
import 'app_browser_done.dart';
import 'app_browser_flag.dart';
import 'app_browser_linux.dart';
import 'app_browser_menu.dart';
import 'app_browser_pane.dart';
import 'app_browser_prefs.dart';

/// The in-app browser full size (and Desktop Focus Mode): unified top header, contextual browser
/// nav bar while you hold control, the live webpage with driving glow and bot cursor, the shared
/// collapsible [LiveActivityTray], and the shared [AppBrowserControlDock] at the bottom.
class AppBrowserScreen extends ConsumerStatefulWidget {
  const AppBrowserScreen({
    super.key,
    this.person = false,
    this.startUrl,
    this.botId,
    this.fromPanel = false,
  });

  final bool person;
  final String? startUrl;

  /// Optional bot whose chat opened this browser, keeping [LiveActivityTray] wired even after the
  /// bot finishes or while browsing from that chat.
  final String? botId;

  /// Opened via Maximize (⤢) from the Desktop side panel: shows Minimize (⤡) back to split.
  final bool fromPanel;

  @override
  ConsumerState<AppBrowserScreen> createState() => _AppBrowserScreenState();
}

class _AppBrowserScreenState extends ConsumerState<AppBrowserScreen> {
  final _address = TextEditingController();
  // While the person is typing an address, a page change doesn't overwrite it.
  final _addressFocus = FocusNode();
  final _find = TextEditingController();
  final _findFocus = FocusNode();
  bool _finding = false;
  bool _addressOpen = false;
  bool _replyFocused = false;
  String? _lastBotId;
  late final AppBrowserController _controller;
  VoidCallback? _releaseAskOverlay;
  // The done state showing now, so closing the view with it up counts as an answer.
  bool _doneShowing = false;

  void _syncAskOverlay(bool hasAsk) {
    if (hasAsk && _releaseAskOverlay == null) {
      _releaseAskOverlay = AppBrowserOverlayGuard.suppress();
    } else if (!hasAsk && _releaseAskOverlay != null) {
      _releaseAskOverlay!.call();
      _releaseAskOverlay = null;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = ref.read(appBrowserProvider.notifier);
    _lastBotId = widget.botId ?? ref.read(appBrowserProvider).run?.botId;
    // Leaving the field without going anywhere shows where the page really is again.
    _addressFocus.addListener(() {
      if (_addressFocus.hasFocus || !mounted) return;
      final url = ref.read(appBrowserProvider).url;
      if (url != null && url != 'about:blank') _address.text = url;
    });
    final shown = widget.startUrl ?? ref.read(appBrowserProvider).url;
    if (shown != null && shown != 'about:blank') {
      _address.text = shown;
    }
    if (widget.person) {
      Future.microtask(() => _controller.openForPerson(widget.startUrl));
    } else {
      Future.microtask(_controller.dismissDone);
    }
  }

  void _answerDone(String choice) {
    if (!_doneShowing) return;
    _doneShowing = false;
    Analytics.log('app_browser_done_answered', {
      'choice': choice,
      'system': ?appBrowserSystem,
    });
  }

  void _backToChat() {
    Haptic.tap();
    _answerDone('back_to_chat');
    _controller.dismissDone();
    Navigator.of(context).maybePop();
  }

  void _stay() {
    Haptic.tap();
    _answerDone('stay');
    _controller.dismissDone();
  }

  @override
  void dispose() {
    if (_doneShowing) {
      _answerDone('closed');
      Future.microtask(_controller.dismissDone);
    }
    if (_finding) {
      Future.microtask(() => _controller.findInPage(''));
    }
    _releaseAskOverlay?.call();
    _releaseAskOverlay = null;
    if (widget.person) Future.microtask(_controller.closePerson);
    _address.dispose();
    _addressFocus.dispose();
    _find.dispose();
    _findFocus.dispose();
    super.dispose();
  }

  Future<void> _go(String text) async {
    _addressFocus.unfocus();
    final ok = await _controller.loadForPerson(text);
    if (!ok && mounted) {
      showWarning(context, context.l10n.appBrowserAddressRefused);
    }
  }

  Future<void> _allowSite() async {
    final host = await runGuarded(context, _controller.allowCurrentSite);
    if (host != null && mounted) {
      setState(() {});
      showSuccess(context, context.l10n.appBrowserSiteAdded(host));
    }
  }

  Future<void> _toggleDesktop(AppBrowserSession s) async {
    final prefs = ref.read(appBrowserPrefsProvider);
    final notifier = ref.read(appBrowserPrefsProvider.notifier);
    final host = appBrowserHostOf(s.url);
    final next = !prefs.effectiveDesktopMode(host);
    Haptic.toggle(next);
    if (host != null) {
      await notifier.updateSite(host, (v) => v.copyWith(desktopMode: next));
    } else {
      await notifier.update((p) => p.copyWith(desktopMode: next));
    }
    await _controller.applyConfig(host: host);
    await _controller.reload();
    Analytics.log('app_browser_setting_changed', {
      'setting': 'desktop_mode',
      'scope': host != null ? 'site' : 'global',
      'source': 'menu',
      'system': ?appBrowserSystem,
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!kAppBrowserCode || !ref.watch(appBrowserOnProvider)) {
      return const Scaffold();
    }
    final s = ref.watch(appBrowserProvider);
    final prefs = ref.watch(appBrowserPrefsProvider);
    final host = appBrowserHostOf(s.url);
    final desktopOn = prefs.effectiveDesktopMode(host);
    if (s.run != null && s.run!.botId.isNotEmpty) {
      _lastBotId = s.run!.botId;
    } else if (s.doneRun != null && s.doneRun!.botId.isNotEmpty) {
      _lastBotId = s.doneRun!.botId;
    }

    _syncAskOverlay(s.ask != null);
    ref.listen(appBrowserProvider.select((v) => v.url), (_, url) {
      if (url != null && url != 'about:blank' && !_addressFocus.hasFocus) {
        _address.text = url;
      }
    });
    // The chat underneath is covered while this is open, so its overlay may not see the reply
    // end; without this a run that finished during Take Control left the page "paused" for good.
    final run = s.run;
    if (run != null && run.botId.isNotEmpty && run.conversationId != null) {
      ref.listen(
        chatControllerProvider(run.botId).select(
          (c) => c.conversationId == run.conversationId && c.running,
        ),
        (was, now) {
          if ((was ?? false) && !now) {
            Future.microtask(() => _controller.runOver(run.conversationId));
          }
        },
      );
    }

    final done = widget.person ? null : s.doneRun;
    final outcome = done == null || done.botId.isEmpty
        ? (failed: false, preview: null)
        : appBrowserDoneOutcome(
            ref.watch(chatControllerProvider(done.botId)),
            done,
          );
    ref.listen(appBrowserProvider.select((v) => v.doneRun), (was, now) {
      if (widget.person || now == null || was != null) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || ref.read(appBrowserProvider).doneRun == null) return;
        final o = now.botId.isEmpty
            ? (failed: false, preview: null)
            : appBrowserDoneOutcome(
                ref.read(chatControllerProvider(now.botId)),
                now,
              );
        _doneShowing = true;
        o.failed ? Haptic.warn() : Haptic.confirm();
        Analytics.log('app_browser_done_shown', {
          'outcome': o.failed ? 'failed' : 'done',
          'with_preview': o.preview != null,
          'system': ?appBrowserSystem,
        });
      });
    });

    final held = s.phase == AppBrowserPhase.tookOver ||
        s.phase == AppBrowserPhase.yourTurn;
    final showNavBar = widget.person || held || _addressOpen;
    final trayBotId = (!widget.person || s.botActive || done != null)
        ? (s.run?.botId.isNotEmpty == true
              ? s.run!.botId
              : (done?.botId.isNotEmpty == true ? done!.botId : _lastBotId))
        : null;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final hideDockForKeyboard =
        keyboardOpen &&
        (_replyFocused ||
            _addressFocus.hasFocus ||
            _findFocus.hasFocus ||
            (widget.person && !s.botActive));

    final scaffold = Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 56,
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: HeaderIconButton(
              key: const Key('appBrowserClose'),
              tooltip: widget.fromPanel ? l10n.liveMinimize : l10n.close,
              icon: widget.fromPanel ? LucideIcons.minimize2 : LucideIcons.x,
              onPressed: () {
                if (widget.fromPanel) {
                  Analytics.log('live_focus_toggled', {
                    'surface': 'app_browser',
                    'expanded': false,
                  });
                }
                Navigator.of(context).maybePop();
              },
            ),
          ),
        ),
        titleSpacing: 4,
        title: AppBrowserSiteTitle(session: s),
        actions: [
          Center(child: AppBrowserStatusBadge(session: s)),
          const SizedBox(width: 6),
          HeaderIconButton(
            key: const Key('appBrowserQuickMenu'),
            tooltip: 'Browser options',
            icon: LucideIcons.ellipsis,
            onPressed: () => showAppBrowserQuickMenu(
              context,
              ref,
              s,
              _controller,
              onFindInPage: () {
                setState(() => _finding = true);
                Future.microtask(_findFocus.requestFocus);
              },
            ),
          ),
          const SizedBox(width: 12),
        ],
        bottom: s.loading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : null,
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            if (showNavBar)
              LiveBrowserToolbar(
                key: const Key('appBrowserNavBar'),
                backKey: const Key('appBrowserBack'),
                forwardKey: const Key('appBrowserForward'),
                reloadKey: const Key('appBrowserReload'),
                addressKey: const Key('appBrowserAddress'),
                onBack: s.canGoBack ? _controller.back : null,
                onForward: s.canGoForward ? _controller.forward : null,
                onReload: s.url == null ? null : _controller.reload,
                onStopLoading: _controller.stopLoading,
                loading: s.loading,
                addressController: _address,
                addressFocus: _addressFocus,
                onAddressSubmitted: _go,
              ),
            if (_finding)
              Padding(
                key: const Key('appBrowserFindBar'),
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.xs,
                  AppSpace.xs,
                  AppSpace.xs,
                  AppSpace.xs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const Key('appBrowserFindField'),
                        controller: _find,
                        focusNode: _findFocus,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Find in page',
                          isDense: true,
                          prefixIcon: const Icon(LucideIcons.search, size: 17),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (q) => unawaited(_controller.findInPage(q)),
                        onSubmitted: (q) => unawaited(_controller.findInPage(q)),
                      ),
                    ),
                    IconButton(
                      key: const Key('appBrowserFindPrev'),
                      tooltip: 'Previous match',
                      icon: const Icon(LucideIcons.chevronUp, size: 18),
                      onPressed: () => unawaited(
                        _controller.findInPage(_find.text, backwards: true),
                      ),
                    ),
                    IconButton(
                      key: const Key('appBrowserFindNext'),
                      tooltip: 'Next match',
                      icon: const Icon(LucideIcons.chevronDown, size: 18),
                      onPressed: () =>
                          unawaited(_controller.findInPage(_find.text)),
                    ),
                    IconButton(
                      key: const Key('appBrowserFindClose'),
                      tooltip: l10n.close,
                      icon: const Icon(LucideIcons.x, size: 18),
                      onPressed: () {
                        _find.clear();
                        unawaited(_controller.findInPage(''));
                        setState(() => _finding = false);
                      },
                    ),
                  ],
                ),
              ),
            ValueListenableBuilder<({String url, String scheme})?>(
              valueListenable: _controller.blockedExternalLink,
              builder: (context, blocked, _) {
                if (blocked == null) return const SizedBox.shrink();
                return Material(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpace.sm,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        const Icon(LucideIcons.shieldAlert, size: 16),
                        const SizedBox(width: AppSpace.xs),
                        Expanded(
                          child: Text(
                            'Blocked opening external app (${blocked.scheme}://)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                        TextButton(
                          key: const Key('appBrowserOpenBlockedExternal'),
                          onPressed: () async {
                            final uri = Uri.tryParse(blocked.url);
                            _controller.blockedExternalLink.value = null;
                            Analytics.log('app_browser_external_link_blocked', {
                              'action': 'opened_anyway',
                              'system': ?appBrowserSystem,
                            });
                            if (uri != null) {
                              await launchUrl(
                                uri,
                                mode: LaunchMode.externalApplication,
                              );
                            }
                          },
                          child: const Text('Open'),
                        ),
                        IconButton(
                          tooltip: l10n.close,
                          visualDensity: VisualDensity.compact,
                          onPressed: () =>
                              _controller.blockedExternalLink.value = null,
                          icon: const Icon(LucideIcons.x, size: 16),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const AppBrowserPageArea(),
                  // Only show the modal done card when there is no LiveActivityTray to carry it.
                  if (trayBotId == null && done != null)
                    Positioned(
                      left: AppSpace.sm,
                      right: AppSpace.sm,
                      bottom: AppSpace.sm,
                      child: Material(
                        type: MaterialType.transparency,
                        child: AppBrowserDoneCard(
                          botName: done.botName,
                          outcome: outcome,
                          onBackToChat: _backToChat,
                          onStay: _stay,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (trayBotId != null)
              LiveActivityTray(
                botId: trayBotId,
                controlling: held,
                forceRunning: s.botActive,
                surface: 'app_browser',
                layout: widget.fromPanel ? 'focus' : 'compact',
                activeUrlOverride: s.url,
                adjustForKeyboard: false,
                onReplyFocusChanged: (focused) {
                  if (_replyFocused != focused && mounted) {
                    setState(() => _replyFocused = focused);
                  }
                },
                done: done != null && !s.botActive,
                doneFailed: outcome.failed,
                onOpenChat: _backToChat,
                onTakeControl: () {
                  Haptic.tap();
                  _controller.takeOver();
                },
                onStop: () {
                  Haptic.press();
                  _controller.stopBot();
                  unawaited(
                    ref.read(chatControllerProvider(trayBotId).notifier).cancel(),
                  );
                },
              ),
            if (!hideDockForKeyboard)
              AppBrowserControlDock(
                session: s,
                controller: _controller,
                person: widget.person,
                addressOpen: _addressOpen,
                onToggleAddress: () {
                  final next = !_addressOpen;
                  setState(() => _addressOpen = next);
                  Analytics.log('live_control_action', {
                    'surface': 'app_browser',
                    'placement': 'full',
                    'action': 'nav_bar',
                  });
                  if (next) Future.microtask(_addressFocus.requestFocus);
                },
                onFindInPage: s.url != null && s.url != 'about:blank'
                    ? () {
                        setState(() => _finding = true);
                        Future.microtask(_findFocus.requestFocus);
                      }
                    : null,
                onToggleDesktop: () => unawaited(_toggleDesktop(s)),
                desktopModeOn: desktopOn,
                onAllowSite: _allowSite,
                onStop: () {
                  _controller.stopBot();
                  if (trayBotId != null) {
                    unawaited(
                      ref
                          .read(chatControllerProvider(trayBotId).notifier)
                          .cancel(),
                    );
                  }
                },
              ),
          ],
        ),
      ),
    );
    if (!widget.fromPanel) return scaffold;
    return Focus(
      autofocus: true,
      skipTraversal: true,
      onKeyEvent: (_, e) {
        if (e is! KeyDownEvent || e.logicalKey != LogicalKeyboardKey.escape) {
          return KeyEventResult.ignored;
        }
        final focused = FocusManager.instance.primaryFocus?.context;
        if (focused != null &&
            (focused.widget is EditableText ||
                focused.findAncestorWidgetOfExactType<EditableText>() !=
                    null)) {
          return KeyEventResult.ignored;
        }
        Analytics.log('live_focus_toggled', {
          'surface': 'app_browser',
          'expanded': false,
        });
        Navigator.of(context).maybePop();
        return KeyEventResult.handled;
      },
      child: scaffold,
    );
  }
}
