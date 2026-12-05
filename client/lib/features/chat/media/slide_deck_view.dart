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
import 'preview_chrome.dart';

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
  PdfDocumentRefData? _docRef;
  SlidesMeta? _meta;
  bool _loading = true;
  bool _allPagesMode = false;
  bool? _filmstripOverride;
  bool _showNotes = false;
  int _currentIndex = 0;
  PageController _pageController = PageController();
  final _keysFocus = FocusNode(debugLabel: 'slideDeckKeys'); // l10n-ok: debug label

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant SlideDeckView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path || oldWidget.computerId != widget.computerId) {
      _pageController.dispose();
      _pageController = PageController();
      _pdfBytes = null;
      _docRef = null;
      _meta = null;
      _currentIndex = 0;
      _allPagesMode = false;
      _loading = true;
      _sw
        ..reset()
        ..start();
      _load();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _keysFocus.dispose();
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
    if (_pdfBytes != null) {
      _docRef = PdfDocumentRefData(_pdfBytes!, sourceName: '${widget.name}.pdf');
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

  void _setAllPagesMode(bool all) {
    if (_allPagesMode == all) return;
    if (!all) {
      _pageController.dispose();
      _pageController = PageController(initialPage: _currentIndex);
    }
    setState(() => _allPagesMode = all);
    PreviewAnalytics.interacted(viewerKind: 'slides', action: 'mode_toggle');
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
      return Stack(
        children: [
          PdfPages(bytes: pdf, name: '${widget.name}.pdf'),
          PositionedDirectional(
            top: 10,
            end: 12,
            child: PreviewSegmentedControl<bool>(
              selected: true,
              onChanged: _setAllPagesMode,
              segments: [
                (value: false, label: context.l10n.previewSlides, icon: LucideIcons.presentation),
                (value: true, label: context.l10n.previewAllPages, icon: LucideIcons.rows3),
              ],
            ),
          ),
        ],
      );
    }

    final isWide = MediaQuery.sizeOf(context).width >= 720;
    final showFilmstrip = _filmstripOverride ?? isWide;

    return PdfDocumentViewBuilder(
      documentRef: _docRef!,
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

        return SlideDeckKeys(
          focusNode: _keysFocus,
          current: safeIndex,
          count: count,
          onGo: (i) => _goToSlide(i, count),
          extra: {
            const SingleActivator(LogicalKeyboardKey.keyN): () {
              if (isEditingText) return;
              setState(() => _showNotes = !_showNotes);
              PreviewAnalytics.interacted(viewerKind: 'slides', action: 'notes_toggle');
            },
            const SingleActivator(LogicalKeyboardKey.keyT): () {
              if (isEditingText) return;
              setState(() => _filmstripOverride = !showFilmstrip);
              PreviewAnalytics.interacted(viewerKind: 'slides', action: 'filmstrip_toggle');
            },
          },
          child: Row(
              children: [
                if (showFilmstrip && isWide)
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
                                onPageChanged: (i) {
                                  if (i != _currentIndex) {
                                    setState(() => _currentIndex = i);
                                  }
                                },
                                itemBuilder: (context, idx) {
                                  final page = document.pages[idx];
                                  final pageAspect = (page.width > 0 && page.height > 0)
                                      ? page.width / page.height
                                      : (_meta?.aspectRatio ?? (16 / 9));
                                  return _ZoomableSlidePage(
                                    key: ValueKey('slide_$idx'),
                                    document: document,
                                    pageNumber: idx + 1,
                                    aspectRatio: pageAspect,
                                  );
                                },
                              ),
                            ),
                            // Floating bottom slide pill
                            Positioned(
                              bottom: 12,
                              left: 12,
                              right: 12,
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
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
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
                                            icon: const Icon(LucideIcons.chevronLeftDir),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 6),
                                            child: Text(
                                              '${safeIndex + 1} / $count',
                                              style: context.textTheme.labelMedium?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                fontFeatures: const [FontFeature.tabularFigures()],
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
                                            icon: const Icon(LucideIcons.chevronRightDir),
                                          ),
                                          Container(
                                            width: 1,
                                            height: 18,
                                            margin: const EdgeInsets.symmetric(horizontal: 4),
                                            color: context.appColors.hairline,
                                          ),
                                          IconButton(
                                            visualDensity: VisualDensity.compact,
                                            iconSize: 17,
                                            tooltip: context.l10n.previewFilmstrip,
                                            color: showFilmstrip ? scheme.primary : null,
                                            onPressed: () {
                                              setState(() => _filmstripOverride = !showFilmstrip);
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
                                          IconButton(
                                            visualDensity: VisualDensity.compact,
                                            iconSize: 17,
                                            tooltip: context.l10n.previewAllPages,
                                            onPressed: () => _setAllPagesMode(true),
                                            icon: const Icon(LucideIcons.rows3),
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
                      if (showFilmstrip && !isWide)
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
        );
      },
    );
  }
}

/// The deck's keys (the customer's build 128 round on Windows: the arrows did nothing, since
/// nothing in the deck ever had focus). It takes focus as soon as it shows, and again after any
/// click inside it (a button or the filmstrip took it): Right, Down, Page Down and Space go to the
/// next slide; Left, Up and Page Up to the one before; Home and End to the first and the last.
class SlideDeckKeys extends StatelessWidget {
  const SlideDeckKeys({
    super.key,
    required this.focusNode,
    required this.current,
    required this.count,
    required this.onGo,
    this.extra = const {},
    required this.child,
  });

  final FocusNode focusNode;
  final int current;
  final int count;

  /// Called with the slide to show (already within the deck).
  final ValueChanged<int> onGo;

  /// More keys (notes, filmstrip).
  final Map<ShortcutActivator, VoidCallback> extra;
  final Widget child;

  void _go(int target) {
    if (isEditingText || count <= 0) return;
    final t = target.clamp(0, count - 1);
    if (t != current) onGo(t);
  }

  @override
  Widget build(BuildContext context) {
    void next() => _go(current + 1);
    void prev() => _go(current - 1);
    // The slides page the reading way, so the side arrows swap in right-to-left.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): rtl ? prev : next,
        const SingleActivator(LogicalKeyboardKey.arrowDown): next,
        const SingleActivator(LogicalKeyboardKey.pageDown): next,
        const SingleActivator(LogicalKeyboardKey.space): next,
        const SingleActivator(LogicalKeyboardKey.arrowLeft): rtl ? next : prev,
        const SingleActivator(LogicalKeyboardKey.arrowUp): prev,
        const SingleActivator(LogicalKeyboardKey.pageUp): prev,
        const SingleActivator(LogicalKeyboardKey.home): () => _go(0),
        const SingleActivator(LogicalKeyboardKey.end): () => _go(count - 1),
        ...extra,
      },
      child: Focus(
        focusNode: focusNode,
        autofocus: true,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) {
            if (!focusNode.hasFocus) focusNode.requestFocus();
          },
          child: child,
        ),
      ),
    );
  }
}

/// Renders one slide page with pinch-to-zoom and double-tap zoom while disabling pan at 1x scale
/// so horizontal swipes always go cleanly to the parent [PageView].
class _ZoomableSlidePage extends StatefulWidget {
  const _ZoomableSlidePage({
    super.key,
    required this.document,
    required this.pageNumber,
    required this.aspectRatio,
  });

  final PdfDocument document;
  final int pageNumber;
  final double aspectRatio;

  @override
  State<_ZoomableSlidePage> createState() => _ZoomableSlidePageState();
}

class _ZoomableSlidePageState extends State<_ZoomableSlidePage> {
  final _transformCtrl = TransformationController();
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _transformCtrl.addListener(_onTransform);
  }

  void _onTransform() {
    final zoomed = _transformCtrl.value.getMaxScaleOnAxis() > 1.02;
    if (zoomed != _isZoomed && mounted) {
      setState(() => _isZoomed = zoomed);
    }
  }

  void _toggleDoubleTapZoom(TapDownDetails details, Size size) {
    if (_isZoomed) {
      _transformCtrl.value = Matrix4.identity();
      return;
    }
    const scale = 2.2;
    final dx = -details.localPosition.dx * (scale - 1);
    final dy = -details.localPosition.dy * (scale - 1);
    _transformCtrl.value = Matrix4.identity()
      ..setTranslationRaw(dx, dy, 0)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  void dispose() {
    _transformCtrl
      ..removeListener(_onTransform)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TapDownDetails? lastTap;
    return LayoutBuilder(
      builder: (context, constraints) => GestureDetector(
        onDoubleTapDown: (d) => lastTap = d,
        onDoubleTap: () {
          if (lastTap != null) {
            _toggleDoubleTapZoom(lastTap!, constraints.biggest);
          }
        },
        child: InteractiveViewer(
          transformationController: _transformCtrl,
          panEnabled: _isZoomed,
          maxScale: 5,
          minScale: 1,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 66),
              child: AspectRatio(
                aspectRatio: widget.aspectRatio,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.14),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: PdfPageView(
                      document: widget.document,
                      pageNumber: widget.pageNumber,
                      maximumDpi: 220,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SlideFilmstrip extends StatefulWidget {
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
  State<_SlideFilmstrip> createState() => _SlideFilmstripState();
}

class _SlideFilmstripState extends State<_SlideFilmstrip> {
  final _scrollCtrl = ScrollController();

  @override
  void didUpdateWidget(covariant _SlideFilmstrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex && _scrollCtrl.hasClients) {
      final itemExtent = widget.axis == Axis.vertical ? 104.0 : 112.0;
      final viewport = _scrollCtrl.position.viewportDimension;
      final target = (widget.currentIndex * itemExtent - (viewport - itemExtent) / 2)
          .clamp(_scrollCtrl.position.minScrollExtent, _scrollCtrl.position.maxScrollExtent);
      _scrollCtrl.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: widget.axis == Axis.vertical
            ? BorderDirectional(end: BorderSide(color: context.appColors.hairline))
            : Border(top: BorderSide(color: context.appColors.hairline)),
      ),
      child: ListView.separated(
        controller: _scrollCtrl,
        scrollDirection: widget.axis,
        padding: const EdgeInsets.all(10),
        itemCount: widget.document.pages.length,
        separatorBuilder: (_, _) => SizedBox(
          width: widget.axis == Axis.horizontal ? 8 : 0,
          height: widget.axis == Axis.vertical ? 10 : 0,
        ),
        itemBuilder: (context, idx) {
          final active = idx == widget.currentIndex;
          final page = widget.document.pages[idx];
          final thumbAspect = (page.width > 0 && page.height > 0) ? page.width / page.height : (16 / 9);
          return InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () => widget.onSelect(idx),
            child: widget.axis == Axis.vertical
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AspectRatio(
                        aspectRatio: thumbAspect,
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
                            document: widget.document,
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
                    aspectRatio: thumbAspect,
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
                        document: widget.document,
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
            padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 6, 4),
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
