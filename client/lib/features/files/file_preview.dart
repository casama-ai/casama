import 'dart:async';
import 'dart:io' show File, Platform;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/backend.dart';
import '../../core/number_format.dart';
import '../../core/media_cache.dart';
import '../../core/providers.dart';
import '../../core/share.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/adaptive_modal.dart';
import '../chat/media/media_kind.dart';
import '../chat/media/preview_analytics.dart';
import '../chat/media/preview_body.dart';
import '../chat/media/preview_chrome.dart';
import '../../ui/glow_button.dart';
import '../bots/bot_picture.dart';
import '../../core/safe_uri.dart';

/// Turns a file reference a bot wrote into a path for the files API (relative to the computer's
/// workspace, `~/` for the rest of home, or absolute). Returns null for web links and anything
/// that isn't a file. Handles `sandbox:/home/casama/workspace/x`, `file:///home/casama/x`,
/// `/home/casama/workspace/x`, `~/x`, `workspace/x` and plain `x.md`.
String? computerPathFromLink(String link) {
  var s = safeDecodeFull(link.trim());
  if (s.isEmpty || s.startsWith('#')) return null;
  final lower = s.toLowerCase();
  if (lower.startsWith('http://') ||
      lower.startsWith('https://') ||
      lower.startsWith('mailto:') ||
      lower.startsWith('tel:')) {
    return null;
  }
  for (final prefix in ['sandbox:', 'file://']) {
    if (lower.startsWith(prefix)) s = s.substring(prefix.length);
  }
  if (RegExp(r'^[a-z][a-z0-9+.-]*:', caseSensitive: false).hasMatch(s)) return null;
  const home = '/home/casama/';
  if (s.startsWith(home)) {
    s = s.substring(home.length);
  } else if (s.startsWith('~/')) {
    s = s.substring(2);
  } else if (s.startsWith('/')) {
    return s;
  } else if (s.startsWith('./')) {
    s = s.substring(2);
  } else if (!s.startsWith('workspace/')) {
    // A bare name ("notes.md") is in the workspace.
    return s.contains('.') || s.contains('/') ? s : null;
  }
  if (s.startsWith('workspace/')) return s.substring('workspace/'.length);
  return '~/$s';
}

String fileNameOf(String path) => path.split('/').where((p) => p.isNotEmpty).lastOrNull ?? path;

const _textTypes = {
  'txt',
  'md',
  'markdown',
  'mdx',
  'json',
  'jsonl',
  'ndjson',
  'geojson',
  'csv',
  'tsv',
  'yaml',
  'yml',
  'toml',
  'xml',
  'html',
  'htm',
  'css',
  'scss',
  'less',
  'js',
  'mjs',
  'cjs',
  'ts',
  'mts',
  'cts',
  'tsx',
  'jsx',
  'dart',
  'py',
  'rb',
  'go',
  'rs',
  'java',
  'kt',
  'kts',
  'swift',
  'c',
  'h',
  'cpp',
  'cc',
  'hpp',
  'cs',
  'php',
  'sh',
  'bash',
  'zsh',
  'fish',
  'ps1',
  'sql',
  'log',
  'ini',
  'env',
  'conf',
  'cfg',
  'diff',
  'patch',
  'graphql',
  'gql',
  'proto',
  'dockerfile',
  'makefile',
  'lua',
  'r',
  'scala',
  'zig',
  'nix',
  'hcl',
  'tf',
  'svelte',
  'vue',
  'ipynb',
  'mmd',
  'dot',
  'gv',
  'ics',
  'vcf',
  'srt',
  'vtt',
  'tex',
  'rst',
  'adoc',
  'org',
};

String _ext(String name) => fileExtOf(name);

/// A best guess at a file's MIME type from its name.
String mimeFor(String name) => switch (_ext(name)) {
  'png' => 'image/png',
  'jpg' || 'jpeg' => 'image/jpeg',
  'gif' => 'image/gif',
  'webp' => 'image/webp',
  'heic' || 'heif' => 'image/heic',
  'tiff' || 'tif' => 'image/tiff',
  'psd' => 'image/vnd.adobe.photoshop',
  'ico' => 'image/x-icon',
  'bmp' => 'image/bmp',
  'avif' => 'image/avif',
  'svg' => 'image/svg+xml',
  'pdf' => 'application/pdf',
  'md' || 'markdown' || 'mdx' => 'text/markdown',
  'csv' => 'text/csv',
  'tsv' => 'text/tab-separated-values',
  'json' || 'geojson' => 'application/json',
  'jsonl' || 'ndjson' => 'application/x-ndjson',
  'html' || 'htm' => 'text/html',
  'zip' => 'application/zip',
  'tar' => 'application/x-tar',
  'tar.gz' || 'tgz' || 'gz' => 'application/gzip',
  '7z' => 'application/x-7z-compressed',
  'rar' => 'application/vnd.rar',
  'mp3' => 'audio/mpeg',
  'm4a' => 'audio/mp4',
  'aac' => 'audio/aac',
  'wav' => 'audio/wav',
  'ogg' || 'oga' => 'audio/ogg',
  'opus' => 'audio/opus',
  'flac' => 'audio/flac',
  'aiff' => 'audio/aiff',
  'wma' => 'audio/x-ms-wma',
  'amr' => 'audio/amr',
  'mp4' || 'm4v' => 'video/mp4',
  'mov' => 'video/quicktime',
  'webm' => 'video/webm',
  'mkv' => 'video/x-matroska',
  'avi' => 'video/x-msvideo',
  'wmv' => 'video/x-ms-wmv',
  'flv' => 'video/x-flv',
  'ts' when name.toLowerCase().endsWith('.ts') => 'text/plain',
  'doc' => 'application/msword',
  'rtf' => 'application/rtf',
  'odt' => 'application/vnd.oasis.opendocument.text',
  'ods' => 'application/vnd.oasis.opendocument.spreadsheet',
  'odp' => 'application/vnd.oasis.opendocument.presentation',
  'xls' => 'application/vnd.ms-excel',
  'ppt' => 'application/vnd.ms-powerpoint',
  'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'xlsx' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'pptx' || 'ppsx' => 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'epub' => 'application/epub+zip',
  'sqlite' || 'sqlite3' || 'db' => 'application/vnd.sqlite3',
  'duckdb' => 'application/octet-stream',
  'parquet' => 'application/vnd.apache.parquet',
  'eml' => 'message/rfc822',
  'msg' => 'application/vnd.ms-outlook',
  'ics' => 'text/calendar',
  'vcf' => 'text/vcard',
  'srt' => 'application/x-subrip',
  'vtt' => 'text/vtt',
  'ttf' => 'font/ttf',
  'otf' => 'font/otf',
  final e when _textTypes.contains(e) => 'text/plain',
  _ => 'application/octet-stream',
};

IconData fileIconFor(String name) => switch (_ext(name)) {
  'png' || 'jpg' || 'jpeg' || 'gif' || 'webp' || 'heic' || 'heif' || 'bmp' || 'avif' || 'svg' ||
  'tiff' || 'tif' || 'psd' || 'ico' || 'cr2' || 'nef' || 'arw' || 'dng' => LucideIcons.image,
  'pdf' => LucideIcons.fileText,
  'md' || 'markdown' || 'mdx' || 'txt' || 'doc' || 'docx' || 'odt' || 'rtf' || 'pages' || 'epub' => LucideIcons.fileText,
  'csv' || 'xlsx' || 'xls' || 'ods' || 'tsv' || 'parquet' => LucideIcons.table2,
  'ppt' || 'pptx' || 'odp' || 'ppsx' || 'key' => LucideIcons.presentation,
  'zip' || 'tar' || 'tar.gz' || 'tgz' || 'gz' || 'bz2' || 'xz' || '7z' || 'rar' => LucideIcons.folderArchive,
  'sqlite' || 'sqlite3' || 'db' || 'duckdb' => LucideIcons.database,
  'eml' || 'msg' => LucideIcons.mail,
  'ics' => LucideIcons.calendar,
  'vcf' => LucideIcons.contact,
  'srt' || 'vtt' => LucideIcons.captions,
  'diff' || 'patch' => LucideIcons.gitCompare,
  'ipynb' => LucideIcons.bookOpen,
  'ttf' || 'otf' => LucideIcons.type,
  'mp3' || 'm4a' || 'aac' || 'wav' || 'ogg' || 'oga' || 'opus' || 'flac' || 'aiff' || 'wma' || 'amr' => LucideIcons.music,
  'mp4' || 'm4v' || 'mov' || 'webm' || 'mkv' || 'avi' || 'wmv' || 'flv' => LucideIcons.film,
  final e when _textTypes.contains(e) => LucideIcons.codeXml,
  _ => LucideIcons.file,
};

String formatBytes(int n, String locale) {
  if (n < 1024) return '${n.humanizedCount(locale)} B';
  if (n < 1024 * 1024) {
    return '${(n / 1024).humanizedCount(locale, decimalDigits: n < 10 * 1024 ? 1 : 0)} KB';
  }
  return '${(n / 1024 / 1024).humanizedCount(locale, decimalDigits: 1)} MB';
}

/// A file's bytes by (computer id, files API path) from a bot's computer, or a chat media file
/// by its `media:<id>` path (the computer id is ignored then).
final computerFileProvider = FutureProvider.autoDispose.family<Uint8List, (String, String)>(
  (ref, key) => fetchComputerFile(ref.watch(backendProvider), key.$1, key.$2),
);

/// The fetch behind [computerFileProvider], for callers that need the bytes once (Save).
Future<Uint8List> fetchComputerFile(Backend backend, String computerId, String path) {
  Future<Uint8List> fetch() => path.startsWith('media:')
      ? backend.chatMedia(path.substring('media:'.length))
      : backend.downloadFile(computerId, path);
  // Chat media and files sent into a chat never change, so they are kept on the device.
  return MediaCache.cacheable(path)
      ? MediaCache.getOrFetch(MediaCache.keyFor(computerId, path), fetch)
      : fetch();
}

/// A chat attachment's bytes: chat media, a file on the bot's computer, or (a sound with only a
/// Library item) the creation's content.
Future<Uint8List> attachmentBytes(Backend backend, AttachmentRef a, String? computerId) {
  if (a.isChatMedia) return fetchComputerFile(backend, '', a.path);
  if ((computerId == null || computerId.isEmpty) && a.creationId != null) {
    return backend.creationContent(a.creationId!);
  }
  return fetchComputerFile(backend, computerId ?? '', computerPathFromLink(a.path) ?? a.path);
}

/// Opens a file a chat shows: chat media (`media:<id>`) right here, anything else on the bot's
/// computer through [FileLinkScope].
void openChatFile(BuildContext context, String path, {String? name}) {
  if (path.startsWith('media:')) {
    showComputerFile(context, computerId: '', path: path, name: name);
    return;
  }
  FileLinkScope.maybeOf(context)?.open(path);
}

/// Hands [bytes] to the system: opens them in the default app on desktops, shares them on phones.
Future<void> openFileBytes(BuildContext context, String name, Uint8List bytes, {Rect? origin}) async {
  if (_desktop) {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/casama/$name');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
    final ok = await launchUrl(Uri.file(file.path));
    if (!ok && context.mounted) showWarning(context, context.l10n.noAppToOpen(name));
    return;
  }
  await shareFiles(
    [XFile.fromData(bytes, name: name, mimeType: mimeFor(name))],
    names: [name],
    origin: origin ?? shareOrigin(context),
  );
}

/// Saves a file through the system's save dialog (Files or the folder picker on phones, a save
/// dialog on desktops, a download on the web) and records whether it was saved, cancelled or
/// failed. [load] fetches the bytes first, so a player or Library row can offer Save before it has
/// them. [surface] says where the button was (`preview`, `chat_audio`, `chat_video`, `library`,
/// `now_playing`).
Future<void> saveFileBytes(
  BuildContext context,
  String name,
  FutureOr<Uint8List> Function() load, {
  required String surface,
  String? viewerKind,
}) async {
  // The save dialogs (the web one especially) refuse a name without an extension.
  if (fileExtOf(name).isEmpty) name = '$name.bin';
  var result = 'failed';
  try {
    final bytes = await load();
    final saved = await FilePicker.saveFile(fileName: name, bytes: bytes, mimeType: mimeFor(name));
    result = saved == null ? 'cancelled' : 'saved';
    if (saved != null && context.mounted) showSuccess(context, context.l10n.savedFile(name));
  } finally {
    PreviewAnalytics.action(
      viewerKind: viewerKind ?? fileExtOf(name),
      fileName: name,
      action: 'save',
      surface: surface,
      result: result,
    );
  }
}

/// A Save button for a file whose bytes aren't loaded yet (a chat player, a Library item, the mini
/// player): fetches them, opens the save dialog through [saveFileBytes], and spins while it works.
/// An icon button, or an outlined button with the "Save" label when [labelled].
class SaveFileButton extends StatefulWidget {
  const SaveFileButton({
    super.key,
    required this.name,
    required this.load,
    required this.surface,
    this.viewerKind,
    this.labelled = false,
    this.iconSize = 18,
    this.color,
    this.style,
  });
  final String name;
  final FutureOr<Uint8List> Function() load;
  final String surface;
  final String? viewerKind;
  final bool labelled;
  final double iconSize;
  final Color? color;
  final ButtonStyle? style;

  @override
  State<SaveFileButton> createState() => _SaveFileButtonState();
}

class _SaveFileButtonState extends State<SaveFileButton> {
  var _busy = false;

  Future<void> _save() async {
    setState(() => _busy = true);
    try {
      await runGuarded(
        context,
        () => saveFileBytes(
          context,
          widget.name,
          widget.load,
          surface: widget.surface,
          viewerKind: widget.viewerKind,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = _busy
        ? SizedBox.square(
            dimension: widget.iconSize - 2,
            child: CircularProgressIndicator(strokeWidth: 2, color: widget.color),
          )
        : Icon(LucideIcons.download, size: widget.iconSize, color: widget.color);
    if (widget.labelled) {
      return OutlinedButton.icon(
        key: Key('saveFile-${widget.surface}'),
        onPressed: _busy ? null : _save,
        style: widget.style,
        icon: icon,
        label: Text(context.l10n.saveFile),
      );
    }
    return IconButton(
      key: Key('saveFile-${widget.surface}'),
      tooltip: context.l10n.saveFile,
      style: widget.style,
      onPressed: _busy ? null : _save,
      icon: icon,
    );
  }
}

/// Whether "open" means the default app (desktops) rather than the share sheet.
bool get opensInDefaultApp => _desktop;

/// Lets chat content (Markdown links, tool steps, attachments) open files from the bot's computer.
class FileLinkScope extends InheritedWidget {
  const FileLinkScope({super.key, required this.open, required this.computerId, required super.child});
  final void Function(String apiPath) open;

  /// The bot's computer, for thumbnails of attached images.
  final String? computerId;

  static FileLinkScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FileLinkScope>();

  @override
  bool updateShouldNotify(FileLinkScope oldWidget) =>
      oldWidget.open != open || oldWidget.computerId != computerId;
}

/// One file in a multi-file preview gallery (e.g. a chat message with several images).
class PreviewFileItem {
  const PreviewFileItem({
    required this.computerId,
    required this.path,
    this.name,
  });

  final String computerId;
  final String path;
  final String? name;
}

/// Shows a file from a bot's computer or chat media: spacious 92% desktop modal (up to 1280×900)
/// with full-screen toggle, or a 94%-height sheet on phones. When [items] has more than one entry,
/// shows Previous / Next navigation, a `1 / N` counter, and Left / Right arrow-key support.
Future<void> showComputerFile(
  BuildContext context, {
  required String computerId,
  required String path,
  String? name,
  String surface = 'chat',
  List<PreviewFileItem>? items,
  int initialIndex = 0,
}) {
  final size = MediaQuery.sizeOf(context);
  final maxW = (size.width * 0.92).clamp(640.0, 1280.0);
  final maxH = (size.height * 0.92).clamp(640.0, 900.0);
  return showAdaptiveSheet<void>(
    context: context,
    heightFactor: 0.94,
    contentPadsBottom: true,
    customTopBar: true,
    dialogMaxWidth: maxW,
    dialogMaxHeight: maxH,
    builder: (_) => FilePreview(
      computerId: computerId,
      path: path,
      name: name,
      surface: surface,
      items: items,
      initialIndex: initialIndex,
    ),
  );
}

bool get _desktop => !kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

/// "Use as Ada's Picture" with one bot, else "Use as a Bot's Picture".
String _botPictureLabel(BuildContext context, WidgetRef ref) {
  final bots = ref.watch(botsProvider).value ?? const [];
  return bots.length == 1
      ? context.l10n.botPictureUseAs(bots.first.name)
      : context.l10n.botPictureUseAsBot;
}

/// An inner file pushed onto the preview stack (e.g. from inside a `.zip` or `.eml` attachment).
class _NestedPreviewItem {
  const _NestedPreviewItem({required this.name, required this.bytes});
  final String name;
  final Uint8List bytes;
}

class FilePreview extends ConsumerStatefulWidget {
  const FilePreview({
    super.key,
    required this.computerId,
    required this.path,
    this.name,
    this.surface = 'chat',
    this.items,
    this.initialIndex = 0,
  });

  /// The bot's computer; empty for chat media (`media:<id>` paths).
  final String computerId;
  final String path;

  /// The file's name when the path doesn't say it (chat media).
  final String? name;

  /// Where this preview was opened from (`chat`, `library`, `computer_files`).
  final String surface;

  /// Optional multi-file gallery (e.g. a chat message with multiple images).
  final List<PreviewFileItem>? items;

  /// Starting index inside [items].
  final int initialIndex;

  @override
  ConsumerState<FilePreview> createState() => _FilePreviewState();
}

class _FilePreviewState extends ConsumerState<FilePreview> {
  final List<_NestedPreviewItem> _nestedStack = [];
  bool _trackedOpen = false;
  late int _index;

  List<PreviewFileItem> get _items =>
      widget.items != null && widget.items!.isNotEmpty
          ? widget.items!
          : [PreviewFileItem(computerId: widget.computerId, path: widget.path, name: widget.name)];

  PreviewFileItem get _current => _items[_index.clamp(0, _items.length - 1)];
  String get _currentComputerId => _current.computerId;
  String get _currentPath => _current.path;
  String get _rootName => _current.name ?? fileNameOf(_currentPath);
  String get _activeName => _nestedStack.isNotEmpty ? _nestedStack.last.name : _rootName;

  bool get _hasGallery => _nestedStack.isEmpty && _items.length > 1;
  bool get _hasPrev => _hasGallery && _index > 0;
  bool get _hasNext => _hasGallery && _index < _items.length - 1;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, _items.length - 1);
  }

  @override
  void didUpdateWidget(covariant FilePreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path ||
        oldWidget.computerId != widget.computerId ||
        oldWidget.initialIndex != widget.initialIndex ||
        oldWidget.items != widget.items) {
      _index = widget.initialIndex.clamp(0, _items.length - 1);
      _nestedStack.clear();
      _trackedOpen = false;
    }
  }

  void _goTo(int nextIndex) {
    final clamped = nextIndex.clamp(0, _items.length - 1);
    if (clamped == _index) return;
    PreviewAnalytics.interacted(
      viewerKind: mediaKindOf(_rootName).name,
      action: 'gallery_nav',
    );
    setState(() {
      _index = clamped;
      _nestedStack.clear();
      _trackedOpen = false;
    });
  }

  void _goPrev() {
    if (_hasPrev) _goTo(_index - 1);
  }

  void _goNext() {
    if (_hasNext) _goTo(_index + 1);
  }

  Future<void> _open(BuildContext context, Uint8List bytes, {Rect? origin}) {
    PreviewAnalytics.action(
      viewerKind: fileExtOf(_activeName),
      fileName: _activeName,
      action: 'open_external',
    );
    return openFileBytes(context, _activeName, bytes, origin: origin);
  }

  Future<void> _save(BuildContext context, Uint8List bytes) =>
      saveFileBytes(context, _activeName, () => bytes, surface: 'preview');

  Future<void> _share(BuildContext context, Uint8List bytes, {Rect? origin}) async {
    final name = _activeName;
    PreviewAnalytics.action(
      viewerKind: fileExtOf(name),
      fileName: name,
      action: 'share',
    );
    await shareFiles(
      [XFile.fromData(bytes, name: name, mimeType: mimeFor(name))],
      names: [name],
      origin: origin ?? shareOrigin(context),
    );
  }

  void _pushInnerFile(String name, Uint8List bytes) {
    PreviewAnalytics.opened(
      surface: 'archive_inner',
      mediaKind: mediaKindOf(name).name,
      fileName: name,
      byteSize: bytes.length,
      isChatMedia: false,
    );
    setState(() => _nestedStack.add(_NestedPreviewItem(name: name, bytes: bytes)));
  }

  void _popInnerFile() {
    if (_nestedStack.isNotEmpty) {
      setState(() => _nestedStack.removeLast());
    }
  }

  void _openFullscreenOverlay(BuildContext context, Uint8List bytes) {
    PreviewAnalytics.interacted(viewerKind: fileExtOf(_activeName), action: 'fullscreen');
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        opaque: true,
        barrierDismissible: false,
        pageBuilder: (ctx, _, _) => _FullscreenPreviewPage(
          name: _activeName,
          bytes: bytes,
          computerId: _nestedStack.isNotEmpty ? '' : _currentComputerId,
          path: _nestedStack.isNotEmpty ? _activeName : _currentPath,
          onOpen: () => _open(ctx, bytes),
          onSave: () => _save(ctx, bytes),
          onShare: _desktop ? () => _share(ctx, bytes) : null,
          onOpenNested: (n, b) {
            Navigator.of(ctx).pop();
            _pushInnerFile(n, b);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final name = _activeName;
    final isNested = _nestedStack.isNotEmpty;
    final currentComputerId = _currentComputerId;
    final currentPath = _currentPath;
    final data = ref.watch(computerFileProvider((currentComputerId, currentPath)));
    final bytes = isNested ? _nestedStack.last.bytes : data.value;

    // Warm adjacent gallery images so Next / Previous feels instant.
    if (_hasGallery) {
      if (_index > 0) {
        final prev = _items[_index - 1];
        ref.read(computerFileProvider((prev.computerId, prev.path)));
      }
      if (_index < _items.length - 1) {
        final next = _items[_index + 1];
        ref.read(computerFileProvider((next.computerId, next.path)));
      }
    }

    if (!_trackedOpen && bytes != null) {
      _trackedOpen = true;
      PreviewAnalytics.opened(
        surface: widget.surface,
        mediaKind: mediaKindOf(_rootName).name,
        fileName: _rootName,
        byteSize: bytes.length,
        isChatMedia: currentPath.startsWith('media:'),
      );
    }

    final isWide = AppBreakpoints.of(MediaQuery.sizeOf(context).width) != WindowSize.compact;
    final extBadge = fileExtOf(name).toUpperCase();
    final accent = fileAccentFor(name, scheme.primary);
    final showBotPictureAction =
        mimeFor(name).startsWith('image/') && (ref.watch(botsProvider).value?.isNotEmpty ?? false);
    final parentName = _nestedStack.length > 1
        ? _nestedStack[_nestedStack.length - 2].name
        : _rootName;
    final subtitleText = [
      if (_hasGallery) '${_index + 1} / ${_items.length}',
      if (isNested) parentName,
      if (extBadge.isNotEmpty) extBadge,
      if (!isNested && !currentPath.startsWith('media:'))
        currentPath.startsWith('~/') || currentPath.startsWith('/')
            ? currentPath
            : 'workspace/$currentPath',
      if (bytes != null) formatBytes(bytes.length, l10n.localeName),
    ].join(' · ');

    void handleUseAsBotPicture() {
      if (bytes == null) return;
      PreviewAnalytics.action(
        viewerKind: 'image',
        fileName: name,
        action: 'use_as_bot_picture',
      );
      final bots = ref.read(botsProvider).value ?? const [];
      useAsBotPicture(
        context,
        ref,
        bytes,
        botId: bots.length == 1 ? bots.first.id : null,
      );
    }

    // The arrow keys follow the reading direction: in right-to-left text the next file is on the left.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () {
          if (isNested) {
            _popInnerFile();
          } else {
            Navigator.of(context).maybePop();
          }
        },
        if (rtl ? _hasNext : _hasPrev)
          const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
            if (!isEditingText) rtl ? _goNext() : _goPrev();
          },
        if (rtl ? _hasPrev : _hasNext)
          const SingleActivator(LogicalKeyboardKey.arrowRight): () {
            if (!isEditingText) rtl ? _goPrev() : _goNext();
          },
        if (bytes != null)
          const SingleActivator(LogicalKeyboardKey.keyF): () {
            if (!isEditingText) _openFullscreenOverlay(context, bytes);
          },
      },
      child: Focus(
        autofocus: _hasGallery,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Unified single-row preview header (with slim grab handle on compact sheets)
            DecoratedBox(
              decoration: BoxDecoration(
                color: isWide ? scheme.surfaceContainerLow.withValues(alpha: 0.55) : null,
                border: Border(
                  bottom: BorderSide(
                    color: context.appColors.hairline.withValues(alpha: 0.75),
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isWide)
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 6),
                      child: Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: scheme.onSurfaceVariant.withValues(alpha: 0.28),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  Padding(
                    padding: isWide
                        ? const EdgeInsetsDirectional.fromSTEB(16, 10, 12, 10)
                        : const EdgeInsets.fromLTRB(12, 0, 12, 10),
                    child: Row(
                      children: [
                        if (isNested) ...[
                          _HeaderCircleButton(
                            tooltip: l10n.previewBackTo(parentName),
                            icon: LucideIcons.arrowLeftDir,
                            onPressed: _popInnerFile,
                          ),
                          const SizedBox(width: 8),
                        ] else if (!isWide) ...[
                          _HeaderCircleButton(
                            key: const Key('sheetClose'),
                            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                            icon: LucideIcons.x,
                            onPressed: () => Navigator.of(context).maybePop(),
                          ),
                          const SizedBox(width: 10),
                        ],
                        // Semantic file-type badge
                        Container(
                          width: isWide ? 36 : 34,
                          height: isWide ? 36 : 34,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.20),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Icon(
                            fileIconFor(name),
                            color: accent,
                            size: isWide ? 18 : 17,
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Title + clean metadata line
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontSize: isWide ? 15 : 14.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                subtitleText,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelSmall?.copyWith(
                                  fontSize: isWide ? 12 : 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: scheme.onSurfaceVariant,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Action cluster: compact icons on mobile, refined mini-pills on wide
                        if (isWide) ...[
                          if (showBotPictureAction) ...[
                            _HeaderPillButton(
                              key: const Key('fileUseAsBotPicture'),
                              icon: LucideIcons.imagePlus,
                              label: _botPictureLabel(context, ref),
                              onPressed: bytes == null ? null : handleUseAsBotPicture,
                            ),
                            const SizedBox(width: 6),
                          ],
                          _HeaderPillButton(
                            key: const Key('fileSave'),
                            icon: LucideIcons.download,
                            label: l10n.saveFile,
                            onPressed: bytes == null
                                ? null
                                : () => runGuarded(context, () => _save(context, bytes)),
                          ),
                          const SizedBox(width: 6),
                          Builder(
                            builder: (button) => _HeaderPillButton(
                              key: const Key('fileOpen'),
                              icon: _desktop
                                  ? LucideIcons.squareArrowOutUpRight
                                  : LucideIcons.share,
                              label: _desktop ? l10n.openFile : l10n.shareFile,
                              prominent: true,
                              onPressed: bytes == null
                                  ? null
                                  : () => runGuarded(
                                        context,
                                        () => _open(context, bytes, origin: shareOrigin(button)),
                                      ),
                            ),
                          ),
                          if (_desktop) ...[
                            const SizedBox(width: 6),
                            Builder(
                              builder: (button) => _HeaderCircleButton(
                                tooltip: l10n.shareFile,
                                icon: LucideIcons.share,
                                size: 32,
                                iconSize: 15.5,
                                onPressed: bytes == null
                                    ? null
                                    : () => runGuarded(
                                          context,
                                          () => _share(context, bytes, origin: shareOrigin(button)),
                                        ),
                              ),
                            ),
                          ],
                          Container(
                            width: 1,
                            height: 18,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            color: context.appColors.hairline,
                          ),
                          if (bytes != null) ...[
                            _HeaderCircleButton(
                              key: const Key('fileFullscreen'),
                              tooltip: l10n.previewFullScreen,
                              icon: LucideIcons.maximize2,
                              size: 32,
                              iconSize: 15.5,
                              subtle: false,
                              onPressed: () => _openFullscreenOverlay(context, bytes),
                            ),
                            const SizedBox(width: 2),
                          ],
                          _HeaderCircleButton(
                            key: const Key('sheetClose'),
                            tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                            icon: LucideIcons.x,
                            size: 32,
                            iconSize: 17,
                            subtle: false,
                            onPressed: () => Navigator.of(context).maybePop(),
                          ),
                        ] else ...[
                          if (showBotPictureAction) ...[
                            _HeaderCircleButton(
                              key: const Key('fileUseAsBotPicture'),
                              tooltip: _botPictureLabel(context, ref),
                              icon: LucideIcons.imagePlus,
                              onPressed: bytes == null ? null : handleUseAsBotPicture,
                            ),
                            const SizedBox(width: 6),
                          ],
                          _HeaderCircleButton(
                            key: const Key('fileSave'),
                            tooltip: l10n.saveFile,
                            icon: LucideIcons.download,
                            onPressed: bytes == null
                                ? null
                                : () => runGuarded(context, () => _save(context, bytes)),
                          ),
                          const SizedBox(width: 6),
                          Builder(
                            builder: (button) => _HeaderCircleButton(
                              key: const Key('fileOpen'),
                              tooltip: _desktop ? l10n.openFile : l10n.shareFile,
                              icon: _desktop
                                  ? LucideIcons.squareArrowOutUpRight
                                  : LucideIcons.share,
                              prominent: true,
                              onPressed: bytes == null
                                  ? null
                                  : () => runGuarded(
                                        context,
                                        () => _open(context, bytes, origin: shareOrigin(button)),
                                      ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: isNested
                        ? _Body(
                            name: name,
                            bytes: bytes!,
                            computerId: '',
                            path: name,
                            onOpen: () => _open(context, bytes),
                            onOpenNested: _pushInnerFile,
                          )
                        : AsyncView(
                            value: data,
                            onRetry: () => ref.invalidate(
                              computerFileProvider((currentComputerId, currentPath)),
                            ),
                            loading: _PreviewSkeleton(name: name),
                            data: (b) => KeyedSubtree(
                              key: ValueKey((currentComputerId, currentPath)),
                              child: _Body(
                                name: name,
                                bytes: b,
                                computerId: currentComputerId,
                                path: currentPath,
                                onOpen: () => _open(context, b),
                                onOpenNested: _pushInnerFile,
                              ),
                            ),
                          ),
                  ),
                  if (_hasGallery) ...[
                    if (_hasPrev)
                      PositionedDirectional(
                        start: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _GalleryNavButton(
                            key: const Key('filePreviewPrev'),
                            icon: LucideIcons.chevronLeftDir,
                            tooltip: MaterialLocalizations.of(context).previousPageTooltip,
                            onPressed: _goPrev,
                          ),
                        ),
                      ),
                    if (_hasNext)
                      PositionedDirectional(
                        end: 12,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _GalleryNavButton(
                            key: const Key('filePreviewNext'),
                            icon: LucideIcons.chevronRightDir,
                            tooltip: MaterialLocalizations.of(context).nextPageTooltip,
                            onPressed: _goNext,
                          ),
                        ),
                      ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 14,
                      child: Center(
                        child: _GalleryCounterPill(
                          key: const Key('filePreviewCounter'),
                          index: _index,
                          total: _items.length,
                          onPrev: _hasPrev ? _goPrev : null,
                          onNext: _hasNext ? _goNext : null,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GalleryNavButton extends StatelessWidget {
  const _GalleryNavButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: scheme.surfaceContainerHigh.withValues(alpha: 0.88),
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.22),
        shape: CircleBorder(
          side: BorderSide(color: context.appColors.hairline.withValues(alpha: 0.8)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, size: 20, color: scheme.onSurface),
          ),
        ),
      ),
    );
  }
}

class _GalleryCounterPill extends StatelessWidget {
  const _GalleryCounterPill({
    super.key,
    required this.index,
    required this.total,
    required this.onPrev,
    required this.onNext,
  });

  final int index;
  final int total;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      color: scheme.surfaceContainerHigh.withValues(alpha: 0.9),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      shape: StadiumBorder(
        side: BorderSide(color: context.appColors.hairline.withValues(alpha: 0.8)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              padding: EdgeInsets.zero,
              iconSize: 16,
              tooltip: MaterialLocalizations.of(context).previousPageTooltip,
              onPressed: onPrev,
              icon: const Icon(LucideIcons.chevronLeftDir),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(
                '${index + 1} / $total',
                style: context.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 30, height: 30),
              padding: EdgeInsets.zero,
              iconSize: 16,
              tooltip: MaterialLocalizations.of(context).nextPageTooltip,
              onPressed: onNext,
              icon: const Icon(LucideIcons.chevronRightDir),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderCircleButton extends StatelessWidget {
  const _HeaderCircleButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.onPressed,
    this.prominent = false,
    this.subtle = true,
    this.size = 34,
    this.iconSize = 16.5,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool prominent;
  final bool subtle;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final enabled = onPressed != null;
    final bg = prominent
        ? scheme.primary.withValues(alpha: enabled ? 0.13 : 0.05)
        : subtle
        ? scheme.surfaceContainerHigh.withValues(alpha: enabled ? 0.72 : 0.35)
        : Colors.transparent;
    final fg = prominent
        ? scheme.primary.withValues(alpha: enabled ? 1.0 : 0.4)
        : scheme.onSurface.withValues(alpha: enabled ? 0.85 : 0.35);

    return Tooltip(
      message: tooltip,
      child: Material(
        color: bg,
        shape: CircleBorder(
          side: subtle && !prominent
              ? BorderSide(color: context.appColors.hairline.withValues(alpha: 0.6))
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, size: iconSize, color: fg),
          ),
        ),
      ),
    );
  }
}

class _HeaderPillButton extends StatelessWidget {
  const _HeaderPillButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.prominent = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final enabled = onPressed != null;
    final bg = prominent
        ? scheme.primary.withValues(alpha: enabled ? 0.13 : 0.05)
        : scheme.surface.withValues(alpha: enabled ? 0.9 : 0.45);
    final fg = prominent
        ? scheme.primary.withValues(alpha: enabled ? 1.0 : 0.4)
        : scheme.onSurface.withValues(alpha: enabled ? 0.9 : 0.38);

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9),
        side: prominent
            ? BorderSide(color: scheme.primary.withValues(alpha: 0.2))
            : BorderSide(color: context.appColors.hairline.withValues(alpha: 0.85)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: 32,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 14.5, color: fg),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: context.textTheme.labelMedium?.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FullscreenPreviewPage extends StatelessWidget {
  const _FullscreenPreviewPage({
    required this.name,
    required this.bytes,
    required this.computerId,
    required this.path,
    required this.onOpen,
    required this.onSave,
    required this.onOpenNested,
    this.onShare,
  });

  final String name;
  final Uint8List bytes;
  final String computerId;
  final String path;
  final VoidCallback onOpen;
  final VoidCallback onSave;
  final VoidCallback? onShare;
  final void Function(String name, Uint8List bytes) onOpenNested;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final l10n = context.l10n;
    final accent = fileAccentFor(name, scheme.primary);
    final extBadge = fileExtOf(name).toUpperCase();

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.of(context).pop(),
        const SingleActivator(LogicalKeyboardKey.keyF): () => Navigator.of(context).pop(),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: scheme.surface,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLow.withValues(alpha: 0.65),
                    border: Border(
                      bottom: BorderSide(color: context.appColors.hairline.withValues(alpha: 0.75)),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(color: accent.withValues(alpha: 0.2)),
                          ),
                          alignment: Alignment.center,
                          child: Icon(fileIconFor(name), color: accent, size: 16),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              Text(
                                [
                                  if (extBadge.isNotEmpty) extBadge,
                                  formatBytes(bytes.length, l10n.localeName),
                                ].join(' · '),
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _HeaderPillButton(
                          icon: LucideIcons.download,
                          label: l10n.saveFile,
                          onPressed: onSave,
                        ),
                        const SizedBox(width: 6),
                        _HeaderPillButton(
                          icon: _desktop ? LucideIcons.squareArrowOutUpRight : LucideIcons.share,
                          label: _desktop ? l10n.openFile : l10n.shareFile,
                          prominent: true,
                          onPressed: onOpen,
                        ),
                        if (onShare != null) ...[
                          const SizedBox(width: 6),
                          _HeaderCircleButton(
                            tooltip: l10n.shareFile,
                            icon: LucideIcons.share,
                            size: 32,
                            iconSize: 15.5,
                            onPressed: onShare,
                          ),
                        ],
                        Container(
                          width: 1,
                          height: 18,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          color: context.appColors.hairline,
                        ),
                        _HeaderCircleButton(
                          tooltip: l10n.previewExitFullScreen,
                          icon: LucideIcons.minimize2,
                          size: 32,
                          iconSize: 15.5,
                          subtle: false,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: PreviewBody(
                    name: name,
                    bytes: bytes,
                    computerId: computerId,
                    path: path,
                    onOpen: onOpen,
                    onOpenNested: onOpenNested,
                    unsupported: ([hint]) => _Unsupported(name: name, onOpen: onOpen, hint: hint),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The preview still downloading, in the shape the file will take.
class _PreviewSkeleton extends StatelessWidget {
  const _PreviewSkeleton({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final mime = mimeFor(name);
    final ext = fileExtOf(name);
    final kind = mediaKindOf(name, mime);
    final Widget child;
    if (presentationExts.contains(ext)) {
      child = const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpace.lg),
          child: FractionallySizedBox(
            widthFactor: 0.85,
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: SkeletonBone(height: double.infinity, radius: AppRadius.tile),
            ),
          ),
        ),
      );
    } else if (spreadsheetExts.contains(ext)) {
      child = Padding(
        padding: const EdgeInsets.all(AppSpace.md),
        child: Column(
          children: List.generate(
            8,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SkeletonBone(height: i == 0 ? 34 : 26, radius: 6),
            ),
          ),
        ),
      );
    } else if (kind == MediaKind.audio) {
      child = const Center(child: SkeletonBone(width: 320, height: 56, radius: AppRadius.pill));
    } else if (kind != MediaKind.other) {
      child = const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpace.lg),
          child: FractionallySizedBox(
            widthFactor: 0.8,
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: SkeletonBone(height: double.infinity, radius: AppRadius.tile),
            ),
          ),
        ),
      );
    } else if (mime == 'text/markdown') {
      child = Padding(
        padding: const EdgeInsets.all(AppSpace.lg),
        child: SkeletonText(style: context.textTheme.bodyMedium, lines: 8, widthFactor: 0.7),
      );
    } else if (mime.startsWith('text/') || mime == 'application/json') {
      child = Padding(
        padding: const EdgeInsets.all(AppSpace.md),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.appColors.codeBackground,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: const Padding(
            padding: EdgeInsets.all(AppSpace.md),
            child: SkeletonText(style: AppText.mono, lines: 10, widthFactor: 0.6),
          ),
        ),
      );
    } else {
      child = const Center(child: SkeletonBone(width: 64, height: 64, radius: AppRadius.tile));
    }
    return SkeletonScope(child: Align(alignment: Alignment.topCenter, child: child));
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.name,
    required this.bytes,
    required this.computerId,
    required this.path,
    required this.onOpen,
    required this.onOpenNested,
  });
  final String name;
  final Uint8List bytes;
  final String computerId;
  final String path;
  final VoidCallback onOpen;
  final void Function(String name, Uint8List bytes) onOpenNested;

  @override
  Widget build(BuildContext context) => PreviewBody(
    name: name,
    bytes: bytes,
    computerId: computerId,
    path: path,
    onOpen: onOpen,
    onOpenNested: onOpenNested,
    unsupported: ([hint]) => _Unsupported(name: name, onOpen: onOpen, hint: hint),
  );
}

class _Unsupported extends StatelessWidget {
  const _Unsupported({required this.name, required this.onOpen, this.hint});
  final String name;
  final VoidCallback onOpen;
  final String? hint;

  @override
  Widget build(BuildContext context) => EmptyState(
    icon: fileIconFor(name),
    title: name,
    message: hint ?? context.l10n.previewUnavailable,
    action: GlowButton.icon(
      onPressed: onOpen,
      icon: const Icon(LucideIcons.squareArrowOutUpRight, size: 18),
      label: Text(_desktop ? context.l10n.openFile : context.l10n.shareFile),
    ),
  );
}
