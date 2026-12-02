import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../features/app_browser/app_browser_flag.dart' show kAppBrowserCode;
import 'analytics.dart';

/// Outcome of attempting to open a web link in the desktop in-app browser.
enum DesktopLinkOutcome {
  /// Opened in the desktop right-hand side pane (Browser tab).
  sidePane,

  /// Opened in full-window Focus Mode (narrow window or non-chat screen).
  focusMode,

  /// A bot is actively using the in-app browser; fall back to external browser.
  botActive,

  /// The in-app browser's site guard refused this URL; fall back to external browser.
  siteRefused,

  /// In-app browser is unavailable on this platform or context; fall back to external browser.
  unavailable,
}

typedef DesktopInAppLinkHandler =
    Future<DesktopLinkOutcome> Function(Uri uri, {required String trigger});

/// True on iOS and Android, where links can open in SFSafariViewController / Chrome Custom Tabs.
bool get isMobileLinkBrowser =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android);

/// True on macOS, Linux, and Windows desktop apps, where links can open in the in-app browser.
bool get isDesktopLinkBrowser =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.windows);

/// Where web links from bots, pages and help open:
/// - On mobile: system's in-app browser (Safari View Controller, Chrome Custom Tabs) by default.
/// - On desktop: default external browser by default, with an opt-in toggle to open in Casama's
///   in-app browser (side pane on wide windows, Focus Mode on narrow windows).
/// - On web: always a new tab, so the choice isn't shown.
///
/// Sign-in, payment, key and download links don't follow it: they open in the default browser,
/// where the person is already signed in and the store rules are met.
bool get linkBrowserChoiceShown =>
    isMobileLinkBrowser || (kAppBrowserCode && isDesktopLinkBrowser);

/// Platform default for [LinkBrowserInApp]: on for mobile, off for desktop.
bool get linkBrowserDefaultInApp => isMobileLinkBrowser;

String? get _linkSystem => kIsWeb
    ? null
    : switch (defaultTargetPlatform) {
        TargetPlatform.iOS => 'ios',
        TargetPlatform.android => 'android',
        TargetPlatform.macOS => 'macos',
        TargetPlatform.linux => 'linux',
        TargetPlatform.windows => 'windows',
        _ => null,
      };

/// Settings → App → **Open links in the app**, kept on this device.
/// Defaults to on for phones/tablets and off for desktop apps.
class LinkBrowserInApp extends Notifier<bool> {
  static const _key = 'links.inApp';

  /// Stored choice read by [openWebLink] so code without a ref follows the switch too.
  /// Null means the user hasn't saved a choice yet, so [linkBrowserDefaultInApp] applies.
  static bool? _current;

  /// Effective current value (saved choice, or platform default).
  static bool get current => _current ?? linkBrowserDefaultInApp;

  /// Registered by the app shell to route desktop in-app link opens into the side pane or Focus
  /// Mode without requiring callers of [openWebLink] to pass a [BuildContext] or [WidgetRef].
  static DesktopInAppLinkHandler? desktopOpenHandler;

  /// Optional test hook for simulating Opt/Alt pressed during a click.
  @visibleForTesting
  static bool Function()? debugAltPressed;

  /// Read during startup, so the first link opened already follows the saved choice.
  static Future<void> preload() async {
    try {
      _current = (await SharedPreferences.getInstance()).getBool(_key);
    } catch (_) {}
  }

  @visibleForTesting
  static void debugSet(bool? inApp) => _current = inApp;

  @override
  bool build() => current;

  Future<void> set(bool inApp) async {
    _current = inApp;
    state = inApp;
    Analytics.log('link_browser_setting_changed', {
      'in_app': inApp,
      'system': ?_linkSystem,
    });
    try {
      await (await SharedPreferences.getInstance()).setBool(_key, inApp);
    } catch (_) {}
  }
}

final linkBrowserInAppProvider = NotifierProvider<LinkBrowserInApp, bool>(
  LinkBrowserInApp.new,
);

bool _isAltPressed() {
  final hook = LinkBrowserInApp.debugAltPressed;
  if (hook != null) return hook();
  try {
    return HardwareKeyboard.instance.isAltPressed;
  } catch (_) {
    return false;
  }
}

/// Opens a web address in the browser chosen in Settings (see [LinkBrowserInApp]); anything that
/// isn't http or https is ignored.
///
/// On desktop, holding Opt/Alt while clicking inverts the saved choice for that single click, and
/// callers (such as a link context menu) can pass [inApp] to force in-app (`true`) or external
/// (`false`). Falls back to the default browser when the in-app one can't open it (e.g. a bot is
/// actively driving the browser or the site guard refuses the URL). Says whether something opened
/// it.
Future<bool> openWebLink(
  Uri uri, {
  bool? inApp,
  String trigger = 'click',
}) async {
  if (uri.scheme != 'http' && uri.scheme != 'https') return false;
  final altPressed = isDesktopLinkBrowser && inApp == null && _isAltPressed();
  final effectiveTrigger = altPressed ? 'alt_click' : trigger;
  final wantInApp =
      inApp ?? (altPressed ? !LinkBrowserInApp.current : LinkBrowserInApp.current);

  String? fallbackReason;
  if (isMobileLinkBrowser && wantInApp) {
    try {
      if (await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) {
        Analytics.log('web_link_opened', {
          'target': 'in_app_sheet',
          'trigger': effectiveTrigger,
          'system': ?_linkSystem,
        });
        return true;
      }
    } catch (_) {}
  } else if (isDesktopLinkBrowser && wantInApp) {
    final handler = LinkBrowserInApp.desktopOpenHandler;
    if (handler != null) {
      try {
        final outcome = await handler(uri, trigger: effectiveTrigger);
        switch (outcome) {
          case DesktopLinkOutcome.sidePane:
            Analytics.log('web_link_opened', {
              'target': 'side_pane',
              'trigger': effectiveTrigger,
              'system': ?_linkSystem,
            });
            return true;
          case DesktopLinkOutcome.focusMode:
            Analytics.log('web_link_opened', {
              'target': 'focus_mode',
              'trigger': effectiveTrigger,
              'system': ?_linkSystem,
            });
            return true;
          case DesktopLinkOutcome.botActive:
            fallbackReason = 'bot_active';
          case DesktopLinkOutcome.siteRefused:
            fallbackReason = 'site_refused';
          case DesktopLinkOutcome.unavailable:
            fallbackReason = 'unavailable';
        }
      } catch (_) {
        fallbackReason = 'unavailable';
      }
    } else {
      fallbackReason = 'unavailable';
    }
  }

  try {
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
    if (ok) {
      Analytics.log('web_link_opened', {
        'target': 'external',
        'trigger': effectiveTrigger,
        'fallback_reason': ?fallbackReason,
        'system': ?_linkSystem,
      });
    }
    return ok;
  } catch (_) {
    return false;
  }
}
