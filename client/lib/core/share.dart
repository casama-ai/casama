import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';

import 'analytics.dart';

/// Where a share sheet should point: the widget that opened it. iPad and macOS show the sheet as a
/// popover anchored to this rectangle; without one it lands in a corner (or fails on iPad).
Rect? shareOrigin(BuildContext context) {
  final box = context.findRenderObject();
  if (box is RenderBox && box.attached && box.hasSize) return box.localToGlobal(Offset.zero) & box.size;
  final size = MediaQuery.maybeSizeOf(context);
  return size == null ? null : Rect.fromCenter(center: size.center(Offset.zero), width: 1, height: 1);
}

/// Shares files through the platform sheet, anchored at [origin] (see [shareOrigin]).
Future<void> shareFiles(List<XFile> files, {List<String>? names, Rect? origin}) =>
    SharePlus.instance.share(ShareParams(files: files, fileNameOverrides: names, sharePositionOrigin: origin));

/// Shares text through the platform sheet, anchored at [origin] (see [shareOrigin]).
Future<void> shareText(String text, {Rect? origin}) => SharePlus.instance.share(ShareParams(text: text, sharePositionOrigin: origin));

/// What was shared, for `share_result` (catalog values).
enum ShareKind {
  inviteLink('invite_link'),
  inviteStory('invite_story'),
  inviteQr('invite_qr'),
  runReel('run_reel'),
  cardImage('card_image'),
  chat('chat'),
  file('file'),
  partner('partner'),
  film('film'),
  other('other');

  const ShareKind(this.value);
  final String value;
}

/// Where the share started, for `share_result` (catalog values).
enum SharePlace {
  settings('settings'),
  ask('ask'),
  chats('chats'),
  moment('moment'),
  runEnd('run_end'),
  card('card'),
  chat('chat'),
  files('files'),
  partners('partners'),
  other('other');

  const SharePlace(this.value);
  final String value;
}

/// Overridable in tests: the platform share call.
@visibleForTesting
Future<ShareResult> Function(ShareParams params) sharePlatform = (p) => SharePlus.instance.share(p);

/// Shares [text] and/or [files] through the platform sheet and logs `share_result` with what came
/// back: sent, dismissed or unknown, and the app it went to (SHARE-GROWTH-PLAN). Returns true when
/// the platform says it was sent, or can't say (so callers can thank the person optimistically).
Future<bool> shareTracked({
  required ShareKind kind,
  required SharePlace place,
  String? text,
  String? subject,
  List<XFile>? files,
  List<String>? names,
  Rect? origin,
}) async {
  ShareResult result;
  try {
    result = await sharePlatform(
      ShareParams(text: text, subject: subject, files: files, fileNameOverrides: names, sharePositionOrigin: origin),
    );
  } catch (_) {
    Analytics.log('share_result', {'kind': kind.value, 'place': place.value, 'status': 'failed', 'target': 'unknown'});
    return false;
  }
  final status = switch (result.status) {
    ShareResultStatus.success => 'success',
    ShareResultStatus.dismissed => 'dismissed',
    ShareResultStatus.unavailable => 'unavailable',
  };
  Analytics.log('share_result', {
    'kind': kind.value,
    'place': place.value,
    'status': status,
    'target': shareTarget(result.raw),
  });
  return result.status != ShareResultStatus.dismissed;
}

/// Logs a share that skipped the system sheet (a quick-send button, copy, save) as `share_result`.
void logDirectShare({required ShareKind kind, required SharePlace place, required String target, bool sent = true}) =>
    Analytics.log('share_result', {
      'kind': kind.value,
      'place': place.value,
      'status': sent ? 'success' : 'failed',
      'target': shareTarget(target),
    });

/// Buckets the platform's answer (an Android package or an iOS/macOS activity type) into the
/// catalog's closed `target` list. Never sends the raw string: it can name any app.
String shareTarget(String raw) {
  final r = raw.toLowerCase();
  if (r.isEmpty) return 'unknown';
  const buckets = <(String, List<String>)>[
    ('whatsapp', ['whatsapp']),
    ('telegram', ['telegram', 'org.telegram', 'ph.telegra']),
    ('instagram', ['instagram']),
    ('messenger', ['facebook.orca', 'messenger']),
    ('threads', ['barcelona', 'threads']),
    ('facebook', ['facebook']),
    ('x', ['twitter', 'com.x.', 'atebits']),
    ('linkedin', ['linkedin']),
    ('slack', ['slack']),
    ('discord', ['discord']),
    ('signal', ['signal', 'thoughtcrime']),
    ('line', ['jp.naver.line', 'line.']),
    ('wechat', ['tencent.mm', 'tencent.xin', 'wechat']),
    ('kakao', ['kakao']),
    ('viber', ['viber']),
    ('tiktok', ['tiktok', 'musically', 'aweme']),
    ('snapchat', ['snapchat']),
    ('airdrop', ['airdrop']),
    ('nearby', ['nearby', 'quickshare', 'android.gms']),
    ('mail', ['mail', 'gmail', 'com.google.android.gm', 'outlook', 'android.email', 'spark']),
    ('messages', ['message', 'mms', 'sms', 'android.apps.messaging']),
    ('copy', ['copy', 'pasteboard', 'clipboard']),
    ('save', ['save', 'photos', 'camerarollasset', 'files', 'documents']),
  ];
  for (final (name, needles) in buckets) {
    if (needles.any(r.contains)) return name;
  }
  return r == 'unknown' ? 'unknown' : 'other';
}
