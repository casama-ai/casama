import 'dart:async';
import '../selfhost/setup_screen.dart';
import '../notifications/newsletter.dart';
import '../devices/web_native_prompt.dart';
import '../welcome/gallery_picks_step.dart' show StarterCrewsCard;
import 'bot_history_screen.dart';
import 'agent_import.dart';
import 'bot_template.dart';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/providers.dart';
import '../../core/review_prompt.dart';
import '../../core/plain_text.dart';
import '../../core/date_format.dart';
import '../groups/group_chats.dart';
import '../inbox/for_you.dart';
import '../referrals/invite_ask.dart' show InvitesButton;
import '../../ui/motion.dart';
import '../../core/widgets.dart';
import '../../core/haptics.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/bottom_padding.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/advanced_section.dart';
import '../../ui/app_card.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/calm_surface.dart';
import '../../ui/ambient_motion.dart';
import '../../ui/mascot.dart';
import '../../ui/tab_reselect.dart';
import '../../ui/shell_header.dart';
import '../../ui/shell_layout.dart';
import '../settings/me_avatar.dart';
import 'bot_picture.dart';
import '../settings/model_keys_screen.dart';
import '../billing/upgrade_prompt.dart';
import 'model_picker.dart';
import 'template_picker.dart';
import '../../ui/glow_button.dart';
import '../search/search_view.dart';
import '../workspaces/spaces.dart';
import '../../ui/celebration.dart';
import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../billing/paywall.dart';
import '../siri/focus_filter.dart';
import '../../core/distribution.dart' show upsellsAllowed;

String botStatusLabel(BuildContext context, BotStatusEnum s) => switch (s) {
  BotStatusEnum.working => context.l10n.botStatusWorking,
  BotStatusEnum.waiting => context.l10n.botStatusWaiting,
  BotStatusEnum.disabled => context.l10n.botStatusDisabled,
  _ => context.l10n.botStatusIdle,
};

/// The preview for a chat list row: the bot's last message as plain words ("You: …" when it was
/// yours), or a word for a lone attachment. Null when the bot has no messages yet.
String? lastMessagePreview(BuildContext context, Bot bot) {
  final m = bot.lastMessage;
  if (m == null) return null;
  final l10n = context.l10n;
  final mime = m.fileMime ?? '';
  final text = m.text.isNotEmpty
      ? plainPreview(m.text)
      : mime.startsWith('image/')
      ? l10n.chatPreviewPhoto
      : mime.startsWith('video/')
      ? l10n.chatPreviewVideo
      : mime.startsWith('audio/')
      ? l10n.chatPreviewVoice
      : m.fileName ?? '';
  if (text.isEmpty) return null;
  return m.from == BotLastMessageFromEnum.you ? l10n.chatPreviewYou(text) : text;
}

/// How many lines a bot's preview gets on the chats list, given how many chats (bots and group
/// chats) it shows: three while there is just one, two for a few, then one so more fit.
int chatPreviewLines(int chats) => chats <= 1
    ? 3
    : chats <= 3
    ? 2
    : 1;

/// When a chat list row last had a message: the time today, "Yesterday", the weekday this
/// week, then the date.
String chatListTime(BuildContext context, DateTime at) {
  final t = at.toLocal();
  final now = DateTime.now();
  final days = DateTime(now.year, now.month, now.day)
      .difference(DateTime(t.year, t.month, t.day))
      .inDays;
  if (days <= 0) return t.formattedTime(context);
  if (days == 1) return context.l10n.chatTimeYesterday;
  if (days < 7) {
    return DateFormat.E(Localizations.localeOf(context).toString()).format(t);
  }
  return t.formattedDate(context);
}

/// Bots with the most recent chat first; bots never talked to follow, newest created first.
List<Bot> byRecentChat(List<Bot> bots) {
  return [...bots]..sort((a, b) {
    final at = a.lastMessage?.at, bt = b.lastMessage?.at;
    if (at != null && bt != null) return bt.compareTo(at);
    if (at != null) return -1;
    if (bt != null) return 1;
    return b.createdAt.compareTo(a.createdAt);
  });
}

/// The preview for a chat list row: "Working…" while active, the short outcome line when fresher
/// than the last message (CALM-UI-PLAN §7), otherwise the last message preview.
String? botRowPreview(BuildContext context, Bot bot) {
  if (bot.status == BotStatusEnum.working) {
    return context.l10n.workingEllipsis;
  }
  final outcome = bot.outcome;
  final lastAt = bot.lastMessage?.at;
  if (outcome != null &&
      outcome.text.isNotEmpty &&
      (lastAt == null || !outcome.at.isBefore(lastAt))) {
    return outcome.text;
  }
  return lastMessagePreview(context, bot);
}

/// Unified entry in the Calm UI chat list: either an unpinned bot or a group chat.
sealed class _ChatListEntry {
  DateTime get activityAt;
}

class _BotEntry extends _ChatListEntry {
  _BotEntry(this.bot);
  final Bot bot;
  @override
  DateTime get activityAt => bot.lastMessage?.at ?? bot.createdAt;
}

class _GroupEntry extends _ChatListEntry {
  _GroupEntry(this.group);
  final Conversation group;
  @override
  DateTime get activityAt => group.lastMessageAt ?? group.createdAt;
}

Future<void> _togglePinBot(
  BuildContext context,
  WidgetRef ref,
  Bot bot,
  int currentPinnedCount,
) async {
  final isPinned = bot.pinnedAt != null;
  if (!isPinned && currentPinnedCount >= 4) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.maxPinnedBots)),
      );
    }
    return;
  }
  Haptic.select();
  try {
    await ref.read(backendProvider).pinBot(bot.id, pinned: !isPinned);
    ref.invalidate(botsProvider);
    final nextCount = isPinned
        ? (currentPinnedCount - 1).clamp(0, 4)
        : (currentPinnedCount + 1).clamp(0, 4);
    unawaited(
      Analytics.capture(
        isPinned ? 'bot_unpinned' : 'bot_pinned',
        properties: {'pinned_count': nextCount},
      ),
    );
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }
}

Future<void> _showBotPinSheet(
  BuildContext context,
  WidgetRef ref,
  Bot bot,
  int currentPinnedCount,
) async {
  Haptic.select();
  final isPinned = bot.pinnedAt != null;
  await showAdaptiveSheet<void>(
    context: context,
    contentPadsBottom: true,
    builder: (c) => SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            key: Key(isPinned ? 'unpinBotAction' : 'pinBotAction'),
            leading: Icon(isPinned ? LucideIcons.pinOff : LucideIcons.pin),
            title: Text(isPinned ? context.l10n.unpinBot : context.l10n.pinBot),
            onTap: () {
              Navigator.pop(c);
              unawaited(_togglePinBot(context, ref, bot, currentPinnedCount));
            },
          ),
        ],
      ),
    ),
  );
}

/// The list of bots and group chats: pinned bots at top, slim needs-you pill, then one flat list.
class BotsList extends ConsumerWidget {
  const BotsList({super.key, this.selectedBotId});
  final String? selectedBotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final orgs = ref.watch(organizationsProvider);
    final bots = ref.watch(botsProvider);
    final archived = ref.watch(archivedBotsProvider).value ?? const <Bot>[];
    final groupsAsync = ref.watch(groupChatsProvider);
    final groups = groupsAsync.value ?? const <Conversation>[];
    final groupsPending = !groupsAsync.hasValue && !groupsAsync.hasError;

    return AsyncView(
      value: orgs.hasError
          ? AsyncError<List<Bot>>(orgs.error!, orgs.stackTrace ?? StackTrace.current)
          : (bots.hasValue && groupsPending ? const AsyncLoading<List<Bot>>() : bots),
      onRetry: () {
        ref.invalidate(organizationsProvider);
        ref.invalidate(botsProvider);
      },
      loading: const _BotsListSkeleton(),
      data: (all) {
        final focusFilter = ref.watch(focusFilterProvider);
        final filteredBots = focusFilter.filterBots(all, (b) => b.id);
        final shownGroups = focusFilter.filterGroups(groups, (g) => g.botIds);

        final pinned = filteredBots.where((b) => b.pinnedAt != null).toList()
          ..sort((a, b) => a.pinnedAt!.compareTo(b.pinnedAt!));
        final pinnedShown = pinned.take(4).toList();
        final pinnedIds = {for (final b in pinnedShown) b.id};
        final unpinnedBots = filteredBots.where((b) => !pinnedIds.contains(b.id)).toList();

        final entries = <_ChatListEntry>[
          for (final b in unpinnedBots) _BotEntry(b),
          for (final g in shownGroups) _GroupEntry(g),
        ]..sort((a, b) => b.activityAt.compareTo(a.activityAt));

        final previewLines = chatPreviewLines(entries.length);
        if (filteredBots.isEmpty && shownGroups.isEmpty) {
          return Column(
            children: [
              const FocusFilterChip(),
              Expanded(
                child: EmptyState(
                  illustration: const BlankBotImage(size: 132),
                  title: l10n.noBots,
                  message: l10n.noBotsHelp,
                  action: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpace.sm,
                    children: [
                      GlowButton.icon(
                        onPressed: () => showCreateBot(context, ref),
                        icon: const Icon(LucideIcons.plus),
                        label: Text(l10n.newBot),
                      ),
                      if (archived.isNotEmpty)
                        TextButton.icon(
                          key: const Key('archivedBots'),
                          icon: const Icon(LucideIcons.archive, size: 18),
                          label: Text('${l10n.archivedBots} (${archived.length})'),
                          onPressed: () => showArchivedBots(context),
                        ),
                      AdvancedSection(
                        id: 'chats.empty',
                        compact: true,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: AppSpace.xs,
                            children: [
                              TextButton.icon(
                                key: const Key('importBotFile'),
                                icon: const Icon(LucideIcons.fileDown, size: 18),
                                label: Text(l10n.importBot),
                                onPressed: () => importBotFromFile(context),
                              ),
                              TextButton.icon(
                                key: const Key('importAgent'),
                                icon: const Icon(LucideIcons.folderInput, size: 18),
                                label: Text(l10n.importAgent),
                                onPressed: () => importAgentFolder(context, ref),
                              ),
                              TextButton.icon(
                                key: const Key('importPaste'),
                                icon: const Icon(LucideIcons.clipboardPaste, size: 18),
                                label: Text(l10n.importPasteChoice),
                                onPressed: () => importPastedBot(context, ref),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return RefreshIndicator(
          onRefresh: hapticRefresh(() async {
            ref.invalidate(botsProvider);
            ref.invalidate(groupChatsProvider);
            ref.invalidate(approvalsProvider);
            ref.invalidate(takeoversProvider);
          }),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final center = AppBreakpoints.centeringInset(constraints.maxWidth);
              final isSheet = CalmSurface.isSheet(context);
              const gutter = EdgeInsets.symmetric(horizontal: AppSpace.gutter);
              return ListView(
                padding: EdgeInsets.fromLTRB(
                  center,
                  AppSpace.xs,
                  center,
                  AppSpace.xl + MediaQuery.paddingOf(context).bottom,
                ),
                children: [
                  const Padding(padding: gutter, child: FocusFilterChip()),
                  if (pinnedShown.isNotEmpty) ...[
                    Padding(
                      padding: gutter,
                      child: _PinnedBotsRow(
                        bots: pinnedShown,
                        selectedBotId: selectedBotId,
                        totalPinned: pinnedShown.length,
                      ),
                    ),
                    const SizedBox(height: AppSpace.sm),
                  ],
                  const Padding(padding: gutter, child: _NeedsYouPill()),
                  if (entries.isNotEmpty)
                    CalmList(
                      margin: isSheet ? gutter : EdgeInsets.zero,
                      dividerIndent: 76,
                      children: [
                        for (var i = 0; i < entries.length; i++)
                          switch (entries[i]) {
                            _BotEntry(:final bot) => _CalmBotRow(
                                key: Key('bot-${bot.id}'),
                                bot: bot,
                                selected: bot.id == selectedBotId,
                                previewLines: previewLines,
                                position: i + 1,
                                pinnedCount: pinnedShown.length,
                              ),
                            _GroupEntry(:final group) => _CalmGroupRow(
                                key: Key('group-${group.id}'),
                                group: group,
                                bots: all,
                                previewLines: previewLines,
                                position: i + 1,
                              ),
                          },
                      ],
                    ),
                  if (archived.isNotEmpty) ...[
                    const SizedBox(height: AppSpace.sm),
                    Center(
                      child: TextButton.icon(
                        key: const Key('archivedBots'),
                        icon: const Icon(LucideIcons.archive, size: 18),
                        label: Text('${l10n.archivedBots} (${archived.length})'),
                        onPressed: () => showArchivedBots(context),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        );
      },
    );
  }
}

/// Up to 4 pinned bots as large avatars (62 pt) with names under the header (CALM-UI-PLAN §4).
class _PinnedBotsRow extends ConsumerWidget {
  const _PinnedBotsRow({
    required this.bots,
    required this.selectedBotId,
    required this.totalPinned,
  });

  final List<Bot> bots;
  final String? selectedBotId;
  final int totalPinned;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.colorScheme;
    return Padding(
      key: const Key('pinnedBotsRow'),
      padding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < bots.length; i++)
            Expanded(
              child: _PinnedBotTile(
                bot: bots[i],
                selected: bots[i].id == selectedBotId,
                position: i + 1,
                totalPinned: totalPinned,
                ringColor: scheme.surface,
              ),
            ),
        ],
      ),
    );
  }
}

class _PinnedBotTile extends ConsumerWidget {
  const _PinnedBotTile({
    required this.bot,
    required this.selected,
    required this.position,
    required this.totalPinned,
    required this.ringColor,
  });

  final Bot bot;
  final bool selected;
  final int position;
  final int totalPinned;
  final Color ringColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.colorScheme;
    final unread = ref.watch(botBadgeProvider(bot.id)) > 0;
    return InkWell(
      key: Key('pinned-bot-${bot.id}'),
      borderRadius: BorderRadius.circular(AppRadius.tile),
      onTap: () {
        unawaited(
          Analytics.capture(
            'home_chat_opened',
            properties: {
              'source': 'pinned',
              'position': calmCountBucket(position),
            },
          ),
        );
        context.go('/bots/${bot.id}/chat');
      },
      onLongPress: () => _showBotPinSheet(context, ref, bot, totalPinned),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: selected ? const EdgeInsets.all(2) : EdgeInsets.zero,
                  decoration: selected
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(62 * 0.34),
                          border: Border.all(color: scheme.surfaceContainerHighest, width: 2),
                        )
                      : null,
                  child: BotAvatar(
                    name: bot.name,
                    avatar: bot.avatarUrl,
                    size: 62,
                    animate: true,
                    status: bot.status,
                    ringColor: ringColor,
                  ),
                ),
                if (unread)
                  PositionedDirectional(
                    end: -2,
                    top: -2,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: scheme.surface, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              bot.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Slim pill on `surfaceContainerHigh` with an accent dot when anything needs you or has unread
/// updates. Hides completely when nothing is waiting (CALM-UI-PLAN §4).
class _NeedsYouPill extends ConsumerWidget {
  const _NeedsYouPill();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final needsYou = ref.watch(needsYouCountProvider);
    final unread = ref.watch(unreadUpdatesProvider);
    final total = needsYou + unread;

    return ShowHide(
      child: total <= 0
          ? null
          : Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.sm),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Material(
                  key: const Key('chatsNeedsYou'),
                  color: scheme.surfaceContainerHigh,
                  shape: const StadiumBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      unawaited(
                        Analytics.capture(
                          'needs_you_pill_tapped',
                          properties: {'count': calmCountBucket(total)},
                        ),
                      );
                      unawaited(
                        Analytics.capture(
                          'home_chat_opened',
                          properties: {'source': 'needs_you', 'position': '1'},
                        ),
                      );
                      context.pushOnce(needsYou > 0 ? '/inbox?tab=0' : '/inbox');
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              needsYou > 0
                                  ? unread > 0
                                      ? '${l10n.chatsNeedsYou(needsYou)} ${l10n.needsYouUpdatesSuffix(unread)}'
                                      : l10n.chatsNeedsYou(needsYou)
                                  : '${l10n.updatesRow} ${l10n.needsYouUpdatesSuffix(unread)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _CalmBotRow extends ConsumerWidget {
  const _CalmBotRow({
    super.key,
    required this.bot,
    required this.selected,
    required this.previewLines,
    required this.position,
    required this.pinnedCount,
  });

  final Bot bot;
  final bool selected;
  final int previewLines;
  final int position;
  final int pinnedCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final preview = botRowPreview(context, bot);
    final unread = ref.watch(botBadgeProvider(bot.id)) > 0;
    return ChatRow(
      leading: BotAvatar(
        name: bot.name,
        avatar: bot.avatarUrl,
        size: 46,
        animate: true,
        status: bot.status,
        ringColor: scheme.surface,
      ),
      title: bot.name,
      time: bot.lastMessage != null ? chatListTime(context, bot.lastMessage!.at) : null,
      timeKey: Key('bot-time-${bot.id}'),
      preview: preview ?? l10n.chatPreviewNone,
      previewKey: Key('bot-preview-${bot.id}'),
      previewLines: previewLines,
      previewDimmed: preview == null,
      unread: unread,
      selected: selected,
      onTap: () {
        unawaited(
          Analytics.capture(
            'home_chat_opened',
            properties: {
              'source': 'list',
              'position': calmCountBucket(position),
            },
          ),
        );
        context.go('/bots/${bot.id}/chat');
      },
      onLongPress: () => _showBotPinSheet(context, ref, bot, pinnedCount),
    );
  }
}

class _CalmGroupRow extends StatelessWidget {
  const _CalmGroupRow({
    super.key,
    required this.group,
    required this.bots,
    required this.previewLines,
    required this.position,
  });

  final Conversation group;
  final List<Bot> bots;
  final int previewLines;
  final int position;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final members = [
      for (final id in group.botIds)
        ?bots.where((b) => b.id == id).firstOrNull,
    ];
    final busy = groupBusy(group, members);
    final outcome = group.outcome;
    final String preview;
    if (busy) {
      preview = l10n.workingEllipsis;
    } else if (outcome != null &&
        outcome.text.isNotEmpty &&
        (group.lastMessageAt == null || !outcome.at.isBefore(group.lastMessageAt!))) {
      preview = outcome.text;
    } else {
      preview = l10n.groupBotCount(group.botIds.length);
    }
    return ChatRow(
      leading: GroupAvatar(
        bots: members,
        size: 46,
        ringColor: scheme.surface,
      ),
      title: groupTitle(group, bots),
      time: group.lastMessageAt != null ? chatListTime(context, group.lastMessageAt!) : null,
      preview: preview,
      previewLines: previewLines,
      unread: group.status == ConversationStatusEnum.needsYou,
      onTap: () {
        unawaited(
          Analytics.capture(
            'home_chat_opened',
            properties: {
              'source': 'group',
              'position': calmCountBucket(position),
            },
          ),
        );
        context.go('/groups/${group.id}');
      },
    );
  }
}

/// The chats list while bots load: flat skeleton rows matching [ChatRow].
class _BotsListSkeleton extends StatelessWidget {
  const _BotsListSkeleton();

  static const _names = [0.42, 0.3, 0.5, 0.36, 0.46, 0.34];
  static const _previews = [0.86, 0.7, 0.78, 0.92, 0.64, 0.8];

  @override
  Widget build(BuildContext context) {
    final text = context.textTheme;
    final isSheet = CalmSurface.isSheet(context);
    return SkeletonPage(
      children: [
        CalmList(
          dividerIndent: isSheet ? 76 : 60,
          children: [
            for (var i = 0; i < _names.length; i++)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isSheet ? AppSpace.md : 0, vertical: 12),
                child: Row(
                  children: [
                    const SkeletonBone(width: 46, height: 46, radius: 46 * 0.32),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: SkeletonText(
                                  style: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                                  widthFactor: _names[i],
                                ),
                              ),
                              const SizedBox(width: AppSpace.xs),
                              SizedBox(
                                width: 34,
                                child: SkeletonText(style: text.labelSmall, widthFactor: 1),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          SkeletonText(
                            style: text.bodyMedium?.copyWith(height: 1.25),
                            widthFactor: _previews[i],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class BotsScreen extends ConsumerWidget {
  const BotsScreen({super.key, this.selectedBotId});

  /// The chat open beside this list (two panes): its row is marked.
  final String? selectedBotId;

  Future<void> _showCreateMenu(BuildContext context, WidgetRef ref) async {
    Haptic.select();
    final l10n = context.l10n;
    final bots = ref.read(botsProvider).value ?? const <Bot>[];
    await showAdaptiveSheet<void>(
      context: context,
      contentPadsBottom: true,
      builder: (c) => SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              key: const Key('createMenuNewBot'),
              leading: const Icon(LucideIcons.bot),
              title: Text(l10n.newBot),
              onTap: () {
                Navigator.pop(c);
                unawaited(showCreateBot(context, ref));
              },
            ),
            if (bots.length >= 2)
              ListTile(
                key: const Key('createMenuNewGroup'),
                leading: const Icon(LucideIcons.users),
                title: Text(l10n.newGroupChat),
                onTap: () {
                  Navigator.pop(c);
                  unawaited(showNewGroupChat(context, ref));
                },
              ),
            ListTile(
              key: const Key('createMenuConnectApps'),
              leading: const Icon(LucideIcons.puzzle),
              title: Text(l10n.connectAppsTitle),
              onTap: () {
                Navigator.pop(c);
                unawaited(
                  Analytics.capture(
                    'connect_apps_opened',
                    properties: {'source': 'plus_menu'},
                  ),
                );
                context.pushOnce('/settings/integrations');
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final org = ref.watch(currentOrgProvider);
    final phone =
        ShellLayout.maybeOf(context)?.navInPage ??
        AppBreakpoints.of(MediaQuery.sizeOf(context).width) == WindowSize.compact;
    return PrimaryScrollController(
      controller: TabReselect.chats,
      child: Scaffold(
        appBar: ShellHeader(
          // On phones the tab bar already says "Chats", so the workspace name leads the header.
          title: phone ? (org?.name ?? context.l10n.navChats) : context.l10n.navChats,
          subtitle: phone ? null : org?.name,
          leading: phone ? const MeButton() : null,
          titleTrailing: org == null
              ? null
              : Icon(
                  LucideIcons.chevronsUpDown,
                  size: 16,
                  color: context.colorScheme.onSurfaceVariant,
                ),
          onTitleTap: () => showSpacesSheet(context, ref),
          actions: [
            if (phone)
              HeaderIconButton(
                key: const Key('tabSearch'),
                icon: LucideIcons.search,
                tooltip: context.l10n.search,
                onPressed: () => showWorkspaceSearch(context),
              ),
            const InvitesButton(),
            HeaderIconButton(
              key: const Key('createMenu'),
              icon: LucideIcons.plus,
              tooltip: context.l10n.newBot,
              onPressed: () => _showCreateMenu(context, ref),
            ),
          ],
        ),
        body: Column(
          children: [
            const FinishSetupCard(),
            const WebOpenInAppBar(),
            const WebNativeAppCard(),
            const NewsletterCard(),
            const StarterCrewsCard(),
            Expanded(child: BotsList(selectedBotId: selectedBotId)),
          ],
        ),
      ),
    );
  }
}

Future<void> showCreateBot(BuildContext context, WidgetRef ref) async {
  final billing = ref.read(billingProvider).value;
  if (billing != null && billing.enabled && !billing.unlimited) {
    final maxBots = billing.limits['max_bots']?.toInt();
    final count = ref.read(botsProvider).value?.length ?? 0;
    if (maxBots != null && count >= maxBots) {
      final l10n = context.l10n;
      final tier = maxBots < 10 ? 'plus' : 'pro';
      final planName = maxBots < 10 ? 'Plus' : 'Pro';
      await showUpgradePrompt(
        context,
        feature: 'bots',
        title: l10n.upgradePromptBotsTitle,
        description: l10n.upgradePromptBotsBody(maxBots),
        planName: planName,
        tier: tier,
      );
      return;
    }
  }
  await showAdaptiveSheet<void>(
    context: context,
    contentPadsBottom: true,
    builder: (_) => const CreateBotSheet(),
  );
}

class CreateBotSheet extends ConsumerStatefulWidget {
  const CreateBotSheet({super.key, this.embedded = false});

  /// Shown inside a page (onboarding) instead of a sheet: no header, nothing to close.
  final bool embedded;

  @override
  ConsumerState<CreateBotSheet> createState() => _CreateBotSheetState();
}

class _CreateBotSheetState extends ConsumerState<CreateBotSheet> {
  final _name = TextEditingController();
  final _persona = TextEditingController();
  String _model = '';
  var _modelPicked = false;
  // Whether the person changed the key from the one preselected for them.
  var _keyPicked = false;
  String? _autoName;
  String? _credentialId;
  String? _templateId;
  String? _autoPersona;

  /// New bots start as a random cloud bot; the picker can change it or go back to initials.
  String? _avatar = Mascot.random().avatarValue;

  /// A picture of its own, cropped and waiting for the bot to exist; [_usePicture] while it's the
  /// choice (a mascot tapped after keeps it, one tap away).
  NewBotPicture? _picture;
  var _usePicture = false;

  Future<void> _pickPicture() async {
    final picked = await pickNewBotPicture(context, name: _finalName(context), current: _picture);
    if (picked == null || !mounted) return;
    HapticsHelper.success();
    setState(() {
      _picture = picked;
      _usePicture = true;
    });
  }
  var _busy = false;

  /// The key and model sit under Advanced (D-182) because one is picked for you. When the key it
  /// picks has no default model, choosing one is a required step, so they stay in sight instead.
  var _modelInSight = false;

  @override
  void initState() {
    super.initState();
    // Retry cached load errors from an earlier temporary outage when the sheet opens.
    scheduleMicrotask(() {
      if (!mounted) return;
      if (ref.read(templatesProvider).hasError) ref.invalidate(templatesProvider);
      if (ref.read(credentialsProvider).hasError) ref.invalidate(credentialsProvider);
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _persona.dispose();
    super.dispose();
  }

  /// A template fills in its bot's name until the user types their own; a blank bot starts empty and
  /// is named Chief (shown as the placeholder) if the field is left empty.
  void _setAutoName(String? name) {
    if (_name.text.trim().isEmpty || _name.text == _autoName) {
      _name.text = name ?? '';
    }
    _autoName = name;
  }

  /// Something the person entered or chose that closing would lose.
  bool get _dirty =>
      (_name.text.trim().isNotEmpty && _name.text != _autoName) ||
      (_persona.text.trim().isNotEmpty && _persona.text != _autoPersona) ||
      _templateId != null ||
      _picture != null;

  String _finalName(BuildContext context) => _name.text.trim().isEmpty
      ? context.l10n.defaultBotName
      : _name.text.trim();

  /// Suggests the server's default model for the chosen key until the user picks one.
  void _fillDefaultModel(List<Credential> keys) {
    if (_modelPicked) return;
    for (final k in keys) {
      if (k.id == _credentialId) {
        _model =
            ref.read(backendProvider).defaultModelFor(k.provider.value) ?? '';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keysAsync = ref.watch(credentialsProvider);
    final keys = (keysAsync.value ?? const <Credential>[])
        .where((k) => chatKeyProviders(ref).contains(k.provider))
        .toList();
    if (_credentialId == null || !keys.any((k) => k.id == _credentialId)) {
      _credentialId = preferredKeyId(ref, keys);
      _fillDefaultModel(keys);
      if (_credentialId != null && _model.isEmpty) _modelInSight = true;
    }
    final needsKey = keysAsync.hasValue && keys.isEmpty;
    // Casama Cloud picks the key and the model (D-188): neither is shown.
    final fixedModel = casamaModelFixed(ref);
    // The key failed its last check: its models can't be picked and Create says why.
    final rejected = keys.any((k) => k.id == _credentialId && keyRejected(k));
    // No default model for this key: the first recommended one from its list, so Create works
    // without a trip to the picker. Still shown and changeable.
    if (!fixedModel && !rejected && !_modelPicked && _model.isEmpty && _credentialId != null) {
      final options = ref.watch(modelOptionsProvider(_credentialId!)).value?.items ?? const <ModelOption>[];
      final first = options.where((m) => m.featured == true).firstOrNull ?? options.firstOrNull;
      if (first != null) _model = first.id;
    }
    final keyFields = [
      DropdownButtonFormField<String>(
        isExpanded: true,
        key: ValueKey('key-$_credentialId-${keys.length}'),
        initialValue: _credentialId,
        decoration: InputDecoration(labelText: l10n.modelKey),
        items: [
          for (final k in keys)
            DropdownMenuItem(
              value: k.id,
              child: Text(
                [k.label, providerLabel(k.provider), if (keyRejected(k)) l10n.keyFailing].join(' · '),
              ),
            ),
        ],
        onChanged: hapticOnChanged(
          (v) => setState(() {
            _credentialId = v;
            _keyPicked = true;
            _modelPicked = false;
            _fillDefaultModel(keys);
          }),
        ),
      ),
      const SizedBox(height: 8),
      ModelPickerField(
        credentialId: _credentialId,
        value: _model,
        onChanged: (m) => setState(() {
          _model = m;
          _modelPicked = true;
        }),
      ),
    ];
    // Why Create can't be used yet, said under it instead of a silently grey button.
    final String? missing = needsKey || _credentialId == null
        ? null
        : rejected
        ? l10n.createBotKeyRejected
        : (_model.isEmpty && !fixedModel)
        ? l10n.createBotNeedsModel
        : null;
    final create = GlowButton(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
      ),
      onPressed: _busy || _credentialId == null || missing != null
          ? null
          : () async {
              setState(() => _busy = true);
              final org = ref.read(currentOrgProvider)!;
              final picture = _usePicture ? _picture : null;
              var bot = await runGuarded(
                context,
                () => ref
                    .read(backendProvider)
                    .createBot(
                      org.id,
                      name: _finalName(context),
                      credentialId: _credentialId!,
                      model:
                          casamaLockedModel(ref, _credentialId, listen: false) ??
                          _model,
                      persona: _persona.text.trim(),
                      templateId: _templateId,
                      // With a picture, the mascot picked is what it goes back to without one.
                      avatarUrl: _avatar,
                      // On Cloud with own providers, an untouched key means "follow the
                      // workspace", not a pin to whichever key happened to be first (D-465).
                      followWorkspace: !fixedModel &&
                          !_keyPicked &&
                          !_modelPicked &&
                          ref.read(billingProvider).value?.enabled == true &&
                          ref.read(backendProvider).ownProviders,
                    ),
              );
              if (!context.mounted) return;
              if (bot != null && picture != null) {
                // The bot exists either way; a picture that didn't save can be set on its profile.
                bot = await runGuarded(context, () => picture.save(ref, bot!.id)) ?? bot;
                if (!context.mounted) return;
              }
              setState(() => _busy = false);
              if (bot != null) {
                ref.invalidate(botsProvider);
                // The manual wizard ends with the first bot (the Welcome chat reports its own end).
                if (widget.embedded) {
                  Analytics.log('onboarding_complete', {'path': 'manual'});
                  // Their first finished reply with this bot can ask for a store rating (D-460).
                  unawaited(ref.read(reviewPromptProvider).markFirstRun());
                }
                // The new bot itself pops up to say hi.
                showCelebration(context, l10n.celebrateNewBot(bot.name), mascot: Mascot.fromAvatar(bot.avatarUrl));
                final router = GoRouter.of(context);
                if (!widget.embedded) Navigator.of(context).pop();
                router.go('/bots/${bot.id}/chat');
              }
            },
      child: Text(l10n.create),
    );
    final actions = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        create,
        if (missing != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.xs),
            child: Text(
              missing,
              key: const Key('createBotMissing'),
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant),
            ),
          ),
      ],
    );
    final form = SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: widget.embedded
          ? EdgeInsets.zero
          : const EdgeInsets.fromLTRB(AppSpace.lg, 0, AppSpace.lg, AppSpace.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!widget.embedded) ...[
            // The bot being made, in its own cloud: it changes with the persona and the icon picked
            // below (the dozing blank bot while it has initials).
            // One row like every other sheet: the bot being made beside the title.
            Row(
              children: [
                AnimatedSwitcher(
                  duration: AppMotion.of(context, const Duration(milliseconds: 260)),
                  switchInCurve: Curves.easeOutBack,
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(a), child: child),
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(_usePicture ? _picture : _avatar),
                    child: _usePicture && _picture != null
                        ? BotAvatar(name: _finalName(context), preview: _picture!.cropped.png, size: 60)
                        : switch (Mascot.fromAvatar(_avatar)) {
                            final m? => MascotHero([m], size: 60),
                            null => BlankBotImage(size: 60, animate: ambientMotionOn(context)),
                          },
                  ),
                ),
                const SizedBox(width: AppSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.newBot,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.newBotSubtitle,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  key: const Key('closeCreateBot'),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  icon: const Icon(LucideIcons.x),
                  onPressed: _busy ? null : () => Navigator.of(context).maybePop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.lg),
          ],
          // 1. What it does: a persona fills in the instructions, name and icon below.
          TemplatePicker(
            selected: _templateId,
            onChanged: (t) => setState(() {
              _templateId = t?.id;
              // A person's name ("Rome"), not the job; servers before it only send the job.
              _setAutoName(t?.botName ?? t?.name);
              // The persona's instructions and mascot fill in, unless the user wrote their own.
              if (_persona.text.trim().isEmpty || _persona.text == _autoPersona) {
                _persona.text = t?.persona ?? '';
              }
              _autoPersona = t?.persona;
              if (t?.mascot != null) _avatar = 'mascot:${t!.mascot}';
            }),
            instructions: _InstructionsField(controller: _persona),
          ),
          const SizedBox(height: AppSpace.lg),
          // 2. Who it is: name and icon, with a live preview.
          _FormLabel(l10n.botIdentity),
          const SizedBox(height: AppSpace.xs),
          AppCard(
            padding: const EdgeInsets.all(AppSpace.md),
            color: context.isDark
                ? context.colorScheme.surfaceContainer
                : context.colorScheme.surfaceContainerLowest,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    AnimatedSwitcher(
                      duration: AppMotion.of(context, AppMotion.fast),
                      child: BotAvatar(
                        key: ValueKey('${_finalName(context)}|$_avatar|$_usePicture'),
                        name: _finalName(context),
                        avatar: _avatar,
                        preview: _usePicture ? _picture?.cropped.png : null,
                        size: 52,
                      ),
                    ),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: TextField(
                        controller: _name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.botName,
                          hintText: l10n.defaultBotName,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.sm),
                MascotPicker(
                  value: _usePicture ? null : _avatar,
                  scrollable: true,
                  initials: botInitials(_finalName(context)),
                  initialsLabel: l10n.botIconInitials,
                  onChanged: (v) => setState(() {
                    _avatar = v;
                    _usePicture = false;
                  }),
                  name: _finalName(context),
                  pictureLabel: l10n.botPicture,
                  picturePreview: _picture?.cropped.png,
                  pictureSelected: _usePicture,
                  onPicture: () {
                    if (_picture != null && !_usePicture) {
                      setState(() => _usePicture = true);
                    } else {
                      unawaited(_pickPicture());
                    }
                  },
                ),
              ],
            ),
          ),
          // A missing key is a required step, so it's asked for in plain sight.
          if (needsKey) ...[
            const SizedBox(height: AppSpace.lg),
            Builder(
              builder: (context) {
                final billing = ref.watch(billingProvider).value;
                final casamaOff = billing?.casamaModels == BillingSummaryCasamaModelsEnum.off;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 8,
                  children: [
                    Text(
                      casamaOff
                          ? ((billing?.casamaModelsNote?.trim().isNotEmpty ?? false)
                              ? billing!.casamaModelsNote!
                              : l10n.ownProviderRequiredBody)
                          : l10n.addModelKeyFirst,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    if (casamaOff && upsellsAllowed)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          key: const Key('createBotSeePlans'),
                          onPressed: () {
                            Analytics.log('own_provider_required_shown', {'surface': 'create_bot', 'outcome': 'upgrade'});
                            openPaywall(context, source: 'own_provider_required');
                          },
                          icon: const Icon(LucideIcons.gem, size: 16),
                          label: Text(l10n.seePlans),
                        ),
                      ),
                    AddKeyForm(onAdded: () => ref.invalidate(credentialsProvider)),
                  ],
                );
              },
            ),
          ] else if (_modelInSight && !fixedModel) ...[
            const SizedBox(height: AppSpace.lg),
            ...keyFields,
          ],
          // The key and model already picked for you, folded until asked for (D-182). Casama
          // Cloud has none to show (D-188).
          if (!needsKey && !_modelInSight && !fixedModel) ...[
            const SizedBox(height: AppSpace.xs),
            AdvancedSection(
              id: 'bot.create',
              summary: l10n.createBotAdvancedSummary,
              children: [
                const SizedBox(height: AppSpace.xs),
                ...keyFields,
              ],
            ),
          ],
          if (widget.embedded) ...[const SizedBox(height: AppSpace.lg), actions],
        ],
      ),
    );
    if (widget.embedded) return form;
    // Create and its hint stay in sight below the form at any window height; the form scrolls
    // (the customer's build 117 report: at 1470×868 Create was cut off below the dialog).
    return PopScope(
      canPop: _busy || !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _busy) return;
        // A click outside the dialog or the X with something entered asks first.
        final navigator = Navigator.of(context);
        final discard = await showConfirm(
          context: context,
          title: l10n.createBotDiscardTitle,
          message: l10n.createBotDiscardBody,
          confirmLabel: l10n.discard,
          confirmKey: const Key('createBotDiscard'),
          destructive: true,
        );
        if (discard && mounted) navigator.pop();
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(child: form),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpace.lg,
              AppSpace.sm,
              AppSpace.lg,
              BottomPadding.of(context, minimum: AppSpace.md),
            ),
            child: actions,
          ),
        ],
      ),
    );
  }
}

/// A small heading over a part of the new-bot form.
class _FormLabel extends StatelessWidget {
  const _FormLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(start: AppSpace.xxs),
    child: Text(
      text,
      style: context.textTheme.labelLarge?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// The bot's instructions, written inside the persona card: a plain text area under a small
/// heading, with no box of its own.
class _InstructionsField extends StatelessWidget {
  const _InstructionsField({required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(LucideIcons.scrollText, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: AppSpace.xxs + 2),
            Text(
              context.l10n.persona,
              style: context.textTheme.labelMedium?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        TextField(
          key: const Key('botInstructions'),
          controller: controller,
          minLines: 3,
          maxLines: 8,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          style: context.textTheme.bodyMedium?.copyWith(height: 1.45),
          decoration: InputDecoration(
            hintText: context.l10n.personaHint,
            hintMaxLines: 3,
            filled: false,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: AppSpace.xs),
          ),
        ),
      ],
    );
  }
}
