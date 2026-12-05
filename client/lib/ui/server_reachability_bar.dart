import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../core/link_browser.dart';
import '../core/providers.dart';
import '../core/remote_content.dart';
import '../core/server_reachability.dart';
import '../features/selfhost/local_docker.dart';
import '../features/settings/about_you_screen.dart' show aboutYouProvider, userFactsProvider;
import '../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'motion.dart';

/// Shared state and actions for server reachability across the app.
///
/// Owned by [ServerReachabilityBar] at the root and exposed via [ServerReachabilityScope] so
/// wide-screen shells can dock the status into their sidebar or rail, and compact/mobile screens
/// can render it inline inside [ShellHeader] (Telegram/WhatsApp style) without shifting layout.
/// When no descendant host is mounted (sign-in, bare full-screen routes), [ServerReachabilityBar]
/// falls back to a floating pill overlay that still never shifts the viewport.
class ServerReachabilityController extends ChangeNotifier {
  ServerReachabilityController({
    required Future<void> Function() onCheckNow,
    required Future<void> Function() onOpenDocker,
    required bool Function() isCasamaCloud,
  }) : _checkNow = onCheckNow,
       _openDocker = onOpenDocker,
       _checkCloud = isCasamaCloud;

  final Future<void> Function() _checkNow;
  final Future<void> Function() _openDocker;
  final bool Function() _checkCloud;

  Reachability _reachability = serverReachability.value;
  bool _checking = false;
  bool _dockerDown = false;
  bool _revealed = serverReachability.value != Reachability.ok;
  bool _recovered = false;
  int _sidebarHosts = 0;
  int _headerHosts = 0;
  bool _disposed = false;

  Reachability get reachability => _reachability;
  bool get checking => _checking;
  bool get dockerDown => _dockerDown;

  /// True once an outage has outlasted the silent grace window (or was already offline on mount).
  bool get revealed => _revealed;

  /// Briefly true (~2 s) right after recovering from a visible outage, so hosted cards, headers,
  /// and pills can show a green "Back online" confirmation before clearing smoothly.
  bool get recovered => _recovered;

  bool get visible => (_reachability != Reachability.ok && _revealed) || _recovered;

  /// True when a desktop sidebar card or tablet rail button is hosting the status.
  bool get isSidebarHosted => _sidebarHosts > 0;

  /// True when a [ShellHeader] is mounted and able to show inline mobile reachability status.
  bool get isHeaderHosted => _headerHosts > 0;

  /// True when any descendant host (sidebar, rail, or [ShellHeader]) owns the status UI.
  bool get isHosted => _sidebarHosts > 0 || _headerHosts > 0;

  bool get isCasamaCloud => _checkCloud();

  Future<void> checkNow() => _checkNow();
  Future<void> openDocker() => _openDocker();

  void openStatus() => openWebLink(remoteUri('status', 'https://status.casama.ai'));

  void addHost() {
    _sidebarHosts++;
    _notifySoon();
  }

  void removeHost() {
    if (_sidebarHosts > 0) _sidebarHosts--;
    _notifySoon();
  }

  void addHeaderHost() {
    _headerHosts++;
    _notifySoon();
  }

  void removeHeaderHost() {
    if (_headerHosts > 0) _headerHosts--;
    _notifySoon();
  }

  void _update({
    Reachability? reachability,
    bool? checking,
    bool? dockerDown,
    bool? revealed,
    bool? recovered,
  }) {
    final changed =
        (reachability != null && reachability != _reachability) ||
        (checking != null && checking != _checking) ||
        (dockerDown != null && dockerDown != _dockerDown) ||
        (revealed != null && revealed != _revealed) ||
        (recovered != null && recovered != _recovered);
    if (!changed) return;
    if (reachability != null) _reachability = reachability;
    if (checking != null) _checking = checking;
    if (dockerDown != null) _dockerDown = dockerDown;
    if (revealed != null) _revealed = revealed;
    if (recovered != null) _recovered = recovered;
    if (!_disposed) notifyListeners();
  }

  void _notifySoon() {
    scheduleMicrotask(() {
      if (!_disposed) notifyListeners();
    });
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Exposes the root [ServerReachabilityController] to descendant shell widgets.
class ServerReachabilityScope extends InheritedNotifier<ServerReachabilityController> {
  const ServerReachabilityScope({
    super.key,
    required ServerReachabilityController controller,
    required super.child,
  }) : super(notifier: controller);

  static ServerReachabilityController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ServerReachabilityScope>()?.notifier;

  static ServerReachabilityController of(BuildContext context) {
    final controller = maybeOf(context);
    assert(controller != null, 'No ServerReachabilityScope found in context');
    return controller!;
  }
}

/// Root reachability controller and zero-layout-shift floating fallback pill (D-296).
///
/// Absorbs brief network blips (stale sockets on resume, Wi-Fi handoffs, short deploys) with a
/// silent retry window ([graceDuration]) before showing any UI. Once revealed, polls with
/// exponential backoff ([backoffDelays]), checks whether local Docker stopped, and refreshes
/// providers on recovery.
class ServerReachabilityBar extends ConsumerStatefulWidget {
  const ServerReachabilityBar({
    super.key,
    required this.child,
    this.graceDuration = defaultGraceDuration,
  });

  /// Silent retry window before surfacing offline UI for a newly unreachable server.
  static const defaultGraceDuration = Duration(seconds: 3);

  /// First silent probe inside the grace window to recover quickly from transient blips.
  static const silentProbeDelay = Duration(milliseconds: 1200);

  /// Exponential backoff delays for ongoing reachability probes once an outage is confirmed.
  static const backoffDelays = [
    Duration(seconds: 2),
    Duration(seconds: 4),
    Duration(seconds: 8),
    Duration(seconds: 15),
    Duration(seconds: 30),
  ];

  /// How long the green "Back online" confirmation lingers before clearing smoothly.
  static const recoveredDuration = Duration(seconds: 2);

  final Widget child;
  final Duration graceDuration;

  @override
  ConsumerState<ServerReachabilityBar> createState() => _ServerReachabilityBarState();
}

class _ServerReachabilityBarState extends ConsumerState<ServerReachabilityBar> {
  late final ServerReachabilityController _controller;
  Timer? _graceTimer;
  Timer? _pollTimer;
  Timer? _recoveredTimer;
  AppLifecycleListener? _lifecycle;
  Reachability _last = serverReachability.value;
  int _backoffStep = 0;

  @override
  void initState() {
    super.initState();
    _controller = ServerReachabilityController(
      onCheckNow: _manualCheck,
      onOpenDocker: _openDocker,
      isCasamaCloud: () => isCasamaCloud(ref.read(backendProvider).apiUrl),
    );
    serverReachability.addListener(_changed);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (serverReachability.value != Reachability.ok) {
          _backoffStep = 0;
          unawaited(_check());
        }
      },
    );
    if (_last != Reachability.ok) {
      // Mounted while already offline: reveal immediately and start backoff polling.
      _controller._update(reachability: _last, revealed: true, recovered: false);
      _schedulePoll();
      unawaited(_lookAtDocker());
    }
  }

  @override
  void dispose() {
    serverReachability.removeListener(_changed);
    _lifecycle?.dispose();
    _graceTimer?.cancel();
    _pollTimer?.cancel();
    _recoveredTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _changed() {
    final now = serverReachability.value;
    final wasOffline = _last != Reachability.ok;
    final back = wasOffline && now == Reachability.ok;
    _last = now;
    if (now == Reachability.ok) {
      _graceTimer?.cancel();
      _graceTimer = null;
      _pollTimer?.cancel();
      _pollTimer = null;
      _backoffStep = 0;
      _recoveredTimer?.cancel();
      final wasVisible = _controller.revealed;
      if (back && wasVisible) {
        _controller._update(
          reachability: now,
          dockerDown: false,
          revealed: false,
          recovered: true,
        );
        _recoveredTimer = Timer(ServerReachabilityBar.recoveredDuration, () {
          if (mounted) _controller._update(recovered: false);
        });
      } else {
        _controller._update(
          reachability: now,
          dockerDown: false,
          revealed: false,
          recovered: false,
        );
      }
    } else {
      _recoveredTimer?.cancel();
      _recoveredTimer = null;
      if (!wasOffline) {
        // Newly unreachable: stay silent during the grace window while probing once quickly.
        _backoffStep = 0;
        if (widget.graceDuration <= Duration.zero) {
          _controller._update(reachability: now, revealed: true, recovered: false);
          _schedulePoll();
        } else {
          _controller._update(reachability: now, revealed: false, recovered: false);
          _graceTimer?.cancel();
          _graceTimer = Timer(widget.graceDuration, () {
            if (!mounted || serverReachability.value == Reachability.ok) return;
            _controller._update(revealed: true);
            if (_pollTimer == null && !_controller.checking) _schedulePoll();
          });
          _pollTimer?.cancel();
          final silentDelay = ServerReachabilityBar.silentProbeDelay < widget.graceDuration
              ? ServerReachabilityBar.silentProbeDelay
              : widget.graceDuration;
          _pollTimer = Timer(silentDelay, () {
            _pollTimer = null;
            if (mounted && serverReachability.value != Reachability.ok) {
              unawaited(_check());
            }
          });
        }
        unawaited(_lookAtDocker());
      } else {
        // Still offline (e.g. unreachable <-> serverOffline): keep existing grace/backoff timers.
        _controller._update(reachability: now, recovered: false);
        unawaited(_lookAtDocker());
      }
    }
    // Back: what's on screen came from the offline cache or failed to load; fetch it again.
    if (back) {
      ref.invalidate(organizationsProvider);
      ref.invalidate(botsProvider);
      // The computer panel beside a chat failed too while the server was away.
      ref.invalidate(computersProvider);
      ref.invalidate(templatesProvider);
      ref.invalidate(credentialsProvider);
      ref.invalidate(aboutYouProvider);
      ref.invalidate(userFactsProvider);
      ref.invalidate(skillsProvider);
      ref.invalidate(integrationsProvider);
      ref.invalidate(secretsProvider);
      ref.invalidate(tasksProvider);
      ref.invalidate(approvalsProvider);
      ref.invalidate(takeoversProvider);
      ref.invalidate(notificationsProvider);
      ref.invalidate(usageTodayProvider);
      ref.invalidate(usageMonthProvider);
    }
  }

  void _schedulePoll() {
    _pollTimer?.cancel();
    final delays = ServerReachabilityBar.backoffDelays;
    final delay = delays[_backoffStep.clamp(0, delays.length - 1)];
    if (_backoffStep < delays.length - 1) _backoffStep++;
    _pollTimer = Timer(delay, () {
      _pollTimer = null;
      if (mounted && serverReachability.value != Reachability.ok) {
        unawaited(_check());
      }
    });
  }

  Future<void> _lookAtDocker() async {
    final down = await checkLocalDocker(ref.read(backendProvider).apiUrl);
    if (mounted && serverReachability.value != Reachability.ok) {
      _controller._update(dockerDown: down);
    }
  }

  Future<void> _manualCheck() async {
    _backoffStep = 0;
    await _check();
  }

  Future<void> _check() async {
    if (_controller.checking) return;
    _pollTimer?.cancel();
    _pollTimer = null;
    _controller._update(checking: true);
    try {
      await probeServer(ref.read(backendProvider).apiUrl);
      if (serverReachability.value != Reachability.ok) await _lookAtDocker();
    } finally {
      if (mounted) {
        _controller._update(checking: false);
        if (serverReachability.value != Reachability.ok) _schedulePoll();
      }
    }
  }

  Future<void> _openDocker() async {
    await openDocker();
    await _manualCheck();
  }

  @override
  Widget build(BuildContext context) {
    // Watch backendProvider so the Casama Cloud status button stays in sync if the server changes.
    final isCloud = isCasamaCloud(ref.watch(backendProvider).apiUrl);
    return ServerReachabilityScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final showFallback = _controller.visible && !_controller.isHosted;
          // Overlaid in a Stack so the app beneath never shifts vertically or toggles top padding.
          return Stack(
            children: [
              widget.child,
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  ignoring: !showFallback,
                  child: SafeArea(
                    bottom: false,
                    child: AnimatedSlide(
                      offset: showFallback ? Offset.zero : const Offset(0, -1.5),
                      duration: AppMotion.of(context, AppMotion.fast),
                      curve: Curves.easeOutCubic,
                      child: AnimatedOpacity(
                        opacity: showFallback ? 1 : 0,
                        duration: AppMotion.of(context, AppMotion.fast),
                        child: showFallback
                            ? _FloatingReachabilityPill(controller: _controller, isCloud: isCloud)
                            : const SizedBox.shrink(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FloatingReachabilityPill extends StatelessWidget {
  const _FloatingReachabilityPill({required this.controller, required this.isCloud});

  final ServerReachabilityController controller;
  final bool isCloud;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final appColors = context.appColors;
    final dark = context.isDark;

    if (controller.reachability == Reachability.ok && controller.recovered) {
      final bg = appColors.positive;
      final bgBrightness = ThemeData.estimateBrightnessForColor(bg);
      final fg = bgBrightness == Brightness.light ? Colors.black87 : Colors.white;
      return Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.xs, AppSpace.sm, 0),
          child: Material(
            key: const Key('serverReachabilityRecoveredBar'),
            color: bg,
            elevation: dark ? 8 : 4,
            shadowColor: Colors.black.withValues(alpha: dark ? 0.45 : 0.18),
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.xs),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.check, size: 15, color: fg),
                  const SizedBox(width: AppSpace.xs),
                  Text(
                    l10n.reachabilityBackOnline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final state = controller.reachability;
    final accent = _accentFor(context, controller);
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.sm, AppSpace.xs, AppSpace.sm, 0),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Material(
            key: const Key('serverReachabilityBar'),
            color: scheme.inverseSurface,
            elevation: dark ? 10 : 6,
            shadowColor: Colors.black.withValues(alpha: dark ? 0.5 : 0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.tile),
              side: BorderSide(color: accent.withValues(alpha: 0.45)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.md, AppSpace.xxs, AppSpace.xs, AppSpace.xxs),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    state == Reachability.serverOffline || controller.dockerDown
                        ? LucideIcons.serverOff
                        : LucideIcons.wifiOff,
                    size: 17,
                    color: accent,
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Flexible(
                    child: Text(
                      controller.dockerDown
                          ? l10n.localDockerStopped
                          : state == Reachability.serverOffline
                          ? l10n.serverOfflineTitle
                          : l10n.cannotReachServer,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onInverseSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // Casama Cloud's public status page (D-304): is it us or them?
                  if (isCloud)
                    TextButton(
                      key: const Key('serverReachabilityStatus'),
                      onPressed: controller.openStatus,
                      style: TextButton.styleFrom(
                        foregroundColor: scheme.inversePrimary,
                        visualDensity: VisualDensity.compact,
                      ),
                      child: Text(l10n.serviceStatus),
                    ),
                  if (controller.dockerDown && canOpenDocker())
                    TextButton(
                      key: const Key('serverReachabilityOpenDocker'),
                      onPressed: controller.checking ? null : controller.openDocker,
                      style: TextButton.styleFrom(
                        foregroundColor: scheme.inversePrimary,
                        visualDensity: VisualDensity.compact,
                      ),
                      child: Text(l10n.setupDockerOpen),
                    ),
                  TextButton(
                    key: const Key('serverReachabilityRetry'),
                    onPressed: controller.checking ? null : controller.checkNow,
                    style: TextButton.styleFrom(
                      foregroundColor: scheme.inversePrimary,
                      visualDensity: VisualDensity.compact,
                    ),
                    child: controller.checking
                        ? SizedBox.square(
                            dimension: 15,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.inversePrimary,
                            ),
                          )
                        : Text(l10n.retry),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Mixin that registers a docked reachability widget with [ServerReachabilityScope] so the root
/// fallback pill steps aside while the sidebar or rail hosts the status.
mixin _ReachabilityHostMixin<T extends StatefulWidget> on State<T> {
  ServerReachabilityController? _hostController;

  ServerReachabilityController? get reachabilityController => _hostController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = ServerReachabilityScope.maybeOf(context);
    if (!identical(next, _hostController)) {
      _hostController?.removeHost();
      _hostController = next;
      _hostController?.addHost();
    }
  }

  @override
  void dispose() {
    _hostController?.removeHost();
    _hostController = null;
    super.dispose();
  }
}

/// Inline Telegram/WhatsApp-style reachability status for [ShellHeader].
///
/// Registers as a header host so the root fallback pill stays hidden on mobile screens that have a
/// [ShellHeader]. When a sidebar or rail is already hosting reachability (tablet/desktop), this
/// renders [fallback] unchanged. When offline on compact/mobile, it morphs the subtitle slot in
/// place inside the fixed-height header and opens a details sheet on tap.
class ServerReachabilityHeaderSlot extends StatefulWidget {
  const ServerReachabilityHeaderSlot({
    super.key,
    required this.fallback,
  });

  final Widget? fallback;

  @override
  State<ServerReachabilityHeaderSlot> createState() => _ServerReachabilityHeaderSlotState();
}

class _ServerReachabilityHeaderSlotState extends State<ServerReachabilityHeaderSlot> {
  ServerReachabilityController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = ServerReachabilityScope.maybeOf(context);
    if (!identical(next, _controller)) {
      _controller?.removeHeaderHost();
      _controller = next;
      _controller?.addHeaderHost();
    }
  }

  @override
  void dispose() {
    _controller?.removeHeaderHost();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    final showInline = c != null && c.visible && !c.isSidebarHosted;
    if (!showInline) {
      return ShowHide(child: widget.fallback);
    }

    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final accent = _accentFor(context, c);
    final isRecovered = c.reachability == Reachability.ok && c.recovered;
    final title = _compactTitle(l10n, c);

    final statusRow = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isRecovered)
          Icon(LucideIcons.check, size: 12, color: accent)
        else if (c.checking)
          SizedBox.square(
            dimension: 10,
            child: CircularProgressIndicator(strokeWidth: 1.6, color: accent),
          )
        else
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
          ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodySmall?.copyWith(
              color: accent,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
        ),
        if (!isRecovered) ...[
          const SizedBox(width: 2),
          Icon(LucideIcons.chevronRightDir, size: 12, color: accent.withValues(alpha: 0.8)),
        ],
      ],
    );

    final Widget content = isRecovered
        ? KeyedSubtree(
            key: const Key('serverReachabilityHeaderRecovered'),
            child: statusRow,
          )
        : Semantics(
            button: true,
            label: title,
            child: InkWell(
              key: const Key('serverReachabilityHeaderStatus'),
              borderRadius: AppRadius.rowAll,
              onTap: () => showServerReachabilityDetails(context, c),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 1),
                child: statusRow,
              ),
            ),
          );

    return ShowHide(child: content);
  }
}

/// Opens the reachability details sheet (mobile) or dialog (tablet/desktop) with Retry, Status,
/// and Open Docker actions. Auto-closes after recovery finishes.
Future<void> showServerReachabilityDetails(
  BuildContext context,
  ServerReachabilityController controller,
) async {
  final compact = AppBreakpoints.of(MediaQuery.sizeOf(context).width) == WindowSize.compact;
  if (compact) {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => _ReachabilityDetailsContent(controller: controller, isSheet: true),
    );
    return;
  }
  await showDialog<void>(
    context: context,
    builder: (_) => _ReachabilityDetailsContent(controller: controller, isSheet: false),
  );
}

Color _accentFor(BuildContext context, ServerReachabilityController c) {
  final colors = context.appColors;
  if (c.reachability == Reachability.ok) return colors.positive;
  if (c.dockerDown || c.reachability == Reachability.serverOffline) return colors.negative;
  return colors.warning;
}

String _compactTitle(AppLocalizations l10n, ServerReachabilityController c) {
  if (c.reachability == Reachability.ok) return l10n.reachabilityBackOnline;
  if (c.checking) return l10n.reachabilityReconnecting;
  if (c.dockerDown) return l10n.reachabilityDockerTitle;
  if (c.reachability == Reachability.serverOffline) return l10n.serverOfflineTitle;
  return l10n.reachabilityOfflineTitle;
}

String _compactHint(AppLocalizations l10n, ServerReachabilityController c) {
  if (c.dockerDown) return l10n.reachabilityDockerHint;
  if (c.reachability == Reachability.serverOffline) return l10n.reachabilityServerOfflineHint;
  return l10n.reachabilityOfflineHint;
}

IconData _statusIcon(ServerReachabilityController c) {
  if (c.reachability == Reachability.ok) return LucideIcons.check;
  if (c.dockerDown || c.reachability == Reachability.serverOffline) return LucideIcons.serverOff;
  return LucideIcons.wifiOff;
}

/// Compact rounded status card docked above the profile/Settings footer in the desktop sidebar.
///
/// Registers itself as a host with [ServerReachabilityScope], so the root top bar hides and chat /
/// live-computer panes never shift vertically when the server goes offline or recovers.
class ServerReachabilitySidebarCard extends StatefulWidget {
  const ServerReachabilitySidebarCard({super.key});

  @override
  State<ServerReachabilitySidebarCard> createState() => _ServerReachabilitySidebarCardState();
}

class _ServerReachabilitySidebarCardState extends State<ServerReachabilitySidebarCard>
    with _ReachabilityHostMixin<ServerReachabilitySidebarCard> {
  @override
  Widget build(BuildContext context) {
    final c = reachabilityController;
    if (c == null) return const SizedBox.shrink();

    return AnimatedSize(
      duration: AppMotion.of(context, AppMotion.fast),
      curve: Curves.easeOutCubic,
      alignment: Alignment.bottomCenter,
      child: !c.visible
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: _SidebarStatusCardBody(controller: c),
            ),
    );
  }
}

class _SidebarStatusCardBody extends StatelessWidget {
  const _SidebarStatusCardBody({required this.controller});

  final ServerReachabilityController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final accent = _accentFor(context, controller);
    final isRecovered = controller.reachability == Reachability.ok && controller.recovered;
    final showOpenDocker = !isRecovered && controller.dockerDown && canOpenDocker();

    return Material(
      key: const Key('serverReachabilitySidebarCard'),
      color: scheme.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.tile),
        side: BorderSide(color: accent.withValues(alpha: 0.38)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 10, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _compactTitle(l10n, controller),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            if (!isRecovered) ...[
              const SizedBox(height: 3),
              Text(
                _compactHint(l10n, controller),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (showOpenDocker)
                    FilledButton.tonal(
                      key: const Key('sidebarReachabilityOpenDocker'),
                      onPressed: controller.checking ? null : controller.openDocker,
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        minimumSize: const Size(0, 30),
                      ),
                      child: Text(l10n.setupDockerOpen),
                    ),
                  FilledButton.tonal(
                    key: const Key('sidebarReachabilityRetry'),
                    onPressed: controller.checking ? null : controller.checkNow,
                    style: FilledButton.styleFrom(
                      visualDensity: VisualDensity.compact,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      minimumSize: const Size(0, 30),
                    ),
                    child: controller.checking
                        ? SizedBox.square(
                            dimension: 13,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.onSecondaryContainer,
                            ),
                          )
                        : Text(l10n.reachabilityRetry),
                  ),
                  if (controller.isCasamaCloud)
                    TextButton(
                      key: const Key('sidebarReachabilityStatus'),
                      onPressed: controller.openStatus,
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        minimumSize: const Size(0, 30),
                      ),
                      child: Text(l10n.serviceStatus),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Compact status icon button docked above the Settings avatar in the medium-screen navigation
/// rail. Shows a tooltip on hover and opens a status popover dialog on tap.
class ServerReachabilityRailIndicator extends StatefulWidget {
  const ServerReachabilityRailIndicator({super.key});

  @override
  State<ServerReachabilityRailIndicator> createState() => _ServerReachabilityRailIndicatorState();
}

class _ServerReachabilityRailIndicatorState extends State<ServerReachabilityRailIndicator>
    with _ReachabilityHostMixin<ServerReachabilityRailIndicator> {
  Future<void> _openPopover(ServerReachabilityController controller) async {
    await showServerReachabilityDetails(context, controller);
  }

  @override
  Widget build(BuildContext context) {
    final c = reachabilityController;
    if (c == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final accent = _accentFor(context, c);
    final title = _compactTitle(l10n, c);

    return AnimatedSize(
      duration: AppMotion.of(context, AppMotion.fast),
      curve: Curves.easeOutCubic,
      alignment: Alignment.bottomCenter,
      child: !c.visible
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Tooltip(
                message: title,
                child: Material(
                  color: accent.withValues(alpha: 0.16),
                  shape: CircleBorder(side: BorderSide(color: accent.withValues(alpha: 0.55))),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    key: const Key('serverReachabilityRailButton'),
                    customBorder: const CircleBorder(),
                    onTap: () => _openPopover(c),
                    child: SizedBox.square(
                      dimension: 38,
                      child: Center(
                        child: c.checking
                            ? SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(strokeWidth: 2, color: accent),
                              )
                            : Icon(_statusIcon(c), size: 18, color: accent),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _ReachabilityDetailsContent extends StatefulWidget {
  const _ReachabilityDetailsContent({required this.controller, required this.isSheet});

  final ServerReachabilityController controller;
  final bool isSheet;

  @override
  State<_ReachabilityDetailsContent> createState() => _ReachabilityDetailsContentState();
}

class _ReachabilityDetailsContentState extends State<_ReachabilityDetailsContent> {
  var _popped = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (!_popped && mounted && !widget.controller.visible) {
      _popped = true;
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final controller = widget.controller;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final accent = _accentFor(context, controller);
        final isOnline = controller.reachability == Reachability.ok;
        final showOpenDocker = !isOnline && controller.dockerDown && canOpenDocker();

        final body = Padding(
          padding: widget.isSheet
              ? const EdgeInsets.fromLTRB(AppSpace.lg, 0, AppSpace.lg, AppSpace.lg)
              : const EdgeInsets.all(AppSpace.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(
                      _compactTitle(l10n, controller),
                      style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  if (!widget.isSheet)
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(LucideIcons.x, size: 18),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                ],
              ),
              if (!isOnline) ...[
                const SizedBox(height: AppSpace.xs),
                Text(
                  _compactHint(l10n, controller),
                  style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpace.md),
                Wrap(
                  spacing: AppSpace.xs,
                  runSpacing: AppSpace.xs,
                  children: [
                    if (showOpenDocker)
                      FilledButton.tonal(
                        key: const Key('railReachabilityOpenDocker'),
                        onPressed: controller.checking ? null : controller.openDocker,
                        child: Text(l10n.setupDockerOpen),
                      ),
                    FilledButton(
                      key: const Key('railReachabilityRetry'),
                      onPressed: controller.checking ? null : controller.checkNow,
                      child: controller.checking
                          ? SizedBox.square(
                              dimension: 15,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: scheme.onPrimary,
                              ),
                            )
                          : Text(l10n.reachabilityRetry),
                    ),
                    if (controller.isCasamaCloud)
                      TextButton(
                        key: const Key('railReachabilityStatus'),
                        onPressed: controller.openStatus,
                        child: Text(l10n.serviceStatus),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );

        if (widget.isSheet) {
          return KeyedSubtree(
            key: const Key('serverReachabilityDetailsSheet'),
            child: body,
          );
        }

        return Dialog(
          key: const Key('serverReachabilityRailPopover'),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: body,
          ),
        );
      },
    );
  }
}
