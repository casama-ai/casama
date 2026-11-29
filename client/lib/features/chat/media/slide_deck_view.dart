import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdfrx/pdfrx.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import 'chat_pdf.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';

class SlideMetaItem {
  const SlideMetaItem({
    required this.index,
    required this.title,
    required this.notes,
  });
  final int index;
  final String title;
  final String notes;
}

class SlidesMeta {
  const SlidesMeta({
    required this.slideCount,
    required this.aspectRatio,
    required this.hasNotes,
    required this.slides,
  });
  final int slideCount;
  final double aspectRatio;
  final bool hasNotes;
  final List<SlideMetaItem> slides;

  static SlidesMeta? tryParse(Uint8List bytes) {
    try {
      final raw = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      final list = (raw['slides'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(
            (m) => SlideMetaItem(
              index: (m['index'] as num?)?.toInt() ?? 0,
              title: (m['title'] as String?) ?? '',
              notes: (m['notes'] as String?) ?? '',
            ),
          )
          .toList();
      return SlidesMeta(
        slideCount: (raw['slideCount'] as num?)?.toInt() ?? list.length,
        aspectRatio: (raw['aspectRatio'] as num?)?.toDouble() ?? (16 / 9),
        hasNotes: raw['hasNotes'] == true || list.any((s) => s.notes.isNotEmpty),
        slides: list,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Flagship 16:9 Slide Deck Viewer (FILE-PREVIEWS-PLAN §4.1):
/// theater stage, swipe/keyboard nav, collapsible filmstrip rail, XML speaker notes,
/// and toggle between Slides mode and continuous All Pages mode.
class SlideDeckView extends ConsumerStatefulWidget {
  const SlideDeckView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.unsupported,
  });

  final String computerId;
  final String path;
  final String name;
  final Widget Function([String? hint]) unsupported;

  @override
  ConsumerState<SlideDeckView> createState() => _SlideDeckViewState();
}

class _SlideDeckViewState extends ConsumerState<SlideDeckView> {
  final _sw = Stopwatch()..start();
  Uint8List? _pdfBytes;
  SlidesMeta? _meta;
  bool _loading = true;
  bool _allPagesMode = false;
  bool _showFilmstrip = true;
  bool _showNotes = false;
  int _currentIndex = 0;
  late final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final backend = ref.read(backendProvider);
    final results = await Future.wait([
      backend
          .filePreview(computerId: widget.computerId, path: widget.path, kind: 'pdf')
          .catchError((Object _) => null),
      backend
          .filePreview(computerId: widget.computerId, path: widget.path, kind: 'slides_meta')
          .catchError((Object _) => null),
    ]);
    var pdfArtifact = results[0];
    // Backwards-compatible fallback for older servers without /preview on computer files.
    if (pdfArtifact == null && widget.computerId.isNotEmpty && !widget.path.startsWith('media:')) {
      final legacy = await backend
          .computerFilePdf(widget.computerId, widget.path)
          .catchError((Object _) => null);
      if (legacy != null) {
        pdfArtifact = null;
        _pdfBytes = legacy;
      }
    } else if (pdfArtifact != null) {
      _pdfBytes = pdfArtifact.bytes;
    }

    final metaArtifact = results[1];
    if (metaArtifact != null) {
      _meta = SlidesMeta.tryParse(metaArtifact.bytes);
    }

    if (!mounted) return;
    setState(() => _loading = false);
    if (_pdfBytes != null) {
      PreviewAnalytics.rendered(
        viewerKind: 'slides',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: pdfArtifact?.cacheHit ?? false,
        usedServerConvert: true,
      );
    } else {
      PreviewAnalytics.failed(
        viewerKind: 'slides',
        fileName: widget.name,
        surface: widget.path.startsWith('media:') ? 'chat' : 'computer_files',
        reason: 'convert_failed',
      );
    }
  }

  void _goToSlide(int index, int count) {
    final target = index.clamp(0, count - 1);
    if (target == _currentIndex) return;
    setState(() => _currentIndex = target);
    if (_pageController.hasClients) {
      _pageController.animateToPage(
        target,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
      );
    }
    PreviewAnalytics.interacted(viewerKind: 'slides', action: 'slide_nav');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: AppSpace.md),
            Text(
              context.l10n.previewPreparingPresentation,
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }
    final pdf = _pdfBytes;
    if (pdf == null || !mediaPluginsAvailable) {
      // Even without pdfrx (e.g., under flutter test), show extracted slide outline & notes if available!
      if (_meta != null && _meta!.slides.isNotEmpty) {
        return _SlidesTextFallback(meta: _meta!, name: widget.name);
      }
      return widget.unsupported();
    }

    if (_allPagesMode) {
      return Column(
        children: [
          _SlideModeBar(
            allPages: true,
            onToggleMode: (all) {
              setState(() => _allPagesMode = all);
              PreviewAnalytics.interacted(viewerKind: 'slides', action: 'mode_toggle');
            },
          ),
          Expanded(child: PdfPages(bytes: pdf, name: '${widget.name}.pdf')),
        ],
      );
    }

    final isWide = MediaQuery.sizeOf(context).width >= 720;

    return PdfDocumentViewBuilder(
      documentRef: PdfDocumentRefData(pdf, sourceName: '${widget.name}.pdf'),
      loadingBuilder: (_) => const Center(child: CircularProgressIndicator()),
      errorBuilder: (_, _, _) => widget.unsupported(),
      builder: (context, document) {
        if (document == null || document.pages.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final count = document.pages.length;
        final safeIndex = _currentIndex.clamp(0, count - 1);
        final currentNotes = (_meta != null && safeIndex < _meta!.slides.length)
            ? _meta!.slides[safeIndex].notes
            : '';
        final hasAnyNotes = _meta?.hasNotes ?? false;

        return CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowRight): () {
              if (!isEditingText) _goToSlide(safeIndex + 1, count);
            },
            const SingleActivator(LogicalKeyboardKey.space): () {
              if (!isEditingText) _goToSlide(safeIndex + 1, count);
            },
            const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
              if (!isEditingText) _goToSlide(safeIndex - 1, count);
            },
            const SingleActivator(LogicalKeyboardKey.keyN): () {
              if (isEditingText) return;
              setState(() => _showNotes = !_showNotes);
              PreviewAnalytics.interacted(viewerKind: 'slides', action: 'notes_toggle');
            },
            const SingleActivator(LogicalKeyboardKey.keyT): () {
              if (isEditingText) return;
              setState(() => _showFilmstrip = !_showFilmstrip);
              PreviewAnalytics.interacted(viewerKind: 'slides', action: 'filmstrip_toggle');
            },
          },
          child: Focus(
            autofocus: false,
            child: Column(
              children: [
                _SlideModeBar(
                  allPages: false,
                  onToggleMode: (all) {
                    setState(() => _allPagesMode = all);
                    PreviewAnalytics.interacted(viewerKind: 'slides', action: 'mode_toggle');
                  },
                ),
                Expanded(
                  child: Row(
                    children: [
                      if (_showFilmstrip && isWide)
                        SizedBox(
                          width: 152,
                          child: _SlideFilmstrip(
                            document: document,
                            currentIndex: safeIndex,
                            axis: Axis.vertical,
                            onSelect: (i) => _goToSlide(i, count),
                          ),
                        ),
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  ColoredBox(
                                    color: scheme.surfaceContainerLowest,
                                    child: PageView.builder(
                                      controller: _pageController,
                                      itemCount: count,
                                      onPageChanged: (i) => setState(() => _currentIndex = i),
                                      itemBuilder: (context, idx) => InteractiveViewer(
                                        maxScale: 5,
                                        minScale: 1,
                                        child: Center(
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(20, 16, 20, 68),
                                            child: AspectRatio(
                                              aspectRatio: _meta?.aspectRatio ?? (16 / 9),
                                              child: DecoratedBox(
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(6),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black.withValues(alpha: 0.16),
                                                      blurRadius: 18,
                                                      offset: const Offset(0, 6),
                                                    ),
                                                  ],
                                                ),
                                                child: ClipRRect(
                                                  borderRadius: BorderRadius.circular(6),
                                                  child: PdfPageView(
                                                    document: document,
                                                    pageNumber: idx + 1,
                                                    maximumDpi: 220,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Floating bottom slide pill
                                  Positioned(
                                    bottom: 12,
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                visualDensity: VisualDensity.compact,
                                                iconSize: 18,
                                                tooltip: context.l10n.previewPrevSlide,
                                                onPressed: safeIndex > 0
                                                    ? () => _goToSlide(safeIndex - 1, count)
                                                    : null,
                                                icon: const Icon(LucideIcons.chevronLeft),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                                child: Text(
                                                  '${safeIndex + 1} / $count',
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                visualDensity: VisualDensity.compact,
                                                iconSize: 18,
                                                tooltip: context.l10n.previewNextSlide,
                                                onPressed: safeIndex < count - 1
                                                    ? () => _goToSlide(safeIndex + 1, count)
                                                    : null,
                                                icon: const Icon(LucideIcons.chevronRight),
                                              ),
                                              const SizedBox(width: 4),
                                              IconButton(
                                                visualDensity: VisualDensity.compact,
                                                iconSize: 17,
                                                tooltip: context.l10n.previewFilmstrip,
                                                color: _showFilmstrip ? scheme.primary : null,
                                                onPressed: () {
                                                  setState(() => _showFilmstrip = !_showFilmstrip);
                                                  PreviewAnalytics.interacted(
                                                    viewerKind: 'slides',
                                                    action: 'filmstrip_toggle',
                                                  );
                                                },
                                                icon: const Icon(LucideIcons.galleryHorizontalEnd),
                                              ),
                                              if (hasAnyNotes)
                                                IconButton(
                                                  visualDensity: VisualDensity.compact,
                                                  iconSize: 17,
                                                  tooltip: context.l10n.previewSpeakerNotesTooltip,
                                                  color: _showNotes ? scheme.primary : null,
                                                  onPressed: () {
                                                    setState(() => _showNotes = !_showNotes);
                                                    PreviewAnalytics.interacted(
                                                      viewerKind: 'slides',
                                                      action: 'notes_toggle',
                                                    );
                                                  },
                                                  icon: const Icon(LucideIcons.stickyNote),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_showFilmstrip && !isWide)
                              SizedBox(
                                height: 78,
                                child: _SlideFilmstrip(
                                  document: document,
                                  currentIndex: safeIndex,
                                  axis: Axis.horizontal,
                                  onSelect: (i) => _goToSlide(i, count),
                                ),
                              ),
                            if (_showNotes)
                              _SpeakerNotesDrawer(
                                slideNumber: safeIndex + 1,
                                notes: currentNotes,
                                onClose: () => setState(() => _showNotes = false),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SlideModeBar extends StatelessWidget {
  const _SlideModeBar({required this.allPages, required this.onToggleMode});
  final bool allPages;
  final ValueChanged<bool> onToggleMode;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(bottom: BorderSide(color: context.appColors.hairline)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SegmentedButton<bool>(
            showSelectedIcon: false,
            style: const ButtonStyle(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            segments: [
              ButtonSegment(value: false, label: Text(context.l10n.previewSlides)),
              ButtonSegment(value: true, label: Text(context.l10n.previewAllPages)),
            ],
            selected: {allPages},
            onSelectionChanged: (s) => onToggleMode(s.first),
          ),
        ],
      ),
    );
  }
}

class _SlideFilmstrip extends StatelessWidget {
  const _SlideFilmstrip({
    required this.document,
    required this.currentIndex,
    required this.axis,
    required this.onSelect,
  });
  final PdfDocument document;
  final int currentIndex;
  final Axis axis;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: axis == Axis.vertical
            ? Border(right: BorderSide(color: context.appColors.hairline))
            : Border(top: BorderSide(color: context.appColors.hairline)),
      ),
      child: ListView.separated(
        scrollDirection: axis,
        padding: const EdgeInsets.all(10),
        itemCount: document.pages.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: axis == Axis.horizontal ? 8 : 0, height: axis == Axis.vertical ? 10 : 0),
        itemBuilder: (context, idx) {
          final active = idx == currentIndex;
          return InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () => onSelect(idx),
            child: axis == Axis.vertical
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: active ? scheme.primary : context.appColors.hairline,
                              width: active ? 2.5 : 1,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: PdfPageView(
                            document: document,
                            pageNumber: idx + 1,
                            maximumDpi: 72,
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${idx + 1}',
                        textAlign: TextAlign.center,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: active ? scheme.primary : scheme.onSurfaceVariant,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                : AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: active ? scheme.primary : context.appColors.hairline,
                          width: active ? 2.5 : 1,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: PdfPageView(
                        document: document,
                        pageNumber: idx + 1,
                        maximumDpi: 72,
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _SpeakerNotesDrawer extends StatelessWidget {
  const _SpeakerNotesDrawer({
    required this.slideNumber,
    required this.notes,
    required this.onClose,
  });
  final int slideNumber;
  final String notes;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border(top: BorderSide(color: context.appColors.hairline)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 6, 4),
            child: Row(
              children: [
                Text(
                  context.l10n.previewSpeakerNotesTitle(slideNumber),
                  style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                if (notes.isNotEmpty)
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    iconSize: 16,
                    tooltip: context.l10n.previewCopyNotes,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: notes));
                      showSuccess(context, context.l10n.previewNotesCopied);
                    },
                    icon: const Icon(LucideIcons.copy),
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
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: SelectableText(
                notes.isEmpty ? context.l10n.previewNoSpeakerNotes : notes,
                style: context.textTheme.bodySmall?.copyWith(
                  color: notes.isEmpty ? scheme.onSurfaceVariant : scheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SlidesTextFallback extends StatelessWidget {
  const _SlidesTextFallback({required this.meta, required this.name});
  final SlidesMeta meta;
  final String name;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpace.md),
      itemCount: meta.slides.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpace.sm),
      itemBuilder: (context, idx) {
        final s = meta.slides[idx];
        return Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.previewSlideTitle(
                  idx + 1,
                  s.title.isNotEmpty ? ' · ${s.title}' : '',
                ),
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              if (s.notes.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  s.notes,
                  style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
