import 'package:casama/features/app_browser/app_browser_prefs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('desktop or mobile site', () {
    test('phones ask for mobile sites unless Request Desktop Site is on', () {
      const prefs = AppBrowserPrefs();
      expect(prefs.effectiveDesktopMode('a.com', desktopApp: false), isFalse);
      expect(
        prefs
            .copyWith(desktopMode: true)
            .effectiveDesktopMode('a.com', desktopApp: false),
        isTrue,
      );
      final config = prefs.toNativeConfig(
        host: 'a.com',
        desktopApp: false,
        system: 'ios',
      );
      expect(config['userAgent'], isNull);
    });

    test(
      'desktop apps ask for desktop sites and fit narrow panes by default',
      () {
        const prefs = AppBrowserPrefs(desktopMode: false);
        final config = prefs.toNativeConfig(
          host: 'a.com',
          desktopApp: true,
          system: 'macos',
        );
        expect(config['desktopMode'], isTrue);
        expect(config['fitZoom'], isTrue);
        expect(config['userAgent'], isNull);
      },
    );

    test('Request Mobile Site sends the phone agent of the app engine, without fit zoom', () {
      const prefs = AppBrowserPrefs(mobileMode: true);
      final mac = prefs.toNativeConfig(
        host: 'a.com',
        desktopApp: true,
        system: 'macos',
      );
      expect(mac['desktopMode'], isFalse);
      expect(mac['fitZoom'], isFalse);
      expect(mac['userAgent'], contains('iPhone'));
      final windows = prefs.toNativeConfig(
        host: 'a.com',
        desktopApp: true,
        system: 'windows',
      );
      expect(windows['userAgent'], contains('Android'));
    });

    test('a site override wins over the app default, both ways', () {
      const prefs = AppBrowserPrefs(
        sites: {
          'm.com': SiteBrowserPrefs(desktopMode: false),
          'd.com': SiteBrowserPrefs(desktopMode: true),
        },
      );
      expect(prefs.effectiveDesktopMode('m.com', desktopApp: true), isFalse);
      expect(prefs.effectiveDesktopMode('d.com', desktopApp: false), isTrue);
    });

    test('a chosen user agent is kept even on a mobile site', () {
      const prefs = AppBrowserPrefs(
        mobileMode: true,
        userAgentPreset: AppBrowserUaPreset.desktopChrome,
      );
      final config = prefs.toNativeConfig(
        host: 'a.com',
        desktopApp: true,
        system: 'linux',
      );
      expect(config['userAgent'], contains('Macintosh'));
    });

    test("Google's sign-in always gets the engine's own agent, whatever the preset", () {
      const prefs = AppBrowserPrefs(
        userAgentPreset: AppBrowserUaPreset.desktopChrome,
        sites: {
          'accounts.google.com': SiteBrowserPrefs(
            userAgentPreset: AppBrowserUaPreset.custom,
            customUserAgent: 'x',
          ),
        },
      );
      expect(prefs.effectiveUserAgent('accounts.google.com'), isNull);
      expect(
        prefs.toNativeConfig(
          host: 'accounts.google.com',
          desktopApp: false,
        )['userAgent'],
        isNull,
      );
      expect(prefs.effectiveUserAgent('mail.google.com'), contains('Chrome'));
    });

    test('mobileMode survives a save and load', () {
      final loaded = AppBrowserPrefs.fromJson(
        const AppBrowserPrefs(mobileMode: true).toJson(),
      );
      expect(loaded.mobileMode, isTrue);
    });
  });
}
