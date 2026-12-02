import 'dart:async';

import 'package:flutter/services.dart';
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

/// Shared state and actions for server reachability across the app.
///
/// Owned by [ServerReachabilityBar] at the root and exposed via [ServerReachabilityScope] so
/// wide-screen shells can dock the status into their sidebar or rail without duplicating polling
/// or recovery logic. When no descendant host is mounted (phone layout, sign-in, full-screen
/// routes), [ServerReachabilityBar] falls back to its slim top banner automatically.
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
  bool _recovered = false;
  int _hosts = 0;
  bool _disposed = false;

  Reachability get reachability => _reachability;
  bool get checking => _checking;
  bool get dockerDown => _dockerDown;

  /// Briefly true (~2 s) right after recovering from an unreachable state, so hosted cards and
  /// banners can show a green "Back online" confirmation before collapsing smoothly.
  bool get recovered => _recovered;

  bool get visible => _reachability != Reachability.ok || _recovered;
  bool get isHosted => _hosts > 0;
  bool get isCasamaCloud => _checkCloud();

  Future<void> checkNow() => _checkNow();
  Future<void> openDocker() => _openDocker();

  void openStatus() => openWebLink(remoteUri('status', 'https://status.casama.ai'));

  void addHost() {
    _hosts++;
    _notifySoon();
  }

  void removeHost() {
    if (_hosts > 0) _hosts--;
    _notifySoon();
  }

  void _update({
    Reachability? reachability,
    bool? checking,
    bool? dockerDown,
    bool? recovered,
  }) {
    final changed =
        (reachability != null && reachability != _reachability) ||
        (checking != null && checking != _checking) ||
        (dockerDown != null && dockerDown != _dockerDown) ||
        (recovered != null && recovered != _recovered);
    if (!changed) return;
    if (reachability != null) _reachability = reachability;
    if (checking != null) _checking = checking;
    if (dockerDown != null) _dockerDown = dockerDown;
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

/// Root reachability controller and fallback top banner (D-296).
///
/// Polls every few seconds while the server doesn't answer, checks whether local Docker stopped,
/// refreshes providers on recovery, and shows a slim top bar whenever no sidebar or rail host is
/// mounted (mobile layout, sign-in, full-screen views).
class ServerReachabilityBar extends ConsumerStatefulWidget {
  const ServerReachabilityBar({super.key, required this.child});

  /// How long the green "Back online" confirmation lingers before collapsing.
  static const recoveredDuration = Duration(seconds: 2);

  final Widget child;

  @override
  ConsumerState<ServerReachabilityBar> createState() => _ServerReachabilityBarState();
}

class _ServerReachabilityBarState extends ConsumerState<ServerReachabilityBar> {
  static const _every = Duration(seconds: 10);

  late final ServerReachabilityController _controller;
  Timer? _timer;
  Timer? _recoveredTimer;
  AppLifecycleListener? _lifecycle;
  Reachability _last = serverReachability.value;

  @override
  void initState() {
    super.initState();
    _controller = ServerReachabilityController(
      onCheckNow: _check,
      onOpenDocker: _openDocker,
      isCasamaCloud: () => Uri.tryParse(ref.read(backendProvider).apiUrl)?.host == 'api.casama.ai',
    );
    serverReachability.addListener(_changed);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (serverReachability.value != Reachability.ok) unawaited(_check());
      },
    );
    _changed();
  }

  @override
  void dispose() {
    serverReachability.removeListener(_changed);
    _lifecycle?.dispose();
    _timer?.cancel();
    _recoveredTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _changed() {
    final now = serverReachability.value;
    final back = _last != Reachability.ok && now == Reachability.ok;
    _last = now;
    if (now == Reachability.ok) {
      _timer?.cancel();
      _timer = null;
      _recoveredTimer?.cancel();
      if (back) {
        _controller._update(reachability: now, dockerDown: false, recovered: true);
        _recoveredTimer = Timer(ServerReachabilityBar.recoveredDuration, () {
          if (mounted) _controller._update(recovered: false);
        });
      } else {
        _controller._update(reachability: now, dockerDown: false, recovered: false);
      }
    } else {
      _recoveredTimer?.cancel();
      _recoveredTimer = null;
      _controller._update(reachability: now, recovered: false);
      _timer ??= Timer.periodic(_every, (_) => unawaited(_check()));
      unawaited(_lookAtDocker());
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

  Future<void> _lookAtDocker() async {
    final down = await checkLocalDocker(ref.read(backendProvider).apiUrl);
    if (mounted && serverReachability.value != Reachability.ok) {
      _controller._update(dockerDown: down);
    }
  }

  Future<void> _check() async {
    if (_controller.checking) return;
    _controller._update(checking: true);
    try {
      await checkServer(ref.read(backendProvider).apiUrl);
      if (serverReachability.value != Reachability.ok) await _lookAtDocker();
    } finally {
      if (mounted) _controller._update(checking: false);
    }
  }

  Future<void> _openDocker() async {
    await openDocker();
    await _check();
  }

  @override
  Widget build(BuildContext context) {
    // Watch backendProvider so the Casama Cloud status button stays in sync if the server changes.
    final isCloud = Uri.tryParse(ref.watch(backendProvider).apiUrl)?.host == 'api.casama.ai';
    return ServerReachabilityScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final showTopBar = _controller.visible && !_controller.isHosted;
          // The same two children always, so the app below is never rebuilt from scratch when the
          // bar comes and goes; only the top padding moves from the app to the bar.
          return Column(
            children: [
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: !showTopBar
                    ? const SizedBox(width: double.infinity)
                    : _TopReachabilityBanner(controller: _controller, isCloud: isCloud),
              ),
              Expanded(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: showTopBar,
                  child: widget.child,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TopReachabilityBanner extends StatelessWidget {
  const _TopReachabilityBanner({required this.controller, required this.isCloud});

  final ServerReachabilityController controller;
  final bool isCloud;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final appColors = context.appColors;

    if (controller.reachability == Reachability.ok && controller.recovered) {
      final bg = appColors.positive;
      final bgBrightness = ThemeData.estimateBrightnessForColor(bg);
      final fg = bgBrightness == Brightness.light ? Colors.black87 : Colors.white;
      final statusBarStyle = SystemUiOverlayStyle(
        statusBarBrightness: bgBrightness,
        statusBarIconBrightness: bgBrightness == Brightness.light ? Brightness.dark : Brightness.light,
      );
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: statusBarStyle,
        child: Material(
          key: const Key('serverReachabilityRecoveredBar'),
          color: bg,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.xs),
              child: Row(
                children: [
                  Icon(LucideIcons.check, size: 16, color: fg),
                  const SizedBox(width: AppSpace.xs),
                  Expanded(
                    child: Text(
                      l10n.reachabilityBackOnline,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(color: fg, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final state = controller.reachability;
    final barBrightness = ThemeData.estimateBrightnessForColor(scheme.inverseSurface);
    final statusBarStyle = SystemUiOverlayStyle(
      statusBarBrightness: barBrightness,
      statusBarIconBrightness: barBrightness == Brightness.light ? Brightness.dark : Brightness.light,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: statusBarStyle,
      child: Material(
        key: const Key('serverReachabilityBar'),
        color: scheme.inverseSurface,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.xxs, AppSpace.xs, AppSpace.xxs),
            child: Row(
              children: [
                Icon(
                  state == Reachability.serverOffline || controller.dockerDown
                      ? LucideIcons.serverOff
                      : LucideIcons.wifiOff,
                  size: 18,
                  color: scheme.onInverseSurface,
                ),
                const SizedBox(width: AppSpace.sm),
                Expanded(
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
                    style: TextButton.styleFrom(foregroundColor: scheme.inversePrimary),
                    child: Text(l10n.serviceStatus),
                  ),
                if (controller.dockerDown && canOpenDocker())
                  TextButton(
                    key: const Key('serverReachabilityOpenDocker'),
                    onPressed: controller.checking ? null : controller.openDocker,
                    style: TextButton.styleFrom(foregroundColor: scheme.inversePrimary),
                    child: Text(l10n.setupDockerOpen),
                  ),
                TextButton(
                  key: const Key('serverReachabilityRetry'),
                  onPressed: controller.checking ? null : controller.checkNow,
                  style: TextButton.styleFrom(foregroundColor: scheme.inversePrimary),
                  child: controller.checking
                      ? SizedBox.square(
                          dimension: 16,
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
    );
  }
}

/// Mixin that registers a docked reachability widget with [ServerReachabilityScope] so the root
/// top banner steps aside while the sidebar or rail hosts the status.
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
        padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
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
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => _ReachabilityPopoverDialog(controller: controller),
    );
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

class _ReachabilityPopoverDialog extends StatefulWidget {
  const _ReachabilityPopoverDialog({required this.controller});

  final ServerReachabilityController controller;

  @override
  State<_ReachabilityPopoverDialog> createState() => _ReachabilityPopoverDialogState();
}

class _ReachabilityPopoverDialogState extends State<_ReachabilityPopoverDialog> {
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

        return Dialog(
          key: const Key('serverReachabilityRailPopover'),
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.card)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Padding(
              padding: const EdgeInsets.all(AppSpace.md),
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
            ),
          ),
        );
      },
    );
  }
}
