import 'dart:convert';

import 'package:casama/core/app_update/app_update.dart';
import 'package:casama/core/app_update/update_sources.dart';
import 'package:casama/core/remote_config.dart';
import 'package:casama/features/admin/builds_in_use_card.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FixedConfig extends RemoteConfigNotifier {
  _FixedConfig(this.minBuild);
  final int? minBuild;

  @override
  Future<RemoteAppConfig?> build() async => RemoteAppConfig(
    minVersions: RemoteAppConfigMinVersions(),
    updateUrls: RemoteAppConfigUpdateUrls(),
    maintenance: null,
    announcements: const [],
    flags: const {},
    minBuilds: minBuild == null
        ? null
        : PerPlatformBuild(
            ios: minBuild,
            android: minBuild,
            macos: minBuild,
            windows: minBuild,
            linux: minBuild,
            web: minBuild,
          ),
  );
}

/// docs/UPDATE-PROMPTS-PLAN.md: the rules and sources that decide when an install hears of a
/// newer build.
void main() {
  final now = DateTime.utc(2026, 12, 20, 12);
  const settings = NudgeSettings();

  group('nudge (D3)', () {
    const offer = UpdateOffer(
      source: UpdateSourceKind.latestJson,
      latestBuild: 170,
    );

    test('waits until the newer build has been out three days', () {
      bool nudge(DateTime? published, {DateTime? firstSeen}) => shouldNudge(
        offer: UpdateOffer(
          source: UpdateSourceKind.latestJson,
          latestBuild: 170,
          publishedAt: published,
        ),
        kind: InstallKind.linuxDownload,
        now: now,
        settings: settings,
        firstSeen: firstSeen,
      );
      expect(nudge(now.subtract(const Duration(days: 2))), isFalse);
      expect(nudge(now.subtract(const Duration(days: 3))), isTrue);
      // No date from the source: counted from when the app first heard of it.
      expect(
        nudge(null, firstSeen: now.subtract(const Duration(days: 1))),
        isFalse,
      );
      expect(
        nudge(null, firstSeen: now.subtract(const Duration(days: 4))),
        isTrue,
      );
    });

    test('Play counts the days itself', () {
      expect(
        shouldNudge(
          offer: const UpdateOffer(
            source: UpdateSourceKind.play,
            latestBuild: 170,
            daysOut: 5,
          ),
          kind: InstallKind.googlePlay,
          now: now,
          settings: settings,
        ),
        isTrue,
      );
    });

    test(
      'Later, a first day, store-managed installs and the web never nudge',
      () {
        final old = now.subtract(const Duration(days: 10));
        bool nudge({
          InstallKind kind = InstallKind.androidApk,
          DateTime? snoozedUntil,
          DateTime? installedAt,
        }) => shouldNudge(
          offer: offer,
          kind: kind,
          now: now,
          settings: settings,
          firstSeen: old,
          snoozedUntil: snoozedUntil,
          installedAt: installedAt,
        );
        expect(nudge(), isTrue);
        expect(nudge(snoozedUntil: now.add(const Duration(days: 1))), isFalse);
        expect(
          nudge(snoozedUntil: now.subtract(const Duration(minutes: 1))),
          isTrue,
        );
        expect(
          nudge(installedAt: now.subtract(const Duration(hours: 3))),
          isFalse,
        );
        expect(nudge(kind: InstallKind.snap), isFalse);
        expect(nudge(kind: InstallKind.foss), isFalse);
        expect(nudge(kind: InstallKind.web), isFalse);
        expect(
          shouldNudge(
            offer: null,
            kind: InstallKind.androidApk,
            now: now,
            settings: settings,
          ),
          isFalse,
        );
      },
    );

    test("the server's update_nudge changes the timings, within bounds", () {
      final s = NudgeSettings.fromJson({
        'after_days': 0,
        'snooze_days': 999,
        'web_idle_minutes': 5,
      });
      expect(s.afterDays, 0);
      expect(s.snoozeDays, 90);
      expect(s.webIdleMinutes, 5);
      expect(s.webCheckMinutes, 15);
      expect(NudgeSettings.fromJson(null).afterDays, 3);
    });

    test('the minimum build is read per platform', () {
      final json = {
        'min_builds': {'web': 160, 'ios': 0},
      };
      expect(minBuildFrom(json, 'web'), 160);
      expect(minBuildFrom(json, 'ios'), isNull);
      expect(minBuildFrom(json, 'android'), isNull);
      expect(minBuildFrom(null, 'web'), isNull);
      const state = AppUpdateState(
        kind: InstallKind.web,
        current: 159,
        minBuild: 160,
      );
      expect(state.belowMin, isTrue);
      expect(state.copyWith(current: 160).belowMin, isFalse);
    });
  });

  group('web reload (D4)', () {
    bool safe({
      bool inCall = false,
      bool hidden = false,
      Duration idle = Duration.zero,
      bool covered = false,
      bool held = false,
      bool blurred = false,
      bool required = false,
    }) => webReloadSafe(
      inCall: inCall,
      held: held,
      blurred: blurred,
      hidden: hidden,
      idle: idle,
      covered: covered,
      idleMinutes: 10,
      required: required,
    );

    test('reloads a hidden tab or one left alone for ten minutes', () {
      expect(safe(hidden: true), isTrue);
      expect(safe(idle: const Duration(minutes: 10)), isTrue);
      expect(safe(idle: const Duration(minutes: 9)), isFalse);
    });

    test('never under an open sheet or during a call', () {
      expect(safe(hidden: true, covered: true), isFalse);
      expect(safe(hidden: true, inCall: true), isFalse);
    });

    test('a required update reloads through anything but a call', () {
      expect(safe(covered: true, required: true), isTrue);
      expect(safe(inCall: true, required: true), isFalse);
    });

    test('a blurred tab (a file picker open) never counts as idle', () {
      expect(safe(blurred: true, idle: const Duration(hours: 1)), isFalse);
      expect(safe(blurred: true, required: true), isTrue);
    });

    test('never during an upload or a recording, required or not', () {
      expect(safe(hidden: true, held: true), isFalse);
      expect(safe(held: true, required: true), isFalse);
    });

    test(
      'version.json: a newer deploy is an offer, the same build is not',
      () async {
        final saved = fetchText;
        addTearDown(() => fetchText = saved);
        Uri? asked;
        fetchText = (url, {headers}) async {
          asked = url;
          return (
            status: 200,
            body: jsonEncode({'version': '0.1.0', 'build_number': '163'}),
          );
        };
        final offer = await checkWebVersion(
          162,
          base: Uri.parse('https://app.casama.ai/bots'),
        );
        expect(offer?.latestBuild, 163);
        expect(offer?.label, '0.1.0 (163)');
        expect(asked?.path, '/version.json');
        expect(asked?.queryParameters['t'], isNotNull);
        expect(
          await checkWebVersion(163, base: Uri.parse('https://app.casama.ai/')),
          isNull,
        );
      },
    );
  });

  group('latest.json (D9)', () {
    final json = {
      'schema': 1,
      'channels': {
        'linux': {
          'build': 170,
          'version': '0.1.0',
          'published_at': '2026-12-15T00:00:00Z',
          'page': 'https://github.com/casama-ai/casama-releases/releases/tag/v0.1.0',
          'assets': [
            {
              'name': 'casama-0.1.0-linux-x64.tar.gz',
              'url': 'https://dl/x64.tar.gz',
            },
            {
              'name': 'casama-0.1.0-linux-arm64.tar.gz',
              'url': 'https://dl/arm64.tar.gz',
            },
            {
              'name': 'Casama-0.1.0-x64.AppImage',
              'url': 'https://dl/x64.AppImage',
            },
          ],
        },
        'windows': {
          'build': 168,
          'version': '0.1.0',
          'assets': [
            {
              'name': 'casama-0.1.0-windows-x64.zip',
              'url': 'https://dl/win.zip',
            },
          ],
        },
        'android': {'build': 171, 'version': '0.1.0', 'assets': <Object>[]},
      },
    };

    test('picks the right file for this computer', () {
      expect(
        offerFromLatestJson(
          json,
          InstallKind.linuxDownload,
          160,
        )?.link.toString(),
        'https://dl/x64.tar.gz',
      );
      expect(
        offerFromLatestJson(
          json,
          InstallKind.linuxDownload,
          160,
          linuxArch: 'arm64',
        )?.link.toString(),
        'https://dl/arm64.tar.gz',
      );
      expect(
        offerFromLatestJson(
          json,
          InstallKind.linuxDownload,
          160,
          linuxAppImage: true,
        )?.link.toString(),
        'https://dl/x64.AppImage',
      );
      expect(
        offerFromLatestJson(
          json,
          InstallKind.windowsDownload,
          160,
        )?.link.toString(),
        'https://dl/win.zip',
      );
      expect(
        offerFromLatestJson(json, InstallKind.linuxDownload, 160)?.publishedAt,
        DateTime.utc(2026, 12, 15),
      );
    });

    test(
      'Android leaves the file to the releases page, which has every processor',
      () {
        final offer = offerFromLatestJson(json, InstallKind.androidApk, 160);
        expect(offer?.latestBuild, 171);
        expect(offer?.link, isNull);
        expect(
          builtInUpdateLink(InstallKind.androidApk).toString(),
          'https://casama.ai/get/android-releases',
        );
        expect(
          builtInUpdateLink(InstallKind.windowsDownload).toString(),
          'https://casama.ai/get/windows-zip',
        );
        expect(
          builtInUpdateLink(InstallKind.foss).toString(),
          'https://f-droid.org/packages/ai.casama.app/',
        );
      },
    );

    test(
      'nothing when this build is the newest, or the channel is missing',
      () {
        expect(
          offerFromLatestJson(json, InstallKind.linuxDownload, 170),
          isNull,
        );
        expect(offerFromLatestJson(json, InstallKind.snap, 1), isNull);
        expect(
          offerFromLatestJson(
            {'channels': <String, Object>{}},
            InstallKind.windowsDownload,
            1,
          ),
          isNull,
        );
        expect(
          offerFromLatestJson('nonsense', InstallKind.windowsDownload, 1),
          isNull,
        );
      },
    );
  });

  group("Apple's lookup (D6)", () {
    Map<String, Object> answer(String version) => {
      'resultCount': 1,
      'results': [
        {
          'version': version,
          'currentVersionReleaseDate': '2026-12-18T08:00:00Z',
          'trackViewUrl': 'https://apps.apple.com/app/id6833509960',
        },
      ],
    };

    test('a newer store version than the one this build went out as', () {
      final offer = offerFromAppleLookup(answer('1.1'), '1.0');
      expect(offer?.label, '1.1');
      expect(offer?.link.toString(), 'https://apps.apple.com/app/id6833509960');
      expect(offerFromAppleLookup(answer('1.0'), '1.0'), isNull);
      expect(offerFromAppleLookup(answer('1.0'), '1.1'), isNull);
      expect(offerFromAppleLookup({'results': <Object>[]}, '1.0'), isNull);
    });

    test('a build without its App Store version never asks', () async {
      expect(
        await checkAppleLookup(InstallKind.appStore, ownVersion: ''),
        isNull,
      );
    });

    test(
      'the store version when this build first ran is a floor too',
      () async {
        // Stamped 1.0, but it went out as 1.1: 1.1 in the store isn't newer.
        expect(
          offerFromAppleLookup(answer('1.1'), '1.0', baseline: '1.1'),
          isNull,
        );
        expect(
          offerFromAppleLookup(answer('1.2'), '1.0', baseline: '1.1')?.label,
          '1.2',
        );
        // Apple's lookup was behind when this 1.2 build first ran: the stamp still holds.
        expect(
          offerFromAppleLookup(answer('1.2'), '1.2', baseline: '1.1'),
          isNull,
        );
        // No stamp: the baseline alone.
        expect(
          offerFromAppleLookup(answer('1.1'), '', baseline: '1.1'),
          isNull,
        );
        expect(
          offerFromAppleLookup(answer('1.2'), '', baseline: '1.1')?.label,
          '1.2',
        );

        final saved = fetchText;
        addTearDown(() => fetchText = saved);
        fetchText = (url, {headers}) async =>
            (status: 200, body: jsonEncode(answer('1.1')));
        String? seen;
        final offer = await checkAppleLookup(
          InstallKind.appStore,
          ownVersion: '1.0',
          baselineFor: (store) async => seen = store,
        );
        expect(seen, '1.1');
        expect(offer, isNull);
      },
    );
  });

  group("Admin's minimum-build warning (D13)", () {
    BuildsInUsePlatform store(
      String platform,
      String? distribution,
      Map<int, int> builds,
    ) {
      final all = builds.values.fold(0, (a, b) => a + b);
      return BuildsInUsePlatform(
        platform: platform,
        distribution: distribution,
        active7d: all,
        newestBuild24h: builds.keys.reduce((a, b) => a > b ? a : b),
        newestBuild: builds.keys.reduce((a, b) => a > b ? a : b),
        onNewest: 0,
        belowMin: 0,
        minBuild: null,
        builds: [
          for (final e in builds.entries)
            BuildsInUseBuild(build: e.key, installs: e.value),
        ],
      );
    }

    test('testers ahead of a store never raise the safe minimum', () {
      final safe = newestBuildsByPlatform(
        BuildsInUse(
          platforms: [
            // Play: most on 155, two testers on 161 out of 40.
            store('android', 'play', {155: 30, 150: 8, 161: 2}),
            store('ios', 'appstore', {155: 12, 152: 3}),
            store('ios', 'testflight', {170: 4}),
          ],
        ),
      );
      expect(safe['android'], 155);
      expect(safe['ios'], 155);
    });

    test('the slowest store decides; tiny stores count only alone', () {
      final safe = newestBuildsByPlatform(
        BuildsInUse(
          platforms: [
            store('android', 'play', {161: 40}),
            store('android', 'apk', {158: 5}),
            store('android', 'galaxy', {120: 1}),
            store('linux', 'direct', {149: 1}),
          ],
        ),
      );
      expect(safe['android'], 158);
      expect(safe['linux'], 149);
    });
  });

  group('the controller', () {
    final calls = <String>[];
    late Map<String, Object?> playCheck;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      SharedPreferences.setMockInitialValues({});
      calls.clear();
      playCheck = {'available': false};
      debugInstallKind = InstallKind.googlePlay;
      debugCurrentBuild = 150;
      AppUpdateController.startDelay = const Duration(hours: 1);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(playUpdateChannel, (call) async {
            calls.add(call.method);
            return call.method == 'check' ? playCheck : 'canceled';
          });
    });
    tearDown(() {
      debugInstallKind = null;
      debugCurrentBuild = null;
      AppUpdateController.startDelay = const Duration(seconds: 5);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(playUpdateChannel, null);
    });

    Future<ProviderContainer> start(int? minBuild) async {
      final c = ProviderContainer(
        overrides: [
          remoteConfigProvider.overrideWith(() => _FixedConfig(minBuild)),
        ],
      );
      addTearDown(c.dispose);
      await c.read(remoteConfigProvider.future);
      c.read(appUpdateProvider);
      for (
        var i = 0;
        i < 20 && c.read(appUpdateProvider).current == null;
        i++
      ) {
        await Future<void>.delayed(Duration.zero);
      }
      await Future<void>.delayed(Duration.zero);
      return c;
    }

    test("below the minimum, Play's full-screen update starts once the build is known", () async {
      final c = await start(160);
      expect(c.read(appUpdateProvider).belowMin, isTrue);
      expect(calls, contains('startImmediate'));
    });

    test(
      'a downloaded update asks for a restart at once, until Not now',
      () async {
        final c = await start(null);
        playCheck = {
          'available': true,
          'downloaded': true,
          'versionCode': 151,
          'stalenessDays': 0,
        };
        final controller = c.read(appUpdateProvider.notifier);
        await controller.check();
        expect(c.read(appUpdateProvider).offer?.downloaded, isTrue);
        expect(c.read(appUpdateProvider).nudge, isTrue);
        await controller.later(UpdatePromptKind.restartBanner);
        expect(c.read(appUpdateProvider).nudge, isFalse);
        await controller.check();
        expect(c.read(appUpdateProvider).nudge, isFalse);
      },
    );

    test('a newer build not yet downloaded waits for the nudge days', () async {
      final c = await start(null);
      playCheck = {'available': true, 'versionCode': 151, 'stalenessDays': 0};
      await c.read(appUpdateProvider.notifier).check();
      expect(c.read(appUpdateProvider).offer?.latestBuild, 151);
      expect(c.read(appUpdateProvider).nudge, isFalse);
    });
  });
}
