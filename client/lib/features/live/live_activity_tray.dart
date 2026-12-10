import 'dart:async';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';
import '../../core/tool_label.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/tool_words.dart';
import '../chat/chat_controller.dart';

/// Compact display URL (e.g. `stripe.com/login`) from a raw http(s) URL string.
String? formatCompactUrl(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  final uri = Uri.tryParse(raw.trim());
  if (uri == null || uri.host.isEmpty) return null;
  final host = uri.host.replaceFirst(RegExp(r'^www\.'), '');
  final path = uri.path.replaceFirst(RegExp(r'/$'), '');
  if (path.isEmpty) return host;
  final combined = '$host$path';
  return combined.length > 42 ? '${combined.substring(0, 41)}…' : combined;
}

/// Scans [entries] in reverse for the most recent browser navigation URL.
String? extractLiveUrl(List<ChatEntry> entries) {
  for (var i = entries.length - 1; i >= 0; i--) {
    final e = entries[i];
    if (e is! ToolEntry) continue;
    final raw = e.args['url'];
    if (raw is String && raw.isNotEmpty) {
      final formatted = formatCompactUrl(raw);
      if (formatted != null) return formatted;
    }
  }
  return null;
}

/// Concise, human-readable narration for a currently running [ToolEntry].
String describeLiveToolStep(AppLocalizations l10n, ToolEntry entry) {
  final tool = entry.tool;
  if (tool == 'browser.open' || tool == 'browser.navigate') {
    final url = formatCompactUrl(entry.args['url'] as String?);
    if (url != null) return l10n.liveTrayOpening(url);
  }
  if (tool == 'browser.click') {
    final target =
        (entry.args['text'] ??
                entry.args['label'] ??
                entry.args['selector'] ??
                entry.args['ref'])
            ?.toString()
            .trim();
    if (target != null && target.isNotEmpty) {
      final short = target.length > 28 ? '${target.substring(0, 27)}…' : target;
      return l10n.liveTrayClicking(short);
    }
  }
  if (tool == 'browser.type' || tool == 'browser.fill') {
    return l10n.liveTrayTyping;
  }
  if (tool == 'browser.read' ||
      tool == 'browser.snapshot' ||
      tool == 'browser.screenshot') {
    return l10n.liveTrayReadingPage;
  }
  if (tool == 'browser.press') {
    final key = entry.args['key']?.toString().trim();
    if (key != null && key.isNotEmpty) return l10n.liveTrayPressing(key);
  }
  if (tool.startsWith('desktop.')) {
    return l10n.liveTrayUsingDesktop;
  }
  if (tool.startsWith('computer.request_takeover')) {
    return l10n.activityWaitingForScreen;
  }
  // Built-in tools (computer.*, shell.*, files.*, web.*, memory.*, etc.) use everyday words
  // rather than raw dotted tool names like "computer.request_takeover" (Linux build 138 U10).
  final friendly = toolWords(l10n, tool, entry.args).doing.trim();
  if (friendly.isNotEmpty && !friendly.contains('.')) {
    return friendly;
  }
  return toolLabel(tool);
}

ToolEntry? _runningTool(List<ChatEntry> entries) {
  for (var i = entries.length - 1; i >= 0; i--) {
    final e = entries[i];
    if (e is ToolEntry && e.status == ToolStatus.running) return e;
  }
  return null;
}

List<MessageEntry> _recentMessages(List<ChatEntry> entries, {int limit = 5}) {
  final msgs = <MessageEntry>[];
  for (var i = entries.length - 1; i >= 0 && msgs.length < limit; i--) {
    final e = entries[i];
    if (e is MessageEntry && e.text.trim().isNotEmpty) {
      msgs.add(e);
    }
  }
  return msgs.reversed.toList(growable: false);
}

/// Collapsible real-time activity, blockers, and quick-chat tray shared by both
/// [LiveViewScreen] (VM computer) and [AppBrowserScreen] (in-app browser) whenever
/// Chat isn't shown side-by-side (phones, narrow windows, and Desktop Focus Mode).
class LiveActivityTray extends ConsumerStatefulWidget {
  const LiveActivityTray({
    super.key,
    required this.botId,
    this.computerId,
    required this.controlling,
    required this.onTakeControl,
    this.initiallyExpanded = false,
    this.showTakeoverStrip = true,
    this.surface = 'vm_live',
    this.layout = 'compact',
    this.onStop,
    this.forceRunning = false,
    this.activeUrlOverride,
    this.statusOverride,
    this.done = false,
    this.doneFailed = false,
    this.onOpenChat,
    this.onSizeChanged,
    this.adjustForKeyboard = true,
    this.onReplyFocusChanged,
  });

  final String botId;
  final String? computerId;
  final bool controlling;
  final VoidCallback onTakeControl;
  final bool initiallyExpanded;
  final bool showTakeoverStrip;

  /// Analytics surface tag: `'vm_live'` or `'app_browser'`.
  final String surface;

  /// Analytics layout tag: `'compact'` or `'focus'`.
  final String layout;

  /// Custom stop handler (defaults to cancelling the bot's chat run).
  final VoidCallback? onStop;

  /// Treats the bot as actively running even if the chat controller hasn't synced yet
  /// (e.g. an active in-app browser session).
  final bool forceRunning;

  /// Optional live URL (used by the In-App Browser where `session.url` is authoritative).
  final String? activeUrlOverride;

  /// Optional status line override (e.g. paused while you interact).
  final String? statusOverride;

  /// True right after the bot finishes a watched browser task.
  final bool done;
  final bool doneFailed;

  /// Optional shortcut to return to the full chat (shown when [done]).
  final VoidCallback? onOpenChat;

  /// Notifies host layouts (e.g. Linux/Windows native overlay sync) when height changes.
  final VoidCallback? onSizeChanged;

  /// Adds bottom padding equal to `viewInsets.bottom` while typing in the quick-reply field.
  /// Set to false when the enclosing [Scaffold] already has `resizeToAvoidBottomInset: true`
  /// (such as [AppBrowserScreen]) so keyboard inset isn't applied twice.
  final bool adjustForKeyboard;

  /// Called when the quick-reply text field gains or loses focus.
  final ValueChanged<bool>? onReplyFocusChanged;

  @override
  ConsumerState<LiveActivityTray> createState() => _LiveActivityTrayState();
}

class _LiveActivityTrayState extends ConsumerState<LiveActivityTray> {
  late bool _expanded = widget.initiallyExpanded;
  final _replyController = TextEditingController();
  final _replyFocus = FocusNode();
  final _scrollController = ScrollController();
  String? _decidingApprovalId;
  String? _seenMessageId;
  bool _hasUnread = false;

  @override
  void initState() {
    super.initState();
    _ensureHydrated(widget.botId);
    _replyFocus.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(covariant LiveActivityTray oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.botId != widget.botId) {
      _seenMessageId = null;
      _hasUnread = false;
      _ensureHydrated(widget.botId);
    }
  }

  @override
  void dispose() {
    _replyFocus
      ..removeListener(_onFocusChanged)
      ..dispose();
    _replyController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (mounted) {
      setState(() {});
      widget.onReplyFocusChanged?.call(_replyFocus.hasFocus);
      widget.onSizeChanged?.call();
    }
  }

  void _ensureHydrated(String botId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final chat = ref.read(chatControllerProvider(botId));
      if (chat.conversationId == null &&
          chat.entries.isEmpty &&
          !chat.loading) {
        unawaited(ref.read(chatControllerProvider(botId).notifier).open(null));
      }
    });
  }

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      if (_expanded) _hasUnread = false;
    });
    Analytics.log('live_tray_toggled', {
      'expanded': _expanded,
      'surface': widget.surface,
      'layout': widget.layout,
    });
    if (_expanded) _scrollToBottom();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onSizeChanged?.call();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _sendReply() async {
    final text = _replyController.text.trim();
    if (text.isEmpty) return;
    _replyController.clear();
    Analytics.log('live_tray_action', {
      'action': 'reply',
      'surface': widget.surface,
    });
    await runGuarded(
      context,
      () => ref.read(chatControllerProvider(widget.botId).notifier).send(text),
    );
    _scrollToBottom();
  }

  Future<void> _stopRun() async {
    Analytics.log('live_tray_action', {
      'action': 'stop',
      'surface': widget.surface,
    });
    if (widget.onStop != null) {
      widget.onStop!();
      return;
    }
    await runGuarded(
      context,
      () => ref.read(chatControllerProvider(widget.botId).notifier).cancel(),
    );
  }

  Future<void> _decideApproval(
    Approval approval, {
    required bool approve,
  }) async {
    if (_decidingApprovalId != null) return;
    setState(() => _decidingApprovalId = approval.id);
    Analytics.log('live_tray_action', {
      'action': approve ? 'approve' : 'deny',
      'surface': widget.surface,
    });
    try {
      await runGuarded(
        context,
        () => ref
            .read(backendProvider)
            .decideApproval(approval.id, approve: approve),
      );
      ref.invalidate(approvalsProvider);
    } finally {
      if (mounted) setState(() => _decidingApprovalId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final appColors = context.appColors;

    final bot = ref.watch(botProvider(widget.botId));
    final chat = ref.watch(chatControllerProvider(widget.botId));
    final approvals = (ref.watch(approvalsProvider).value ?? const <Approval>[])
        .where((a) => a.botId == widget.botId)
        .toList(growable: false);
    final takeovers =
        widget.controlling ||
            !widget.showTakeoverStrip ||
            widget.computerId == null
        ? const <TakeoverRequest>[]
        : (ref.watch(takeoversProvider).value ?? const <TakeoverRequest>[])
              .where(
                (t) =>
                    t.computerId == widget.computerId ||
                    t.botId == widget.botId,
              )
              .toList(growable: false);

    final running = widget.forceRunning || chat.running || chat.sending;
    final activeTool = _runningTool(chat.entries);
    final activeUrl =
        formatCompactUrl(widget.activeUrlOverride) ??
        extractLiveUrl(chat.entries);
    final recent = _recentMessages(chat.entries, limit: 5);
    final latestMessage = recent.isNotEmpty ? recent.last : null;

    // Track new bot replies arriving while collapsed so we can show a subtle unread dot.
    final latestBotMsg = latestMessage != null && latestMessage.role != 'user'
        ? latestMessage
        : null;
    if (latestBotMsg != null && latestBotMsg.id != _seenMessageId) {
      if (_seenMessageId != null && !_expanded) {
        _hasUnread = true;
      }
      _seenMessageId = latestBotMsg.id;
      if (_expanded) _scrollToBottom();
    }

    final botName = bot?.name ?? l10n.liveView;
    final hasBlocker = approvals.isNotEmpty || takeovers.isNotEmpty;
    final dotColor = hasBlocker
        ? appColors.warning
        : widget.done && !running
        ? (widget.doneFailed ? appColors.negative : appColors.positive)
        : running
        ? appColors.working
        : appColors.idle;

    final primaryLine =
        widget.statusOverride ??
        (activeTool != null
            ? describeLiveToolStep(l10n, activeTool)
            : running
            ? l10n.liveTrayThinking
            : latestMessage != null
            ? latestMessage.text.replaceAll(RegExp(r'\s+'), ' ').trim()
            : l10n.liveTrayNoMessages);

    final secondaryLine = widget.done && !running
        ? (widget.doneFailed
              ? l10n.appBrowserDoneFailed(botName)
              : l10n.appBrowserDone(botName))
        : (activeUrl ??
              (!running && latestBotMsg != null
                  ? l10n.liveTrayWaitingForYou
                  : null));
    final keyboardInset = widget.adjustForKeyboard && _replyFocus.hasFocus
        ? MediaQuery.viewInsetsOf(context).bottom
        : 0.0;
    final maxDrawerHeight = math.min(
      260.0,
      MediaQuery.sizeOf(context).height * 0.36,
    );

    return AnimatedPadding(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: Material(
        key: const Key('liveActivityTray'),
        color: scheme.surfaceContainerLow,
        shape: Border(top: BorderSide(color: appColors.hairline)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Inline approval blocker (always visible so the person can unblock in 1 tap).
            if (approvals.isNotEmpty)
              _InlineApprovalStrip(
                approval: approvals.first,
                busy: _decidingApprovalId == approvals.first.id,
                onApprove: () =>
                    _decideApproval(approvals.first, approve: true),
                onDeny: () => _decideApproval(approvals.first, approve: false),
              ),
            // Inline takeover blocker when the bot needs the person to sign in / solve a step.
            if (approvals.isEmpty && takeovers.isNotEmpty)
              _InlineTakeoverStrip(
                takeover: takeovers.first,
                onTakeControl: () {
                  Analytics.log('live_tray_action', {
                    'action': 'take_control',
                    'surface': widget.surface,
                  });
                  widget.onTakeControl();
                },
              ),
            // Collapsed header bar (always visible, tappable to expand/collapse).
            InkWell(
              key: const Key('liveTrayToggle'),
              onTap: _toggle,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpace.sm,
                  8,
                  AppSpace.xs,
                  8,
                ),
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        BotAvatar(
                          name: botName,
                          avatar: bot?.avatarUrl,
                          size: 28,
                          animate: false,
                        ),
                        PositionedDirectional(
                          end: -1,
                          bottom: -1,
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: dotColor,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: scheme.surfaceContainerLow,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              if (running && widget.statusOverride == null) ...[
                                SizedBox.square(
                                  dimension: 11,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1.8,
                                    color: appColors.working,
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ],
                              Expanded(
                                child: Text(
                                  primaryLine,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: text.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (secondaryLine != null) ...[
                            const SizedBox(height: 1),
                            Row(
                              children: [
                                if (widget.done && !running) ...[
                                  Icon(
                                    widget.doneFailed
                                        ? LucideIcons.circleAlert
                                        : LucideIcons.check,
                                    size: 11,
                                    color: widget.doneFailed
                                        ? appColors.negative
                                        : appColors.positive,
                                  ),
                                  const SizedBox(width: 4),
                                ] else if (activeUrl != null) ...[
                                  Icon(
                                    LucideIcons.globe,
                                    size: 11,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Expanded(
                                  child: Text(
                                    secondaryLine,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: text.labelSmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (running) ...[
                      const SizedBox(width: AppSpace.xxs),
                      FilledButton.tonal(
                        key: const Key('liveTrayStop'),
                        onPressed: _stopRun,
                        style: FilledButton.styleFrom(
                          backgroundColor: appColors.negative.withValues(
                            alpha: 0.16,
                          ),
                          foregroundColor: appColors.negative,
                          visualDensity: VisualDensity.compact,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          minimumSize: const Size(0, 30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(LucideIcons.square, size: 11),
                            const SizedBox(width: 4),
                            Text(l10n.liveTrayStop),
                          ],
                        ),
                      ),
                    ] else if (widget.done && widget.onOpenChat != null) ...[
                      const SizedBox(width: AppSpace.xxs),
                      FilledButton.tonalIcon(
                        key: const Key('liveTrayOpenChat'),
                        onPressed: () {
                          Analytics.log('live_tray_action', {
                            'action': 'open_chat',
                            'surface': widget.surface,
                          });
                          widget.onOpenChat!();
                        },
                        style: FilledButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          minimumSize: const Size(0, 30),
                        ),
                        icon: const Icon(LucideIcons.messageCircle, size: 13),
                        label: Text(l10n.appBrowserBackToChat),
                      ),
                    ],
                    const SizedBox(width: 4),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            _expanded
                                ? LucideIcons.chevronDown
                                : LucideIcons.chevronUp,
                            size: 18,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        if (_hasUnread && !_expanded)
                          PositionedDirectional(
                            end: 4,
                            top: 4,
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Expandable recent messages + quick-reply composer.
            AnimatedSize(
              duration: AppMotion.of(context, AppMotion.fast),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: !_expanded
                  ? const SizedBox(width: double.infinity)
                  : ConstrainedBox(
                      key: const Key('liveTrayExpanded'),
                      constraints: BoxConstraints(maxHeight: maxDrawerHeight),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Divider(height: 1, color: appColors.hairline),
                          Flexible(
                            child: recent.isEmpty && activeTool == null
                                ? Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: AppSpace.md,
                                    ),
                                    child: Text(
                                      l10n.liveTrayNoMessages,
                                      style: text.bodySmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  )
                                : ListView.separated(
                                    controller: _scrollController,
                                    shrinkWrap: true,
                                    padding: const EdgeInsets.fromLTRB(
                                      AppSpace.sm,
                                      AppSpace.xs,
                                      AppSpace.sm,
                                      AppSpace.xs,
                                    ),
                                    itemCount:
                                        recent.length +
                                        (activeTool != null ? 1 : 0),
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 6),
                                    itemBuilder: (context, index) {
                                      if (index == recent.length &&
                                          activeTool != null) {
                                        return _LiveStepChip(
                                          label: describeLiveToolStep(
                                            l10n,
                                            activeTool,
                                          ),
                                        );
                                      }
                                      return _CompactMessageBubble(
                                        entry: recent[index],
                                      );
                                    },
                                  ),
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              AppSpace.sm,
                              4,
                              AppSpace.xs,
                              AppSpace.xs,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    key: const Key('liveTrayReplyField'),
                                    controller: _replyController,
                                    focusNode: _replyFocus,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    textInputAction: TextInputAction.send,
                                    onSubmitted: (_) => unawaited(_sendReply()),
                                    style: text.bodySmall,
                                    decoration: InputDecoration(
                                      hintText: l10n.liveTrayReplyHint(botName),
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 8,
                                          ),
                                      filled: true,
                                      fillColor: scheme.surfaceContainerHigh,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.pill,
                                        ),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                IconButton(
                                  key: const Key('liveTrayReplySend'),
                                  visualDensity: VisualDensity.compact,
                                  tooltip: l10n.send,
                                  onPressed: _sendReply,
                                  icon: Icon(
                                    LucideIcons.arrowUp,
                                    size: 18,
                                    color: scheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InlineApprovalStrip extends StatelessWidget {
  const _InlineApprovalStrip({
    required this.approval,
    required this.busy,
    required this.onApprove,
    required this.onDeny,
  });

  final Approval approval;
  final bool busy;
  final VoidCallback onApprove;
  final VoidCallback onDeny;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final accent = context.appColors.warning;
    final label = approval.summary.trim().isNotEmpty
        ? approvalPlainAction(l10n, approval.summary, approval.toolName, approval.argsRedacted) ?? approval.summary.trim()
        : toolLabel(approval.toolName);

    return Container(
      key: const Key('liveTrayApprovalBanner'),
      width: double.infinity,
      color: accent.withValues(alpha: 0.14),
      padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.sm, 6, AppSpace.xs, 6),
      child: Row(
        children: [
          Icon(LucideIcons.shieldAlert, size: 15, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 6),
          TextButton(
            key: const Key('liveTrayDeny'),
            onPressed: busy ? null : onDeny,
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: const Size(0, 28),
            ),
            child: Text(l10n.deny),
          ),
          const SizedBox(width: 4),
          FilledButton.tonal(
            key: const Key('liveTrayApprove'),
            onPressed: busy ? null : onApprove,
            style: FilledButton.styleFrom(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: const Size(0, 28),
            ),
            child: Text(l10n.approve),
          ),
        ],
      ),
    );
  }
}

class _InlineTakeoverStrip extends StatelessWidget {
  const _InlineTakeoverStrip({
    required this.takeover,
    required this.onTakeControl,
  });

  final TakeoverRequest takeover;
  final VoidCallback onTakeControl;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final accent = context.appColors.warning;

    return Container(
      key: const Key('liveTrayTakeoverBanner'),
      width: double.infinity,
      color: accent.withValues(alpha: 0.14),
      padding: const EdgeInsetsDirectional.fromSTEB(AppSpace.sm, 6, AppSpace.xs, 6),
      child: Row(
        children: [
          Icon(LucideIcons.hand, size: 15, color: accent),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              takeover.reason.trim().isNotEmpty
                  ? takeover.reason.trim()
                  : l10n.takeControl,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.labelMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(width: 6),
          FilledButton.tonal(
            key: const Key('liveTrayTakeControl'),
            onPressed: onTakeControl,
            style: FilledButton.styleFrom(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: const Size(0, 28),
            ),
            child: Text(l10n.takeControl),
          ),
        ],
      ),
    );
  }
}

class _CompactMessageBubble extends StatelessWidget {
  const _CompactMessageBubble({required this.entry});

  final MessageEntry entry;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final isUser = entry.role == 'user';

    return Align(
      alignment: isUser ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: isUser
                ? scheme.primaryContainer
                : scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Text(
              entry.text.trim(),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: text.bodySmall?.copyWith(
                color: isUser ? scheme.onPrimaryContainer : scheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LiveStepChip extends StatelessWidget {
  const _LiveStepChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final appColors = context.appColors;

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appColors.working.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: 10,
                child: CircularProgressIndicator(
                  strokeWidth: 1.6,
                  color: appColors.working,
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.labelSmall?.copyWith(color: scheme.onSurface),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Translucent 1-line floating pill for landscape immersive live view. Appears while the bot is
/// actively running or blocked on an approval/takeover; tapping opens the full tray in a sheet.
class LiveActivityImmersivePill extends ConsumerWidget {
  const LiveActivityImmersivePill({
    super.key,
    required this.botId,
    this.computerId,
    required this.controlling,
    required this.onTakeControl,
    this.surface = 'vm_live',
  });

  final String botId;
  final String? computerId;
  final bool controlling;
  final VoidCallback onTakeControl;
  final String surface;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final appColors = context.appColors;
    final chat = ref.watch(chatControllerProvider(botId));
    final approvals = (ref.watch(approvalsProvider).value ?? const <Approval>[])
        .where((a) => a.botId == botId)
        .toList(growable: false);
    final running = chat.running || chat.sending;
    final activeTool = _runningTool(chat.entries);

    if (!running && approvals.isEmpty) return const SizedBox.shrink();

    final label = approvals.isNotEmpty
        ? (approvals.first.summary.trim().isNotEmpty
              ? approvalPlainAction(l10n, approvals.first.summary, approvals.first.toolName, approvals.first.argsRedacted) ??
                    approvals.first.summary.trim()
              : toolLabel(approvals.first.toolName))
        : activeTool != null
        ? describeLiveToolStep(l10n, activeTool)
        : l10n.liveTrayThinking;

    final accent = approvals.isNotEmpty ? appColors.warning : appColors.working;

    return Material(
      key: const Key('liveActivityImmersivePill'),
      color: Colors.black.withValues(alpha: 0.72),
      shape: const StadiumBorder(side: BorderSide(color: Colors.white24)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (_) => SafeArea(
              child: LiveActivityTray(
                botId: botId,
                computerId: computerId,
                controlling: controlling,
                surface: surface,
                onTakeControl: () {
                  Navigator.of(context).pop();
                  onTakeControl();
                },
                initiallyExpanded: true,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 260),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                LucideIcons.chevronUp,
                size: 14,
                color: Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
