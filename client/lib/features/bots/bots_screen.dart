import 'dart:async';
import '../selfhost/setup_screen.dart';
import '../notifications/newsletter.dart';
import '../devices/web_native_prompt.dart';
import '../welcome/gallery_picks_step.dart' show StarterCrewsCard;
import 'bot_history_screen.dart';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/providers.dart';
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
import '../../ui/adaptive_modal.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/calm_surface.dart';
import '../../ui/mascot.dart';
import '../../ui/tab_reselect.dart';
import '../../ui/shell_header.dart';
import '../../ui/shell_layout.dart';
import '../settings/me_avatar.dart';
import '../billing/upgrade_prompt.dart';
import 'create_bot/create_bot_sheet.dart';

export 'create_bot/create_bot_sheet.dart' show CreateBotSheet, CreateBotSource;
import '../../ui/glow_button.dart';
import '../search/search_view.dart';
import '../workspaces/spaces.dart';
import '../../core/analytics.dart';
import '../../core/billing.dart';
import '../siri/focus_filter.dart';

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
                        onPressed: () => showCreateBot(context, ref, source: CreateBotSource.emptyChats),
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
                unawaited(showCreateBot(context, ref, source: CreateBotSource.plusMenu));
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

Future<void> showCreateBot(BuildContext context, WidgetRef ref, {CreateBotSource source = CreateBotSource.other}) async {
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
    // Wide enough for three persona cards a row and, on step 2, the bot beside Customize.
    dialogMaxWidth: 760,
    dialogMaxHeight: 820,
    builder: (_) => CreateBotSheet(source: source),
  );
}
