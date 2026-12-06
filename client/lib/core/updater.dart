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
/// The stores update theirs, so the Mac App Store, Setapp and Microsoft Store builds never start the updater.
bool get selfUpdating =>
    !kIsWeb && !isMacAppStoreBuild && !isSetappBuild && !isMicrosoftStoreBuild && (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.windows);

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

/// Override for [checkForUpdatesNow] in tests.
@visibleForTesting
Future<void> Function()? debugCheckForUpdatesNow;

/// "Check for updates": the updater's own window (found, downloading, up to date).
Future<void> checkForUpdatesNow() => (debugCheckForUpdatesNow ?? autoUpdater.checkForUpdates)();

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

/// Compares the feed with [currentBuild], returning both the result and the newest build number
/// offered by the feed (if any). Used on both Windows and macOS so "Check for updates" always has
/// visible in-app feedback even when Sparkle or WinSparkle suppresses or defers its own window.
Future<({UpdateCheckResult result, int? latestBuild})> checkUpdateFeedDetails(int currentBuild) async {
  try {
    final feed = await readUpdateFeed();
    if (feed.status == 404) return (result: UpdateCheckResult.noReleases, latestBuild: null);
    if (feed.status != 200) return (result: UpdateCheckResult.failed, latestBuild: null);
    final newest = newestAppcastBuild(feed.body);
    if (newest == null) {
      return (
        result: appcastHasReleases(feed.body) ? UpdateCheckResult.failed : UpdateCheckResult.noReleases,
        latestBuild: null,
      );
    }
    return (
      result: newest > currentBuild ? UpdateCheckResult.available : UpdateCheckResult.upToDate,
      latestBuild: newest,
    );
  } catch (_) {
    return (result: UpdateCheckResult.failed, latestBuild: null);
  }
}

/// Compares the feed with [currentBuild], so "Check for updates" always has an answer of its own.
Future<UpdateCheckResult> checkUpdateFeed(int currentBuild) async =>
    (await checkUpdateFeedDetails(currentBuild)).result;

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

/// Fetches the GitHub releases list for Linux update notices. Overridable in tests.
@visibleForTesting
Future<List<dynamic>?> Function() readReleasesList = () async {
  final res = await http
      .get(Uri.parse('https://api.github.com/repos/$kReleasesRepo/releases?per_page=30'), headers: {'accept': 'application/vnd.github+json'})
      .timeout(const Duration(seconds: 10));
  if (res.statusCode != 200) return null;
  final decoded = jsonDecode(res.body);
  return decoded is List<dynamic> ? decoded : null;
};

/// A newer Linux release than this one (Linux only), as its version label and direct artifact URL
/// (falling back to the release page when no direct download URL is listed).
final newerReleaseProvider = FutureProvider<({String version, Uri page})?>((ref) async {
  if (!updateNoticeOnly) return null;
  try {
    final info = await PackageInfo.fromPlatform();
    final currentVersion = info.version;
    final currentBuild = int.tryParse(info.buildNumber);
    final releases = await readReleasesList();
    if (releases == null) return null;
    final j = latestDesktopRelease(releases, assetMatch: isLinuxReleaseAsset);
    if (j == null) return null;
    final rawTag = '${j['tag_name'] ?? ''}';
    if (rawTag.length < 2) return null;
    final latest = rawTag.substring(1);
    final candidateBuild = releaseBuildNumber(j);
    if (!isNewerBuild(latest, currentVersion, candidateBuild: candidateBuild, currentBuild: currentBuild)) {
      return null;
    }
    final url = pickLinuxReleaseAssetUrl(
      j,
      arch: linuxReleaseArch(),
      isAppImage: linuxIsAppImage(),
    );
    if (url == null) return null;
    final displayVersion = candidateBuild != null && !latest.contains('+')
        ? '$latest ($candidateBuild)'
        : latest;
    return (version: displayVersion, page: url);
  } catch (_) {
    return null;
  }
});

/// Whether a GitHub release asset [name] is a Linux desktop artifact (tarball or AppImage).
bool isLinuxReleaseAsset(String name) {
  final lower = name.toLowerCase();
  return (lower.contains('linux') && lower.endsWith('.tar.gz')) || lower.endsWith('.appimage');
}

/// The first published desktop release (tag `v` + version) in GitHub's newest-first list, if any.
/// When [assetMatch] is provided, only releases carrying at least one matching asset qualify
/// (so a Windows-only release like `v0.1.134` is never offered on Linux).
Map<String, dynamic>? latestDesktopRelease(
  List<dynamic> releases, {
  bool Function(String assetName)? assetMatch,
}) {
  for (final r in releases.whereType<Map<String, dynamic>>()) {
    if (r['draft'] == true || r['prerelease'] == true) continue;
    if (!RegExp(r'^v\d+\.\d+').hasMatch('${r['tag_name'] ?? ''}')) continue;
    if (assetMatch != null) {
      final assets = (r['assets'] as List?)?.whereType<Map<String, dynamic>>() ?? const [];
      final hasMatch = assets.any((a) => assetMatch('${a['name'] ?? ''}'));
      if (!hasMatch) continue;
    }
    return r;
  }
  return null;
}

/// Picks the best Linux download URL from [release]'s assets for [arch] (`x64` or `arm64`) and
/// package format ([isAppImage]), falling back to any Linux asset or the release's `html_url`.
Uri? pickLinuxReleaseAssetUrl(
  Map<String, dynamic> release, {
  String arch = 'x64',
  bool isAppImage = false,
}) {
  final assets = (release['assets'] as List?)?.whereType<Map<String, dynamic>>() ?? const [];
  final linuxAssets = <({String name, String url})>[];
  for (final a in assets) {
    final name = '${a['name'] ?? ''}';
    final url = '${a['browser_download_url'] ?? ''}';
    if (isLinuxReleaseAsset(name) && url.isNotEmpty) {
      linuxAssets.add((name: name, url: url));
    }
  }
  if (linuxAssets.isNotEmpty) {
    bool matchesArch(String name) {
      final lower = name.toLowerCase();
      return arch == 'arm64'
          ? lower.contains('arm64') || lower.contains('aarch64')
          : lower.contains('x64') || lower.contains('x86_64') || lower.contains('amd64');
    }

    bool matchesFormat(String name) =>
        isAppImage ? name.toLowerCase().endsWith('.appimage') : name.toLowerCase().endsWith('.tar.gz');

    final exact = linuxAssets.where((a) => matchesArch(a.name) && matchesFormat(a.name)).firstOrNull;
    if (exact != null) return Uri.tryParse(exact.url);
    final sameArch = linuxAssets.where((a) => matchesArch(a.name)).firstOrNull;
    if (sameArch != null) return Uri.tryParse(sameArch.url);
    return Uri.tryParse(linuxAssets.first.url);
  }
  final htmlUrl = '${release['html_url'] ?? ''}';
  return htmlUrl.isEmpty ? null : Uri.tryParse(htmlUrl);
}

/// Extracts a numeric build number from a GitHub release's tag (`v0.1.0+139`) or title
/// (`Casama 0.1.0 (build 139)` / `Casama 0.1.0 (139)`), if present.
int? releaseBuildNumber(Map<String, dynamic> release) {
  final tag = '${release['tag_name'] ?? ''}';
  if (tag.contains('+')) {
    final fromTag = int.tryParse(tag.split('+').last);
    if (fromTag != null) return fromTag;
  }
  final name = '${release['name'] ?? ''}';
  final m = RegExp(r'\((?:build\s+)?(\d+)\)', caseSensitive: false).firstMatch(name);
  return m == null ? null : int.tryParse(m.group(1)!);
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

/// Compares [candidateVersion] (and optional [candidateBuild]) against [currentVersion] (and
/// optional [currentBuild]). Higher major.minor.patch wins; equal versions compare build numbers.
bool isNewerBuild(
  String candidateVersion,
  String currentVersion, {
  int? candidateBuild,
  int? currentBuild,
}) {
  List<int> parts(String v) => [for (final p in v.split('+').first.split('.')) int.tryParse(p) ?? 0];
  final a = parts(candidateVersion), b = parts(currentVersion);
  for (var i = 0; i < 3; i++) {
    final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
    if (x != y) return x > y;
  }
  final cb = candidateBuild ?? (candidateVersion.contains('+') ? int.tryParse(candidateVersion.split('+').last) : null);
  final cur = currentBuild ?? (currentVersion.contains('+') ? int.tryParse(currentVersion.split('+').last) : null);
  if (cb != null && cur != null) return cb > cur;
  return false;
}
