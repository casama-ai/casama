import 'dart:async';
import 'dart:convert';

import 'package:auto_updater/auto_updater.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'distribution.dart';
import 'linux_desktop_entry.dart';
import 'telemetry.dart';

/// Where releases live: a public repo with only installers and update feeds (the source repo is
/// private, so its release files aren't downloadable without signing in). Overridable per build.
const kReleasesRepo = String.fromEnvironment('CASAMA_RELEASES_REPO', defaultValue: 'casama-ai/casama-releases');

/// The update feeds (appcasts), one per platform, kept as files on the releases repo's main branch
/// (publish-desktop-release.sh updates them). Not `releases/latest`: CLI releases share the repo, and
/// GitHub calls the newest of those "latest" when no desktop release is, which made the feed a 404.
const kUpdateFeedBase = String.fromEnvironment(
  'CASAMA_UPDATE_FEED',
  defaultValue: 'https://raw.githubusercontent.com/$kReleasesRepo/main',
);

/// The direct-download desktop apps update themselves (Sparkle on macOS, WinSparkle on Windows).
/// The stores update theirs, so the Mac App Store and Microsoft Store builds never start the updater.
bool get selfUpdating =>
    !kIsWeb && !isMacAppStoreBuild && !isMicrosoftStoreBuild && (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.windows);

/// Linux installs come from packages; the app only says when a newer one is out. Not in a snap or
/// flatpak: the store updates those, and its newest version can be behind the newest release.
bool get updateNoticeOnly => !kIsWeb && defaultTargetPlatform == TargetPlatform.linux && !linuxStorePackage();

const _mac = MethodChannel('casama/mac');
const _autoKey = 'updates.auto';
const _checkEvery = 6 * 3600;

/// Starts the updater once (watched by the app root): the feed, and background checks unless they
/// were turned off. It waits for the first frame first (`updaterGate`).
final updaterProvider = Provider<void>((ref) {
  if (!selfUpdating) return;
  Timer? pause;
  var gone = false;
  ref.onDispose(() {
    gone = true;
    pause?.cancel();
  });
  unawaited(() async {
    await updaterGate();
    if (gone) return;
    pause = Timer(updaterPause, () => unawaited(updaterStart()));
  }());
});

/// What the updater waits for before it starts: the first frame; then [updaterPause]. WinSparkle's
/// "Check for updates automatically?" prompt (second launch) opened before Flutter's first frame,
/// and the Windows window stayed white until the prompt was answered (customer build 117 checks).
@visibleForTesting
Future<void> Function() updaterGate = () => WidgetsBinding.instance.endOfFrame;

/// The pause after the first frame before the updater starts (a timer the provider cancels when
/// it's disposed, so a closed app or a finished test leaves nothing waiting).
@visibleForTesting
Duration updaterPause = const Duration(seconds: 3);

@visibleForTesting
Future<void> Function() updaterStart = _startUpdater;

Future<void> _startUpdater() async {
  try {
    final platform = defaultTargetPlatform == TargetPlatform.macOS ? 'macos' : 'windows';
    await autoUpdater.setFeedURL('$kUpdateFeedBase/appcast-$platform.xml');
    if (await autoUpdateChecks()) {
      await autoUpdater.setScheduledCheckInterval(_checkEvery);
      await autoUpdater.checkForUpdates(inBackground: true);
    }
  } catch (e, st) {
    debugPrint('updater: $e');
    Telemetry.captureException(e, st, context: {'service': 'updater'}, warning: true);
  }
}

/// "Check for updates": the updater's own window (found, downloading, up to date).
Future<void> checkForUpdatesNow() => autoUpdater.checkForUpdates();

/// Whether this platform's update feed lists any release. Sparkle and WinSparkle call a feed with
/// none "up to date", which nothing backs (the Windows feed had no releases yet). Null when the
/// feed couldn't be read: the updater then shows its own error.
Future<bool?> updateFeedHasReleases() async {
  try {
    final platform = defaultTargetPlatform == TargetPlatform.macOS ? 'macos' : 'windows';
    final res = await http.get(Uri.parse('$kUpdateFeedBase/appcast-$platform.xml')).timeout(const Duration(seconds: 10));
    if (res.statusCode == 404) return false;
    if (res.statusCode != 200) return null;
    return appcastHasReleases(res.body);
  } catch (_) {
    return null;
  }
}

/// Whether an appcast lists at least one release (an `<item>`).
bool appcastHasReleases(String xml) => RegExp(r'<item[\s>]').hasMatch(xml);

/// The newest build number an appcast offers: the part after "+" of `sparkle:version` on Windows
/// ("0.1.0+128"), or the plain number macOS writes ("128"). Null when it lists none.
int? newestAppcastBuild(String xml) {
  int? newest;
  for (final m in RegExp(r'<sparkle:version>\s*([^<\s]+)\s*</sparkle:version>').allMatches(xml)) {
    final v = m.group(1)!;
    final build = int.tryParse(v.contains('+') ? v.split('+').last : v);
    if (build != null && (newest == null || build > newest)) newest = build;
  }
  return newest;
}

/// What "Check for updates" found.
enum UpdateCheckResult {
  upToDate('up_to_date'),
  available('available'),
  noReleases('no_releases'),
  failed('failed');

  const UpdateCheckResult(this.value);

  /// The `update_check` event's `result`.
  final String value;
}

/// Reads this platform's update feed: its HTTP status and body. Throws when it can't be reached.
@visibleForTesting
Future<({int status, String body})> Function() readUpdateFeed = () async {
  final platform = defaultTargetPlatform == TargetPlatform.macOS ? 'macos' : 'windows';
  final res = await http.get(Uri.parse('$kUpdateFeedBase/appcast-$platform.xml')).timeout(const Duration(seconds: 10));
  return (status: res.statusCode, body: res.body);
};

/// Compares the feed with [currentBuild], so "Check for updates" always has an answer of its own
/// on Windows. WinSparkle's own window showed nothing the customer could see in build 128 (the
/// feed had no release, and the app's note about that is a toast that's easy to miss), and
/// WinSparkle reports nothing back to the app for a manual check.
Future<UpdateCheckResult> checkUpdateFeed(int currentBuild) async {
  try {
    final feed = await readUpdateFeed();
    if (feed.status == 404) return UpdateCheckResult.noReleases;
    if (feed.status != 200) return UpdateCheckResult.failed;
    final newest = newestAppcastBuild(feed.body);
    if (newest == null) return appcastHasReleases(feed.body) ? UpdateCheckResult.failed : UpdateCheckResult.noReleases;
    return newest > currentBuild ? UpdateCheckResult.available : UpdateCheckResult.upToDate;
  } catch (_) {
    return UpdateCheckResult.failed;
  }
}

/// Whether the app checks (and installs) updates on its own. On by default.
Future<bool> autoUpdateChecks() async {
  if (defaultTargetPlatform == TargetPlatform.macOS) {
    return await _mac.invokeMethod<bool>('autoUpdateChecks').catchError((_) => true) ?? true;
  }
  return (await SharedPreferences.getInstance()).getBool(_autoKey) ?? true;
}

Future<void> setAutoUpdateChecks(bool on) async {
  if (defaultTargetPlatform == TargetPlatform.macOS) {
    // Sparkle schedules its own checks from this setting.
    await _mac.invokeMethod<void>('setAutoUpdateChecks', on);
    return;
  }
  await (await SharedPreferences.getInstance()).setBool(_autoKey, on);
  // Windows: on, the app schedules checks; off, it stops asking (WinSparkle rejects a zero interval).
  if (on) {
    await autoUpdater.setScheduledCheckInterval(_checkEvery);
    await autoUpdater.checkForUpdates(inBackground: true);
  }
}

final autoUpdateChecksProvider = FutureProvider<bool?>((ref) async => selfUpdating ? autoUpdateChecks() : null);

/// This app's version ("0.1.0").
final appVersionProvider = FutureProvider<String>((ref) async => (await PackageInfo.fromPlatform()).version);

/// This build's version and build number, "0.1.0 (10)", for the line at the foot of Settings (just
/// "0.1.0" where a platform reports no build number). Null when it can't be read (widget tests).
final appVersionLabelProvider = FutureProvider<String?>((ref) async {
  try {
    final info = await PackageInfo.fromPlatform();
    return info.buildNumber.isEmpty ? info.version : '${info.version} (${info.buildNumber})';
  } catch (_) {
    return null;
  }
});

/// A newer release than this one (Linux only), as its version and page.
final newerReleaseProvider = FutureProvider<({String version, Uri page})?>((ref) async {
  if (!updateNoticeOnly) return null;
  try {
    final current = await ref.watch(appVersionProvider.future);
    // The newest desktop release (tags v1.2.3); CLI releases (cli-v1.2.3) share the repo.
    final res = await http
        .get(Uri.parse('https://api.github.com/repos/$kReleasesRepo/releases?per_page=30'), headers: {'accept': 'application/vnd.github+json'})
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) return null;
    final j = latestDesktopRelease(jsonDecode(res.body) as List<dynamic>);
    if (j == null) return null;
    final latest = '${j['tag_name']}'.substring(1);
    if (!isNewerVersion(latest, current)) return null;
    return (version: latest, page: Uri.parse('${j['html_url']}'));
  } catch (_) {
    return null;
  }
});

/// The first published desktop release (tag `v` + version) in GitHub's newest-first list, if any.
Map<String, dynamic>? latestDesktopRelease(List<dynamic> releases) {
  for (final r in releases.whereType<Map<String, dynamic>>()) {
    if (r['draft'] == true || r['prerelease'] == true) continue;
    if (RegExp(r'^v\d+\.\d+').hasMatch('${r['tag_name'] ?? ''}')) return r;
  }
  return null;
}

/// Whether [candidate] ("0.9.0") is a newer release than [current] ("0.1.0").
bool isNewerVersion(String candidate, String current) {
  List<int> parts(String v) => [for (final p in v.split('+').first.split('.')) int.tryParse(p) ?? 0];
  final a = parts(candidate), b = parts(current);
  for (var i = 0; i < 3; i++) {
    final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
    if (x != y) return x > y;
  }
  return false;
}
