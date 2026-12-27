import 'package:casama_sdk/casama_sdk.dart' show PublicConfigClientTuning;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:package_info_plus/package_info_plus.dart';

import 'app_update/app_update.dart' show kCompiledBuild;
import 'remote_config.dart' show remotePlatform;

/// Remote client limits, polling intervals, and growth/review prompt cadences
/// (`docs/REMOTE-CONFIG-V2-PLAN.md`). Values arrive from the server in `GET /v1/config`
/// (`client_tuning`, already resolved per platform/version/build); the defaults below are the
/// offline / older-server fallbacks.
abstract final class ClientTuning {
  static const _defaultMaxFileBytes = 25 * 1024 * 1024;
  static const maxAttachments = 25;
  static const _defaultPackMaxBytes = 10 * 1024 * 1024;
  static const _defaultMaxGroupBots = 10;
  static const _defaultGlanceGap = Duration(seconds: 15);
  static const _defaultCloudModelsRefresh = Duration(minutes: 5);
  static const _defaultReviewMinDays = 5;
  static const _defaultReviewGapDays = 120;
  static const _defaultPayFeedbackMinDays = 2;
  static const _defaultInviteMinReplies = 3;
  static const _defaultInviteGapDays = 7;
  static const _defaultStarMinDays = 14;
  static const _defaultStarMinReplies = 40;
  static const _defaultStarGapDays = 7;
  static const _defaultTestimonialMinDays = 5;
  static const _defaultTestimonialMinReplies = 15;
  static const _defaultTestimonialGapDays = 90;

  static int maxFileBytes = _defaultMaxFileBytes;
  static int packMaxBytes = _defaultPackMaxBytes;
  static int maxGroupBots = _defaultMaxGroupBots;
  static Duration glanceGap = _defaultGlanceGap;
  static Duration cloudModelsRefresh = _defaultCloudModelsRefresh;
  static int reviewMinDays = _defaultReviewMinDays;
  static int reviewGapDays = _defaultReviewGapDays;
  static int payFeedbackMinDays = _defaultPayFeedbackMinDays;
  static int inviteMinReplies = _defaultInviteMinReplies;
  static int inviteGapDays = _defaultInviteGapDays;
  static int starMinDays = _defaultStarMinDays;
  static int starMinReplies = _defaultStarMinReplies;
  static int starGapDays = _defaultStarGapDays;
  static int testimonialMinDays = _defaultTestimonialMinDays;
  static int testimonialMinReplies = _defaultTestimonialMinReplies;
  static int testimonialGapDays = _defaultTestimonialGapDays;

  static var _hasRemote = false;

  /// Whether server-supplied `client_tuning` was applied from `/v1/config`.
  static bool get hasRemote => _hasRemote;

  /// Applies server-supplied `client_tuning` from `/v1/config`, or resets to defaults.
  static void applyRemote(PublicConfigClientTuning? remote) {
    if (remote == null) {
      _hasRemote = false;
      maxFileBytes = _defaultMaxFileBytes;
      packMaxBytes = _defaultPackMaxBytes;
      maxGroupBots = _defaultMaxGroupBots;
      glanceGap = _defaultGlanceGap;
      cloudModelsRefresh = _defaultCloudModelsRefresh;
      reviewMinDays = _defaultReviewMinDays;
      reviewGapDays = _defaultReviewGapDays;
      payFeedbackMinDays = _defaultPayFeedbackMinDays;
      inviteMinReplies = _defaultInviteMinReplies;
      inviteGapDays = _defaultInviteGapDays;
      starMinDays = _defaultStarMinDays;
      starMinReplies = _defaultStarMinReplies;
      starGapDays = _defaultStarGapDays;
      testimonialMinDays = _defaultTestimonialMinDays;
      testimonialMinReplies = _defaultTestimonialMinReplies;
      testimonialGapDays = _defaultTestimonialGapDays;
      return;
    }
    _hasRemote = true;
    maxFileBytes = remote.maxFileBytes.clamp(1024 * 1024, 250 * 1024 * 1024);
    packMaxBytes = remote.packMaxBytes.clamp(1024 * 1024, 100 * 1024 * 1024);
    maxGroupBots = remote.maxGroupBots.clamp(2, 50);
    glanceGap = Duration(seconds: remote.glanceGapSeconds.clamp(5, 300));
    cloudModelsRefresh = Duration(seconds: remote.cloudModelsRefreshSeconds.clamp(30, 3600));
    reviewMinDays = remote.reviewMinDays.clamp(1, 90);
    reviewGapDays = remote.reviewGapDays.clamp(7, 365);
    payFeedbackMinDays = remote.payFeedbackMinDays.clamp(1, 60);
    inviteMinReplies = remote.inviteMinReplies.clamp(1, 100);
    inviteGapDays = remote.inviteGapDays.clamp(1, 180);
    starMinDays = remote.starMinDays.clamp(1, 180);
    starMinReplies = remote.starMinReplies.clamp(1, 500);
    starGapDays = remote.starGapDays.clamp(1, 180);
    testimonialMinDays = remote.testimonialMinDays.clamp(1, 180);
    testimonialMinReplies = remote.testimonialMinReplies.clamp(1, 500);
    testimonialGapDays = remote.testimonialGapDays.clamp(7, 365);
  }
}

/// Headers identifying this app's platform and version/build so `GET /v1/config` resolves
/// per-platform and per-version/build overrides server-side.
Future<Map<String, dynamic>> clientTargetHeaders() async {
  final headers = <String, dynamic>{'X-Casama-Platform': remotePlatform()};
  try {
    final info = await PackageInfo.fromPlatform();
    // The web's PackageInfo reads the deployed version.json; the running build is compiled in.
    if (kIsWeb && kCompiledBuild > 0) {
      headers['X-Casama-Version'] = '${info.version.isEmpty ? '0.0.0' : info.version}+$kCompiledBuild';
    } else if (info.version.isNotEmpty) {
      headers['X-Casama-Version'] = info.buildNumber.isNotEmpty
          ? '${info.version}+${info.buildNumber}'
          : info.version;
    }
  } catch (_) {}
  return headers;
}
