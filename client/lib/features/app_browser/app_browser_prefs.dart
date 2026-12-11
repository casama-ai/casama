import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_browser_flag.dart';

/// User-Agent presets supported by the in-app browser (docs/APP-BROWSER-CONTROLS-PLAN.md §2.2).
enum AppBrowserUaPreset {
  automatic,
  desktopSafari,
  desktopChrome,
  mobileSafari,
  mobileChrome,
  custom;

  String get key => name;

  static AppBrowserUaPreset fromKey(String? raw) => values.firstWhere(
    (v) => v.name == raw,
    orElse: () => AppBrowserUaPreset.automatic,
  );

  /// User-Agent string sent to native, or null for automatic (platform default / preferredContentMode).
  String? userAgent({String? customValue}) => switch (this) {
    AppBrowserUaPreset.automatic => null,
    AppBrowserUaPreset.desktopSafari =>
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/605.1.15',
    AppBrowserUaPreset.desktopChrome =>
      'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36',
    AppBrowserUaPreset.mobileSafari =>
      'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Mobile/15E148 Safari/604.1',
    AppBrowserUaPreset.mobileChrome =>
      'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
    AppBrowserUaPreset.custom =>
      (customValue?.trim().isNotEmpty ?? false) ? customValue!.trim() : null,
  };
}

enum AppBrowserPopupPolicy {
  sameTab,
  block;

  static AppBrowserPopupPolicy fromKey(String? raw) =>
      raw == 'block' ? AppBrowserPopupPolicy.block : AppBrowserPopupPolicy.sameTab;
}

enum AppBrowserAutoplayPolicy {
  requireTap,
  allowMuted,
  allow;

  static AppBrowserAutoplayPolicy fromKey(String? raw) => values.firstWhere(
    (v) => v.name == raw,
    orElse: () => AppBrowserAutoplayPolicy.requireTap,
  );
}

enum AppBrowserAppearance {
  followApp,
  light,
  dark;

  static AppBrowserAppearance fromKey(String? raw) => values.firstWhere(
    (v) => v.name == raw,
    orElse: () => AppBrowserAppearance.followApp,
  );
}

/// Supported page zoom levels (percent).
const kAppBrowserZoomLevels = <int>[75, 85, 100, 115, 125, 150];

/// Per-host overrides (remembered automatically when toggled in the browser menu).
@immutable
class SiteBrowserPrefs {
  const SiteBrowserPrefs({
    this.desktopMode,
    this.userAgentPreset,
    this.customUserAgent,
    this.pageZoom,
    this.javascriptEnabled,
  });

  final bool? desktopMode;
  final AppBrowserUaPreset? userAgentPreset;
  final String? customUserAgent;
  final int? pageZoom;
  final bool? javascriptEnabled;

  bool get isEmpty =>
      desktopMode == null &&
      userAgentPreset == null &&
      customUserAgent == null &&
      pageZoom == null &&
      javascriptEnabled == null;

  SiteBrowserPrefs copyWith({
    bool? desktopMode,
    bool clearDesktopMode = false,
    AppBrowserUaPreset? userAgentPreset,
    bool clearUserAgent = false,
    String? customUserAgent,
    int? pageZoom,
    bool clearPageZoom = false,
    bool? javascriptEnabled,
    bool clearJavascript = false,
  }) => SiteBrowserPrefs(
    desktopMode: clearDesktopMode ? null : (desktopMode ?? this.desktopMode),
    userAgentPreset: clearUserAgent ? null : (userAgentPreset ?? this.userAgentPreset),
    customUserAgent: clearUserAgent ? null : (customUserAgent ?? this.customUserAgent),
    pageZoom: clearPageZoom ? null : (pageZoom ?? this.pageZoom),
    javascriptEnabled: clearJavascript ? null : (javascriptEnabled ?? this.javascriptEnabled),
  );

  Map<String, Object?> toJson() => {
    if (desktopMode != null) 'desktopMode': desktopMode,
    if (userAgentPreset != null) 'userAgentPreset': userAgentPreset!.key,
    if (customUserAgent != null) 'customUserAgent': customUserAgent,
    if (pageZoom != null) 'pageZoom': pageZoom,
    if (javascriptEnabled != null) 'javascriptEnabled': javascriptEnabled,
  };

  factory SiteBrowserPrefs.fromJson(Map<String, Object?> m) => SiteBrowserPrefs(
    desktopMode: m['desktopMode'] is bool ? m['desktopMode'] as bool : null,
    userAgentPreset: m['userAgentPreset'] is String
        ? AppBrowserUaPreset.fromKey(m['userAgentPreset'] as String)
        : null,
    customUserAgent: m['customUserAgent'] as String?,
    pageZoom: m['pageZoom'] is num ? (m['pageZoom'] as num).toInt() : null,
    javascriptEnabled:
        m['javascriptEnabled'] is bool ? m['javascriptEnabled'] as bool : null,
  );
}

/// Global + per-site in-app browser preferences stored locally on this device.
@immutable
class AppBrowserPrefs {
  const AppBrowserPrefs({
    this.desktopMode = false,
    this.mobileMode = false,
    this.userAgentPreset = AppBrowserUaPreset.automatic,
    this.customUserAgent = '',
    this.pageZoom = 100,
    this.blockExternalApps = true,
    this.popupPolicy = AppBrowserPopupPolicy.sameTab,
    this.autoplayPolicy = AppBrowserAutoplayPolicy.requireTap,
    this.appearance = AppBrowserAppearance.followApp,
    this.javascriptEnabled = true,
    this.blockThirdPartyCookies = true,
    this.sites = const {},
  });

  /// Phones: ask for desktop sites by default.
  final bool desktopMode;

  /// Desktop apps: ask for mobile sites by default (they ask for desktop ones otherwise).
  final bool mobileMode;
  final AppBrowserUaPreset userAgentPreset;
  final String customUserAgent;
  final int pageZoom;
  final bool blockExternalApps;
  final AppBrowserPopupPolicy popupPolicy;
  final AppBrowserAutoplayPolicy autoplayPolicy;
  final AppBrowserAppearance appearance;
  final bool javascriptEnabled;
  final bool blockThirdPartyCookies;
  final Map<String, SiteBrowserPrefs> sites;

  /// Effective settings for a specific [host] (lowercase, no port).
  /// A site's override wins; else the phone default (mobile unless [desktopMode]) or the desktop
  /// app default (desktop unless [mobileMode]).
  bool effectiveDesktopMode(String? host, {bool? desktopApp}) =>
      (host != null ? sites[host]?.desktopMode : null) ??
      ((desktopApp ?? appBrowserIsDesktopApp) ? !mobileMode : desktopMode);

  int effectivePageZoom(String? host) =>
      (host != null ? sites[host]?.pageZoom : null) ?? pageZoom;

  bool effectiveJavascript(String? host) =>
      (host != null ? sites[host]?.javascriptEnabled : null) ?? javascriptEnabled;

  String? effectiveUserAgent(String? host) {
    // Google's sign-in compares the agent with the engine behind it: a Chrome agent on WebKit (or
    // any made-up agent) gets "This browser or app may not be secure". Its pages always get the
    // engine's own agent, whatever preset the person picked.
    if (host == 'accounts.google.com') return null;
    final site = host != null ? sites[host] : null;
    final preset = site?.userAgentPreset ?? userAgentPreset;
    final custom = site?.customUserAgent ?? customUserAgent;
    return preset.userAgent(customValue: custom);
  }

  /// Config map sent to native via `setConfig` (`PROTOCOL.md §3`).
  ///
  /// A desktop app showing a mobile site sends the phone agent of its own engine (WebKit on Mac
  /// and Linux, Chromium on Windows) and turns off the narrow-pane zoom-out (`fitZoom`).
  Map<String, Object?> toNativeConfig({
    String? host,
    bool? forceDesktop,
    bool? desktopApp,
    String? system,
  }) {
    final onDesktopApp = desktopApp ?? appBrowserIsDesktopApp;
    final desktop = forceDesktop ?? effectiveDesktopMode(host, desktopApp: onDesktopApp);
    final zoom = effectivePageZoom(host);
    var agent = effectiveUserAgent(host);
    if (onDesktopApp && !desktop && agent == null) {
      agent = ((system ?? appBrowserSystem) == 'windows'
              ? AppBrowserUaPreset.mobileChrome
              : AppBrowserUaPreset.mobileSafari)
          .userAgent();
    }
    return {
      'desktopMode': desktop,
      'fitZoom': desktop,
      'userAgent': agent,
      'pageZoom': zoom / 100.0,
      'blockExternalApps': blockExternalApps,
      'popupPolicy': popupPolicy.name,
      'autoplay': autoplayPolicy.name,
      'appearance': appearance.name,
      'javascriptEnabled': effectiveJavascript(host),
      'blockThirdPartyCookies': blockThirdPartyCookies,
    };
  }

  AppBrowserPrefs copyWith({
    bool? desktopMode,
    bool? mobileMode,
    AppBrowserUaPreset? userAgentPreset,
    String? customUserAgent,
    int? pageZoom,
    bool? blockExternalApps,
    AppBrowserPopupPolicy? popupPolicy,
    AppBrowserAutoplayPolicy? autoplayPolicy,
    AppBrowserAppearance? appearance,
    bool? javascriptEnabled,
    bool? blockThirdPartyCookies,
    Map<String, SiteBrowserPrefs>? sites,
  }) => AppBrowserPrefs(
    desktopMode: desktopMode ?? this.desktopMode,
    mobileMode: mobileMode ?? this.mobileMode,
    userAgentPreset: userAgentPreset ?? this.userAgentPreset,
    customUserAgent: customUserAgent ?? this.customUserAgent,
    pageZoom: pageZoom ?? this.pageZoom,
    blockExternalApps: blockExternalApps ?? this.blockExternalApps,
    popupPolicy: popupPolicy ?? this.popupPolicy,
    autoplayPolicy: autoplayPolicy ?? this.autoplayPolicy,
    appearance: appearance ?? this.appearance,
    javascriptEnabled: javascriptEnabled ?? this.javascriptEnabled,
    blockThirdPartyCookies:
        blockThirdPartyCookies ?? this.blockThirdPartyCookies,
    sites: sites ?? this.sites,
  );

  Map<String, Object?> toJson() => {
    'desktopMode': desktopMode,
    'mobileMode': mobileMode,
    'userAgentPreset': userAgentPreset.key,
    'customUserAgent': customUserAgent,
    'pageZoom': pageZoom,
    'blockExternalApps': blockExternalApps,
    'popupPolicy': popupPolicy.name,
    'autoplayPolicy': autoplayPolicy.name,
    'appearance': appearance.name,
    'javascriptEnabled': javascriptEnabled,
    'blockThirdPartyCookies': blockThirdPartyCookies,
    'sites': {for (final e in sites.entries) e.key: e.value.toJson()},
  };

  factory AppBrowserPrefs.fromJson(Map<String, Object?> m) {
    final rawSites = m['sites'];
    final sites = <String, SiteBrowserPrefs>{};
    if (rawSites is Map) {
      for (final e in rawSites.entries) {
        if (e.key is String && e.value is Map) {
          final parsed = SiteBrowserPrefs.fromJson(
            (e.value as Map).cast<String, Object?>(),
          );
          if (!parsed.isEmpty) sites[(e.key as String).toLowerCase()] = parsed;
        }
      }
    }
    return AppBrowserPrefs(
      desktopMode: m['desktopMode'] == true,
      mobileMode: m['mobileMode'] == true,
      userAgentPreset: AppBrowserUaPreset.fromKey(m['userAgentPreset'] as String?),
      customUserAgent: (m['customUserAgent'] as String?) ?? '',
      pageZoom: m['pageZoom'] is num ? (m['pageZoom'] as num).toInt().clamp(50, 200) : 100,
      blockExternalApps: m['blockExternalApps'] != false,
      popupPolicy: AppBrowserPopupPolicy.fromKey(m['popupPolicy'] as String?),
      autoplayPolicy: AppBrowserAutoplayPolicy.fromKey(m['autoplayPolicy'] as String?),
      appearance: AppBrowserAppearance.fromKey(m['appearance'] as String?),
      javascriptEnabled: m['javascriptEnabled'] != false,
      blockThirdPartyCookies: m['blockThirdPartyCookies'] != false,
      sites: sites,
    );
  }
}

const kAppBrowserPrefsKey = 'casama.appBrowserPrefs.v1';

/// Extracts normalized lowercase host from a URL, or null for non-http(s) URLs.
String? appBrowserHostOf(String? url) {
  if (url == null || url.isEmpty) return null;
  final uri = Uri.tryParse(url);
  if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) return null;
  final h = uri.host.trim().toLowerCase();
  return h.isEmpty ? null : h;
}

class AppBrowserPrefsNotifier extends Notifier<AppBrowserPrefs> {
  @override
  AppBrowserPrefs build() {
    _load();
    return const AppBrowserPrefs();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(kAppBrowserPrefsKey);
      if (raw == null || raw.isEmpty) return;
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        state = AppBrowserPrefs.fromJson(decoded.cast<String, Object?>());
      }
    } catch (_) {}
  }

  Future<void> _save(AppBrowserPrefs next) async {
    state = next;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(kAppBrowserPrefsKey, jsonEncode(next.toJson()));
    } catch (_) {}
  }

  Future<void> update(AppBrowserPrefs Function(AppBrowserPrefs) fn) =>
      _save(fn(state));

  Future<void> updateSite(
    String host,
    SiteBrowserPrefs Function(SiteBrowserPrefs) fn,
  ) {
    final key = host.trim().toLowerCase();
    if (key.isEmpty) return Future.value();
    final nextSites = Map<String, SiteBrowserPrefs>.from(state.sites);
    final updated = fn(nextSites[key] ?? const SiteBrowserPrefs());
    if (updated.isEmpty) {
      nextSites.remove(key);
    } else {
      nextSites[key] = updated;
    }
    return _save(state.copyWith(sites: nextSites));
  }

  Future<void> removeSite(String host) {
    final key = host.trim().toLowerCase();
    if (!state.sites.containsKey(key)) return Future.value();
    final nextSites = Map<String, SiteBrowserPrefs>.from(state.sites)..remove(key);
    return _save(state.copyWith(sites: nextSites));
  }
}

final appBrowserPrefsProvider =
    NotifierProvider<AppBrowserPrefsNotifier, AppBrowserPrefs>(
      AppBrowserPrefsNotifier.new,
    );
