import 'dart:convert';
import 'dart:math' as math;

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../files/file_preview.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';

const _maxArchiveEntries = 5000;
const _maxArchiveUncompressedBytes = 256 * 1024 * 1024;
const _maxEntryPreviewBytes = 25 * 1024 * 1024;

class ArchiveEntryItem {
  const ArchiveEntryItem({
    required this.path,
    required this.size,
    required this.isDir,
    this.localBytes,
  });

  final String path;
  final int size;
  final bool isDir;
  final Uint8List? localBytes;

  String get name => path.split('/').where((s) => s.isNotEmpty).lastOrNull ?? path;
}

String _sanitizeArchivePath(String raw) {
  final normalized = raw.replaceAll('\\', '/').replaceFirst(RegExp(r'^/+'), '');
  final parts = normalized.split('/').where((p) => p.isNotEmpty && p != '.').toList();
  if (parts.any((p) => p == '..')) return '';
  return parts.join('/');
}

/// Decodes `.zip`, `.tar`, `.tar.gz`, `.tgz` locally with zip-bomb caps.
List<ArchiveEntryItem>? decodeLocalArchive(Uint8List bytes, String ext) {
  Archive? archive;
  if (ext == 'zip') {
    archive = ZipDecoder().decodeBytes(bytes);
  } else if (ext == 'tar') {
    archive = TarDecoder().decodeBytes(bytes);
  } else if (ext == 'tar.gz' || ext == 'tgz') {
    final tarBytes = GZipDecoder().decodeBytes(bytes);
    archive = TarDecoder().decodeBytes(tarBytes);
  } else {
    return null;
  }

  if (archive.length > _maxArchiveEntries) {
    throw StateError('zip_bomb');
  }
  var total = 0;
  final items = <ArchiveEntryItem>[];
  for (final file in archive) {
    final clean = _sanitizeArchivePath(file.name);
    if (clean.isEmpty) continue;
    final isDir = !file.isFile;
    final sz = isDir ? 0 : file.size;
    total += sz;
    if (total > _maxArchiveUncompressedBytes) {
      throw StateError('zip_bomb');
    }
    Uint8List? content;
    if (!isDir && sz <= _maxEntryPreviewBytes) {
      content = file.readBytes();
    }
    items.add(ArchiveEntryItem(path: clean, size: sz, isDir: isDir, localBytes: content));
  }
  items.sort((a, b) => a.path.compareTo(b.path));
  return items;
}

List<ArchiveEntryItem>? _decodeLocalArchiveIsolate((Uint8List, String) args) =>
    decodeLocalArchive(args.$1, args.$2);

/// Native Archive Tree Browser (FILE-PREVIEWS-PLAN §4.4):
/// offline `zip`/`tar`/`tar.gz` + server-assisted `7z`/`rar`, folder breadcrumbs,
/// search filter, and recursive click-to-preview inner files.
class ArchiveView extends ConsumerStatefulWidget {
  const ArchiveView({
    super.key,
    required this.name,
    required this.bytes,
    required this.computerId,
    required this.path,
    required this.onOpenNested,
    required this.unsupported,
  });

  final String name;
  final Uint8List bytes;
  final String computerId;
  final String path;
  final void Function(String name, Uint8List bytes) onOpenNested;
  final Widget Function([String? hint]) unsupported;

  @override
  ConsumerState<ArchiveView> createState() => _ArchiveViewState();
}

class _ArchiveViewState extends ConsumerState<ArchiveView> {
  final _sw = Stopwatch()..start();
  List<ArchiveEntryItem>? _entries;
  bool _loading = true;
  String? _error;
  String _currentFolder = '';
  String _search = '';
  String? _extractingPath;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ext = fileExtOf(widget.name);
    try {
      if (ext == 'zip' || ext == 'tar' || ext == 'tar.gz' || ext == 'tgz') {
        final list = widget.bytes.length > 256 * 1024
            ? await compute(_decodeLocalArchiveIsolate, (widget.bytes, ext))
            : decodeLocalArchive(widget.bytes, ext);
        if (!mounted) return;
        setState(() {
          _entries = list;
          _loading = false;
        });
        PreviewAnalytics.rendered(
          viewerKind: 'archive',
          fileName: widget.name,
          durationMs: _sw.elapsedMilliseconds,
          usedServerConvert: false,
        );
        return;
      }
      // Server-assisted listing for 7z / rar / bz2 / xz.
      final art = await ref
          .read(backendProvider)
          .filePreview(
            computerId: widget.computerId,
            path: widget.path,
            kind: 'archive_list',
          )
          .catchError((Object _) => null);
      if (!mounted) return;
      if (art == null) {
        setState(() {
          _error = 'Could not list archive contents';
          _loading = false;
        });
        return;
      }
      final raw = jsonDecode(utf8.decode(art.bytes)) as Map<String, dynamic>;
      final list = (raw['entries'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(
            (e) => ArchiveEntryItem(
              path: (e['path'] as String?) ?? '',
              size: (e['size'] as num?)?.toInt() ?? 0,
              isDir: e['isDir'] == true,
            ),
          )
          .where((e) => e.path.isNotEmpty)
          .toList();
      setState(() {
        _entries = list;
        _loading = false;
      });
      PreviewAnalytics.rendered(
        viewerKind: 'archive',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: art.cacheHit,
        usedServerConvert: true,
      );
    } catch (e) {
      if (!mounted) return;
      final isBomb = e.toString().contains('zip_bomb');
      PreviewAnalytics.failed(
        viewerKind: 'archive',
        fileName: widget.name,
        surface: widget.path.startsWith('media:') ? 'chat' : 'computer_files',
        reason: isBomb ? 'zip_bomb' : 'corrupt_file',
      );
      setState(() {
        _error = isBomb
            ? 'This archive exceeds safety limits for preview.'
            : 'Could not read archive.';
        _loading = false;
      });
    }
  }

  Future<void> _openEntry(ArchiveEntryItem item) async {
    PreviewAnalytics.interacted(viewerKind: 'archive', action: 'archive_open_inner');
    if (item.localBytes != null) {
      widget.onOpenNested(item.name, item.localBytes!);
      return;
    }
    setState(() => _extractingPath = item.path);
    final art = await ref
        .read(backendProvider)
        .filePreview(
          computerId: widget.computerId,
          path: widget.path,
          kind: 'archive_entry',
          entry: item.path,
        )
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() => _extractingPath = null);
    if (art != null) {
      widget.onOpenNested(item.name, art.bytes);
    } else {
      showWarning(context, context.l10n.previewCouldNotExtract(item.name));
    }
  }

  List<_FolderOrFile> _visibleItems() {
    final all = _entries ?? const [];
    if (_search.isNotEmpty) {
      final q = _search.toLowerCase();
      return all
          .where((e) => !e.isDir && e.path.toLowerCase().contains(q))
          .map((e) => _FolderOrFile.file(e))
          .toList();
    }
    final prefix = _currentFolder.isEmpty ? '' : '$_currentFolder/';
    final folders = <String>{};
    final files = <ArchiveEntryItem>[];
    for (final e in all) {
      if (!e.path.startsWith(prefix)) continue;
      final rest = e.path.substring(prefix.length);
      if (rest.isEmpty) continue;
      final slash = rest.indexOf('/');
      if (slash >= 0) {
        folders.add(rest.substring(0, slash));
      } else if (e.isDir) {
        folders.add(rest);
      } else {
        files.add(e);
      }
    }
    final sortedFolders = folders.toList()..sort();
    return [
      for (final f in sortedFolders) _FolderOrFile.folder(f),
      for (final file in files) _FolderOrFile.file(file),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null || _entries == null) return widget.unsupported(_error);

    final visible = _visibleItems();
    final totalFiles = _entries!.where((e) => !e.isDir).length;
    final totalSize = _entries!.fold<int>(0, (s, e) => s + e.size);
    final crumbs = _currentFolder.isEmpty ? <String>[] : _currentFolder.split('/');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Breadcrumbs + search bar
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(6),
                      onTap: () => setState(() => _currentFolder = ''),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        child: Text(
                          widget.name,
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: crumbs.isEmpty ? scheme.onSurface : scheme.primary,
                          ),
                        ),
                      ),
                    ),
                    for (var i = 0; i < crumbs.length; i++) ...[
                      Icon(LucideIcons.chevronRightDir, size: 14, color: scheme.onSurfaceVariant),
                      InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () => setState(
                          () => _currentFolder = crumbs.sublist(0, i + 1).join('/'),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          child: Text(
                            crumbs[i],
                            style: context.textTheme.labelMedium?.copyWith(
                              fontWeight: i == crumbs.length - 1
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: i == crumbs.length - 1 ? scheme.onSurface : scheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 36,
                      child: TextField(
                        textInputAction: TextInputAction.search,
                        style: context.textTheme.bodySmall,
                        decoration: InputDecoration(
                          isDense: true,
                          prefixIcon: const Icon(LucideIcons.search, size: 15),
                          hintText: context.l10n.previewFilterFiles(totalFiles),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onChanged: (v) => setState(() => _search = v.trim()),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    context.l10n.previewArchiveSummary(
                      totalFiles,
                      formatBytes(math.max(0, totalSize), context.l10n.localeName),
                    ),
                    style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: visible.isEmpty
              ? Center(
                  child: Text(
                    context.l10n.previewNoFilesHere,
                    style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                )
              : ListView.separated(
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 1,
                    color: context.appColors.hairline.withValues(alpha: 0.5),
                  ),
                  itemBuilder: (context, idx) {
                    final item = visible[idx];
                    if (item.folderName != null) {
                      return ListTile(
                        dense: true,
                        leading: Icon(LucideIcons.folder, size: 18, color: scheme.primary),
                        title: Text(item.folderName!, style: context.textTheme.bodyMedium),
                        trailing: Icon(
                          LucideIcons.chevronRightDir,
                          size: 16,
                          color: scheme.onSurfaceVariant,
                        ),
                        onTap: () => setState(
                          () => _currentFolder = _currentFolder.isEmpty
                              ? item.folderName!
                              : '$_currentFolder/${item.folderName!}',
                        ),
                      );
                    }
                    final file = item.file!;
                    final busy = _extractingPath == file.path;
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        fileIconFor(file.name),
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                      title: Text(
                        _search.isNotEmpty ? file.path : file.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodyMedium,
                      ),
                      trailing: busy
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              formatBytes(file.size, context.l10n.localeName),
                              style: context.textTheme.labelSmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                      onTap: busy ? null : () => _openEntry(file),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _FolderOrFile {
  const _FolderOrFile._({this.folderName, this.file});
  factory _FolderOrFile.folder(String name) => _FolderOrFile._(folderName: name);
  factory _FolderOrFile.file(ArchiveEntryItem f) => _FolderOrFile._(file: f);
  final String? folderName;
  final ArchiveEntryItem? file;
}
