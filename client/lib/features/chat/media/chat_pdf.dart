import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show DeviceGestureSettings, kTouchSlop;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../../core/backend.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../files/file_preview.dart';
import 'computer_thumbnail.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';
import '../../../ui/decode_size.dart';

/// A PDF in a chat: its first page as a thumbnail over its name and page count; a tap opens
/// the page viewer. A PDF on the bot's computer shows a first-page picture the computer makes
/// (D-226) instead of downloading the whole file (and waking the computer) just for the card.
class ChatPdfCard extends ConsumerWidget {
  const ChatPdfCard({
    super.key,
    required this.attachment,
    this.computerId,
    required this.onTap,
  });
  final AttachmentRef attachment;
  final String? computerId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = context.colorScheme;
    final path = attachment.isChatMedia
        ? attachment.path
        : (computerPathFromLink(attachment.path) ?? attachment.path);
    final onComputer = !attachment.isChatMedia && computerId != null;
    final thumb = onComputer
        ? ref.watch(computerThumbnailProvider((computerId!, path))).value
        : null;
    final bytes = attachment.isChatMedia && mediaPluginsAvailable
        ? ref.watch(computerFileProvider((computerId ?? '', path))).value
        : null;
    final tone = skeletonColors(context).bone;
    Widget icon() => Center(
      child: Icon(LucideIcons.fileText, size: 36, color: scheme.primary),
    );
    return SizedBox(
      width: 220,
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.tileAll,
          side: BorderSide(color: context.appColors.hairline),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: attachmentKey(attachment.path),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 150,
                child: ColoredBox(
                  color: tone,
                  child: thumb != null
                      ? Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: LayoutBuilder(
                              builder: (context, box) => Image(
                                image: widthDecode(
                                  context,
                                  MemoryImage(thumb.bytes),
                                  width: box.maxWidth,
                                ),
                                key: const Key('pdfThumbnail'),
                                fit: BoxFit.fitWidth,
                                alignment: Alignment.topCenter,
                                gaplessPlayback: true,
                                errorBuilder: (_, _, _) => icon(),
                              ),
                            ),
                          ),
                        )
                      : bytes == null
                      ? icon()
                      : _MemoPdfCardThumb(
                          bytes: bytes,
                          sourceName: path,
                          fallback: icon,
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      attachmentLabel(context.l10n, attachment),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      [
                        'PDF',
                        if (attachment.size > 0)
                          formatBytes(attachment.size, context.l10n.localeName),
                      ].join(' · '),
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

class _PageCount extends StatelessWidget {
  const _PageCount(this.count);
  final int count;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Colors.black.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(AppRadius.pill),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Text(
        context.l10n.pdfPageCount(count),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _MemoPdfCardThumb extends StatefulWidget {
  const _MemoPdfCardThumb({
    required this.bytes,
    required this.sourceName,
    required this.fallback,
  });

  final Uint8List bytes;
  final String sourceName;
  final Widget Function() fallback;

  @override
  State<_MemoPdfCardThumb> createState() => _MemoPdfCardThumbState();
}

class _MemoPdfCardThumbState extends State<_MemoPdfCardThumb> {
  late PdfDocumentRefData _docRef = PdfDocumentRefData(
    widget.bytes,
    sourceName: widget.sourceName,
  );

  @override
  void didUpdateWidget(covariant _MemoPdfCardThumb oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.bytes, widget.bytes) || oldWidget.sourceName != widget.sourceName) {
      _docRef = PdfDocumentRefData(widget.bytes, sourceName: widget.sourceName);
    }
  }

  @override
  Widget build(BuildContext context) => PdfDocumentViewBuilder(
    documentRef: _docRef,
    loadingBuilder: (_) => const SizedBox.expand(),
    errorBuilder: (_, _, _) => widget.fallback(),
    builder: (context, document) => document == null
        ? const SizedBox.expand()
        : Stack(
            fit: StackFit.expand,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: PdfPageView(
                  document: document,
                  pageNumber: 1,
                  maximumDpi: 120,
                  alignment: Alignment.topCenter,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                end: 8,
                bottom: 8,
                child: _PageCount(document.pages.length),
              ),
            ],
          ),
  );
}

/// Pro PDF & Document Reader (FILE-PREVIEWS-PLAN §4.3):
/// search (Cmd+F), text selection & copy, outline/TOC drawer, page thumbnail grid,
/// floating page/zoom pill, go-to-page jump, and Night Paper reading mode.
class PdfPages extends StatefulWidget {
  const PdfPages({super.key, required this.bytes, required this.name});
  final Uint8List bytes;
  final String name;

  @override
  State<PdfPages> createState() => _PdfPagesState();
}

class _PdfPagesState extends State<PdfPages> {
  final _controller = PdfViewerController();
  PdfTextSearcher? _searcher;
  final _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();

  int _pageNumber = 1;
  int _pageCount = 0;
  double _zoom = 1.0;
  bool _showSearch = false;
  bool _showToc = false;
  bool _showThumbs = false;
  bool _nightPaper = false;
  List<PdfOutlineNode> _outline = const [];
  PdfDocument? _document;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    if (!mounted || !_controller.isReady) return;
    final z = _controller.currentZoom;
    if ((z - _zoom).abs() >= 0.01) {
      setState(() => _zoom = z);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _searcher?.dispose();
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _initSearcher() {
    _searcher ??= PdfTextSearcher(_controller)..addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (mounted) setState(() {});
  }

  void _toggleSearch() {
    setState(() {
      _showSearch = !_showSearch;
      if (_showSearch) {
        _initSearcher();
        WidgetsBinding.instance.addPostFrameCallback((_) => _searchFocus.requestFocus());
        PreviewAnalytics.interacted(viewerKind: 'pdf', action: 'search');
      } else {
        _searchCtrl.clear();
        _searcher?.resetTextSearch();
      }
    });
  }

  Future<void> _jumpToPageDialog() async {
    if (_pageCount <= 1) return;
    final ctrl = TextEditingController(text: '$_pageNumber');
    final target = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.previewGoToPage),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.go,
          decoration: InputDecoration(hintText: '1 – $_pageCount'),
          onSubmitted: (v) => Navigator.of(ctx).pop(int.tryParse(v.trim())),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(ctx.l10n.previewCancel)),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(int.tryParse(ctrl.text.trim())),
            child: Text(ctx.l10n.previewGo),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (target != null && target >= 1 && target <= _pageCount && _controller.isReady) {
      await _controller.goToPage(pageNumber: target);
    }
  }

  void _zoomBy(double factor) {
    if (!_controller.isReady) return;
    final next = (_controller.currentZoom * factor).clamp(0.5, 5.0);
    _controller.setZoom(_controller.centerPosition, next);
    setState(() => _zoom = next);
  }

  void _resetZoom() {
    if (!_controller.isReady) return;
    _controller.setZoom(_controller.centerPosition, 1.0);
    setState(() => _zoom = 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final view = MediaQuery.of(context);
    final slop = view.gestureSettings.touchSlop ?? kTouchSlop;
    final scheme = context.colorScheme;
    final isWide = MediaQuery.sizeOf(context).width >= 720;

    Widget viewer = MediaQuery(
      data: view.copyWith(
        gestureSettings: DeviceGestureSettings(touchSlop: slop / 3),
      ),
      child: PdfViewer.data(
        widget.bytes,
        sourceName: widget.name,
        controller: _controller,
        params: PdfViewerParams(
          backgroundColor: _nightPaper ? const Color(0xFF1A1917) : skeletonColors(context).bone,
          layoutStrategy: const SequentialPagesLayout(margin: 12),
          textSelectionParams: const PdfTextSelectionParams(),
          onViewerReady: (document, controller) async {
            _document = document;
            final outline = await document.loadOutline().catchError((_) => <PdfOutlineNode>[]);
            if (mounted) {
              setState(() {
                _pageCount = document.pages.length;
                _pageNumber = controller.pageNumber ?? 1;
                _outline = outline;
              });
            }
          },
          onPageChanged: (page) {
            if (page != null && mounted) setState(() => _pageNumber = page);
          },
          pagePaintCallbacks: [
            if (_searcher != null) _searcher!.pageTextMatchPaintCallback,
          ],
        ),
      ),
    );

    if (_nightPaper) {
      // Gentle warm-dim invert filter for comfortable dark reading.
      viewer = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          -0.88, 0, 0, 0, 232,
          0, -0.88, 0, 0, 224,
          0, 0, -0.84, 0, 206,
          0, 0, 0, 1, 0,
        ]),
        child: viewer,
      );
    }

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true): _toggleSearch,
        const SingleActivator(LogicalKeyboardKey.keyF, control: true): _toggleSearch,
        const SingleActivator(LogicalKeyboardKey.equal, meta: true): () => _zoomBy(1.25),
        const SingleActivator(LogicalKeyboardKey.equal, control: true): () => _zoomBy(1.25),
        const SingleActivator(LogicalKeyboardKey.minus, meta: true): () => _zoomBy(0.8),
        const SingleActivator(LogicalKeyboardKey.minus, control: true): () => _zoomBy(0.8),
        const SingleActivator(LogicalKeyboardKey.digit0, meta: true): _resetZoom,
        const SingleActivator(LogicalKeyboardKey.digit0, control: true): _resetZoom,
        const SingleActivator(LogicalKeyboardKey.keyT): () {
          if (isEditingText) return;
          if (_outline.isNotEmpty) {
            setState(() {
              _showToc = !_showToc;
              _showThumbs = false;
            });
            PreviewAnalytics.interacted(viewerKind: 'pdf', action: 'toc_open');
          } else {
            setState(() => _showThumbs = !_showThumbs);
            PreviewAnalytics.interacted(viewerKind: 'pdf', action: 'thumbnails_open');
          }
        },
      },
      child: Focus(
        autofocus: false,
        child: Stack(
          children: [
            Row(
              children: [
                if (_showToc && _outline.isNotEmpty)
                  SizedBox(
                    width: isWide ? 240 : 200,
                    child: _PdfOutlinePanel(
                      nodes: _outline,
                      onSelect: (dest) async {
                        if (dest != null && _controller.isReady) {
                          await _controller.goToDest(dest);
                        }
                        if (!isWide && mounted) setState(() => _showToc = false);
                      },
                      onClose: () => setState(() => _showToc = false),
                    ),
                  ),
                Expanded(
                  child: Stack(
                    children: [
                      // Keep PdfViewer mounted while the thumbnail grid is open so jumping to a
                      // page works immediately without reloading the document from page 1.
                      Positioned.fill(child: viewer),
                      if (_showThumbs && _document != null)
                        Positioned.fill(
                          child: _PdfThumbnailsGrid(
                            document: _document!,
                            currentPage: _pageNumber,
                            onSelectPage: (p) async {
                              setState(() => _showThumbs = false);
                              if (_controller.isReady) {
                                await _controller.goToPage(pageNumber: p);
                              }
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            // Floating search bar
            if (_showSearch)
              PositionedDirectional(
                top: 10,
                end: 12,
                start: isWide ? null : 12,
                child: Material(
                  elevation: 4,
                  color: scheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    side: BorderSide(color: context.appColors.hairline),
                  ),
                  child: SizedBox(
                    width: isWide ? 340 : null,
                    height: 40,
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        Icon(LucideIcons.search, size: 16, color: scheme.onSurfaceVariant),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            focusNode: _searchFocus,
                            textInputAction: TextInputAction.search,
                            style: context.textTheme.bodySmall,
                            decoration: InputDecoration(
                              hintText: context.l10n.previewFindInDocument,
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            onChanged: (q) => _searcher?.startTextSearch(q, caseInsensitive: true),
                            onSubmitted: (_) => _searcher?.goToNextMatch(),
                          ),
                        ),
                        if (_searcher != null && _searchCtrl.text.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              _searcher!.matches.isEmpty
                                  ? '0'
                                  : '${(_searcher!.currentIndex ?? 0) + 1}/${_searcher!.matches.length}',
                              style: context.textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          iconSize: 16,
                          tooltip: context.l10n.previewPrevMatch,
                          onPressed: () => _searcher?.goToPrevMatch(),
                          icon: const Icon(LucideIcons.chevronUp),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          iconSize: 16,
                          tooltip: context.l10n.previewNextMatch,
                          onPressed: () => _searcher?.goToNextMatch(),
                          icon: const Icon(LucideIcons.chevronDown),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          iconSize: 16,
                          tooltip: context.l10n.previewCloseSearch,
                          onPressed: _toggleSearch,
                          icon: const Icon(LucideIcons.x),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            // Floating bottom control pill
            if (_pageCount > 0)
              Positioned(
                bottom: 14,
                left: 0,
                right: 0,
                child: Center(
                  child: Material(
                    elevation: 3,
                    color: scheme.surface.withValues(alpha: 0.94),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      side: BorderSide(color: context.appColors.hairline),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(AppRadius.pill),
                              onTap: _jumpToPageDialog,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                child: Text(
                                  '$_pageNumber / $_pageCount',
                                  style: context.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            if (_outline.isNotEmpty)
                              IconButton(
                                visualDensity: VisualDensity.compact,
                                iconSize: 17,
                                tooltip: context.l10n.previewTocTooltip,
                                color: _showToc ? scheme.primary : null,
                                onPressed: () {
                                  setState(() {
                                    _showToc = !_showToc;
                                    if (_showToc) _showThumbs = false;
                                  });
                                  PreviewAnalytics.interacted(viewerKind: 'pdf', action: 'toc_open');
                                },
                                icon: const Icon(LucideIcons.listTree),
                              ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              iconSize: 17,
                              tooltip: context.l10n.previewThumbnailsTooltip,
                              color: _showThumbs ? scheme.primary : null,
                              onPressed: () {
                                setState(() {
                                  _showThumbs = !_showThumbs;
                                  if (_showThumbs) _showToc = false;
                                });
                                PreviewAnalytics.interacted(
                                  viewerKind: 'pdf',
                                  action: 'thumbnails_open',
                                );
                              },
                              icon: const Icon(LucideIcons.layoutGrid),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              iconSize: 17,
                              tooltip: context.l10n.previewSearchShortcutTooltip,
                              color: _showSearch ? scheme.primary : null,
                              onPressed: _toggleSearch,
                              icon: const Icon(LucideIcons.search),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              iconSize: 17,
                              tooltip: context.l10n.previewZoomOut,
                              onPressed: () => _zoomBy(0.8),
                              icon: const Icon(LucideIcons.zoomOut),
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                minimumSize: const Size(44, 32),
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                              ),
                              onPressed: _resetZoom,
                              child: Text(
                                '${(_zoom * 100).round()}%',
                                style: context.textTheme.labelSmall,
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              iconSize: 17,
                              tooltip: context.l10n.previewZoomIn,
                              onPressed: () => _zoomBy(1.25),
                              icon: const Icon(LucideIcons.zoomIn),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              iconSize: 17,
                              tooltip: context.l10n.previewNightPaper,
                              color: _nightPaper ? scheme.primary : null,
                              onPressed: () {
                                setState(() => _nightPaper = !_nightPaper);
                                PreviewAnalytics.interacted(
                                  viewerKind: 'pdf',
                                  action: 'night_paper',
                                );
                              },
                              icon: Icon(_nightPaper ? LucideIcons.sun : LucideIcons.moon),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PdfOutlinePanel extends StatelessWidget {
  const _PdfOutlinePanel({
    required this.nodes,
    required this.onSelect,
    required this.onClose,
  });
  final List<PdfOutlineNode> nodes;
  final ValueChanged<PdfDest?> onSelect;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final flat = <(PdfOutlineNode, int)>[];
    void walk(List<PdfOutlineNode> list, int depth) {
      for (final n in list) {
        flat.add((n, depth));
        if (n.children.isNotEmpty) walk(n.children, depth + 1);
      }
    }
    walk(nodes, 0);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: BorderDirectional(end: BorderSide(color: context.appColors.hairline)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.previewContents,
                    style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  iconSize: 16,
                  onPressed: onClose,
                  icon: const Icon(LucideIcons.x),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: flat.length,
              itemBuilder: (context, index) {
                final (node, depth) = flat[index];
                return InkWell(
                  onTap: () => onSelect(node.dest),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(12.0 + depth * 12.0, 8, 12, 8),
                    child: Text(
                      node.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PdfThumbnailsGrid extends StatelessWidget {
  const _PdfThumbnailsGrid({
    required this.document,
    required this.currentPage,
    required this.onSelectPage,
  });
  final PdfDocument document;
  final int currentPage;
  final ValueChanged<int> onSelectPage;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return ColoredBox(
      color: scheme.surfaceContainerLowest,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 72),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 170,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.72,
        ),
        itemCount: document.pages.length,
        itemBuilder: (context, index) {
          final pageNum = index + 1;
          final active = pageNum == currentPage;
          return InkWell(
            borderRadius: BorderRadius.circular(AppRadius.row),
            onTap: () => onSelectPage(pageNum),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppRadius.row),
                      border: Border.all(
                        color: active ? scheme.primary : context.appColors.hairline,
                        width: active ? 2.5 : 1,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: PdfPageView(
                      document: document,
                      pageNumber: pageNum,
                      maximumDpi: 72,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$pageNum',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: active ? scheme.primary : scheme.onSurfaceVariant,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
