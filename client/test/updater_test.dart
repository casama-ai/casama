import 'package:casama/core/analytics.dart';
import 'package:casama/core/distribution.dart';
import 'package:casama/core/updater.dart';
import 'package:casama/features/settings/settings_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

String _feed(String version) =>
    '<rss><channel><item><title>Casama</title><sparkle:version>$version</sparkle:version></item></channel></rss>';

void main() {
  test('a release is newer only when its version is higher', () {
    expect(isNewerVersion('0.9.0', '0.8.0'), isTrue);
    expect(isNewerVersion('0.8.1', '0.8.0'), isTrue);
    expect(isNewerVersion('1.0.0', '0.12.3'), isTrue);
    expect(isNewerVersion('0.8.0', '0.8.0'), isFalse);
    expect(isNewerVersion('0.8.0', '0.10.0'), isFalse);
    expect(isNewerVersion('0.8.0+9', '0.8.0'), isFalse); // build numbers aren't releases
  });

  test('updates come from the public releases repo, one feed per platform', () {
    expect(kUpdateFeedBase, 'https://raw.githubusercontent.com/casama-ai/casama-releases/main');
  });

  test('the Linux notice skips CLI releases, drafts and prereleases', () {
    final releases = [
      {'tag_name': 'cli-v0.1.1'},
      {'tag_name': 'v0.3.0', 'draft': true},
      {'tag_name': 'v0.2.1', 'prerelease': true},
      {'tag_name': 'v0.2.0'},
    ];
    expect(latestDesktopRelease(releases)?['tag_name'], 'v0.2.0');
    expect(latestDesktopRelease([{'tag_name': 'cli-v0.1.1'}]), isNull);
  });

  test('a feed with no releases is not "up to date"', () {
    expect(appcastHasReleases('<rss><channel><title>Casama</title></channel></rss>'), isFalse);
    expect(appcastHasReleases('<rss><channel><item><title>1.0</title></item></channel></rss>'), isTrue);
    expect(appcastHasReleases('<rss><channel><item\n  ><title>1.0</title></item></channel></rss>'), isTrue);
  });

  group('Check for updates (Windows)', () {
    final original = readUpdateFeed;
    tearDown(() => readUpdateFeed = original);

    test('the newest build in a feed', () {
      expect(newestAppcastBuild(_feed('0.1.0+130')), 130);
      expect(newestAppcastBuild(_feed('128')), 128);
      expect(newestAppcastBuild('<rss><channel></channel></rss>'), isNull);
    });

    test('compares the feed with this build, and says when it could not read it', () async {
      readUpdateFeed = () async => (status: 200, body: _feed('0.1.0+128'));
      expect(await checkUpdateFeed(128), UpdateCheckResult.upToDate);
      readUpdateFeed = () async => (status: 200, body: _feed('0.1.0+130'));
      expect(await checkUpdateFeed(128), UpdateCheckResult.available);
      readUpdateFeed = () async => (status: 200, body: '<rss><channel><title>Casama</title></channel></rss>');
      expect(await checkUpdateFeed(128), UpdateCheckResult.noReleases);
      readUpdateFeed = () async => (status: 500, body: '');
      expect(await checkUpdateFeed(128), UpdateCheckResult.failed);
      readUpdateFeed = () async => throw Exception('offline');
      expect(await checkUpdateFeed(128), UpdateCheckResult.failed);
    });

    testWidgets('pressing it always answers on the row', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (e, p) => events.add((e, p));
      addTearDown(() => Analytics.onCaptureForTest = null);
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'Casama',
        packageName: 'ai.casama.app',
        version: '0.1.0',
        buildNumber: '128',
        buildSignature: '',
      );
      readUpdateFeed = () async => (status: 200, body: '<rss><channel><title>Casama</title></channel></rss>');
      await setSize(tester, const Size(430, 4000));
      await tester.pumpWidget(harness(FakeBackend(), const AdvancedSettingsScreen()));
      await tester.pumpAndSettle();
      final row = find.byKey(const Key('settingsCheckUpdates'));
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(
        find.descendant(of: row, matching: find.textContaining('No release has been published')),
        findsOneWidget,
      );
      expect(events.last.$1, 'update_check');
      expect(events.last.$2, {'result': 'no_releases'});

      readUpdateFeed = () async => (status: 200, body: _feed('0.1.0+128'));
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.descendant(of: row, matching: find.text('Casama is up to date (0.1.0 (128)).')), findsOneWidget);

      readUpdateFeed = () async => throw Exception('offline');
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.descendant(of: row, matching: find.textContaining("Couldn't check for updates")), findsOneWidget);
      expect(events.last.$1, 'update_check');
      expect(events.last.$2, {'result': 'failed'});
      await tester.pump(const Duration(seconds: 10));
      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('Linux per-platform update check', () {
    final origReleases = readReleasesList;
    tearDown(() {
      readReleasesList = origReleases;
      debugDefaultTargetPlatformOverride = null;
    });

    test('skips Windows-only releases and picks matching Linux asset URL', () {
      final releases = [
        {
          'tag_name': 'v0.1.134',
          'name': 'Casama 0.1.134 (Windows)',
          'html_url': 'https://github.com/casama-ai/casama-releases/releases/tag/v0.1.134',
          'assets': [
            {
              'name': 'casama-0.1.0-windows-x64.zip',
              'browser_download_url': 'https://example.test/casama-0.1.0-windows-x64.zip',
            },
          ],
        },
        {
          'tag_name': 'v0.1.0',
          'name': 'Casama 0.1.0 (build 139)',
          'html_url': 'https://github.com/casama-ai/casama-releases/releases/tag/v0.1.0',
          'assets': [
            {
              'name': 'casama-0.1.0-linux-x64.tar.gz',
              'browser_download_url': 'https://example.test/casama-0.1.0-linux-x64.tar.gz',
            },
            {
              'name': 'Casama-0.1.0-x64.AppImage',
              'browser_download_url': 'https://example.test/Casama-0.1.0-x64.AppImage',
            },
            {
              'name': 'casama-0.1.0-linux-arm64.tar.gz',
              'browser_download_url': 'https://example.test/casama-0.1.0-linux-arm64.tar.gz',
            },
          ],
        },
      ];
      final linux = latestDesktopRelease(releases, assetMatch: isLinuxReleaseAsset);
      expect(linux?['tag_name'], 'v0.1.0');
      expect(releaseBuildNumber(linux!), 139);
      expect(
        pickLinuxReleaseAssetUrl(linux, arch: 'x64', isAppImage: false).toString(),
        'https://example.test/casama-0.1.0-linux-x64.tar.gz',
      );
      expect(
        pickLinuxReleaseAssetUrl(linux, arch: 'x64', isAppImage: true).toString(),
        'https://example.test/Casama-0.1.0-x64.AppImage',
      );
      expect(
        pickLinuxReleaseAssetUrl(linux, arch: 'arm64', isAppImage: false).toString(),
        'https://example.test/casama-0.1.0-linux-arm64.tar.gz',
      );
    });

    test('isNewerBuild compares semver and build numbers', () {
      expect(isNewerBuild('0.1.0', '0.1.0', candidateBuild: 139, currentBuild: 138), isTrue);
      expect(isNewerBuild('0.1.0', '0.1.0', candidateBuild: 138, currentBuild: 138), isFalse);
      expect(isNewerBuild('0.1.0', '0.1.0', candidateBuild: 134, currentBuild: 138), isFalse);
      expect(isNewerBuild('0.2.0', '0.1.0', candidateBuild: 100, currentBuild: 138), isTrue);
      expect(isNewerBuild('0.1.0', '0.2.0', candidateBuild: 200, currentBuild: 138), isFalse);
    });

    testWidgets('Linux build 138 ignores Windows 0.1.134 release and shows up to date', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'Casama',
        packageName: 'ai.casama.app',
        version: '0.1.0',
        buildNumber: '138',
        buildSignature: '',
      );
      readReleasesList = () async => [
        {
          'tag_name': 'v0.1.134',
          'name': 'Casama 0.1.134 (Windows)',
          'html_url': 'https://github.com/casama-ai/casama-releases/releases/tag/v0.1.134',
          'assets': [
            {
              'name': 'casama-0.1.0-windows-x64.zip',
              'browser_download_url': 'https://example.test/casama-0.1.0-windows-x64.zip',
            },
          ],
        },
        {
          'tag_name': 'v0.1.0',
          'name': 'Casama 0.1.0',
          'html_url': 'https://github.com/casama-ai/casama-releases/releases/tag/v0.1.0',
          'assets': [
            {
              'name': 'casama-0.1.0-linux-x64.tar.gz',
              'browser_download_url': 'https://example.test/casama-0.1.0-linux-x64.tar.gz',
            },
          ],
        },
      ];
      await setSize(tester, const Size(430, 4000));
      await tester.pumpWidget(harness(FakeBackend(), const AdvancedSettingsScreen()));
      await tester.pumpAndSettle();
      final row = find.byKey(const Key('settingsUpdates'));
      expect(row, findsOneWidget);
      expect(find.descendant(of: row, matching: find.text('Casama Is Up to Date')), findsOneWidget);
      expect(find.descendant(of: row, matching: find.text('Version 0.1.0 (138)')), findsOneWidget);
      expect(find.textContaining('0.1.134'), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('Check for updates (macOS & Microsoft Store)', () {
    final origFeed = readUpdateFeed;
    tearDown(() {
      readUpdateFeed = origFeed;
      debugCheckForUpdatesNow = null;
      debugMicrosoftStoreBuild = null;
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('macOS Check for updates shows visible feedback when newer build or up to date', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      var nativeTriggered = 0;
      debugCheckForUpdatesNow = () async => nativeTriggered++;
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'Casama',
        packageName: 'ai.casama.app',
        version: '0.1.0',
        buildNumber: '134',
        buildSignature: '',
      );
      readUpdateFeed = () async => (status: 200, body: _feed('138'));
      await setSize(tester, const Size(430, 4000));
      await tester.pumpWidget(harness(FakeBackend(), const AdvancedSettingsScreen()));
      await tester.pumpAndSettle();
      final row = find.byKey(const Key('settingsCheckUpdates'));
      await tester.ensureVisible(row);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(nativeTriggered, 1);
      expect(find.descendant(of: row, matching: find.text('Casama 0.1.0 (138) is available')), findsOneWidget);

      readUpdateFeed = () async => (status: 200, body: _feed('134'));
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.descendant(of: row, matching: find.text('Casama is up to date (0.1.0 (134)).')), findsOneWidget);
      await tester.pump(const Duration(seconds: 10));
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Microsoft Store Windows build shows Store-managed updates row and is searchable', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      debugMicrosoftStoreBuild = true;
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'Casama',
        packageName: 'ai.casama.app',
        version: '0.1.0',
        buildNumber: '134',
        buildSignature: '',
      );
      await setSize(tester, const Size(430, 2400));
      await tester.pumpWidget(harness(FakeBackend(), const SettingsScreen()));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('settingsSearch')), 'update');
      await tester.pumpAndSettle();
      final row = find.byKey(const Key('settingsUpdates'));
      expect(row, findsOneWidget);
      expect(
        find.descendant(of: row, matching: find.textContaining('Updates are managed by the Microsoft Store')),
        findsOneWidget,
      );
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
