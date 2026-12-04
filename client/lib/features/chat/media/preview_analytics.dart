import '../../../core/analytics.dart';
import 'media_kind.dart';

/// PII-free analytics helpers for the universal file previewer (FILE-PREVIEWS-PLAN §7).
class PreviewAnalytics {
  const PreviewAnalytics._();

  static String sizeBucket(int bytes) {
    if (bytes < 100 * 1024) return '<100kb';
    if (bytes < 1024 * 1024) return '<1mb';
    if (bytes < 10 * 1024 * 1024) return '<10mb';
    if (bytes < 50 * 1024 * 1024) return '<50mb';
    return '50mb+';
  }

  static void opened({
    required String surface,
    required String mediaKind,
    required String fileName,
    required int byteSize,
    required bool isChatMedia,
  }) {
    Analytics.log('file_preview_opened', {
      'surface': surface,
      'media_kind': mediaKind,
      'file_ext': fileExtOf(fileName),
      'size_bucket': sizeBucket(byteSize),
      'is_chat_media': isChatMedia,
    });
  }

  static void rendered({
    required String viewerKind,
    required String fileName,
    required int durationMs,
    bool cacheHit = false,
    bool usedServerConvert = false,
  }) {
    Analytics.log('file_preview_rendered', {
      'viewer_kind': viewerKind,
      'file_ext': fileExtOf(fileName),
      'duration_ms': durationMs,
      'cache_hit': cacheHit,
      'used_server_convert': usedServerConvert,
    });
  }

  static void failed({
    required String viewerKind,
    required String fileName,
    required String surface,
    required String reason,
  }) {
    Analytics.log('file_preview_failed', {
      'viewer_kind': viewerKind,
      'file_ext': fileExtOf(fileName),
      'surface': surface,
      'reason': reason,
    });
  }

  static void interacted({
    required String viewerKind,
    required String action,
  }) {
    Analytics.log('file_preview_interacted', {
      'viewer_kind': viewerKind,
      'action': action,
    });
  }

  static void action({
    required String viewerKind,
    required String fileName,
    required String action,
    String? surface,
    String? result,
  }) {
    Analytics.log('file_preview_action', {
      'viewer_kind': viewerKind,
      'file_ext': fileExtOf(fileName),
      'action': action,
      'surface': ?surface,
      'result': ?result,
    });
  }
}
