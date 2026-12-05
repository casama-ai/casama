import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/backend.dart';
import '../../core/haptics.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../chat/chat_controller.dart' show ToolEntry, ToolStatus;
import '../chat/media/attachment_view.dart' show PageCard;
import '../pages/pages_screen.dart' show pageOpenerProvider;

/// The Library item for a page or a picture or video a chat shows, or null when it isn't found.
/// The chat's parts carry the page or media id, not the creation's, so it is looked up: by title
/// first (a page), then among the newest of that kind.
Future<Creation?> findCreation(
  WidgetRef ref, {
  String? pageId,
  String? mediaId,
  String? title,
  CreationKind? kind,
}) async {
  final orgId = ref.read(currentOrgIdProvider);
  if (orgId == null || (pageId == null && mediaId == null)) return null;
  final backend = ref.read(backendProvider);
  bool hit(Creation c) =>
      (pageId != null && c.pageId == pageId) ||
      (mediaId != null && c.mediaId == mediaId);
  final k = pageId != null ? CreationKind.page : kind;
  final words = title?.trim() ?? '';
  try {
    if (words.isNotEmpty) {
      final byTitle = (await backend.creations(
        orgId,
        kind: k,
        q: words,
        limit: 100,
      )).items.where(hit).firstOrNull;
      if (byTitle != null) return byTitle;
    }
    return (await backend.creations(
      orgId,
      kind: k,
      limit: 100,
    )).items.where(hit).firstOrNull;
  } catch (_) {
    return null;
  }
}

/// Show in Library (LIBRARY-PLAN §5.4): opens the item, or the Library on its kind when it can't
/// be found.
Future<void> showInLibrary(
  BuildContext context,
  WidgetRef ref, {
  String? pageId,
  String? mediaId,
  String? title,
  CreationKind? kind,
}) async {
  final router = GoRouter.maybeOf(context);
  final c = await findCreation(
    ref,
    pageId: pageId,
    mediaId: mediaId,
    title: title,
    kind: kind,
  );
  if (router == null) return;
  if (c != null) {
    router.pushOnce('/library/${c.id}');
  } else {
    final k = pageId != null ? CreationKind.page : kind;
    router.pushOnce(
      Uri(path: '/library', queryParameters: {'kind': ?k?.value}).toString(),
    );
  }
}

/// Pin from a chat card (LIBRARY-PLAN §5.4): finds the item and pins it, or unpins it when it
/// was pinned already, and says which.
Future<void> pinFromChat(
  BuildContext context,
  WidgetRef ref, {
  String? pageId,
  String? mediaId,
  String? title,
  CreationKind? kind,
}) async {
  final l10n = context.l10n;
  final c = await findCreation(
    ref,
    pageId: pageId,
    mediaId: mediaId,
    title: title,
    kind: kind,
  );
  if (!context.mounted) return;
  if (c == null) {
    showToast(context, l10n.libraryItemNotFound, kind: ToastKind.error);
    return;
  }
  final updated = await runGuarded(
    context,
    () => ref.read(backendProvider).updateCreation(c.id, pinned: !c.pinned),
  );
  if (updated == null || !context.mounted) return;
  showToast(
    context,
    updated.pinned ? l10n.creationPinned(c.title) : l10n.creationUnpinned(c.title),
    kind: ToastKind.success,
  );
}

/// The page a finished `pages.publish` step made or replaced: its id when the step knows it
/// (`artifactPath: "page:<id>"`, a republish's `page_id`, or `(page <id>, …)` in output) and its
/// title. Null when none of [steps] published a page.
({String? pageId, String? title})? publishedPageOf(Iterable<ToolEntry> steps) {
  final step = steps
      .where((t) => t.tool == 'pages.publish' && t.status == ToolStatus.done)
      .lastOrNull;
  if (step == null) return null;
  final artifact = step.artifactPath;
  final fromArtifact = artifact != null && artifact.startsWith('page:') && artifact.length > 5
      ? artifact.substring(5)
      : null;
  final fromArgs = step.args['page_id'];
  final id = fromArtifact ??
      (fromArgs is String && fromArgs.isNotEmpty
          ? fromArgs
          : RegExp(r'\(page ([0-9a-fA-F-]{36})')
                .firstMatch('${step.output} ${step.preview ?? ''}')
                ?.group(1));
  final title = step.args['title'];
  return (
    pageId: id,
    title: title is String && title.trim().isNotEmpty
        ? title.trim()
        : step.preview?.trim(),
  );
}

/// The Library item for a page [botId] just published (D-294): by its page id when known, else
/// the newest of the bot's pages with that exact title, else its newest page matching the title.
Future<Creation?> findPublishedPage(
  WidgetRef ref, {
  required String botId,
  String? pageId,
  String? title,
}) async {
  final orgId = ref.read(currentOrgIdProvider);
  if (orgId == null) return null;
  final words = title?.trim() ?? '';
  try {
    final items =
        (await ref
                .read(backendProvider)
                .creations(
                  orgId,
                  kind: CreationKind.page,
                  botId: botId,
                  q: words.isEmpty ? null : words,
                  limit: 50,
                ))
            .items;
    if (pageId != null) {
      final hit = items.where((c) => c.pageId == pageId).firstOrNull;
      if (hit != null) return hit;
    }
    if (words.isEmpty) return null;
    return items
            .where((c) => c.title.trim().toLowerCase() == words.toLowerCase())
            .firstOrNull ??
        items.firstOrNull;
  } catch (_) {
    return null;
  }
}

/// Direct 1-tap preview card for a finished `pages.publish` step before the turn's final reply
/// attaches its own [PageCard]. Uses [PageCard] directly when the step carries the page id; on
/// older servers that omit it, looks up the published page on tap and opens it directly, falling
/// back to the Library only if the page cannot be found.
class PublishedPageCard extends ConsumerStatefulWidget {
  const PublishedPageCard({
    super.key,
    required this.botId,
    required this.steps,
  });
  final String botId;
  final List<ToolEntry> steps;

  @override
  ConsumerState<PublishedPageCard> createState() => _PublishedPageCardState();
}

class _PublishedPageCardState extends ConsumerState<PublishedPageCard> {
  var _busy = false;

  Future<void> _openByLookup(({String? pageId, String? title})? page) async {
    final router = GoRouter.maybeOf(context);
    setState(() => _busy = true);
    final c = await findPublishedPage(
      ref,
      botId: widget.botId,
      pageId: page?.pageId,
      title: page?.title,
    );
    if (!mounted) return;
    if (c?.pageId != null) {
      final url = await runGuarded(
        context,
        () => ref.read(backendProvider).pageViewLink(c!.pageId!),
      );
      if (mounted) setState(() => _busy = false);
      if (url != null) {
        Analytics.log('page_opened', {'source': 'chat_publish_step'});
        await ref.read(pageOpenerProvider)(Uri.parse(url));
      }
      return;
    }
    setState(() => _busy = false);
    if (router == null) return;
    router.pushOnce(
      c != null ? '/library/${c.id}' : '/library?kind=page&bot=${widget.botId}',
    );
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the workspace loaded, so fallback lookup has it when tapped.
    ref.watch(currentOrgIdProvider);
    final page = publishedPageOf(widget.steps);
    final pageId = page?.pageId;
    final title = (page?.title ?? '').trim();
    if (pageId != null && pageId.isNotEmpty) {
      return ShowInLibraryMenu(
        pageId: pageId,
        title: title.isEmpty ? null : title,
        child: PageCard(
          attachment: AttachmentRef(
            path: 'page:$pageId',
            name: title,
            mimeType: 'text/html',
            size: 0,
          ),
          source: 'chat_publish_step',
        ),
      );
    }
    final scheme = context.colorScheme;
    final displayTitle = title.isEmpty ? context.l10n.pages : title;
    return Material(
      color: scheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.rowAll,
        side: BorderSide(color: context.appColors.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: _busy ? null : () => _openByLookup(page),
        customBorder: RoundedRectangleBorder(borderRadius: AppRadius.rowAll),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 14, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.icon),
                ),
                alignment: Alignment.center,
                child: _busy
                    ? SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheme.primary,
                        ),
                      )
                    : Icon(LucideIcons.globe, size: 18, color: scheme.primary),
              ),
              const SizedBox(width: AppSpace.xs),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 240),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      displayTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      context.l10n.pageCardOpen,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpace.xs),
              Icon(
                LucideIcons.externalLink,
                size: 16,
                color: scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Show in Library under a reply that published a page (D-294): opens that page's item, or the
/// Library on the bot's pages when it can't be found (the Library hasn't caught up, or the page
/// was deleted since).
class PublishedInLibraryButton extends ConsumerStatefulWidget {
  const PublishedInLibraryButton({
    super.key,
    required this.botId,
    required this.steps,
  });
  final String botId;
  final List<ToolEntry> steps;

  @override
  ConsumerState<PublishedInLibraryButton> createState() =>
      _PublishedInLibraryButtonState();
}

class _PublishedInLibraryButtonState
    extends ConsumerState<PublishedInLibraryButton> {
  var _busy = false;

  Future<void> _open() async {
    final router = GoRouter.maybeOf(context);
    final page = publishedPageOf(widget.steps);
    setState(() => _busy = true);
    final c = await findPublishedPage(
      ref,
      botId: widget.botId,
      pageId: page?.pageId,
      title: page?.title,
    );
    if (mounted) setState(() => _busy = false);
    if (router == null) return;
    router.pushOnce(
      c != null ? '/library/${c.id}' : '/library?kind=page&bot=${widget.botId}',
    );
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the workspace loaded, so the lookup has it when tapped.
    ref.watch(currentOrgIdProvider);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: OutlinedButton.icon(
        icon: _busy
            ? const SizedBox.square(
                dimension: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(LucideIcons.library, size: 16),
        label: Text(context.l10n.showInLibrary),
        onPressed: _busy ? null : _open,
      ),
    );
  }
}

/// A long-press (touch) or right-click (mouse) menu with Show in Library, around a chat card.
class ShowInLibraryMenu extends ConsumerWidget {
  const ShowInLibraryMenu({
    super.key,
    required this.child,
    this.pageId,
    this.mediaId,
    this.title,
    this.kind,
  });
  final Widget child;
  final String? pageId;
  final String? mediaId;
  final String? title;
  final CreationKind? kind;

  Future<void> _menu(BuildContext context, WidgetRef ref, Offset at) async {
    final overlay =
        Overlay.of(context).context.findRenderObject()! as RenderBox;
    final picked = await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        at & const Size(1, 1),
        Offset.zero & overlay.size,
      ),
      items: [
        PopupMenuItem(
          key: const Key('showInLibrary'),
          value: 'library',
          child: Row(
            children: [
              const Icon(LucideIcons.library, size: 18),
              const SizedBox(width: 12),
              Text(context.l10n.showInLibrary),
            ],
          ),
        ),
        PopupMenuItem(
          key: const Key('pinInLibrary'),
          value: 'pin',
          child: Row(
            children: [
              const Icon(LucideIcons.pin, size: 18),
              const SizedBox(width: 12),
              Text(context.l10n.pinInLibrary),
            ],
          ),
        ),
      ],
    );
    if (picked == 'pin' && context.mounted) {
      await pinFromChat(
        context,
        ref,
        pageId: pageId,
        mediaId: mediaId,
        title: title,
        kind: kind,
      );
      return;
    }
    if (picked == 'library' && context.mounted) {
      await showInLibrary(
        context,
        ref,
        pageId: pageId,
        mediaId: mediaId,
        title: title,
        kind: kind,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => GestureDetector(
    onLongPressStart: (d) {
      Haptic.threshold();
      _menu(context, ref, d.globalPosition);
    },
    onSecondaryTapDown: (d) => _menu(context, ref, d.globalPosition),
    child: child,
  );
}
