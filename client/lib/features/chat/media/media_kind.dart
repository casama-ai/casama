import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../../core/backend.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../files/file_preview.dart';

/// How a file shows in a chat.
enum MediaKind { image, gif, svg, video, audio, pdf, office, other }

const presentationExts = {'ppt', 'pptx', 'odp', 'ppsx', 'key'};
const spreadsheetExts = {'xlsx', 'xls', 'ods', 'csv', 'tsv', 'parquet'};
const documentPdfExts = {
  'doc',
  'docx',
  'odt',
  'rtf',
  'pages',
  'epub',
  'tex',
  'latex',
  'rst',
  'adoc',
  'org',
  'vsdx',
};
const _office = {
  ...presentationExts,
  'xls',
  'xlsx',
  'ods',
  ...documentPdfExts,
};
const exoticImageExts = {
  'heic',
  'heif',
  'tiff',
  'tif',
  'psd',
  'ico',
  'tga',
  'cr2',
  'nef',
  'arw',
  'dng',
  'eps',
  'ps',
  'ai',
};
const exoticVideoExts = {'mkv', 'avi', 'wmv', 'flv', 'ts'};
const exoticAudioExts = {'aiff', 'wma', 'amr'};
const archiveExts = {'zip', 'tar', 'tar.gz', 'tgz', 'gz', 'bz2', 'xz', '7z', 'rar'};
const databaseExts = {'sqlite', 'sqlite3', 'db', 'duckdb'};
const emailExts = {'eml', 'msg'};
const diffExts = {'diff', 'patch'};
const jsonExts = {'json', 'jsonl', 'ndjson', 'geojson'};
const notebookExts = {'ipynb'};
const renderedWebOrDiagramExts = {'html', 'htm', 'mmd', 'dot', 'gv'};
const calendarExts = {'ics'};
const contactExts = {'vcf'};
const subtitleExts = {'srt', 'vtt'};
const fontExts = {'ttf', 'otf'};
const lottieExts = {'lottie'};

/// Normalized lowercase extension (supports `.tar.gz`).
String fileExtOf(String name) {
  final base = name.split('/').last.toLowerCase();
  if (base.endsWith('.tar.gz')) return 'tar.gz';
  final dot = base.lastIndexOf('.');
  return dot > 0 ? base.substring(dot + 1) : '';
}

bool get _applePlatform => !kIsWeb && (Platform.isIOS || Platform.isMacOS);

/// Whether an image extension needs server transcoding to WebP/PNG on this platform.
bool needsServerImageConvert(String ext) {
  if (ext == 'heic' || ext == 'heif') return !_applePlatform;
  return exoticImageExts.contains(ext);
}

/// What kind of media a file is, from its MIME type when it says, else its name.
MediaKind mediaKindOf(String name, [String mime = '']) {
  final ext = fileExtOf(name);
  final m = mime.isEmpty || mime == 'application/octet-stream'
      ? mimeFor(name)
      : mime;
  if (m == 'image/svg+xml' || ext == 'svg') return MediaKind.svg;
  if (m == 'image/gif' || ext == 'gif') return MediaKind.gif;
  if (m.startsWith('image/') || exoticImageExts.contains(ext)) {
    return MediaKind.image;
  }
  if (m.startsWith('video/') || exoticVideoExts.contains(ext)) {
    return MediaKind.video;
  }
  if (m.startsWith('audio/') || exoticAudioExts.contains(ext)) {
    return MediaKind.audio;
  }
  if (m == 'application/pdf' || ext == 'pdf') return MediaKind.pdf;
  if (_office.contains(ext)) return MediaKind.office;
  return MediaKind.other;
}

MediaKind attachmentKind(AttachmentRef a) => mediaKindOf(a.name, a.mimeType);

/// Pictures (photos, GIFs, drawings) show as pictures; everything else as a card or player.
bool isPicture(MediaKind k) =>
    k == MediaKind.image || k == MediaKind.gif || k == MediaKind.svg;

/// Widest and tallest a single picture shows in a chat.
const kChatImageMaxWidth = 280.0;
const kChatImageMaxHeight = 360.0;

/// The box a picture takes in a chat: its own shape, at most [kChatImageMaxWidth] wide (or the
/// space there is) and [kChatImageMaxHeight] tall, never upscaled past its pixels; 4:3 while its
/// size isn't known.
Size chatImageBox(double? width, double? height, double available) {
  final limit = math.min(kChatImageMaxWidth, available);
  if (width == null || height == null || width <= 0 || height <= 0) {
    return Size(limit, limit * 0.75);
  }
  var w = math.min(limit, width);
  var h = w * height / width;
  if (h > kChatImageMaxHeight) {
    h = kChatImageMaxHeight;
    w = h * width / height;
  }
  // Tiny icons stay tappable.
  return Size(math.max(w, 48), math.max(h, 48));
}

/// The official video player plays on phones, macOS and the web; elsewhere the system player does.
bool get inlineVideoSupported =>
    kIsWeb || Platform.isIOS || Platform.isAndroid || Platform.isMacOS;

/// Off under `flutter test`, where the PDF engine and media plugins aren't there.
final bool mediaPluginsAvailable =
    kIsWeb || !Platform.environment.containsKey('FLUTTER_TEST');

/// `1:05`, `12:30`, `1:02:03`.
String formatClock(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60);
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$s' : '$m:$s';
}

/// True when focus is currently inside a text field, so bare-key shortcuts
/// (`F`, `T`, `N`, `Space`, arrows) never hijack typing in search or input bars.
bool get isEditingText {
  final ctx = FocusManager.instance.primaryFocus?.context;
  if (ctx == null) return false;
  if (ctx.widget is EditableText) return true;
  return ctx.findAncestorWidgetOfExactType<EditableText>() != null;
}

/// Every attachment's tappable root carries this key (tests tap it).
Key attachmentKey(String path) => Key('attachment-$path');

/// What to call an attachment: its file name, except chat media (generated images and videos
/// have generic names like `video.mp4`, D-205), which goes by its kind.
String attachmentLabel(AppLocalizations l10n, AttachmentRef a) {
  if (!a.isChatMedia) return a.name;
  return switch (attachmentKind(a)) {
    MediaKind.video => l10n.mediaKindVideo,
    MediaKind.audio => l10n.mediaKindAudio,
    MediaKind.pdf => l10n.mediaKindPdf,
    MediaKind.image || MediaKind.gif || MediaKind.svg => l10n.mediaKindImage,
    _ => a.name,
  };
}
