import 'dart:typed_data';

import 'package:casama/features/app_browser/app_browser_prefs.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/chat/widgets/screen_card.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppBrowserPrefs', () {
    test('per-host overrides take precedence over global defaults and round-trip JSON', () {
      const base = AppBrowserPrefs(
        desktopMode: false,
        userAgentPreset: AppBrowserUaPreset.automatic,
        pageZoom: 100,
        blockExternalApps: true,
        sites: {
          'm.facebook.com': SiteBrowserPrefs(
            desktopMode: true,
            pageZoom: 115,
          ),
        },
      );

      final roundTripped = AppBrowserPrefs.fromJson(base.toJson());
      expect(roundTripped.effectiveDesktopMode('example.com'), isFalse);
      expect(roundTripped.effectiveDesktopMode('m.facebook.com'), isTrue);
      expect(roundTripped.effectivePageZoom('example.com'), 100);
      expect(roundTripped.effectivePageZoom('m.facebook.com'), 115);

      final nativeCfg = roundTripped.toNativeConfig(host: 'm.facebook.com');
      expect(nativeCfg['desktopMode'], isTrue);
      expect(nativeCfg['pageZoom'], closeTo(1.15, 0.001));
      expect(nativeCfg['blockExternalApps'], isTrue);
      expect(nativeCfg['javascriptEnabled'], isTrue);

      final forced = roundTripped.toNativeConfig(host: 'example.com', forceDesktop: true);
      expect(forced['desktopMode'], isTrue);
    });

    test('appBrowserHostOf extracts normalized host for http/https only', () {
      expect(appBrowserHostOf('https://M.Facebook.com/ads'), 'm.facebook.com');
      expect(appBrowserHostOf('about:blank'), isNull);
      expect(appBrowserHostOf('fb://profile'), isNull);
    });
  });

  group('ScreenCard VM vs In-App Browser isolation', () {
    test('ScreenWork.of ignores browser.* tools targeting app, phone, or mine', () {
      ChatState chatWithWhere(String? where) => ChatState(
            entries: [
              const MessageEntry(id: 'u1', role: 'user', text: 'open page'),
              ToolEntry(
                callId: 'c1',
                tool: 'browser.open',
                args: {
                  'url': 'https://example.com',
                  'where': ?where,
                },
                status: ToolStatus.running,
              ),
            ],
          );

      expect(ScreenWork.of(chatWithWhere('app')).steps, 0);
      expect(ScreenWork.of(chatWithWhere('phone')).steps, 0);
      expect(ScreenWork.of(chatWithWhere('mine')).steps, 0);
      expect(ScreenWork.of(chatWithWhere('computer')).steps, 1);
      expect(ScreenWork.of(chatWithWhere(null)).steps, 1);
    });

    test('LivePreviewCache stores and retrieves latest preview frame per computer', () {
      final frame = Uint8List.fromList([1, 2, 3, 4]);
      LivePreviewCache.put('comp-test-1', frame);
      expect(LivePreviewCache.get('comp-test-1'), frame);
    });
  });
}
