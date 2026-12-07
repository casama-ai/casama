import '../../core/analytics.dart';
import 'dart:math' as math;

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend.dart' show AttachmentRef;
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/shell_header.dart';
import '../app_browser/app_browser_controller.dart';
import '../app_browser/app_browser_flag.dart';
import '../app_browser/app_browser_panel.dart';
import '../app_browser/app_browser_settings.dart' show appBrowserReadyProvider;
import '../chat/chat_controller.dart'
    show
        ChatState,
        MessageEntry,
        NoticeEntry,
        NoticeKind,
        ToolEntry,
        ToolStatus,
        chatControllerProvider;
import '../files/file_preview.dart' show showComputerFile;
import 'creation_detail.dart';
import 'creation_tile.dart';

/// What a bot made, with what was made in one chat first (LIBRARY-PLAN §5.4, "Made here").
class MadeHere {
  const MadeHere({required this.here, required this.others, this.more = false});

  /// Made in this chat (or topic).
  final List<Creation> here;

  /// The bot's other things, newest first.
  final List<Creation> others;

  /// The bot made more than were loaded: "See all" opens the Library on it.
  final bool more;

  int get count => here.length + others.length;
}

typedef MadeHereKey = ({String botId, String? conversationId});

/// A bot's things for its chat's Made here: the chat's own first, then the rest of the bot's.
final madeHereProvider = FutureProvider.autoDispose
    .family<MadeHere, MadeHereKey>((ref, key) async {
      final orgId = ref.watch(currentOrgIdProvider);
      if (orgId == null) return const MadeHere(here: [], others: []);
      final backend = ref.watch(backendProvider);
      final conversationId = key.conversationId;
      final results = await Future.wait([
        if (conversationId != null)
          backend.creations(orgId, conversationId: conversationId, limit: 60),
        backend.creations(orgId, botId: key.botId, limit: 60),
      ]);
      final here = conversationId == null
          ? const <Creation>[]
          : results.first.items;
      final ids = {for (final c in here) c.id};
      final bot = results.last;
      return MadeHere(
        here: here,
        others: [
          for (final c in bot.items)
            if (!ids.contains(c.id)) c,
        ],
        more: bot.nextCursor != null,
      );
    });

/// Assistant file attachments (such as `.zip` outputs) sent in the current chat that aren't
/// already indexed in [creations], so Made Here lists every output type (Mac Section 5, Windows U10).
List<AttachmentRef> _extraChatAttachments(
  ChatState chat,
  String? conversationId,
  List<Creation> creations,
) {
  if (conversationId != null &&
      chat.conversationId != null &&
      chat.conversationId != conversationId) {
    return const [];
  }
  final knownIds = {for (final c in creations) c.id};
  final knownMediaIds = {
    for (final c in creations)
      if (c.mediaId != null) c.mediaId!,
  };
  final knownNames = {
    for (final c in creations) c.title.trim().toLowerCase(),
  };
  final seen = <String>{};
  final out = <AttachmentRef>[];
  for (final e in chat.entries.reversed) {
    if (e is! MessageEntry || e.role != 'assistant') continue;
    for (final a in e.attachments) {
      if (a.creationId != null && knownIds.contains(a.creationId)) continue;
      if (a.mediaId != null && knownMediaIds.contains(a.mediaId)) continue;
      final baseName = a.name.replaceFirst(RegExp(r'\.[^.]+$'), '').trim().toLowerCase();
      if (knownNames.contains(a.name.trim().toLowerCase()) ||
          (baseName.isNotEmpty && knownNames.contains(baseName))) {
        continue;
      }
      final dedupeKey = a.path.isNotEmpty ? a.path : a.name;
      if (!seen.add(dedupeKey)) continue;
      out.add(a);
    }
  }
  return out;
}

/// Made here as a list: this chat's things, then the bot's others, as tiles. [onOpen] opens one.
class MadeHereList extends ConsumerWidget {
  const MadeHereList({
    super.key,
    required this.botId,
    required this.conversationId,
    required this.onOpen,
    this.selectedId,
    this.shrinkWrap = false,
  });
  final String botId;
  final String? conversationId;
  final ValueChanged<Creation> onOpen;
  final String? selectedId;

  /// Inside a sheet that sizes to its content.
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final key = (botId: botId, conversationId: conversationId);
    final bot = ref.watch(botProvider(botId));
    final botName = bot?.name ?? l10n.theBot;
    final chat = ref.watch(chatControllerProvider(botId));
    final computers = ref.watch(computersProvider).value ?? const <Computer>[];
    final computerId = bot?.defaultComputerId ?? computers.firstOrNull?.id;
    return AsyncView(
      value: ref.watch(madeHereProvider(key)),
      onRetry: () => ref.invalidate(madeHereProvider(key)),
      loading: const Padding(
        padding: EdgeInsets.all(AppSpace.xl),
        child: Center(child: CircularProgressIndicator()),
      ),
      data: (made) {
        final extraFiles = _extraChatAttachments(chat, conversationId, made.here);
        if (made.count == 0 && extraFiles.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(AppSpace.lg),
            child: EmptyState(
              key: const Key('madeHereEmpty'),
              icon: LucideIcons.library,
              message: l10n.madeHereEmpty(botName),
            ),
          );
        }
        return LayoutBuilder(
          builder: (context, box) {
            final cols = math.max(2, (box.maxWidth / 200).floor());
            final tileExtent =
                ((box.maxWidth -
                            AppSpace.gutter * 2 -
                            AppSpace.xs * (cols - 1)) /
                        cols) *
                    3 /
                    4 +
                58 * MediaQuery.textScalerOf(context).scale(1);
            Widget grid(List<Creation> items, {List<AttachmentRef> attachments = const []}) {
              final total = items.length + attachments.length;
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpace.gutter),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: AppSpace.xs,
                    crossAxisSpacing: AppSpace.xs,
                    mainAxisExtent: tileExtent,
                  ),
                  itemCount: total,
                  itemBuilder: (context, i) {
                    if (i < items.length) {
                      return CreationTile(
                        creation: items[i],
                        selected: items[i].id == selectedId,
                        onTap: () => onOpen(items[i]),
                      );
                    }
                    final file = attachments[i - items.length];
                    return _ChatAttachmentTile(
                      file: file,
                      onTap: () {
                        Analytics.log('made_here_chat_file_opened', {
                          'kind': creationIcon(CreationKind.file, mime: file.mimeType, title: file.name) ==
                                  LucideIcons.fileArchive
                              ? 'archive'
                              : 'file',
                        });
                        final cid = file.isChatMedia ? '' : (computerId ?? '');
                        showComputerFile(
                          context,
                          computerId: cid,
                          path: file.path,
                          name: file.name,
                          surface: 'made_here',
                        );
                      },
                    );
                  },
                ),
              );
            }
            Widget heading(String text, String id) => SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.gutter,
                AppSpace.md,
                AppSpace.gutter,
                AppSpace.xs,
              ),
              sliver: SliverToBoxAdapter(
                child: Text(
                  text,
                  key: Key('madeHereHeading-$id'),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
            return CustomScrollView(
              key: const Key('madeHereList'),
              shrinkWrap: shrinkWrap,
              slivers: [
                if (made.here.isNotEmpty || extraFiles.isNotEmpty) ...[
                  heading(l10n.madeHereThisChat, 'here'),
                  grid(made.here, attachments: extraFiles),
                ],
                if (made.others.isNotEmpty) ...[
                  heading(
                    made.here.isEmpty && extraFiles.isEmpty
                        ? l10n.madeHereByBot(botName)
                        : l10n.madeHereElsewhere(botName),
                    'others',
                  ),
                  grid(made.others),
                ],
                if (made.more)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpace.gutter),
                    sliver: SliverToBoxAdapter(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          key: const Key('madeHereSeeAll'),
                          onPressed: () => context.pushOnce('/library?bot=$botId'),
                          child: Text(l10n.projectSeeAll),
                        ),
                      ),
                    ),
                  ),
                const SliverToBoxAdapter(child: SizedBox(height: AppSpace.xl)),
              ],
            );
          },
        );
      },
    );
  }
}

/// A file attached directly to a chat message (e.g. a `.zip` bundle) shown alongside Library
/// creations in Made Here so every output type is discoverable.
class _ChatAttachmentTile extends StatelessWidget {
  const _ChatAttachmentTile({required this.file, required this.onTap});
  final AttachmentRef file;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final icon = creationIcon(
      CreationKind.file,
      mime: file.mimeType,
      title: file.name,
    );
    final ext = file.name.contains('.')
        ? file.name.split('.').last.toUpperCase()
        : context.l10n.creationKindFile;
    return Semantics(
      button: true,
      label: '$ext, ${file.name}',
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(color: context.appColors.hairline),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('madeHereFile-${file.name}'),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: scheme.surfaceContainerHigh),
                  child: Center(
                    child: Icon(icon, size: 36, color: scheme.onSurfaceVariant),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.sm,
                  AppSpace.xs,
                  AppSpace.sm,
                  AppSpace.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tooltip(
                      message: file.name,
                      child: Text(
                        file.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ext,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Made here on phones and tablets: a sheet with the bot's things, this chat's first.
Future<void> showMadeHereSheet(
  BuildContext context, {
  required String botId,
  String? conversationId,
}) => showAdaptiveSheet<void>(
  context: context,
  heightFactor: 0.85,
  builder: (sheet) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpace.gutter,
          AppSpace.md,
          AppSpace.gutter,
          0,
        ),
        child: Text(
          sheet.l10n.madeHere,
          style: sheet.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      Expanded(
        child: MadeHereList(
          botId: botId,
          conversationId: conversationId,
          onOpen: (c) {
            Navigator.of(sheet).pop();
            context.pushOnce('/library/${c.id}');
          },
        ),
      ),
    ],
  ),
);

/// The chat header's Made here button, with how many things the bot made; hidden until it has
/// made something. On desktop it opens the side panel on its Made here tab.
class MadeHereButton extends ConsumerWidget {
  const MadeHereButton({
    super.key,
    required this.botId,
    required this.conversationId,
    this.onDesktop,
  });
  final String botId;
  final String? conversationId;

  /// Desktop: show Made here beside the chat instead of a sheet.
  final VoidCallback? onDesktop;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final made = ref
        .watch(madeHereProvider((botId: botId, conversationId: conversationId)))
        .value;
    if (made == null || made.count == 0) return const SizedBox.shrink();
    final count = made.more ? '${made.count}+' : '${made.count}';
    final scheme = context.colorScheme;
    // A total, not something waiting: a quiet count, not an alert's red.
    return Badge(
      key: const Key('madeHereCount'),
      label: Text(count, style: const TextStyle(fontFeatures: AppText.tabular)),
      backgroundColor: scheme.surfaceContainerHighest,
      textColor: scheme.onSurface,
      offset: const Offset(-2, 2),
      child: HeaderIconButton(
        key: const Key('madeHereButton'),
        icon: LucideIcons.library,
        tooltip: context.l10n.madeHereCount(count),
        onPressed: () {
          Analytics.log('chat_header_action', {
            'action': 'made_here',
            'placement': 'header',
          });
          final desktop = onDesktop;
          if (desktop != null) return desktop();
          showMadeHereSheet(
            context,
            botId: botId,
            conversationId: conversationId,
          );
        },
      ),
    );
  }
}

/// Which tab the desktop side panel shows for each bot: its computer (false) or Made here (true).
/// Kept while the app runs.
/// Which tab is active in the Desktop right workspace stage (UNIFIED-LIVE-BROWSER-PLAN §3.2).
enum SidePanelTab { browser, computer, madeHere }

/// Selected tab in the desktop side panel per bot.
class SidePanelTabState extends Notifier<Map<String, SidePanelTab>> {
  @override
  Map<String, SidePanelTab> build() => const {};

  void set(String botId, SidePanelTab tab) => state = {...state, botId: tab};
}

final sidePanelTabProvider =
    NotifierProvider<SidePanelTabState, Map<String, SidePanelTab>>(
      SidePanelTabState.new,
    );

/// Legacy boolean adapter kept so existing callers (e.g. MadeHereButton) continue to work.
class SidePanelMadeHere extends Notifier<Map<String, bool>> {
  @override
  Map<String, bool> build() => const {};

  void set(String botId, bool madeHere) {
    state = {...state, botId: madeHere};
    ref
        .read(sidePanelTabProvider.notifier)
        .set(botId, madeHere ? SidePanelTab.madeHere : SidePanelTab.computer);
  }
}

final sidePanelMadeHereProvider =
    NotifierProvider<SidePanelMadeHere, Map<String, bool>>(
      SidePanelMadeHere.new,
    );

/// The desktop right workspace stage: `Browser | Computer | Made Here` when the in-app browser
/// is available on this device, or `Computer | Made Here` otherwise (LIBRARY-PLAN §5.4,
/// UNIFIED-LIVE-BROWSER-PLAN §3.2). Auto-follows active browser runs and stays on Browser after
/// finish so the webpage remains right beside Chat.
class SidePanelTabs extends ConsumerStatefulWidget {
  const SidePanelTabs({super.key, required this.botId, required this.computer});
  final String? botId;
  final Widget computer;

  @override
  ConsumerState<SidePanelTabs> createState() => _SidePanelTabsState();
}

class _SidePanelTabsState extends ConsumerState<SidePanelTabs> {
  String? _open;
  String? _autoFollowedRunKey;
  String? _autoFollowedComputerRunId;

  @override
  void didUpdateWidget(SidePanelTabs old) {
    super.didUpdateWidget(old);
    if (old.botId != widget.botId) {
      _open = null;
      _autoFollowedRunKey = null;
      _autoFollowedComputerRunId = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final botId = widget.botId;
    if (botId == null) return widget.computer;
    final l10n = context.l10n;
    final colors = context.appColors;
    final chatInfo = ref.watch(
      chatControllerProvider(botId).select(
        (c) => (
          conversationId: c.conversationId,
          activeRunId: c.activeRunId,
          running: c.running,
          usesComputer: _chatUsesComputer(c),
        ),
      ),
    );
    final conversationId = chatInfo.conversationId;
    ref.listen(
      chatControllerProvider(botId).select((c) => c.running),
      (prev, next) {
        if (prev == true && !next) {
          ref.invalidate(
            madeHereProvider((botId: botId, conversationId: conversationId)),
          );
        }
      },
    );
    final browserOn = kAppBrowserCode && ref.watch(appBrowserOnProvider);
    final browserReady = browserOn && ref.watch(appBrowserReadyProvider);
    final browserSession = browserOn ? ref.watch(appBrowserProvider) : null;
    final browserRunHere =
        browserSession != null &&
        conversationId != null &&
        browserSession.run?.conversationId == conversationId &&
        (browserSession.botActive ||
            browserSession.phase == AppBrowserPhase.away);
    final browserUsedByOther =
        browserSession != null &&
        !browserRunHere &&
        ((browserSession.run != null &&
                browserSession.run!.botId.isNotEmpty &&
                browserSession.run!.botId != botId) ||
            (browserSession.doneRun != null &&
                browserSession.doneRun!.botId.isNotEmpty &&
                browserSession.doneRun!.botId != botId));
    final showBrowserTab =
        browserReady || browserRunHere || (browserSession?.person ?? false);

    final computers = ref.watch(computersProvider).value ?? const <Computer>[];
    final botComputerId = (ref.watch(botsProvider).value ?? const <Bot>[])
        .where((b) => b.id == botId)
        .map((b) => b.defaultComputerId)
        .firstOrNull;
    final computerInUseRunId = computers
        .where((c) => c.inUseBy?.botId == botId)
        .map((c) => c.inUseBy?.runId)
        .firstOrNull;
    final computerWaking =
        chatInfo.running &&
        computers.any(
          (c) =>
              (c.inUseBy?.botId == botId ||
                  (botComputerId != null && c.id == botComputerId)) &&
              (c.state == ComputerState.provisioning ||
                  c.state == ComputerState.starting),
        );
    final vmToolsHere = chatInfo.usesComputer || computerWaking;
    // Mutual exclusion: when the active run in this chat hands off to the VM computer, release the
    // in-app browser's active bot session (leaving its last page passively open) so only one tab
    // ever shows as active.
    if (vmToolsHere && browserRunHere) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(appBrowserProvider.notifier).releaseToComputer(conversationId);
      });
    }
    final activeBrowserRunHere = browserRunHere && !vmToolsHere;
    final computerFollowKey = !activeBrowserRunHere &&
            (computerInUseRunId != null || vmToolsHere)
        ? (computerInUseRunId ?? chatInfo.activeRunId ?? conversationId ?? botId)
        : null;
    final computerRunHere = computerFollowKey != null;

    final browserNeedsYou =
        activeBrowserRunHere &&
        (browserSession.phase == AppBrowserPhase.asking ||
            browserSession.phase == AppBrowserPhase.yourTurn);

    // Auto-switch to Browser only when a browser run starts in THIS chat or it starts needing the
    // person (an ask or a hand-over), never on each page it opens: the person who moved to
    // another tab stays there while the run browses (Windows U6, Mac U2, Linux U7).
    if (activeBrowserRunHere) {
      final runKey = '${browserSession.run?.id}:$browserNeedsYou';
      if (_autoFollowedRunKey != runKey) {
        _autoFollowedRunKey = runKey;
        final current = ref.read(sidePanelTabProvider)[botId];
        if (current != SidePanelTab.browser) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            ref
                .read(sidePanelTabProvider.notifier)
                .set(botId, SidePanelTab.browser);
            Analytics.log('side_panel_stage_changed', {
              'tab': 'browser',
              'trigger': 'auto_browser',
            });
          });
        }
      }
    } else if (computerFollowKey != null &&
        _autoFollowedComputerRunId != computerFollowKey) {
      _autoFollowedComputerRunId = computerFollowKey;
      final current = ref.read(sidePanelTabProvider)[botId];
      if (current != SidePanelTab.computer) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ref
              .read(sidePanelTabProvider.notifier)
              .set(botId, SidePanelTab.computer);
          Analytics.log('side_panel_stage_changed', {
            'tab': 'computer',
            'trigger': 'auto_computer',
          });
        });
      }
    }

    var selected = ref.watch(sidePanelTabProvider)[botId];
    if (selected == null) {
      final legacyMadeHere = ref.watch(sidePanelMadeHereProvider)[botId] ?? false;
      selected = legacyMadeHere
          ? SidePanelTab.madeHere
          : (activeBrowserRunHere
                ? SidePanelTab.browser
                : (computerRunHere
                      ? SidePanelTab.computer
                      : (showBrowserTab && !browserUsedByOther
                            ? SidePanelTab.browser
                            : SidePanelTab.computer)));
    }
    if (!showBrowserTab && selected == SidePanelTab.browser) {
      selected = SidePanelTab.computer;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.sm,
              AppSpace.xs,
              AppSpace.sm,
              AppSpace.xs,
            ),
            child: SegmentedButton<SidePanelTab>(
              key: const Key('sidePanelTabs'),
              showSelectedIcon: false,
              style: SegmentedButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                textStyle: context.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              segments: [
                if (showBrowserTab)
                  ButtonSegment(
                    value: SidePanelTab.browser,
                    icon: activeBrowserRunHere
                        ? Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: browserNeedsYou
                                  ? colors.waiting
                                  : colors.working,
                            ),
                          )
                        : const Icon(LucideIcons.globe, size: 15),
                    label: Text(
                      l10n.sidePanelBrowser,
                      key: const Key('sidePanelBrowser'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ButtonSegment(
                  value: SidePanelTab.computer,
                  icon: computerRunHere
                      ? Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colors.positive,
                          ),
                        )
                      : const Icon(LucideIcons.monitor, size: 15),
                  label: Text(
                    l10n.sidePanelComputer,
                    key: const Key('sidePanelComputer'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                ButtonSegment(
                  value: SidePanelTab.madeHere,
                  icon: const Icon(LucideIcons.library, size: 15),
                  label: Text(
                    l10n.madeHere,
                    key: const Key('sidePanelMadeHere'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
              selected: {selected},
              onSelectionChanged: (v) {
                final next = v.first;
                ref.read(sidePanelTabProvider.notifier).set(botId, next);
                if (next == SidePanelTab.madeHere) {
                  ref.invalidate(
                    madeHereProvider((
                      botId: botId,
                      conversationId: conversationId,
                    )),
                  );
                }
                Analytics.log('side_panel_stage_changed', {
                  'tab': switch (next) {
                    SidePanelTab.browser => 'browser',
                    SidePanelTab.computer => 'computer',
                    SidePanelTab.madeHere => 'made_here',
                  },
                  'trigger': 'user',
                });
              },
            ),
          ),
        ),
        Expanded(
          child: switch (selected) {
            SidePanelTab.browser => AppBrowserPanel(
              key: const Key('appBrowserPanel'),
              botId: botId,
              conversationId: conversationId,
            ),
            SidePanelTab.computer => widget.computer,
            SidePanelTab.madeHere => _open != null
                ? CreationDetailView(
                    key: ValueKey(_open),
                    creationId: _open!,
                    pane: true,
                    onClose: () => setState(() => _open = null),
                    onChanged: (c, {removed = false}) {
                      ref.invalidate(
                        madeHereProvider((
                          botId: botId,
                          conversationId: conversationId,
                        )),
                      );
                      if (removed) setState(() => _open = null);
                    },
                  )
                : MadeHereList(
                    botId: botId,
                    conversationId: conversationId,
                    onOpen: (c) => setState(() => _open = c.id),
                  ),
          },
        ),
      ],
    );
  }
}

/// What was made in one chat, newest first: a ticket's thread (LIBRARY-PLAN §5.4).
final chatCreationsProvider = FutureProvider.autoDispose
    .family<List<Creation>, String>((ref, conversationId) async {
      final orgId = ref.watch(currentOrgIdProvider);
      if (orgId == null) return const [];
      return (await ref
              .watch(backendProvider)
              .creations(orgId, conversationId: conversationId, limit: 24))
          .items;
    });

/// "Made for this ticket": a strip of what the bot made in a ticket's thread. Draws nothing
/// until something was made there.
class MadeForTicket extends ConsumerWidget {
  const MadeForTicket({super.key, required this.conversationId});
  final String conversationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items =
        ref.watch(chatCreationsProvider(conversationId)).value ??
        const <Creation>[];
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      key: const Key('madeForTicket'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.xxs,
            AppSpace.xl,
            AppSpace.xxs,
            AppSpace.sm,
          ),
          child: Text(
            context.l10n.madeForTicket,
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(
          height: 140 * 3 / 4 + 64 * MediaQuery.textScalerOf(context).scale(1),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpace.xs),
            itemBuilder: (context, i) => SizedBox(
              width: 140,
              child: CreationTile(
                creation: items[i],
                onTap: () {
                  Navigator.of(context).maybePop();
                  context.pushOnce('/library/${items[i].id}');
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Whether the active run in [c] is currently using or waking the bot's VM computer (ignoring
/// failed attempts that fell back to the in-app browser).
bool _chatUsesComputer(ChatState c) {
  if (!c.running) return false;
  for (var i = c.entries.length - 1; i >= 0; i--) {
    final e = c.entries[i];
    if (e is MessageEntry && e.role == 'user') return false;
    if (e is ToolEntry) {
      if (e.status == ToolStatus.failed) continue;
      if (e.tool.startsWith('browser') &&
          const ['app', 'phone', 'mine'].contains(e.args['where'])) {
        return false;
      }
      if (const [
        'shell',
        'desktop',
        'computer',
        'checkpoint',
        'browser',
        'files',
      ].any(e.tool.startsWith)) {
        return true;
      }
    }
    if (e is NoticeEntry && e.kind == NoticeKind.computer) {
      return !const {'sleeping', 'stopped', 'error'}.contains(e.text);
    }
  }
  return false;
}
