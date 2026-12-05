import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:re_highlight/languages/bash.dart';
import 'package:re_highlight/languages/cpp.dart';
import 'package:re_highlight/languages/csharp.dart';
import 'package:re_highlight/languages/css.dart';
import 'package:re_highlight/languages/dart.dart';
import 'package:re_highlight/languages/diff.dart';
import 'package:re_highlight/languages/dockerfile.dart';
import 'package:re_highlight/languages/go.dart';
import 'package:re_highlight/languages/graphql.dart';
import 'package:re_highlight/languages/ini.dart';
import 'package:re_highlight/languages/java.dart';
import 'package:re_highlight/languages/javascript.dart';
import 'package:re_highlight/languages/json.dart';
import 'package:re_highlight/languages/kotlin.dart';
import 'package:re_highlight/languages/lua.dart';
import 'package:re_highlight/languages/makefile.dart';
import 'package:re_highlight/languages/markdown.dart';
import 'package:re_highlight/languages/nix.dart';
import 'package:re_highlight/languages/php.dart';
import 'package:re_highlight/languages/powershell.dart';
import 'package:re_highlight/languages/protobuf.dart';
import 'package:re_highlight/languages/python.dart';
import 'package:re_highlight/languages/r.dart';
import 'package:re_highlight/languages/ruby.dart';
import 'package:re_highlight/languages/rust.dart';
import 'package:re_highlight/languages/scala.dart';
import 'package:re_highlight/languages/scss.dart';
import 'package:re_highlight/languages/sql.dart';
import 'package:re_highlight/languages/swift.dart';
import 'package:re_highlight/languages/typescript.dart';
import 'package:re_highlight/languages/xml.dart';
import 'package:re_highlight/languages/yaml.dart';
import 'package:re_highlight/re_highlight.dart';
import 'package:re_highlight/styles/github-dark.dart';
import 'package:re_highlight/styles/github.dart';

import '../../../core/backend.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/bottom_padding.dart';
import '../../files/file_preview.dart';
import '../widgets/chat_markdown.dart';
import 'archive_view.dart';
import 'chat_audio.dart';
import 'chat_pdf.dart';
import 'chat_video.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';
import 'preview_chrome.dart';
import 'rich_extra_views.dart';
import 'slide_deck_view.dart';
import 'spreadsheet_view.dart';
import 'structured_views.dart';

/// Universal native file preview dispatcher (FILE-PREVIEWS-PLAN §3–§4).
/// Zero WebViews: every format renders natively in Flutter or via cached server artifacts.
class PreviewBody extends StatelessWidget {
  const PreviewBody({
    super.key,
    required this.name,
    required this.bytes,
    required this.computerId,
    required this.path,
    required this.onOpen,
    required this.unsupported,
    this.onOpenNested,
  });

  final String name;
  final Uint8List bytes;
  final String computerId;
  final String path;
  final VoidCallback onOpen;
  final Widget Function([String? hint]) unsupported;
  final void Function(String name, Uint8List bytes)? onOpenNested;

  AttachmentRef get _ref => AttachmentRef(
    path: path,
    name: name,
    mimeType: mimeFor(name),
    size: bytes.length,
  );

  bool get _hasServerSource => path.startsWith('media:') || computerId.isNotEmpty;

  static bool _looksLikeLottieJson(String text) {
    if (!text.contains('"layers"') || !text.contains('"fr"')) return false;
    try {
      final m = jsonDecode(text);
      return m is Map<String, dynamic> &&
          m['v'] is String &&
          m['fr'] is num &&
          m['layers'] is List;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final mime = mimeFor(name);
    final ext = fileExtOf(name);

    // 1. Presentations (.pptx, .ppt, .odp, .ppsx, .key) -> Flagship Slide Deck Viewer
    if (presentationExts.contains(ext)) {
      if (!_hasServerSource) return unsupported();
      return SlideDeckView(
        computerId: computerId,
        path: path,
        name: name,
        unsupported: unsupported,
      );
    }

    // 2. Spreadsheets (.xlsx, .xls, .ods, .parquet) -> Interactive Multi-Sheet Grid + Print PDF
    if (ext == 'xlsx' || ext == 'xls' || ext == 'ods' || ext == 'parquet') {
      if (!_hasServerSource) return unsupported();
      return SpreadsheetView(
        name: name,
        computerId: computerId,
        path: path,
        allowPdfToggle: ext != 'parquet',
        unsupported: unsupported,
      );
    }

    // 3. Archives (.zip, .tar, .tar.gz, .tgz, .7z, .rar) -> Recursive Archive Browser
    if (archiveExts.contains(ext)) {
      return ArchiveView(
        name: name,
        bytes: bytes,
        computerId: computerId,
        path: path,
        onOpenNested: onOpenNested ?? (_, _) {},
        unsupported: unsupported,
      );
    }

    // 4. Databases (.sqlite, .sqlite3, .db, .duckdb) -> Database Table & Schema Browser
    if (databaseExts.contains(ext)) {
      if (!_hasServerSource) return unsupported();
      return DatabaseView(
        computerId: computerId,
        path: path,
        name: name,
        unsupported: unsupported,
      );
    }

    // 5. Email (.eml, .msg) -> Native Email Reader (with recursive attachment preview)
    if (emailExts.contains(ext)) {
      if (!_hasServerSource) return unsupported();
      return EmailView(
        computerId: computerId,
        path: path,
        name: name,
        onOpenNested: onOpenNested,
        unsupported: unsupported,
      );
    }

    // 6. Fonts (.ttf, .otf) -> Live Font Specimen
    if (fontExts.contains(ext)) {
      return FontSpecimenView(bytes: bytes, name: name);
    }

    // 7. Lottie animations (.lottie)
    if (lottieExts.contains(ext)) {
      return LottiePreviewView(bytes: bytes);
    }

    // 8. Core media kinds (SVG, Images/RAW, Video, Audio, PDF, Office/Ebook docs)
    switch (mediaKindOf(name, mime)) {
      case MediaKind.svg:
        return _SvgPreview(
          bytes: bytes,
          unsupported: unsupported,
        );
      case MediaKind.image || MediaKind.gif:
        if (needsServerImageConvert(ext) && _hasServerSource) {
          return ServerImageConvertView(
            computerId: computerId,
            path: path,
            name: name,
            unsupported: unsupported,
          );
        }
        return _ZoomableImageView(bytes: bytes, unsupported: unsupported);
      case MediaKind.video:
        if (exoticVideoExts.contains(ext) && _hasServerSource) {
          return TranscodedMediaView(
            computerId: computerId,
            path: path,
            name: name,
            isVideo: true,
            onOpen: onOpen,
            unsupported: unsupported,
          );
        }
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.md),
            child: ChatVideo(
              attachment: _ref,
              computerId: computerId.isEmpty ? null : computerId,
              maxWidth: 720,
            ),
          ),
        );
      case MediaKind.audio:
        if (exoticAudioExts.contains(ext) && _hasServerSource) {
          return TranscodedMediaView(
            computerId: computerId,
            path: path,
            name: name,
            isVideo: false,
            onOpen: onOpen,
            unsupported: unsupported,
          );
        }
        return Center(
          child: ChatAudio(
            attachment: _ref,
            computerId: computerId.isEmpty ? null : computerId,
          ),
        );
      case MediaKind.pdf:
        if (!mediaPluginsAvailable) return unsupported();
        return PdfPages(bytes: bytes, name: name);
      case MediaKind.office:
        if (!_hasServerSource) return unsupported();
        return _OfficePreview(
          computerId: computerId,
          path: path,
          name: name,
          unsupported: unsupported,
        );
      case MediaKind.other:
        break;
    }

    // 9. Text, structured data, code, notebooks, diffs, calendar, contacts, subtitles, HTML/diagrams
    final isText =
        mime.startsWith('text/') ||
        mime == 'application/json' ||
        mime == 'application/x-ndjson' ||
        mime == 'text/tab-separated-values' ||
        mime == 'application/x-subrip' ||
        diffExts.contains(ext) ||
        notebookExts.contains(ext) ||
        renderedWebOrDiagramExts.contains(ext) ||
        calendarExts.contains(ext) ||
        contactExts.contains(ext) ||
        subtitleExts.contains(ext);

    if (!isText) {
      if (bytes.isNotEmpty) {
        return BinaryMetadataFallback(name: name, bytes: bytes, onOpen: onOpen);
      }
      return unsupported(context.l10n.previewUnavailable);
    }

    final text = utf8.decode(
      bytes.length > 400 * 1024 ? bytes.sublist(0, 400 * 1024) : bytes,
      allowMalformed: true,
    );

    if (ext == 'csv' || ext == 'tsv') {
      return KeyedSubtree(
        key: const Key('csvTable'),
        child: SpreadsheetView(name: name, localBytes: bytes),
      );
    }

    if (calendarExts.contains(ext)) {
      return CalendarCardView(text: text, name: name);
    }

    if (contactExts.contains(ext)) {
      return ContactCardView(text: text, name: name);
    }

    if (subtitleExts.contains(ext)) {
      return SubtitleView(text: text, name: name);
    }

    if (diffExts.contains(ext)) {
      return DiffView(text: text, name: name);
    }

    if (notebookExts.contains(ext)) {
      return NotebookView(
        text: text,
        name: name,
        rawFallback: _CodeView(text: text, language: 'json'),
      );
    }

    if (jsonExts.contains(ext) || mime == 'application/json') {
      if (ext == 'json' && _looksLikeLottieJson(text)) {
        return LottiePreviewView(bytes: bytes);
      }
      return JsonTreeView(
        text: text,
        name: name,
        rawFallback: _CodeView(text: text, language: 'json'),
      );
    }

    if (mime == 'text/markdown' || ext == 'md' || ext == 'markdown' || ext == 'mdx') {
      return _MarkdownPreview(text: text);
    }

    final htmlFooter = ext == 'html' || ext == 'htm'
        ? Padding(
            padding: const EdgeInsets.only(top: AppSpace.sm),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                key: const Key('openInBrowser'),
                onPressed: onOpen,
                icon: const Icon(LucideIcons.globe, size: 18),
                label: Text(
                  opensInDefaultApp ? context.l10n.openInBrowser : context.l10n.shareFile,
                ),
              ),
            ),
          )
        : null;

    final codeWidget = _CodeView(
      text: text,
      language: _languageFor(ext),
      footer: htmlFooter,
    );

    if (renderedWebOrDiagramExts.contains(ext) && _hasServerSource) {
      return RenderedWebOrDiagramView(
        computerId: computerId,
        path: path,
        name: name,
        sourceView: codeWidget,
      );
    }

    return codeWidget;
  }
}

class _ZoomableImageView extends StatefulWidget {
  const _ZoomableImageView({required this.bytes, required this.unsupported});
  final Uint8List bytes;
  final Widget Function([String? hint]) unsupported;

  @override
  State<_ZoomableImageView> createState() => _ZoomableImageViewState();
}

class _ZoomableImageViewState extends State<_ZoomableImageView> {
  int _quarterTurns = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InteractiveViewer(
          maxScale: 8,
          child: Center(
            child: RotatedBox(
              quarterTurns: _quarterTurns,
              child: Image.memory(
                widget.bytes,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => widget.unsupported(),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 14,
          end: 14,
          child: IconButton.filledTonal(
            tooltip: context.l10n.previewRotate90,
            onPressed: () => setState(() => _quarterTurns = (_quarterTurns + 1) % 4),
            icon: const Icon(LucideIcons.rotateCw, size: 18),
          ),
        ),
      ],
    );
  }
}

class _SvgPreview extends StatefulWidget {
  const _SvgPreview({required this.bytes, required this.unsupported});
  final Uint8List bytes;
  final Widget Function([String? hint]) unsupported;

  @override
  State<_SvgPreview> createState() => _SvgPreviewState();
}

class _SvgPreviewState extends State<_SvgPreview> {
  bool _source = false;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow.withValues(alpha: 0.7),
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PreviewSegmentedControl<bool>(
                selected: _source,
                onChanged: (src) {
                  setState(() => _source = src);
                  PreviewAnalytics.interacted(viewerKind: 'svg', action: 'mode_toggle');
                },
                segments: [
                  (value: false, label: context.l10n.previewRendered, icon: LucideIcons.eye),
                  (value: true, label: context.l10n.previewSource, icon: LucideIcons.codeXml),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _source
              ? _CodeView(
                  text: utf8.decode(widget.bytes, allowMalformed: true),
                  language: 'xml',
                )
              : InteractiveViewer(
                  maxScale: 8,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpace.lg),
                      child: SvgPicture.memory(
                        widget.bytes,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => widget.unsupported(),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _MarkdownPreview extends StatefulWidget {
  const _MarkdownPreview({required this.text});
  final String text;

  @override
  State<_MarkdownPreview> createState() => _MarkdownPreviewState();
}

class _MarkdownPreviewState extends State<_MarkdownPreview> {
  bool _source = false;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow.withValues(alpha: 0.7),
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PreviewSegmentedControl<bool>(
                selected: _source,
                onChanged: (src) {
                  setState(() => _source = src);
                  PreviewAnalytics.interacted(viewerKind: 'markdown', action: 'mode_toggle');
                },
                segments: [
                  (value: false, label: context.l10n.previewRendered, icon: LucideIcons.eye),
                  (value: true, label: context.l10n.previewSource, icon: LucideIcons.codeXml),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _source
              ? _CodeView(text: widget.text, language: 'markdown')
              : SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpace.lg,
                    AppSpace.lg,
                    AppSpace.lg,
                    BottomPadding.of(context, minimum: AppSpace.lg),
                  ),
                  child: ChatMarkdown(data: widget.text),
                ),
        ),
      ],
    );
  }
}

class _OfficePreview extends ConsumerStatefulWidget {
  const _OfficePreview({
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
  ConsumerState<_OfficePreview> createState() => _OfficePreviewState();
}

class _OfficePreviewState extends ConsumerState<_OfficePreview> {
  final _sw = Stopwatch()..start();
  late final Future<Uint8List?> _pdf = _fetchPdf();

  Future<Uint8List?> _fetchPdf() async {
    final backend = ref.read(backendProvider);
    final art = await backend
        .filePreview(computerId: widget.computerId, path: widget.path, kind: 'pdf')
        .catchError((Object _) => null);
    if (art != null) {
      PreviewAnalytics.rendered(
        viewerKind: 'pdf',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: art.cacheHit,
        usedServerConvert: true,
      );
      return art.bytes;
    }
    // Backwards-compatible fallback to legacy computerFilePdf route.
    if (widget.computerId.isNotEmpty && !widget.path.startsWith('media:')) {
      final legacy = await backend
          .computerFilePdf(widget.computerId, widget.path)
          .catchError((Object _) => null);
      if (legacy != null) {
        PreviewAnalytics.rendered(
          viewerKind: 'pdf',
          fileName: widget.name,
          durationMs: _sw.elapsedMilliseconds,
          usedServerConvert: true,
        );
        return legacy;
      }
    }
    PreviewAnalytics.failed(
      viewerKind: 'pdf',
      fileName: widget.name,
      surface: widget.path.startsWith('media:') ? 'chat' : 'computer_files',
      reason: 'convert_failed',
    );
    return null;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Uint8List?>(
    future: _pdf,
    builder: (context, snap) {
      if (snap.connectionState != ConnectionState.done) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: AppSpace.md),
              Text(
                context.l10n.convertingToPdf,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      }
      final pdf = snap.data;
      if (pdf == null || !mediaPluginsAvailable) {
        return widget.unsupported();
      }
      return PdfPages(bytes: pdf, name: '${widget.name}.pdf');
    },
  );
}

/// Legacy CSV table kept for backwards-compatibility with direct unit/widget tests.
class CsvTable extends StatelessWidget {
  const CsvTable({
    super.key,
    required this.text,
    this.separator = ',',
    this.maxRows = 500,
  });
  final String text;
  final String separator;
  final int maxRows;

  @override
  Widget build(BuildContext context) {
    final all = parseCsv(text, separator: separator, maxRows: maxRows + 1);
    if (all.isEmpty) return const SizedBox.shrink();
    final header = all.first;
    final rows = all.skip(1).take(maxRows).toList();
    final columns = all.fold<int>(0, (n, r) => math.max(n, r.length));
    final widths = [
      for (var c = 0; c < columns; c++)
        (all
                        .take(60)
                        .map((r) => c < r.length ? r[c].length : 0)
                        .fold<int>(0, math.max) *
                    7.5 +
                24)
            .clamp(64.0, 280.0),
    ];
    final total = widths.fold<double>(0, (a, b) => a + b);
    final scheme = context.colorScheme;
    final hairline = context.appColors.hairline;
    Widget row(List<String> cells, {bool head = false, int index = 0}) => Container(
      decoration: BoxDecoration(
        color: head
            ? scheme.surfaceContainerHigh
            : (index.isOdd ? scheme.surfaceContainerLowest : null),
        border: Border(bottom: BorderSide(color: hairline)),
      ),
      child: Row(
        children: [
          for (var c = 0; c < columns; c++)
            SizedBox(
              width: widths[c],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  c < cells.length ? cells[c] : '',
                  maxLines: head ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                  style: head
                      ? context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)
                      : context.textTheme.bodySmall,
                ),
              ),
            ),
        ],
      ),
    );
    return Column(
      key: const Key('csvTable'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Scrollbar(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: total,
                child: Column(
                  children: [
                    row(header, head: true),
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.only(
                          bottom: BottomPadding.of(context, minimum: AppSpace.md),
                        ),
                        itemCount: rows.length,
                        itemBuilder: (_, i) => row(rows[i], index: i),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (all.length > maxRows + 1)
          Padding(
            padding: const EdgeInsets.all(AppSpace.sm),
            child: Text(
              context.l10n.tableFirstRows(maxRows),
              textAlign: TextAlign.center,
              style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

/// Splits CSV text into rows of cells: quoted cells may hold separators, newlines and doubled
/// quotes.
List<List<String>> parseCsv(
  String text, {
  String separator = ',',
  int maxRows = 1 << 30,
}) {
  final rows = <List<String>>[];
  var row = <String>[];
  final cell = StringBuffer();
  var quoted = false;
  for (var i = 0; i < text.length && rows.length < maxRows; i++) {
    final ch = text[i];
    if (quoted) {
      if (ch == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          quoted = false;
        }
      } else {
        cell.write(ch);
      }
    } else if (ch == '"' && cell.isEmpty) {
      quoted = true;
    } else if (ch == separator) {
      row.add(cell.toString());
      cell.clear();
    } else if (ch == '\n' || ch == '\r') {
      if (ch == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      row.add(cell.toString());
      cell.clear();
      if (!(row.length == 1 && row.first.isEmpty)) rows.add(row);
      row = <String>[];
    } else {
      cell.write(ch);
    }
  }
  if ((cell.isNotEmpty || row.isNotEmpty) && rows.length < maxRows) {
    row.add(cell.toString());
    rows.add(row);
  }
  return rows;
}

String? _languageFor(String ext) => switch (ext) {
  'json' || 'jsonl' || 'ndjson' || 'geojson' => 'json',
  'yaml' || 'yml' => 'yaml',
  'xml' || 'html' || 'htm' || 'svg' || 'vue' || 'svelte' => 'xml',
  'css' => 'css',
  'scss' || 'less' => 'scss',
  'js' || 'jsx' || 'mjs' || 'cjs' => 'javascript',
  'ts' || 'tsx' || 'mts' || 'cts' => 'typescript',
  'dart' => 'dart',
  'py' => 'python',
  'rb' => 'ruby',
  'go' => 'go',
  'rs' => 'rust',
  'java' => 'java',
  'kt' || 'kts' => 'kotlin',
  'swift' => 'swift',
  'c' || 'h' || 'cpp' || 'cc' || 'hpp' => 'cpp',
  'cs' => 'csharp',
  'php' => 'php',
  'sh' || 'bash' || 'zsh' || 'fish' => 'bash',
  'ps1' => 'powershell',
  'sql' => 'sql',
  'ini' || 'toml' || 'conf' || 'cfg' || 'env' => 'ini',
  'diff' || 'patch' => 'diff',
  'dockerfile' => 'dockerfile',
  'makefile' => 'makefile',
  'graphql' || 'gql' => 'graphql',
  'proto' => 'protobuf',
  'lua' => 'lua',
  'r' => 'r',
  'scala' => 'scala',
  'nix' => 'nix',
  'md' || 'markdown' || 'mdx' => 'markdown',
  _ => null,
};

final Highlight _highlight = Highlight()
  ..registerLanguages({
    'json': langJson,
    'yaml': langYaml,
    'xml': langXml,
    'css': langCss,
    'scss': langScss,
    'javascript': langJavascript,
    'typescript': langTypescript,
    'dart': langDart,
    'python': langPython,
    'ruby': langRuby,
    'go': langGo,
    'rust': langRust,
    'java': langJava,
    'kotlin': langKotlin,
    'swift': langSwift,
    'cpp': langCpp,
    'csharp': langCsharp,
    'php': langPhp,
    'bash': langBash,
    'powershell': langPowershell,
    'sql': langSql,
    'ini': langIni,
    'diff': langDiff,
    'dockerfile': langDockerfile,
    'makefile': langMakefile,
    'graphql': langGraphql,
    'protobuf': langProtobuf,
    'lua': langLua,
    'r': langR,
    'scala': langScala,
    'nix': langNix,
    'markdown': langMarkdown,
  });

/// Pro Code Viewer (FILE-PREVIEWS-PLAN §4.5):
/// syntax highlighting (30+ languages), line numbers, wrap toggle, copy-all, and search.
class _CodeView extends StatefulWidget {
  const _CodeView({required this.text, this.language, this.footer});
  final String text;
  final String? language;
  final Widget? footer;

  @override
  State<_CodeView> createState() => _CodeViewState();
}

class _CodeViewState extends State<_CodeView> {
  bool _wrap = true;
  bool _showSearch = false;
  String _query = '';
  final _searchCtrl = TextEditingController();
  List<String>? _cachedLines;
  String? _cachedSpanSource;
  String? _cachedSpanLang;
  bool? _cachedSpanDark;
  Color? _cachedSpanFg;
  TextSpan? _cachedSpan;

  List<String> get _lines => _cachedLines ??= widget.text.split('\n');

  @override
  void didUpdateWidget(covariant _CodeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text || oldWidget.language != widget.language) {
      _cachedLines = null;
      _cachedSpanSource = null;
      _cachedSpan = null;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  TextSpan? _span(BuildContext context, String source) {
    final lang = widget.language;
    if (lang == null || source.length > 200 * 1024) return null;
    final isDark = context.isDark;
    final fg = context.colorScheme.onSurface;
    if (_cachedSpanSource == source &&
        _cachedSpanLang == lang &&
        _cachedSpanDark == isDark &&
        _cachedSpanFg == fg) {
      return _cachedSpan;
    }
    try {
      final theme = Map<String, TextStyle>.of(
        isDark ? githubDarkTheme : githubTheme,
      )..remove('root');
      final renderer = TextSpanRenderer(
        AppText.mono.copyWith(color: fg),
        theme,
      );
      _highlight.highlight(code: source, language: lang).render(renderer);
      _cachedSpanSource = source;
      _cachedSpanLang = lang;
      _cachedSpanDark = isDark;
      _cachedSpanFg = fg;
      _cachedSpan = renderer.span;
      return _cachedSpan;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final lines = _lines;
    final displayText = _query.isEmpty
        ? widget.text
        : lines
            .asMap()
            .entries
            .where((e) => e.value.toLowerCase().contains(_query.toLowerCase()))
            .map((e) => '${e.key + 1}: ${e.value}')
            .join('\n');
    final span = _span(context, displayText);

    Widget buildCodeBox({required bool fullWidth}) => Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: context.appColors.codeBackground,
        borderRadius: BorderRadius.circular(AppRadius.row),
        border: Border.all(color: context.appColors.hairline),
      ),
      child: span == null
          ? SelectableText(displayText, style: AppText.mono)
          : SelectableText.rich(span, key: const Key('codeHighlighted')),
    );

    final Widget codeBody = _wrap
        ? buildCodeBox(fullWidth: true)
        : LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: constraints.maxWidth.isFinite ? constraints.maxWidth : 680,
                ),
                child: buildCodeBox(fullWidth: false),
              ),
            ),
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpace.md, 6, AppSpace.md, 0),
          child: Row(
            children: [
              Text(
                context.l10n.previewCodeLines(
                  lines.length,
                  widget.language != null ? ' · ${widget.language}' : '',
                ),
                style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                iconSize: 16,
                tooltip: context.l10n.previewSearchCode,
                color: _showSearch ? scheme.primary : null,
                onPressed: () => setState(() => _showSearch = !_showSearch),
                icon: const Icon(LucideIcons.search),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                iconSize: 16,
                tooltip: _wrap
                    ? context.l10n.previewDisableWordWrap
                    : context.l10n.previewEnableWordWrap,
                color: _wrap ? scheme.primary : null,
                onPressed: () => setState(() => _wrap = !_wrap),
                icon: const Icon(LucideIcons.wrapText),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                iconSize: 16,
                tooltip: context.l10n.previewCopyAll,
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: widget.text));
                  PreviewAnalytics.action(
                    viewerKind: 'code',
                    fileName: widget.language ?? 'txt',
                    action: 'copy_selection',
                  );
                  showSuccess(context, context.l10n.previewCopied);
                },
                icon: const Icon(LucideIcons.copy),
              ),
            ],
          ),
        ),
        if (_showSearch)
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.md, 6, AppSpace.md, 0),
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: _searchCtrl,
                autofocus: true,
                textInputAction: TextInputAction.search,
                style: context.textTheme.bodySmall,
                decoration: InputDecoration(
                  isDense: true,
                  prefixIcon: const Icon(LucideIcons.search, size: 15),
                  hintText: context.l10n.previewFilterLines,
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          iconSize: 15,
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(LucideIcons.x),
                        )
                      : null,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onChanged: (v) => setState(() => _query = v.trim()),
              ),
            ),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpace.md,
              AppSpace.sm,
              AppSpace.md,
              BottomPadding.of(context, minimum: AppSpace.md),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                codeBody,
                if (widget.footer != null) widget.footer!,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
