import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../core/link_browser.dart';
import '../../../core/remote_content.dart';

/// How long a run may stay silent before the chat says it's slow, then that chats are delayed
/// (CHAT-RESILIENCE-PLAN §6, after the 2026-12-11 outage when chats said Thinking for six hours).
const chatSlowAfter = Duration(seconds: 30);
const chatDelayedAfter = Duration(minutes: 3);

/// 0: normal, 1: taking longer than usual, 2: chats are delayed.
int chatDelayStage(DateTime since, DateTime now) {
  final waited = now.difference(since);
  if (waited >= chatDelayedAfter) return 2;
  if (waited >= chatSlowAfter) return 1;
  return 0;
}

/// Opens status.casama.ai from a delay notice.
void openChatStatus(String source) {
  Analytics.log('chat_delay_status_opened', {'source': source});
  openWebLink(remoteUri('status', 'https://status.casama.ai'));
}

/// Rebuilds [builder] when a silent run crosses [chatSlowAfter] and [chatDelayedAfter], and records
/// each stage once (`chat_delay_notice_shown`).
class ChatDelayWatch extends StatefulWidget {
  const ChatDelayWatch({
    super.key,
    required this.since,
    required this.builder,
    this.source = 'chat',
    this.clock = DateTime.now,
  });
  final DateTime since;
  final String source;
  final DateTime Function() clock;
  final Widget Function(BuildContext context, int stage) builder;

  @override
  State<ChatDelayWatch> createState() => _ChatDelayWatchState();
}

class _ChatDelayWatchState extends State<ChatDelayWatch> {
  Timer? _timer;
  int _stage = 0;
  int _logged = 0;

  @override
  void initState() {
    super.initState();
    _tick();
  }

  @override
  void didUpdateWidget(ChatDelayWatch old) {
    super.didUpdateWidget(old);
    if (old.since != widget.since) {
      _logged = 0;
      _tick();
    }
  }

  void _tick() {
    _timer?.cancel();
    final now = widget.clock();
    final stage = chatDelayStage(widget.since, now);
    if (stage != _stage) {
      if (mounted) setState(() => _stage = stage);
    }
    if (stage > _logged) {
      _logged = stage;
      Analytics.log('chat_delay_notice_shown', {
        'stage': stage == 2 ? 'delayed' : 'slow',
        'wait_s': now.difference(widget.since).inSeconds,
        'source': widget.source,
      });
    }
    if (stage >= 2) return;
    final next = widget.since
        .add(stage == 0 ? chatSlowAfter : chatDelayedAfter)
        .difference(now);
    _timer = Timer(
      next.isNegative ? Duration.zero : next + const Duration(milliseconds: 50),
      _tick,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, chatDelayStage(widget.since, widget.clock()));
}
