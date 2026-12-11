import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import '../linux_desktop_entry.dart';
import '../remote_config.dart' show compareVersions;
import '../updater.dart' show kReleasesRepo, pickLinuxReleaseAssetUrl;
import 'install_kind.dart';

/// Where an update offer came from (the `source` of `update_available`).
enum UpdateSourceKind {
  webVersion('web_version'),
  play('play'),
  appleLookup('apple_lookup'),
  storeContext('store_context'),
  sparkle('sparkle'),
  latestJson('latest_json');

  const UpdateSourceKind(this.value);
  final String value;
}

/// A newer build this install can get.
@immutable
class UpdateOffer {
  const UpdateOffer({
    required this.source,
    this.latestBuild,
    this.label,
    this.publishedAt,
    this.daysOut,
    this.link,
    this.downloaded = false,
    this.inProgress = false,
  });

  final UpdateSourceKind source;

  /// The newer build number, when the source says (Apple and the Microsoft Store don't).
  final int? latestBuild;

  /// What people read: "0.1.0 (162)" or the store's version.
  final String? label;

  /// When the newer build came out, when the source says.
  final DateTime? publishedAt;

  /// How long it has been out, when the source counts it itself (Play).
  final int? daysOut;

  /// Where to download it, for installs that can't update in place.
  final Uri? link;

  /// Already downloaded: a restart puts it in (Play's flexible flow, Sparkle).
  final bool downloaded;

  /// Play's full-screen update was started and left before it finished: it resumes.
  final bool inProgress;

  /// A stable key for "this offer", so events and snoozes go once per newer build.
  String get key => '${source.value}:${latestBuild ?? label ?? ''}';

  UpdateOffer copyWith({bool? downloaded}) => UpdateOffer(
    source: source,
    latestBuild: latestBuild,
    label: label,
    publishedAt: publishedAt,
    daysOut: daysOut,
    link: link,
    downloaded: downloaded ?? this.downloaded,
    inProgress: inProgress,
  );
}

/// Reads a URL as text; tests replace it.
@visibleForTesting
Future<({int status, String body})> Function(
  Uri url, {
  Map<String, String>? headers,
})
fetchText = (url, {headers}) async {
  final res = await http
      .get(url, headers: headers)
      .timeout(const Duration(seconds: 12));
  return (status: res.statusCode, body: res.body);
};

// ------------------------------------------------------------------------------------- web

/// The deployed web build: `version.json` next to the page, past every cache.
Future<UpdateOffer?> checkWebVersion(int current, {Uri? base}) async {
  final url = (base ?? Uri.base)
      .resolve('version.json')
      .replace(
        queryParameters: {'t': '${DateTime.now().millisecondsSinceEpoch}'},
      );
  final res = await fetchText(
    url,
    headers: const {'Cache-Control': 'no-cache'},
  );
  if (res.status != 200) throw StateError('version.json ${res.status}');
  final json = jsonDecode(res.body);
  final build = json is Map
      ? int.tryParse('${json['build_number'] ?? ''}')
      : null;
  if (build == null || build <= current) return null;
  final version = json is Map ? '${json['version'] ?? ''}' : '';
  return UpdateOffer(
    source: UpdateSourceKind.webVersion,
    latestBuild: build,
    label: version.isEmpty ? '$build' : '$version ($build)',
  );
}

// ------------------------------------------------------------------------- latest.json (D9)

/// The file the release scripts keep next to the appcasts.
const kLatestJsonUrl = String.fromEnvironment(
  'CASAMA_LATEST_JSON',
  defaultValue:
      'https://raw.githubusercontent.com/$kReleasesRepo/main/latest.json',
);

/// The channel of `latest.json` an install reads, or null for installs that don't.
String? latestJsonChannel(InstallKind kind) => switch (kind) {
  InstallKind.windowsDownload => 'windows',
  InstallKind.linuxDownload => 'linux',
  InstallKind.androidApk => 'android',
  InstallKind.macDownload => 'macos',
  _ => null,
};

/// Picks the newer build from a parsed `latest.json` for [kind], or null when there's none.
UpdateOffer? offerFromLatestJson(
  Object? json,
  InstallKind kind,
  int current, {
  String linuxArch = 'x64',
  bool linuxAppImage = false,
}) {
  final channel = latestJsonChannel(kind);
  if (channel == null || json is! Map) return null;
  final channels = json['channels'];
  final entry = channels is Map ? channels[channel] : null;
  if (entry is! Map) return null;
  final build = entry['build'] is int
      ? entry['build'] as int
      : int.tryParse('${entry['build'] ?? ''}');
  if (build == null || build <= current) return null;
  final assets = [
    for (final a in (entry['assets'] as List? ?? const []).whereType<Map>())
      {
        'name': '${a['name'] ?? ''}',
        'browser_download_url': '${a['url'] ?? ''}',
      },
  ];
  final page = '${entry['page'] ?? ''}';
  Uri? link;
  switch (kind) {
    case InstallKind.linuxDownload:
      link = pickLinuxReleaseAssetUrl(
        {'assets': assets, 'html_url': page},
        arch: linuxArch,
        isAppImage: linuxAppImage,
      );
    case InstallKind.windowsDownload:
      final zip = assets
          .where((a) => a['name']!.toLowerCase().endsWith('.zip'))
          .firstOrNull;
      link = Uri.tryParse(zip?['browser_download_url'] ?? '');
    default:
      // Android: which APK fits depends on the phone's processor, so Update opens the releases
      // page, which lists all three (the install's own link).
      link = null;
  }
  if (link != null && link.toString().isEmpty) link = null;
  final version = '${entry['version'] ?? ''}';
  return UpdateOffer(
    source: UpdateSourceKind.latestJson,
    latestBuild: build,
    label: version.isEmpty ? '$build' : '$version ($build)',
    publishedAt: DateTime.tryParse('${entry['published_at'] ?? ''}'),
    link: link,
  );
}

Future<UpdateOffer?> checkLatestJson(InstallKind kind, int current) async {
  final res = await fetchText(Uri.parse(kLatestJsonUrl));
  if (res.status == 404) return null;
  if (res.status != 200) throw StateError('latest.json ${res.status}');
  return offerFromLatestJson(
    jsonDecode(res.body),
    kind,
    current,
    linuxArch: kind == InstallKind.linuxDownload ? linuxReleaseArch() : 'x64',
    linuxAppImage: kind == InstallKind.linuxDownload && linuxIsAppImage(),
  );
}

// ------------------------------------------------------------------- Apple's lookup (D6)

/// The App Store version this build was made for, stamped by package-ios.sh and
/// package-macos-appstore.sh: the newest version record when it was packaged. The bundle's own
/// version (0.1.0) isn't the store's ("1.0"), so it can't be compared. A build can still go out
/// under a later version than its stamp (it reached TestFlight before that version existed), so
/// the store's version when this build first ran is the second floor (the controller keeps it).
const kAppleStoreVersion = String.fromEnvironment('CASAMA_APPLE_VERSION');

/// Casama's Apple id (iPhone, iPad and Mac share it).
const kAppleAppId = '6833509960';

Map? _appleFirst(Object? json) {
  final results = json is Map ? json['results'] : null;
  return results is List && results.isNotEmpty && results.first is Map
      ? results.first as Map
      : null;
}

/// The store's version in Apple's lookup answer, or null.
String? appleLookupVersion(Object? json) {
  final v = '${_appleFirst(json)?['version'] ?? ''}';
  return v.isEmpty ? null : v;
}

/// Reads Apple's lookup answer: an offer when the store's version is newer than [ownVersion]
/// (the stamp; empty when the build has none) and than [baseline] (the store's version when this
/// build first ran), else null.
UpdateOffer? offerFromAppleLookup(
  Object? json,
  String ownVersion, {
  String? baseline,
}) {
  final first = _appleFirst(json);
  final version = '${first?['version'] ?? ''}';
  if (version.isEmpty) return null;
  if (ownVersion.isEmpty && baseline == null) return null;
  if (ownVersion.isNotEmpty && compareVersions(version, ownVersion) <= 0) {
    return null;
  }
  if (baseline != null && compareVersions(version, baseline) <= 0) return null;
  return UpdateOffer(
    source: UpdateSourceKind.appleLookup,
    label: version,
    publishedAt: DateTime.tryParse(
      '${first?['currentVersionReleaseDate'] ?? ''}',
    ),
    link: Uri.tryParse('${first?['trackViewUrl'] ?? ''}'),
  );
}

/// Asks Apple's lookup. [baselineFor] gets the store's version and answers the baseline for
/// this build (see [offerFromAppleLookup]); without it only the stamp counts.
Future<UpdateOffer?> checkAppleLookup(
  InstallKind kind, {
  String ownVersion = kAppleStoreVersion,
  Future<String?> Function(String storeVersion)? baselineFor,
}) async {
  if (ownVersion.isEmpty && baselineFor == null) return null;
  final country = (PlatformDispatcher.instance.locale.countryCode ?? '')
      .toLowerCase();
  final url = Uri.https('itunes.apple.com', '/lookup', {
    'id': kAppleAppId,
    'country': country.length == 2 ? country : 'us',
    if (kind == InstallKind.macAppStore) 'entity': 'macSoftware',
  });
  final res = await fetchText(url);
  if (res.status != 200) throw StateError('lookup ${res.status}');
  final json = jsonDecode(res.body);
  final store = appleLookupVersion(json);
  if (store == null) return null;
  final baseline = baselineFor == null ? null : await baselineFor(store);
  final offer = offerFromAppleLookup(json, ownVersion, baseline: baseline);
  if (offer == null || kind != InstallKind.macAppStore) return offer;
  // The Mac App Store opens from its own scheme.
  final link = offer.link;
  return UpdateOffer(
    source: offer.source,
    label: offer.label,
    publishedAt: offer.publishedAt,
    link: link?.replace(scheme: 'macappstore'),
  );
}

// ----------------------------------------------------------------- Google Play (D7)

const playUpdateChannel = MethodChannel('casama/play_update');

/// What Play says about this install.
Future<UpdateOffer?> checkPlay() async {
  final r = await playUpdateChannel.invokeMapMethod<String, Object?>('check');
  if (r == null) return null;
  if (r['error'] != null) throw StateError('${r['error']}');
  final inProgress = r['inProgress'] == true;
  if (r['available'] != true && r['downloaded'] != true && !inProgress) {
    return null;
  }
  final code = r['versionCode'] is int ? r['versionCode'] as int : null;
  return UpdateOffer(
    source: UpdateSourceKind.play,
    latestBuild: code,
    label: code?.toString(),
    daysOut: r['stalenessDays'] is int ? r['stalenessDays'] as int : null,
    downloaded: r['downloaded'] == true,
    inProgress: inProgress,
  );
}

// ----------------------------------------------------------- Microsoft Store (D8)

const msStoreChannel = MethodChannel('casama/msstore');

Future<UpdateOffer?> checkMicrosoftStore() async {
  final r = await msStoreChannel.invokeMapMethod<String, Object?>(
    'checkUpdates',
  );
  if (r == null) return null;
  if (r['available'] != true) {
    if (r['error'] != null) throw StateError('${r['error']}');
    return null;
  }
  return const UpdateOffer(source: UpdateSourceKind.storeContext);
}
