import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../widgets/chat_markdown.dart';
import 'preview_analytics.dart';
import 'preview_chrome.dart';

// ---------------------------------------------------------------------------
// 1. Native Diff Viewer (.diff / .patch)
// ---------------------------------------------------------------------------

class DiffView extends StatefulWidget {
  const DiffView({super.key, required this.text, required this.name});
  final String text;
  final String name;

  @override
  State<DiffView> createState() => _DiffViewState();
}

class _DiffViewState extends State<DiffView> {
  bool _rawMode = false;
  late List<String> _lines;
  int _additions = 0;
  int _deletions = 0;

  @override
  void initState() {
    super.initState();
    _parseLines();
  }

  @override
  void didUpdateWidget(covariant DiffView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) _parseLines();
  }

  void _parseLines() {
    _lines = widget.text.split('\n');
    var adds = 0;
    var dels = 0;
    for (final line in _lines) {
      if (line.startsWith('+') && !line.startsWith('+++')) {
        adds++;
      } else if (line.startsWith('-') && !line.startsWith('---')) {
        dels++;
      }
    }
    _additions = adds;
    _deletions = dels;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final lines = _lines;
    return Column(
      children: [
        _ModeToggleStrip(
          leftLabel: context.l10n.previewDiff,
          rightLabel: context.l10n.previewRaw,
          rightSelected: _rawMode,
          onChanged: (raw) {
            setState(() => _rawMode = raw);
            PreviewAnalytics.interacted(viewerKind: 'diff', action: 'mode_toggle');
          },
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_additions > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F8B4C).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    '+$_additions',
                    style: AppText.mono.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1F8B4C),
                    ),
                  ),
                ),
              if (_deletions > 0) ...[
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD93025).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    '-$_deletions',
                    style: AppText.mono.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFD93025),
                    ),
                  ),
                ),
              ],
              const SizedBox(width: 4),
              IconButton(
                visualDensity: VisualDensity.compact,
                iconSize: 15,
                tooltip: context.l10n.previewCopyAll,
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: widget.text));
                  showSuccess(context, context.l10n.previewCopied);
                },
                icon: const Icon(LucideIcons.copy),
              ),
            ],
          ),
        ),
        Expanded(
          child: _rawMode
              ? SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpace.md),
                  child: SelectableText(widget.text, style: AppText.mono.copyWith(fontSize: 12.5)),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: lines.length,
                  itemBuilder: (context, idx) {
                    final line = lines[idx];
                    final isAdd = line.startsWith('+') && !line.startsWith('+++');
                    final isDel = line.startsWith('-') && !line.startsWith('---');
                    final isHunk = line.startsWith('@@');
                    final isHeader = line.startsWith('diff ') ||
                        line.startsWith('index ') ||
                        line.startsWith('--- ') ||
                        line.startsWith('+++ ');

                    Color? bg;
                    Color fg = scheme.onSurface;
                    if (isAdd) {
                      bg = const Color(0xFF1F8B4C).withValues(alpha: 0.14);
                      fg = const Color(0xFF1F8B4C);
                    } else if (isDel) {
                      bg = const Color(0xFFD93025).withValues(alpha: 0.14);
                      fg = const Color(0xFFD93025);
                    } else if (isHunk) {
                      bg = scheme.primary.withValues(alpha: 0.10);
                      fg = scheme.primary;
                    } else if (isHeader) {
                      bg = scheme.surfaceContainerLow;
                      fg = scheme.onSurfaceVariant;
                    }

                    return Container(
                      color: bg,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text(
                              '${idx + 1}',
                              textAlign: TextAlign.right,
                              style: AppText.mono.copyWith(
                                fontSize: 11,
                                color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SelectableText(
                              line,
                              style: AppText.mono.copyWith(
                                fontSize: 12.5,
                                color: fg,
                                fontWeight: isHeader || isHunk ? FontWeight.w700 : FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 2. Collapsible JSON / JSONL Tree Viewer
// ---------------------------------------------------------------------------

class JsonTreeView extends StatefulWidget {
  const JsonTreeView({
    super.key,
    required this.text,
    required this.name,
    required this.rawFallback,
  });
  final String text;
  final String name;
  final Widget rawFallback;

  @override
  State<JsonTreeView> createState() => _JsonTreeViewState();
}

class _JsonTreeViewState extends State<JsonTreeView> {
  bool _rawMode = false;
  String _filter = '';
  dynamic _parsed;
  bool _parseFailed = false;

  @override
  void initState() {
    super.initState();
    _parseJson();
  }

  @override
  void didUpdateWidget(covariant JsonTreeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) _parseJson();
  }

  void _parseJson() {
    _parseFailed = false;
    try {
      final trimmed = widget.text.trim();
      if (trimmed.contains('\n') && !trimmed.startsWith('[') && trimmed.startsWith('{')) {
        // Support JSONL / NDJSON
        try {
          _parsed = jsonDecode(trimmed);
        } catch (_) {
          _parsed = trimmed
              .split('\n')
              .where((l) => l.trim().isNotEmpty)
              .map((l) => jsonDecode(l))
              .toList();
        }
      } else {
        _parsed = jsonDecode(trimmed);
      }
    } catch (_) {
      _parseFailed = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_parseFailed) return widget.rawFallback;
    return Column(
      children: [
        _ModeToggleStrip(
          leftLabel: context.l10n.previewTree,
          rightLabel: context.l10n.previewRaw,
          rightSelected: _rawMode,
          onChanged: (raw) {
            setState(() => _rawMode = raw);
            PreviewAnalytics.interacted(viewerKind: 'json_tree', action: 'mode_toggle');
          },
          trailing: _rawMode
              ? null
              : SizedBox(
                  width: 180,
                  height: 32,
                  child: TextField(
                    textInputAction: TextInputAction.search,
                    autocorrect: false,
                    enableSuggestions: false,
                    style: context.textTheme.bodySmall,
                    decoration: InputDecoration(
                      isDense: true,
                      prefixIcon: const Icon(LucideIcons.search, size: 14),
                      hintText: context.l10n.previewFilterKeys,
                      contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onChanged: (v) => setState(() => _filter = v.trim().toLowerCase()),
                  ),
                ),
        ),
        Expanded(
          child: _rawMode
              ? widget.rawFallback
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpace.md),
                  child: _JsonNodeTile(
                    keyLabel: 'root', // l10n-ok: JSON root node key
                    value: _parsed,
                    path: r'$',
                    depth: 0,
                    filter: _filter,
                    initiallyExpanded: true,
                  ),
                ),
        ),
      ],
    );
  }
}

class _JsonNodeTile extends StatefulWidget {
  const _JsonNodeTile({
    required this.keyLabel,
    required this.value,
    required this.path,
    required this.depth,
    required this.filter,
    this.initiallyExpanded = false,
  });
  final String keyLabel;
  final dynamic value;
  final String path;
  final int depth;
  final String filter;
  final bool initiallyExpanded;

  @override
  State<_JsonNodeTile> createState() => _JsonNodeTileState();
}

class _JsonNodeTileState extends State<_JsonNodeTile> {
  late bool _expanded = widget.initiallyExpanded || widget.depth < 1;

  static bool _subtreeMatches(String keyLabel, dynamic val, String filter, [int depth = 0]) {
    if (filter.isEmpty) return true;
    if (keyLabel.toLowerCase().contains(filter)) return true;
    if (val is Map<String, dynamic>) {
      if (depth > 16) return true;
      var checked = 0;
      for (final entry in val.entries) {
        if (++checked > 250) break;
        if (_subtreeMatches(entry.key, entry.value, filter, depth + 1)) return true;
      }
      return false;
    }
    if (val is List<dynamic>) {
      if (depth > 16) return true;
      final limit = val.length < 250 ? val.length : 250;
      for (var i = 0; i < limit; i++) {
        if (_subtreeMatches('[$i]', val[i], filter, depth + 1)) return true;
      }
      return false;
    }
    return val.toString().toLowerCase().contains(filter);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final val = widget.value;
    final isMap = val is Map<String, dynamic>;
    final isList = val is List<dynamic>;

    if (widget.filter.isNotEmpty && !_subtreeMatches(widget.keyLabel, val, widget.filter)) {
      return const SizedBox.shrink();
    }

    if (!isMap && !isList) {
      if (widget.filter.isNotEmpty &&
          !widget.keyLabel.toLowerCase().contains(widget.filter) &&
          !val.toString().toLowerCase().contains(widget.filter)) {
        return const SizedBox.shrink();
      }
      final Color valueColor;
      final String formatted;
      if (val == null) {
        valueColor = scheme.onSurfaceVariant;
        formatted = 'null';
      } else if (val is bool) {
        valueColor = const Color(0xFF7C3AED);
        formatted = '$val';
      } else if (val is num) {
        valueColor = const Color(0xFF0E7C94);
        formatted = '$val';
      } else {
        valueColor = const Color(0xFF1F8B4C);
        formatted = '"$val"';
      }
      return InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () {
          Clipboard.setData(ClipboardData(text: '$val'));
          showSuccess(context, context.l10n.previewCopiedItem(widget.path));
        },
        child: Padding(
          padding: EdgeInsets.fromLTRB(widget.depth * 16.0 + 18, 3, 8, 3),
          child: RichText(
            text: TextSpan(
              style: AppText.mono.copyWith(fontSize: 12.5, color: scheme.onSurface),
              children: [
                TextSpan(
                  text: '${widget.keyLabel}: ',
                  style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600),
                ),
                TextSpan(text: formatted, style: TextStyle(color: valueColor)),
              ],
            ),
          ),
        ),
      );
    }

    final count = isMap ? val.length : val.length;
    final badge = isMap ? '{$count}' : '[$count]';
    final effectiveExpanded = _expanded || widget.filter.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: EdgeInsets.fromLTRB(widget.depth * 16.0, 4, 8, 4),
            child: Row(
              children: [
                Icon(
                  effectiveExpanded ? LucideIcons.chevronDown : LucideIcons.chevronRight,
                  size: 14,
                  color: scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
                Text(
                  widget.keyLabel,
                  style: AppText.mono.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  badge,
                  style: AppText.mono.copyWith(fontSize: 11, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
        if (effectiveExpanded) ...[
          if (isMap)
            for (final entry in val.entries.take(250))
              _JsonNodeTile(
                keyLabel: entry.key,
                value: entry.value,
                path: '${widget.path}.${entry.key}',
                depth: widget.depth + 1,
                filter: widget.filter,
              )
          else
            for (var i = 0; i < val.length && i < 250; i++)
              _JsonNodeTile(
                keyLabel: '[$i]',
                value: val[i],
                path: '${widget.path}[$i]',
                depth: widget.depth + 1,
                filter: widget.filter,
              ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 3. Jupyter Notebook Viewer (.ipynb)
// ---------------------------------------------------------------------------

class NotebookView extends StatefulWidget {
  const NotebookView({
    super.key,
    required this.text,
    required this.name,
    required this.rawFallback,
  });
  final String text;
  final String name;
  final Widget rawFallback;

  @override
  State<NotebookView> createState() => _NotebookViewState();
}

class _NotebookViewState extends State<NotebookView> {
  bool _rawMode = false;
  List<Map<String, dynamic>>? _cells;

  @override
  void initState() {
    super.initState();
    _parseCells();
  }

  @override
  void didUpdateWidget(covariant NotebookView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) _parseCells();
  }

  void _parseCells() {
    try {
      final doc = jsonDecode(widget.text) as Map<String, dynamic>;
      _cells = (doc['cells'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();
    } catch (_) {
      _cells = null;
    }
  }

  static String _joinSource(dynamic src) {
    if (src is String) return src;
    if (src is List) return src.map((e) => e.toString()).join();
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_cells == null) return widget.rawFallback;

    return Column(
      children: [
        _ModeToggleStrip(
          leftLabel: context.l10n.previewNotebook,
          rightLabel: context.l10n.previewRawJson,
          rightSelected: _rawMode,
          onChanged: (raw) {
            setState(() => _rawMode = raw);
            PreviewAnalytics.interacted(viewerKind: 'notebook', action: 'mode_toggle');
          },
        ),
        Expanded(
          child: _rawMode
              ? widget.rawFallback
              : ListView.separated(
                  padding: const EdgeInsets.all(AppSpace.md),
                  itemCount: _cells!.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpace.md),
                  itemBuilder: (context, idx) {
                    final cell = _cells![idx];
                    final type = (cell['cell_type'] as String?) ?? 'code';
                    final source = _joinSource(cell['source']);
                    if (type == 'markdown') {
                      return ChatMarkdown(data: source);
                    }
                    final execCount = cell['execution_count'];
                    final outputs = (cell['outputs'] as List<dynamic>? ?? const [])
                        .whereType<Map<String, dynamic>>()
                        .toList();

                    return Container(
                      decoration: BoxDecoration(
                        color: context.appColors.codeBackground,
                        borderRadius: BorderRadius.circular(AppRadius.row),
                        border: Border.all(color: context.appColors.hairline),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 6, 8, 4),
                            child: Row(
                              children: [
                                Text(
                                  'In [${execCount ?? ' '}]:', // l10n-ok: Jupyter cell prompt syntax
                                  style: AppText.mono.copyWith(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: scheme.primary,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  iconSize: 14,
                                  tooltip: context.l10n.previewCopyCell,
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: source));
                                    showSuccess(context, context.l10n.previewCellCopied);
                                  },
                                  icon: const Icon(LucideIcons.copy),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                            child: SelectableText(
                              source,
                              style: AppText.mono.copyWith(fontSize: 12.5, height: 1.45),
                            ),
                          ),
                          if (outputs.isNotEmpty) ...[
                            Divider(height: 1, color: context.appColors.hairline),
                            Container(
                              padding: const EdgeInsets.all(12),
                              color: scheme.surface.withValues(alpha: 0.65),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (final out in outputs) _NotebookOutputWidget(output: out),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _NotebookOutputWidget extends StatelessWidget {
  const _NotebookOutputWidget({required this.output});
  final Map<String, dynamic> output;

  static String _join(dynamic v) => v is List ? v.map((e) => e.toString()).join() : '${v ?? ''}';

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final outType = output['output_type'] as String? ?? '';
    if (outType == 'stream') {
      return SelectableText(
        _join(output['text']),
        style: AppText.mono.copyWith(fontSize: 12),
      );
    }
    if (outType == 'error') {
      final ename = output['ename'] ?? 'Error';
      final evalue = output['evalue'] ?? '';
      return SelectableText(
        '$ename: $evalue',
        style: AppText.mono.copyWith(fontSize: 12, color: scheme.error),
      );
    }
    final data = output['data'] as Map<String, dynamic>?;
    if (data == null) return const SizedBox.shrink();
    if (data['image/png'] != null) {
      try {
        final b64 = _join(data['image/png']).replaceAll(RegExp(r'\s+'), '');
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Image.memory(base64Decode(b64), fit: BoxFit.contain),
        );
      } catch (_) {}
    }
    if (data['image/jpeg'] != null) {
      try {
        final b64 = _join(data['image/jpeg']).replaceAll(RegExp(r'\s+'), '');
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Image.memory(base64Decode(b64), fit: BoxFit.contain),
        );
      } catch (_) {}
    }
    if (data['image/svg+xml'] != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: SvgPicture.string(_join(data['image/svg+xml'])),
      );
    }
    if (data['text/plain'] != null) {
      return SelectableText(
        _join(data['text/plain']),
        style: AppText.mono.copyWith(fontSize: 12),
      );
    }
    return const SizedBox.shrink();
  }
}

class _ModeToggleStrip extends StatelessWidget {
  const _ModeToggleStrip({
    required this.leftLabel,
    required this.rightLabel,
    required this.rightSelected,
    required this.onChanged,
    this.trailing,
  });
  final String leftLabel;
  final String rightLabel;
  final bool rightSelected;
  final ValueChanged<bool> onChanged;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow.withValues(alpha: 0.7),
        border: Border(bottom: BorderSide(color: context.appColors.hairline)),
      ),
      child: Row(
        children: [
          PreviewSegmentedControl<bool>(
            selected: rightSelected,
            onChanged: onChanged,
            segments: [
              (value: false, label: leftLabel, icon: null),
              (value: true, label: rightLabel, icon: null),
            ],
          ),
          const Spacer(),
          ?trailing,
        ],
      ),
    );
  }
}
