import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import 'chat_pdf.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';
import 'preview_body.dart' show parseCsv;
import 'preview_chrome.dart';

class SheetSummaryModel {
  const SheetSummaryModel({
    required this.name,
    required this.rows,
    required this.cols,
  });
  final String name;
  final int rows;
  final int cols;
}

class SheetPageModel {
  const SheetPageModel({
    required this.sheets,
    required this.sheetIndex,
    required this.columns,
    required this.rows,
    required this.formulas,
    required this.totalRows,
    required this.offset,
    required this.truncated,
  });

  final List<SheetSummaryModel> sheets;
  final int sheetIndex;
  final List<String> columns;
  final List<List<String>> rows;
  final Map<String, String> formulas;
  final int totalRows;
  final int offset;
  final bool truncated;

  static SheetPageModel? tryParse(Uint8List bytes) {
    try {
      final raw = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      final sheets = (raw['sheets'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(
            (s) => SheetSummaryModel(
              name: (s['name'] as String?) ?? 'Sheet',
              rows: (s['rows'] as num?)?.toInt() ?? 0,
              cols: (s['cols'] as num?)?.toInt() ?? 0,
            ),
          )
          .toList();
      final columns = (raw['columns'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList();
      final rows = (raw['rows'] as List<dynamic>? ?? const [])
          .whereType<List<dynamic>>()
          .map((r) => r.map((c) => c.toString()).toList())
          .toList();
      final formulasRaw = raw['formulas'] as Map<String, dynamic>? ?? const {};
      final formulas = formulasRaw.map((k, v) => MapEntry(k, v.toString()));
      return SheetPageModel(
        sheets: sheets,
        sheetIndex: (raw['sheetIndex'] as num?)?.toInt() ?? 0,
        columns: columns,
        rows: rows,
        formulas: formulas,
        totalRows: (raw['totalRows'] as num?)?.toInt() ?? rows.length,
        offset: (raw['offset'] as num?)?.toInt() ?? 0,
        truncated: raw['truncated'] == true,
      );
    } catch (_) {
      return null;
    }
  }
}

/// Interactive Multi-Sheet Grid Viewer (FILE-PREVIEWS-PLAN §4.2):
/// - Virtualized rows + synchronized horizontal scroll
/// - Pinned top header & pinned left row-number gutter
/// - Bottom sheet tabs (`.xlsx`/`.xls`/`.ods`)
/// - Cell & formula inspector bar with one-tap Copy
/// - In-sheet search (⌘F) & column sorting
/// - `Grid | Print PDF` toggle for Office spreadsheets
class SpreadsheetView extends ConsumerStatefulWidget {
  const SpreadsheetView({
    super.key,
    required this.name,
    this.localBytes,
    this.computerId = '',
    this.path = '',
    this.initialPage,
    this.allowPdfToggle = false,
    this.unsupported,
  });

  final String name;
  final Uint8List? localBytes;
  final String computerId;
  final String path;
  final SheetPageModel? initialPage;
  final bool allowPdfToggle;
  final Widget Function([String? hint])? unsupported;

  @override
  ConsumerState<SpreadsheetView> createState() => _SpreadsheetViewState();
}

class _SpreadsheetViewState extends ConsumerState<SpreadsheetView> {
  final _sw = Stopwatch()..start();
  SheetPageModel? _page;
  List<List<String>> _rows = [];
  Map<String, String> _formulas = {};
  bool _loading = true;
  bool _loadingMore = false;
  bool _pdfMode = false;
  Uint8List? _pdfBytes;
  bool _loadingPdf = false;

  int _activeSheet = 0;
  int? _sortCol;
  bool _sortAsc = true;
  (int, int)? _selectedCell; // (rowIndex in _displayRows, colIndex)
  String _searchQuery = '';
  bool _showSearch = false;
  final _searchCtrl = TextEditingController();
  final _headerScroll = ScrollController();
  final _bodyScroll = ScrollController();
  final _gutterVertScroll = ScrollController();
  final _gridVertScroll = ScrollController();
  bool _syncingHoriz = false;
  bool _syncingVert = false;

  @override
  void initState() {
    super.initState();
    void syncOffset(ScrollController source, ScrollController target, bool horizontal) {
      if ((horizontal ? _syncingHoriz : _syncingVert) || !target.hasClients) return;
      final pos = target.position;
      final clamped = source.offset.clamp(pos.minScrollExtent, pos.maxScrollExtent);
      if (horizontal) {
        _syncingHoriz = true;
        target.jumpTo(clamped);
        _syncingHoriz = false;
      } else {
        _syncingVert = true;
        target.jumpTo(clamped);
        _syncingVert = false;
      }
    }
    _headerScroll.addListener(() => syncOffset(_headerScroll, _bodyScroll, true));
    _bodyScroll.addListener(() => syncOffset(_bodyScroll, _headerScroll, true));
    _gutterVertScroll.addListener(() => syncOffset(_gutterVertScroll, _gridVertScroll, false));
    _gridVertScroll.addListener(() => syncOffset(_gridVertScroll, _gutterVertScroll, false));
    _loadInitial();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _headerScroll.dispose();
    _bodyScroll.dispose();
    _gutterVertScroll.dispose();
    _gridVertScroll.dispose();
    super.dispose();
  }

  Future<void> _loadInitial() async {
    if (widget.initialPage != null) {
      _applyPage(widget.initialPage!, append: false);
      return;
    }
    final ext = fileExtOf(widget.name);
    if ((ext == 'csv' || ext == 'tsv') && widget.localBytes != null) {
      final text = utf8.decode(widget.localBytes!, allowMalformed: true);
      final sep = ext == 'tsv' ? '\t' : ',';
      final parsed = parseCsv(text, separator: sep, maxRows: 20001);
      final header = parsed.isNotEmpty ? parsed.first : <String>[];
      final dataRows = parsed.length > 1 ? parsed.sublist(1) : <List<String>>[];
      final cols = math.max(
        header.length,
        dataRows.take(50).fold<int>(0, (m, r) => math.max(m, r.length)),
      );
      _applyPage(
        SheetPageModel(
          sheets: [SheetSummaryModel(name: ext.toUpperCase(), rows: dataRows.length, cols: cols)],
          sheetIndex: 0,
          columns: header,
          rows: dataRows,
          formulas: const {},
          totalRows: dataRows.length,
          offset: 0,
          truncated: false,
        ),
        append: false,
      );
      return;
    }
    await _fetchSheetPage(sheet: 0, offset: 0, append: false);
  }

  Future<void> _fetchSheetPage({
    required int sheet,
    required int offset,
    required bool append,
  }) async {
    if (append) {
      setState(() => _loadingMore = true);
    } else {
      setState(() => _loading = true);
    }
    final artifact = await ref
        .read(backendProvider)
        .filePreview(
          computerId: widget.computerId,
          path: widget.path,
          kind: 'sheet',
          sheet: sheet,
          offset: offset,
          limit: 500,
        )
        .catchError((Object _) => null);
    if (!mounted) return;
    if (artifact != null) {
      final parsed = SheetPageModel.tryParse(artifact.bytes);
      if (parsed != null) {
        _applyPage(parsed, append: append, cacheHit: artifact.cacheHit, server: true);
        return;
      }
    }
    setState(() {
      _loading = false;
      _loadingMore = false;
    });
  }

  void _applyPage(
    SheetPageModel p, {
    required bool append,
    bool cacheHit = false,
    bool server = false,
  }) {
    setState(() {
      _page = p;
      _activeSheet = p.sheetIndex;
      if (append) {
        final baseOffset = _rows.length;
        _rows = [..._rows, ...p.rows];
        for (final entry in p.formulas.entries) {
          final parts = entry.key.split(':');
          if (parts.length == 2) {
            final r = int.tryParse(parts[0]);
            if (r != null) _formulas['${baseOffset + r}:${parts[1]}'] = entry.value;
          }
        }
      } else {
        _rows = [...p.rows];
        _formulas = Map.of(p.formulas);
        _selectedCell = null;
        _sortCol = null;
      }
      _loading = false;
      _loadingMore = false;
    });
    if (!append) {
      PreviewAnalytics.rendered(
        viewerKind: 'sheet',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: cacheHit,
        usedServerConvert: server,
      );
    }
  }

  Future<void> _switchToPdf() async {
    setState(() => _pdfMode = true);
    PreviewAnalytics.interacted(viewerKind: 'sheet', action: 'mode_toggle');
    if (_pdfBytes != null || _loadingPdf) return;
    setState(() => _loadingPdf = true);
    final art = await ref
        .read(backendProvider)
        .filePreview(computerId: widget.computerId, path: widget.path, kind: 'pdf')
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() {
      _pdfBytes = art?.bytes;
      _loadingPdf = false;
    });
  }

  List<({int originalRow, List<String> cells})> get _displayRows {
    var list = [
      for (var i = 0; i < _rows.length; i++) (originalRow: i, cells: _rows[i]),
    ];
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list.where((r) => r.cells.any((c) => c.toLowerCase().contains(q))).toList();
    }
    if (_sortCol != null) {
      final col = _sortCol!;
      list = [...list]..sort((a, b) {
          final va = col < a.cells.length ? a.cells[col] : '';
          final vb = col < b.cells.length ? b.cells[col] : '';
          final na = num.tryParse(va.replaceAll(RegExp(r'[,$%]'), ''));
          final nb = num.tryParse(vb.replaceAll(RegExp(r'[,$%]'), ''));
          final cmp = (na != null && nb != null)
              ? na.compareTo(nb)
              : va.toLowerCase().compareTo(vb.toLowerCase());
          return _sortAsc ? cmp : -cmp;
        });
    }
    return list;
  }

  static String _colLetters(int index) {
    var n = index;
    var out = '';
    do {
      out = String.fromCharCode(65 + (n % 26)) + out;
      n = (n ~/ 26) - 1;
    } while (n >= 0);
    return out;
  }

  static bool _looksNumeric(String s) {
    final t = s.trim();
    if (t.isEmpty) return false;
    return RegExp(r'^[-+$€£¥]?\d[\d,]*(\.\d+)?%?$').hasMatch(t);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    final page = _page;
    if (page == null) {
      return widget.unsupported?.call() ??
          Center(child: Text(context.l10n.previewCouldNotOpenSpreadsheet));
    }

    if (_pdfMode) {
      return Column(
        children: [
          _buildTopBar(context, page, colCount: page.columns.length),
          Expanded(
            child: _loadingPdf
                ? const Center(child: CircularProgressIndicator())
                : _pdfBytes != null && mediaPluginsAvailable
                ? PdfPages(bytes: _pdfBytes!, name: '${widget.name}.pdf')
                : Center(
                    child: TextButton(
                      onPressed: () => setState(() => _pdfMode = false),
                      child: Text(context.l10n.previewReturnToGrid),
                    ),
                  ),
          ),
        ],
      );
    }

    final displayRows = _displayRows;
    final colCount = math.max(
      page.columns.length,
      displayRows.take(50).fold<int>(0, (m, r) => math.max(m, r.cells.length)),
    );
    final baseColWidths = [
      for (var c = 0; c < colCount; c++)
        (math.max(
                  c < page.columns.length ? page.columns[c].length : 2,
                  displayRows
                      .take(40)
                      .map((r) => c < r.cells.length ? r.cells[c].length : 0)
                      .fold<int>(0, math.max),
                ) *
                8.2 +
                28)
            .clamp(84.0, 260.0),
    ];
    final baseTableWidth = baseColWidths.fold<double>(0, (s, w) => s + w);
    const gutterWidth = 48.0;
    final hasMoreRows = page.truncated && _rows.length < page.totalRows;

    final selectedEntry =
        _selectedCell != null && _selectedCell!.$1 < displayRows.length && _selectedCell!.$2 < colCount
        ? displayRows[_selectedCell!.$1]
        : null;
    final selectedInfo = selectedEntry != null
        ? (
            refLabel: '${_colLetters(_selectedCell!.$2)}${selectedEntry.originalRow + 2}',
            value: _selectedCell!.$2 < selectedEntry.cells.length
                ? selectedEntry.cells[_selectedCell!.$2]
                : '',
            formula: _formulas['${selectedEntry.originalRow}:${_selectedCell!.$2}'],
          )
        : null;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () {
          setState(() => _showSearch = !_showSearch);
          PreviewAnalytics.interacted(viewerKind: 'sheet', action: 'search');
        },
        const SingleActivator(LogicalKeyboardKey.keyF, control: true): () {
          setState(() => _showSearch = !_showSearch);
          PreviewAnalytics.interacted(viewerKind: 'sheet', action: 'search');
        },
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTopBar(context, page, colCount: colCount),
          if (_showSearch && widget.allowPdfToggle)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
              child: SizedBox(
                height: 34,
                child: TextField(
                  controller: _searchCtrl,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  style: context.textTheme.bodySmall,
                  decoration: InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
                    prefixIcon: const Icon(LucideIcons.search, size: 15),
                    hintText: context.l10n.previewFilterRows,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            iconSize: 15,
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                            icon: const Icon(LucideIcons.x),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v.trim()),
                ),
              ),
            ),
          // Cell & formula inspector bar
          if (selectedInfo != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                border: Border(bottom: BorderSide(color: context.appColors.hairline)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      selectedInfo.refLabel,
                      style: AppText.mono.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      selectedInfo.formula != null
                          ? '${selectedInfo.formula}  →  ${selectedInfo.value}'
                          : selectedInfo.value,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.mono.copyWith(fontSize: 12),
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    iconSize: 16,
                    tooltip: context.l10n.previewCopyCell,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: selectedInfo.value));
                      PreviewAnalytics.action(
                        viewerKind: 'sheet',
                        fileName: widget.name,
                        action: 'copy_cell',
                      );
                      showSuccess(context, context.l10n.previewCopiedItem(selectedInfo.refLabel));
                    },
                    icon: const Icon(LucideIcons.copy),
                  ),
                ],
              ),
            ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final availWidth = math.max(0.0, constraints.maxWidth - gutterWidth - 1);
                final scale = (colCount > 0 && baseTableWidth > 0 && baseTableWidth < availWidth)
                    ? availWidth / baseTableWidth
                    : 1.0;
                final colWidths = [for (final w in baseColWidths) w * scale];
                final totalTableWidth = colWidths.fold<double>(0, (s, w) => s + w);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Pinned column header row
                    Container(
                      height: 36,
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
                        border: Border(bottom: BorderSide(color: context.appColors.hairline)),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: gutterWidth,
                            child: Center(
                              child: Text(
                                '#',
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                          VerticalDivider(width: 1, color: context.appColors.hairline),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: _headerScroll,
                              scrollDirection: Axis.horizontal,
                              child: SizedBox(
                                width: totalTableWidth,
                                child: Row(
                                  children: [
                                    for (var c = 0; c < colCount; c++)
                                      InkWell(
                                        onTap: () {
                                          setState(() {
                                            if (_sortCol == c) {
                                              if (_sortAsc) {
                                                _sortAsc = false;
                                              } else {
                                                _sortCol = null;
                                              }
                                            } else {
                                              _sortCol = c;
                                              _sortAsc = true;
                                            }
                                          });
                                          PreviewAnalytics.interacted(
                                            viewerKind: 'sheet',
                                            action: 'sort_column',
                                          );
                                        },
                                        child: Container(
                                          width: colWidths[c],
                                          height: 36,
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                          decoration: BoxDecoration(
                                            border: BorderDirectional(
                                              end: BorderSide(color: context.appColors.hairline),
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  c < page.columns.length &&
                                                          page.columns[c].isNotEmpty
                                                      ? page.columns[c]
                                                      : _colLetters(c),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: context.textTheme.labelMedium?.copyWith(
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                              if (_sortCol == c)
                                                Icon(
                                                  _sortAsc
                                                      ? LucideIcons.arrowUp
                                                      : LucideIcons.arrowDown,
                                                  size: 13,
                                                  color: scheme.primary,
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Virtualized data rows with true frozen left row-number gutter
                    Expanded(
                      child: displayRows.isEmpty
                          ? Center(
                              child: Text(
                                _searchQuery.isNotEmpty
                                    ? context.l10n.previewNoMatchingRows
                                    : context.l10n.previewEmptySheet,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            )
                          : Row(
                              children: [
                                // Frozen row-number column (scrolls vertically in lockstep with grid)
                                SizedBox(
                                  width: gutterWidth,
                                  child: ScrollConfiguration(
                                    behavior: ScrollConfiguration.of(
                                      context,
                                    ).copyWith(scrollbars: false),
                                    child: ListView.builder(
                                      controller: _gutterVertScroll,
                                      itemCount: displayRows.length + (hasMoreRows ? 1 : 0),
                                      itemExtent: 34,
                                      itemBuilder: (context, rowIdx) {
                                        if (rowIdx == displayRows.length) {
                                          return const SizedBox.shrink();
                                        }
                                        final zebra = rowIdx.isOdd;
                                        return Container(
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: zebra
                                                ? scheme.surfaceContainerLowest.withValues(
                                                    alpha: 0.6,
                                                  )
                                                : scheme.surfaceContainerLow.withValues(alpha: 0.4),
                                            border: Border(
                                              bottom: BorderSide(
                                                color: context.appColors.hairline.withValues(
                                                  alpha: 0.55,
                                                ),
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            '${displayRows[rowIdx].originalRow + 1}',
                                            style: context.textTheme.labelSmall?.copyWith(
                                              color: scheme.onSurfaceVariant,
                                              fontFeatures: const [FontFeature.tabularFigures()],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                VerticalDivider(width: 1, color: context.appColors.hairline),
                                // Horizontally & vertically virtualized data cells
                                Expanded(
                                  child: SingleChildScrollView(
                                    controller: _bodyScroll,
                                    scrollDirection: Axis.horizontal,
                                    child: SizedBox(
                                      width: totalTableWidth,
                                      child: ListView.builder(
                                        controller: _gridVertScroll,
                                        itemCount: displayRows.length + (hasMoreRows ? 1 : 0),
                                        itemExtent: 34,
                                        itemBuilder: (context, rowIdx) {
                                          if (rowIdx == displayRows.length) {
                                            return Align(
                                              alignment: AlignmentDirectional.centerStart,
                                              child: Padding(
                                                padding: const EdgeInsetsDirectional.only(start: 12),
                                                child: _loadingMore
                                                    ? const SizedBox(
                                                        width: 16,
                                                        height: 16,
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                        ),
                                                      )
                                                    : TextButton.icon(
                                                        onPressed: () => _fetchSheetPage(
                                                          sheet: _activeSheet,
                                                          offset: _rows.length,
                                                          append: true,
                                                        ),
                                                        icon: const Icon(
                                                          LucideIcons.plus,
                                                          size: 15,
                                                        ),
                                                        label: Text(
                                                          context.l10n.previewLoadMoreRows(
                                                            _rows.length,
                                                            page.totalRows,
                                                          ),
                                                        ),
                                                      ),
                                              ),
                                            );
                                          }
                                          final row = displayRows[rowIdx].cells;
                                          final zebra = rowIdx.isOdd;
                                          return DecoratedBox(
                                            decoration: BoxDecoration(
                                              color: zebra
                                                  ? scheme.surfaceContainerLowest.withValues(
                                                      alpha: 0.6,
                                                    )
                                                  : null,
                                              border: Border(
                                                bottom: BorderSide(
                                                  color: context.appColors.hairline.withValues(
                                                    alpha: 0.55,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                for (var c = 0; c < colCount; c++)
                                                  _GridCell(
                                                    width: colWidths[c],
                                                    value: c < row.length ? row[c] : '',
                                                    numeric:
                                                        c < row.length && _looksNumeric(row[c]),
                                                    selected:
                                                        _selectedCell?.$1 == rowIdx &&
                                                        _selectedCell?.$2 == c,
                                                    highlight: _searchQuery.isNotEmpty &&
                                                        c < row.length &&
                                                        row[c]
                                                            .toLowerCase()
                                                            .contains(_searchQuery.toLowerCase()),
                                                    onTap: () => setState(
                                                      () => _selectedCell = (rowIdx, c),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
          // Bottom sheet tabs (only when workbook has multiple sheets)
          if (page.sheets.length > 1)
            Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                border: Border(top: BorderSide(color: context.appColors.hairline)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: page.sheets.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 6),
                      itemBuilder: (context, idx) {
                        final s = page.sheets[idx];
                        final active = idx == _activeSheet;
                        return Center(
                          child: ChoiceChip(
                            label: Text(s.name),
                            selected: active,
                            visualDensity: VisualDensity.compact,
                            onSelected: (_) {
                              if (idx == _activeSheet) return;
                              PreviewAnalytics.interacted(
                                viewerKind: 'sheet',
                                action: 'sheet_switch',
                              );
                              _fetchSheetPage(sheet: idx, offset: 0, append: false);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.previewSheetStatus(page.totalRows, colCount),
                    style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, SheetPageModel page, {required int colCount}) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow.withValues(alpha: 0.7),
        border: Border(bottom: BorderSide(color: context.appColors.hairline)),
      ),
      child: Row(
        children: [
          if (widget.allowPdfToggle) ...[
            PreviewSegmentedControl<bool>(
              selected: _pdfMode,
              onChanged: (toPdf) {
                if (toPdf) {
                  _switchToPdf();
                } else {
                  setState(() => _pdfMode = false);
                }
              },
              segments: [
                (value: false, label: context.l10n.previewGrid, icon: LucideIcons.table2),
                (value: true, label: context.l10n.previewPrintPdf, icon: LucideIcons.fileText),
              ],
            ),
            const Spacer(),
            if (!_pdfMode)
              IconButton(
                visualDensity: VisualDensity.compact,
                iconSize: 17,
                tooltip: context.l10n.previewSearchSheet,
                color: _showSearch ? scheme.primary : null,
                onPressed: () {
                  setState(() => _showSearch = !_showSearch);
                  PreviewAnalytics.interacted(viewerKind: 'sheet', action: 'search');
                },
                icon: const Icon(LucideIcons.search),
              ),
          ] else ...[
            Expanded(
              child: SizedBox(
                height: 30,
                child: TextField(
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  style: context.textTheme.bodySmall,
                  decoration: InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
                    prefixIcon: const Icon(LucideIcons.search, size: 14),
                    prefixIconConstraints: const BoxConstraints(minWidth: 32, minHeight: 30),
                    hintText: context.l10n.previewFilterRows,
                    contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                            iconSize: 14,
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                            icon: const Icon(LucideIcons.x),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v.trim()),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              context.l10n.previewSheetStatus(page.totalRows, colCount),
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _GridCell extends StatelessWidget {
  const _GridCell({
    required this.width,
    required this.value,
    required this.numeric,
    required this.selected,
    required this.highlight,
    required this.onTap,
  });
  final double width;
  final String value;
  final bool numeric;
  final bool selected;
  final bool highlight;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: numeric ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
        decoration: BoxDecoration(
          color: selected
              ? scheme.primary.withValues(alpha: 0.14)
              : highlight
              ? Colors.amber.withValues(alpha: 0.25)
              : null,
          border: BorderDirectional(
            end: BorderSide(color: context.appColors.hairline.withValues(alpha: 0.55)),
          ),
        ),
        child: Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodySmall?.copyWith(
            fontFeatures: numeric ? const [FontFeature.tabularFigures()] : null,
          ),
        ),
      ),
    );
  }
}
