import 'package:casama/core/analytics.dart';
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
}
