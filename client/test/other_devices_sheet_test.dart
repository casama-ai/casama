import 'package:casama/core/analytics.dart';
import 'package:casama/features/devices/other_devices_sheet.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

String _dump(List<OtherPlatformItem> items) => items
    .map(
      (i) => '${i.analyticsPlatform}|${i.title}|${i.subtitle}|${i.url ?? ''}',
    )
    .join('\n')
    .toLowerCase();

void main() {
  final l10n = AppLocalizationsEn();

  group('allowedOtherPlatforms store compliance matrix', () {
    const appleForbidden = <String>[
      'android',
      'google play',
      'play.google',
      'windows',
      'microsoft store',
      'linux',
      'chrome',
      'edge',
      'firefox',
      'opera',
      'casama.ai/download',
      'casama.ai/get',
      '.dmg',
    ];

    test('iOS App Store build only lists Apple ecosystem + web, zero competing platforms', () {
      for (final live in [false, true]) {
        final items = allowedOtherPlatforms(
          l10n: l10n,
          platform: TargetPlatform.iOS,
          isWeb: false,
          distribution: 'appstore',
          iosAppStoreLive: live,
        );
        expect(
          items.map((i) => i.analyticsPlatform),
          equals(['macos', 'watchos', 'safari', 'web']),
        );
        expect(
          allowDownloadPageLink(
            platform: TargetPlatform.iOS,
            isWeb: false,
            distribution: 'appstore',
          ),
          isFalse,
        );
        final text = _dump(items);
        for (final bad in appleForbidden) {
          expect(
            text,
            isNot(contains(bad)),
            reason: 'iOS build must not mention "$bad"',
          );
        }
        final macItem = items.firstWhere((i) => i.analyticsPlatform == 'macos');
        expect(
          macItem.url,
          live ? Uri.parse('https://apps.apple.com/app/id6833509960') : isNull,
        );
      }
    });

    test('Mac App Store build only lists Apple ecosystem + web, zero DMG or competing platforms', () {
      final items = allowedOtherPlatforms(
        l10n: l10n,
        platform: TargetPlatform.macOS,
        isWeb: false,
        distribution: 'appstore',
        iosAppStoreLive: false,
      );
      expect(
        items.map((i) => i.analyticsPlatform),
        equals(['ios', 'watchos', 'safari', 'web']),
      );
      expect(
        allowDownloadPageLink(
          platform: TargetPlatform.macOS,
          isWeb: false,
          distribution: 'appstore',
        ),
        isFalse,
      );
      final text = _dump(items);
      for (final bad in appleForbidden) {
        expect(
          text,
          isNot(contains(bad)),
          reason: 'Mac App Store build must not mention "$bad"',
        );
      }
    });

    test('Google Play (play & unset direct), Galaxy Store and Amazon Appstore Android builds never link to APK or casama.ai/download', () {
      for (final dist in ['direct', 'play', 'galaxy', 'amazon']) {
        final items = allowedOtherPlatforms(
          l10n: l10n,
          platform: TargetPlatform.android,
          isWeb: false,
          distribution: dist,
        );
        final text = _dump(items);
        expect(text, isNot(contains('.apk')), reason: dist);
        expect(text, isNot(contains('github.com')), reason: dist);
        expect(text, isNot(contains('casama.ai/download')), reason: dist);
        expect(
          items.map((i) => i.analyticsPlatform),
          containsAll([
            'wear_os',
            'chrome',
            'edge',
            'windows',
            'macos',
            'linux',
            'web',
          ]),
        );
        expect(
          allowDownloadPageLink(
            platform: TargetPlatform.android,
            isWeb: false,
            distribution: dist,
          ),
          isFalse,
          reason: dist,
        );
      }
    });

    test(
      'Direct Android APK and FOSS builds allow full companion catalog + QR',
      () {
        for (final dist in ['apk', 'foss']) {
          final items = allowedOtherPlatforms(
            l10n: l10n,
            platform: TargetPlatform.android,
            isWeb: false,
            distribution: dist,
          );
          expect(
            items.map((i) => i.analyticsPlatform),
            isNot(contains('android')),
          );
          expect(
            items.map((i) => i.analyticsPlatform),
            containsAll([
              'ios',
              'macos',
              'windows',
              'linux',
              'chrome',
              'edge',
              'web',
            ]),
          );
          expect(
            allowDownloadPageLink(
              platform: TargetPlatform.android,
              isWeb: false,
              distribution: dist,
            ),
            isTrue,
            reason: dist,
          );
        }
      },
    );

    test('Microsoft Store Windows build never links to direct Windows zip or casama.ai/download', () {
      for (final live in [false, true]) {
        final items = allowedOtherPlatforms(
          l10n: l10n,
          platform: TargetPlatform.windows,
          isWeb: false,
          distribution: 'msstore',
          iosAppStoreLive: live,
        );
        final text = _dump(items);
        expect(text, isNot(contains('.zip')));
        expect(text, isNot(contains('github.com')));
        expect(text, isNot(contains('casama.ai/download')));
        expect(
          items.map((i) => i.analyticsPlatform),
          containsAll(['edge', 'chrome', 'firefox', 'android', 'ios', 'web']),
        );
        expect(
          allowDownloadPageLink(
            platform: TargetPlatform.windows,
            isWeb: false,
            distribution: 'msstore',
          ),
          isFalse,
        );
      }
    });

    test(
      'Web and direct desktop builds show full catalog and QR download section',
      () {
        final webItems = allowedOtherPlatforms(
          l10n: l10n,
          platform: TargetPlatform.macOS,
          isWeb: true,
          distribution: 'direct',
        );
        expect(
          webItems.map((i) => i.analyticsPlatform),
          containsAll([
            'android',
            'ios',
            'macos',
            'windows',
            'linux',
            'chrome',
            'edge',
          ]),
        );
        expect(
          allowDownloadPageLink(
            platform: TargetPlatform.macOS,
            isWeb: true,
            distribution: 'direct',
          ),
          isTrue,
        );

        final dmgItems = allowedOtherPlatforms(
          l10n: l10n,
          platform: TargetPlatform.macOS,
          isWeb: false,
          distribution: 'direct',
        );
        expect(
          dmgItems.map((i) => i.analyticsPlatform),
          isNot(contains('macos')),
        );
        expect(
          dmgItems.map((i) => i.analyticsPlatform),
          containsAll(['android', 'ios', 'web']),
        );
        expect(
          allowDownloadPageLink(
            platform: TargetPlatform.macOS,
            isWeb: false,
            distribution: 'direct',
          ),
          isTrue,
        );
      },
    );
  });

  group('OtherDevicesSheet widget & analytics', () {
    late List<({String event, Map<String, Object>? props})> events;

    setUp(() {
      events = [];
      Analytics.onCaptureForTest = (event, props) {
        events.add((event: event, props: props));
      };
    });

    tearDown(() {
      Analytics.onCaptureForTest = null;
    });

    testWidgets(
      'iOS sheet hides QR/download button and captures analytics on tap',
      (tester) async {
        final opened = <Uri>[];
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: OtherDevicesSheet(
                platformOverride: TargetPlatform.iOS,
                isWebOverride: false,
                distributionOverride: 'appstore',
                iosAppStoreLive: false,
                onOpenUrl: (u) async => opened.add(u),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('otherDevicesAllDownloads')), findsNothing);
        expect(find.byKey(const Key('otherDevice_macos')), findsOneWidget);
        expect(find.byKey(const Key('otherDevice_watchos')), findsOneWidget);
        expect(find.byKey(const Key('otherDevice_safari')), findsOneWidget);
        expect(find.byKey(const Key('otherDevice_web')), findsOneWidget);

        await tester.tap(find.byKey(const Key('otherDevice_web')));
        await tester.pump();
        expect(opened, equals([Uri.parse('https://app.casama.ai')]));
        expect(events, hasLength(1));
        expect(events.single.event, equals('other_devices_link_clicked'));
        expect(
          events.single.props,
          equals({'target_platform': 'web', 'source': 'settings'}),
        );
      },
    );

    testWidgets(
      'showOtherDevices emits other_devices_opened and All downloads opens casama.ai/download',
      (tester) async {
        final opened = <Uri>[];
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => showOtherDevices(
                    context,
                    platformOverride: TargetPlatform.macOS,
                    isWebOverride: true,
                    distributionOverride: 'direct',
                    onOpenUrl: (u) async => opened.add(u),
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        expect(events, hasLength(1));
        expect(events.first.event, equals('other_devices_opened'));
        expect(events.first.props, equals({'source': 'settings'}));

        final btn = find.byKey(const Key('otherDevicesAllDownloads'));
        expect(btn, findsOneWidget);
        await tester.ensureVisible(btn);
        await tester.tap(btn);
        await tester.pump();
        expect(opened, equals([Uri.parse('https://casama.ai/download')]));
        expect(events.last.event, equals('other_devices_link_clicked'));
        expect(
          events.last.props,
          equals({'target_platform': 'download_page', 'source': 'settings'}),
        );
      },
    );
  });
}
