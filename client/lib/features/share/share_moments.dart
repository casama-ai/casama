import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/analytics.dart';
import '../../core/backend.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../chat/chat_controller.dart';
import '../referrals/invite_friends.dart' show referralProvider;
import 'run_reel_recorder.dart';
import 'run_reel_sheet.dart';

/// Share moments (SHARE-GROWTH-PLAN #5): after a big moment (a site published, a file made, a long
/// run with a replay) a gentle inline prompt under the reply, "Show someone what Ava made?", with
/// Share and Not Now.
///
/// Only after a reply the person asked for and watched (the chat on screen, not a routine's or
/// another device's run), never on a reply where another ask (the invite ask among them) showed,
/// never on the day of the person's first chat on this device, at most once a calendar day and
/// [ShareMomentRules.perWeek] times in seven days.

/// What happened (catalog values for `share_moment_*`).
enum ShareMomentKind {
  sitePublished('site_published'),
  longRun('long_run'),
  reelReady('reel_ready'),
  fileMade('file_made');

  const ShareMomentKind(this.value);
  final String value;
}

/// One prompt: what it's about and what Share hands over.
@immutable
class ShareMoment {
  const ShareMoment({required this.kind, required this.chatId, required this.reply, required this.botName, this.url, this.file, this.take, this.minutes = 0});

  final ShareMomentKind kind;
  final String chatId;

  /// The person's message whose reply it follows; it goes away once they send another.
  final String reply;
  final String botName;

  /// The site's address ([ShareMomentKind.sitePublished]).
  final String? url;

  /// The file the bot made, kept with the chat ([ShareMomentKind.fileMade]).
  final AttachmentRef? file;

  /// The run's frames ([ShareMomentKind.longRun]).
  final ReelTake? take;
  final int minutes;
}

/// A long run: the bot worked at least this long on a reply.
const shareMomentLongRun = Duration(minutes: 3);

final _url = RegExp(r'https://[^\s"<>)]+');

/// The moment in the chat's newest reply, if it had one: a published site first, then a file the
/// bot made, then a long run with enough frames for a replay.
ShareMoment? shareMomentIn(
  List<ChatEntry> entries, {
  required String chatId,
  required String botName,
  required RunReelRecorder recorder,
  required DateTime now,
}) {
  var u = entries.length - 1;
  while (u >= 0 && !(entries[u] is MessageEntry && (entries[u] as MessageEntry).role == 'user')) {
    u--;
  }
  if (u < 0) return null;
  final asked = entries[u] as MessageEntry;
  String? site;
  AttachmentRef? file;
  for (var i = entries.length - 1; i > u; i--) {
    final e = entries[i];
    if (e is ToolEntry && e.tool == 'sites.publish' && e.status == ToolStatus.done && site == null) {
      final p = e.preview ?? '';
      site = p.startsWith('https://') ? p.trim() : _url.firstMatch(e.output)?.group(0);
    } else if (e is MessageEntry && e.role == 'assistant' && file == null) {
      file = e.attachments.where((a) => a.isChatMedia && !a.isPage).firstOrNull;
    }
  }
  final base = (chatId: chatId, reply: asked.id, botName: botName);
  if (site != null) return ShareMoment(kind: ShareMomentKind.sitePublished, chatId: base.chatId, reply: base.reply, botName: botName, url: site);
  if (file != null) return ShareMoment(kind: ShareMomentKind.fileMade, chatId: base.chatId, reply: base.reply, botName: botName, file: file);
  final at = asked.at;
  final take = recorder.take(chatId, asked.id);
  if (at != null && take != null && take.length >= RunReelRecorder.minFrames) {
    final took = now.difference(at);
    if (took >= shareMomentLongRun) {
      return ShareMoment(kind: ShareMomentKind.longRun, chatId: chatId, reply: asked.id, botName: botName, take: take, minutes: took.inMinutes);
    }
  }
  return null;
}

/// How often a moment may show, kept on the device.
class ShareMomentRules {
  ShareMomentRules({DateTime Function()? now}) : _now = now ?? DateTime.now;
  final DateTime Function() _now;

  static const shownKey = 'casama.shareMoment.shown';
  static const firstDayKey = 'casama.shareMoment.firstDay';
  static const perWeek = 3;

  static String _day(DateTime t) => '${t.year}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';

  /// A reply the person asked for finished: the first one marks their first day.
  Future<void> noteReply() async {
    final p = await SharedPreferences.getInstance();
    if (p.getString(firstDayKey) == null) await p.setString(firstDayKey, _day(_now()));
  }

  /// Whether a moment may show now.
  Future<bool> allowed() async {
    final p = await SharedPreferences.getInstance();
    final now = _now();
    final first = p.getString(firstDayKey);
    if (first == null || first == _day(now)) return false;
    final shown = [for (final s in p.getStringList(shownKey) ?? const <String>[]) ?DateTime.tryParse(s)];
    if (shown.any((t) => _day(t) == _day(now))) return false;
    return shown.where((t) => now.difference(t) < const Duration(days: 7)).length < perWeek;
  }

  /// A moment showed: recorded before it shows, so nothing shows two.
  Future<void> recordShown() async {
    final p = await SharedPreferences.getInstance();
    final now = _now();
    final keep = [
      for (final s in p.getStringList(shownKey) ?? const <String>[])
        if (DateTime.tryParse(s) case final t? when now.difference(t) < const Duration(days: 8)) s,
      now.toIso8601String(),
    ];
    await p.setStringList(shownKey, keep);
  }
}

final shareMomentRulesProvider = Provider<ShareMomentRules>((ref) => ShareMomentRules());

/// The prompt showing in each chat (by chat id).
class ShareMoments extends Notifier<Map<String, ShareMoment>> {
  @override
  Map<String, ShareMoment> build() => const {};

  var _busy = false;

  /// A reply the person asked for finished in [chatId]. [anotherShown]: an ask showed for it.
  /// Returns whether a moment showed.
  Future<bool> afterReply({
    required String chatId,
    required String botName,
    required List<ChatEntry> entries,
    bool anotherShown = false,
    bool Function()? stillIdle,
  }) async {
    if (_busy) return false;
    _busy = true;
    try {
      final rules = ref.read(shareMomentRulesProvider);
      await rules.noteReply();
      _supersede(chatId);
      if (anotherShown) return false;
      final m = shareMomentIn(entries, chatId: chatId, botName: botName, recorder: ref.read(runReelRecorderProvider), now: DateTime.now());
      if (m == null || !await rules.allowed()) return false;
      if (!ref.mounted || (stillIdle != null && !stillIdle())) return false;
      await rules.recordShown();
      if (!ref.mounted) return false;
      Analytics.log('share_moment_shown', {'moment': m.kind.value});
      state = {...state, chatId: m};
      return true;
    } catch (_) {
      return false;
    } finally {
      _busy = false;
    }
  }

  /// A newer reply came: an unanswered prompt counts as "later".
  void _supersede(String chatId) {
    final old = state[chatId];
    if (old == null) return;
    Analytics.log('share_moment_acted', {'moment': old.kind.value, 'action': 'later'});
    state = {...state}..remove(chatId);
  }

  /// The person answered: `share` or `dismiss`.
  void act(ShareMoment m, String action) {
    if (state[m.chatId] != m) return;
    Analytics.log('share_moment_acted', {'moment': m.kind.value, 'action': action});
    state = {...state}..remove(m.chatId);
  }

  /// Shows [m] directly (tests and the debug screen).
  @visibleForTesting
  void show(ShareMoment m) => state = {...state, m.chatId: m};
}

final shareMomentsProvider = NotifierProvider<ShareMoments, Map<String, ShareMoment>>(ShareMoments.new);

/// Under the chat's newest finished reply: its share moment, or else Share a Replay when the run
/// kept enough frames. Nothing while the bot works.
class ChatShareRow extends ConsumerWidget {
  const ChatShareRow({super.key, required this.chatId});
  final String chatId;

  static String? _lastAsked(ChatState c) {
    for (var i = c.entries.length - 1; i >= 0; i--) {
      final e = c.entries[i];
      if (e is MessageEntry && e.role == 'user') return e.id;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (running, asked) = ref.watch(chatControllerProvider(chatId).select((c) => (c.running, _lastAsked(c))));
    final moment = ref.watch(shareMomentsProvider.select((m) => m[chatId]));
    final recorder = ref.watch(runReelRecorderProvider);
    return ListenableBuilder(
      listenable: recorder,
      builder: (context, _) {
        Widget? child;
        if (!running && asked != null) {
          if (moment != null && moment.reply == asked) {
            child = ShareMomentCard(key: ValueKey('moment-${moment.reply}'), moment: moment);
          } else if (recorder.offerFor(chatId) case final take? when take.reply == asked) {
            child = Align(
              alignment: AlignmentDirectional.centerStart,
              child: RunReelOfferChip(key: ValueKey('reel-${take.reply}'), take: take),
            );
          }
        }
        return AnimatedSize(
          duration: AppMotion.of(context, AppMotion.duration),
          curve: AppMotion.curve,
          alignment: Alignment.topCenter,
          child: child == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: AppSpace.sm),
                  child: child,
                ),
        );
      },
    );
  }
}

/// "Show someone what Ava made?" with Share and Not Now.
class ShareMomentCard extends ConsumerStatefulWidget {
  const ShareMomentCard({super.key, required this.moment});
  final ShareMoment moment;

  @override
  ConsumerState<ShareMomentCard> createState() => _ShareMomentCardState();
}

class _ShareMomentCardState extends ConsumerState<ShareMomentCard> {
  var _busy = false;

  ShareMoment get _m => widget.moment;

  String _withLink(String text) {
    final link = ref.read(referralProvider).value?.link;
    return link == null || link.isEmpty ? text : '$text\n\n${context.l10n.shareMadeWithCasama(link)}';
  }

  Future<void> _share(BuildContext anchor) async {
    final l10n = context.l10n;
    final notifier = ref.read(shareMomentsProvider.notifier);
    unawaited(HapticsHelper.selection());
    switch (_m.kind) {
      case ShareMomentKind.sitePublished:
        notifier.act(_m, 'share');
        await shareTracked(
          kind: ShareKind.other,
          place: SharePlace.moment,
          text: _withLink(l10n.shareMomentSiteText(_m.botName, _m.url ?? '')),
          origin: shareOrigin(anchor),
        );
      case ShareMomentKind.fileMade:
        final f = _m.file;
        final id = f?.mediaId;
        if (f == null || id == null) return;
        setState(() => _busy = true);
        final text = _withLink(l10n.shareMomentFileText(_m.botName));
        final origin = shareOrigin(anchor);
        final bytes = await runGuarded(context, () => ref.read(backendProvider).chatMedia(id));
        if (mounted) setState(() => _busy = false);
        if (bytes == null) return;
        notifier.act(_m, 'share');
        await shareTracked(
          kind: ShareKind.file,
          place: SharePlace.moment,
          text: text,
          files: [XFile.fromData(bytes, name: f.name, mimeType: f.mimeType)],
          names: [f.name],
          origin: origin,
        );
      case ShareMomentKind.longRun:
      case ShareMomentKind.reelReady:
        final take = _m.take;
        notifier.act(_m, 'share');
        if (take != null) await showRunReelSheet(context, take, place: SharePlace.moment);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final (icon, tint, body) = switch (_m.kind) {
      ShareMomentKind.sitePublished => (LucideIcons.globe, const Color(0xFF0EA5E9), l10n.shareMomentSiteBody),
      ShareMomentKind.fileMade => (LucideIcons.fileCheck, const Color(0xFF22C55E), l10n.shareMomentFileBody(_m.file?.name ?? '')),
      _ => (LucideIcons.clapperboard, const Color(0xFF8B5CF6), l10n.shareMomentRunBody(_m.botName, _m.minutes)),
    };
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: AppMotion.of(context, AppMotion.duration),
      curve: AppMotion.curve,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, (1 - t) * 8), child: child),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: AppCard(
          key: const Key('shareMoment'),
          padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.md, AppSpace.sm, AppSpace.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          tint.withValues(alpha: context.isDark ? 0.34 : 0.2),
                          tint.withValues(alpha: context.isDark ? 0.16 : 0.08),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Icon(icon, size: 20, color: tint),
                  ),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.shareMomentTitle(_m.botName), style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.25)),
                        const SizedBox(height: 2),
                        Text(
                          body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.35),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.xs),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    key: const Key('shareMomentNotNow'),
                    onPressed: _busy ? null : () => ref.read(shareMomentsProvider.notifier).act(_m, 'dismiss'),
                    child: Text(l10n.shareMomentNotNow),
                  ),
                  const SizedBox(width: AppSpace.xxs),
                  Builder(
                    builder: (anchor) => FilledButton.tonalIcon(
                      key: const Key('shareMomentShare'),
                      onPressed: _busy ? null : () => unawaited(_share(anchor)),
                      icon: _busy
                          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(LucideIcons.share2, size: 16),
                      label: Text(l10n.shareMomentShare),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
