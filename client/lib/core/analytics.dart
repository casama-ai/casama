import 'dart:async';
import 'dart:ui' show PlatformDispatcher;
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb, visibleForTesting;
import 'package:flutter/services.dart' show MethodChannel;
import 'package:shared_preferences/shared_preferences.dart';
import 'analytics_events.g.dart';
import 'app_language.dart' show AppLanguage;
import 'analytics_sinks.dart';
import 'crashlytics.dart';
import 'telemetry.dart';

/// Facade for product analytics (ANALYTICS-PLAN.md §4.2). Events fan out to every provider that is on,
/// PostHog and/or Google Analytics 4 (D-397, [AnalyticsSink]).
/// All methods are safe no-ops when no provider is on, consent is opted out,
/// or server_kind is not 'cloud'.
class Analytics {
  @visibleForTesting
  static void Function(String event, Map<String, Object>? properties)? onCaptureForTest;

  @visibleForTesting
  static List<AnalyticsSink>? sinksOverrideForTest;

  static final _posthog = PosthogSink();
  static final _ga4 = Ga4Sink();
  static final _ga4Relay = Ga4RelaySink(platform: Telemetry.platformName);

  /// Where the Windows and Linux GA4 relay sends (the backend's relayAnalytics), set once at startup.
  static set relaySend(
    Future<void> Function(String platform, List<({String name, Map<String, Object> properties})> events)? send,
  ) =>
      _ga4Relay.send = send;

  /// The providers that are on in this build, in order.
  static List<AnalyticsSink> get _sinks =>
      sinksOverrideForTest ??
      [
        if (Telemetry.posthogAnalyticsOn) _posthog,
        if (Telemetry.ga4On) _ga4,
        if (Telemetry.ga4RelayOn) _ga4Relay,
      ];

  /// Runs [call] on each sink; one failing never stops the others.
  static Future<void> _each(Iterable<AnalyticsSink> sinks, Future<void> Function(AnalyticsSink s) call) =>
      Future.wait([for (final s in sinks) call(s).catchError((Object _) {})]);

  /// GA4 runs only on Casama Cloud with consent. Called when the server kind or the switch changes.
  /// Never on a TestFlight or Xcode install (D-532): Firebase logs App Store renewals by itself, and
  /// sandbox renewals every few minutes showed in GA4 as thousands of dollars of revenue. PostHog and
  /// the admin console's Growth section still count testers.
  static Future<void> syncGa4() async {
    if (!Telemetry.ga4On && !Telemetry.ga4RelayOn) return;
    final on = Telemetry.isCloud && await isConsentEnabled() && !await isTestInstall();
    try {
      if (Telemetry.ga4On) await _ga4.setEnabled(on);
      if (Telemetry.ga4RelayOn) await _ga4Relay.setEnabled(on);
    } catch (_) {}
  }

  @visibleForTesting
  static bool? testInstallForTest;
  static bool? _testInstall;
  @visibleForTesting
  static void forgetTestInstallForTest() => _testInstall = null;

  /// Whether this is an Apple test install (TestFlight or a development build), whose App Store
  /// receipt is a sandbox one. Asked once; false everywhere else and when the app can't tell.
  static Future<bool> isTestInstall() async {
    if (testInstallForTest != null) return testInstallForTest!;
    if (_testInstall != null) return _testInstall!;
    var test = false;
    if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.macOS)) {
      try {
        test = await const MethodChannel('casama/shortcuts').invokeMethod<bool>('isTestInstall') ?? false;
      } catch (_) {}
    }
    return _testInstall = test;
  }

  /// GA4's app instance id when GA4 runs here (iOS, Android, macOS), for joining the ads
  /// attribution install record to GA4 (docs/ADS-ATTRIBUTION-PLAN.md §6.7); else null.
  static Future<String?> ga4AppInstanceId() async => Telemetry.ga4On ? _ga4.appInstanceId() : null;

  /// A screen view (route template), deduped per session by [SessionScreenObserver].
  static void screen(String name) => unawaited(_each(_sinks, (s) => s.screen(name)));

  static const _consentKey = 'casama.analytics_enabled';
  static const _syncedKey = 'casama.analytics_opt_out_synced';
  static const _instanceSentKey = 'casama.ga4_instance_sent';
  static const _internalKeyPrefix = 'casama.analytics_internal.';
  static bool? _consentCache;

  static String _internalKey(String userId) => '$_internalKeyPrefix$userId';

  /// Whether analytics consent is currently active (default true on Cloud builds).
  static Future<bool> isConsentEnabled() async {
    if (_consentCache != null) return _consentCache!;
    try {
      final prefs = await SharedPreferences.getInstance();
      _consentCache = prefs.getBool(_consentKey) ?? true;
    } catch (_) {
      _consentCache = true;
    }
    return _consentCache!;
  }

  /// Updates local consent preference and notifies PostHog, GA4 and the crash reporters.
  static Future<void> setConsentEnabled(bool enabled) async {
    _consentCache = enabled;
    Telemetry.crashConsent = enabled;
    await CrashlyticsReporter.setEnabled(enabled);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_consentKey, enabled);
    } catch (_) {}

    if (Telemetry.posthogAnalyticsOn) {
      try {
        await _posthog.setEnabled(enabled);
      } catch (_) {}
    }
    await syncGa4();
    // Turning the switch off drops the server's copy of the app instance; the next sync resends it.
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_instanceSentKey);
    } catch (_) {}
  }

  /// Stands in for GA4 and its app instance id in tests of [syncAppInstance].
  @visibleForTesting
  static Future<String?> Function()? appInstanceIdForTest;

  /// Tells the server this install's GA4 app instance id (D-684), so the person's key events that the
  /// server records (sign_up, onboarding_complete, first_value, store purchases) land on this app's
  /// GA4 stream. Only where GA4 itself runs (iOS, Android, macOS on Casama Cloud, with consent, not a
  /// test install), and at most once a day per account and install.
  static Future<void> syncAppInstance(
    String userId,
    Future<void> Function(String platform, String appInstanceId) send,
  ) async {
    try {
      final forTest = appInstanceIdForTest;
      if ((forTest == null && !Telemetry.ga4On) || !Telemetry.isCloud) return;
      final platform = Telemetry.platformName;
      if (platform != 'android' && platform != 'ios' && platform != 'macos') return;
      if (!await isConsentEnabled() || await isTestInstall()) return;
      final id = forTest != null ? await forTest() : await ga4AppInstanceId();
      if (id == null || id.isEmpty) return;
      final prefs = await SharedPreferences.getInstance();
      final day = DateTime.now().toUtc().toIso8601String().substring(0, 10);
      final mark = '$userId|$id|$day';
      if (prefs.getString(_instanceSentKey) == mark) return;
      await send(platform, id);
      await prefs.setString(_instanceSentKey, mark);
    } catch (_) {
      // Offline or signed out: tried again at the next start or sign-in.
    }
  }

  /// Tells the server the current choice, once per change, so its events and rollups follow the switch.
  /// Cleared on sign-out, so the next person to sign in on this device is told too.
  static Future<void> syncOptOut(Future<void> Function(bool optOut) send) async {
    try {
      final optOut = !await isConsentEnabled();
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_syncedKey) == optOut) return;
      await send(optOut);
      await prefs.setBool(_syncedKey, optOut);
    } catch (_) {
      // Offline or signed out: tried again at the next sign-in or switch.
    }
  }

  /// Identifies the user (PostHog person, GA4 user id) when server is cloud and consent is given.
  static Future<void> identify(String userId) async {
    final sinks = _sinks;
    if (sinks.isEmpty || !Telemetry.isCloud) return;
    final consent = await isConsentEnabled();
    if (!consent) return;
    bool? cachedInternal;
    try {
      final prefs = await SharedPreferences.getInstance();
      cachedInternal = prefs.getBool(_internalKey(userId));
    } catch (_) {}
    final isTest = await isTestInstall();
    final setProps = <String, Object>{
      if (cachedInternal != null) ...{
        'is_internal': cachedInternal,
        'is_team': cachedInternal,
      },
      'is_emulator': isTest,
      // The language the app shows and the device's own, for funnels by language
      // (docs/LOCALIZATION-PLAN.md §6).
      'app_locale': AppLanguage.current().toLanguageTag(),
      'device_locale': PlatformDispatcher.instance.locale.toLanguageTag(),
    };
    await _each(
      sinks,
      (s) => s.identify(
        userId,
        set: setProps,
        setOnce: {'signup_platform': Telemetry.platformName},
      ),
    );
  }

  /// Sends `app_opened_first` once per account on this device after the first signed-in open
  /// (docs/CONVERSION-FUNNEL-PLAN.md §2.1 step 5). Scoped by [userId] when provided so a new
  /// account created on a device previously used by another account is not dropped from the funnel.
  static Future<void> trackAppOpenedFirst({String? userId}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = userId == null || userId.isEmpty
          ? 'casama.app_opened_first'
          : 'casama.app_opened_first.$userId';
      if (prefs.getBool(key) == true) return;
      await prefs.setBool(key, true);
      await capture('app_opened_first', properties: {'platform': Telemetry.platformName});
    } catch (_) {}
  }

  /// Fetches whether [userId] is an internal/test account from `/v1/me` and applies it to all active sinks.
  static Future<void> syncInternal(String userId, Future<bool> Function() fetch) async {
    final sinks = _sinks;
    if (sinks.isEmpty || !Telemetry.isCloud) return;
    final consent = await isConsentEnabled();
    if (!consent) return;
    try {
      final internal = await fetch();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_internalKey(userId), internal);
      } catch (_) {}
      await _each(sinks, (s) => s.setInternal(internal));
    } catch (_) {
      // Offline or signed out: keep any cached flag applied during identify().
    }
  }

  /// Resets distinctId on sign-out or account deletion.
  static Future<void> reset() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_syncedKey);
    } catch (_) {}
    await _each(_sinks, (s) => s.reset());
  }

  /// Last sign-in method started on this device so `sign_in_completed` always records it
  /// (CONVERSION-FUNNEL-PLAN §2.3).
  static String? _lastSignInMethod;

  /// Consumes and returns the last sign-in method started, or `'unknown'`.
  static String takeSignInMethod() {
    final m = _lastSignInMethod ?? 'unknown';
    _lastSignInMethod = null;
    return m;
  }

  /// Records a catalog-typed event if telemetry & consent are active.
  static Future<void> capture(String event, {Map<String, Object?>? properties}) async {
    if (event == 'sign_in_started' && properties?['method'] is String) {
      _lastSignInMethod = properties!['method'] as String;
    }
    final clean = properties != null
        ? {
            for (final e in properties.entries)
              if (e.value != null) e.key: e.value!,
          }
        : null;
    onCaptureForTest?.call(event, clean);
    final sinks = _sinks;
    if (sinks.isEmpty) return;
    final consent = await isConsentEnabled();
    if (!consent) return;
    // PostHog filters in its beforeSend; GA4 (and its desktop relay) get catalog events on Casama
    // Cloud and nothing else, so the self-hosted daily ping never reaches GA4.
    await _each(
      sinks.where(
        (s) =>
            (s.name != 'ga4' && s.name != 'ga4_relay') ||
            (Telemetry.isCloud && Telemetry.allowEvent(event, Telemetry.serverKind)),
      ),
      (s) => s.capture(event, clean),
    );
  }

  /// [capture] without waiting, for call sites in UI handlers.
  static void log(String event, [Map<String, Object?>? properties]) => unawaited(capture(event, properties: properties));

  /// Errors already reported this session, as `code|screen`: each pair once, so a loop can't flood events.
  static final _errorsShown = <String>{};

  /// A failure the person saw. Only a stable code, the HTTP status, a coarse kind and the screen's route
  /// template: never the message, which can carry names or text.
  /// Every event carries a code (ERROR-CLEANUP-PLAN 6.3): with none given, `unknown_<kind>`.
  static void errorShown({String? code, int? status, required String kind}) {
    final screen = Telemetry.currentScreen;
    final errorCode = code == null || code.isEmpty ? 'unknown_$kind' : code;
    if (!_errorsShown.add('$errorCode|$status|$screen')) return;
    log('app_error_shown', {'error_code': errorCode, 'http_status': status, 'kind': kind, 'screen': screen});
  }

  /// Once a day on a server that is not Casama Cloud: that the app was used, and which kind of server. This
  /// and crash reports are all the official app sends there (ANALYTICS-PLAN §3).
  static Future<void> dailyPing() async {
    if (!Telemetry.posthogAnalyticsOn || Telemetry.isCloud) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now().toUtc().toIso8601String().substring(0, 10);
      if (prefs.getString('casama.daily_ping') == today) return;
      await prefs.setString('casama.daily_ping', today);
      await capture('app_active_daily', properties: {'server_kind': Telemetry.serverKind});
    } catch (_) {}
  }

  /// The closed list of `feature_used` features (ANALYTICS-PLAN §6.10): a new one is added here and in the catalog.
  static const features = analyticsFeatures;

  /// `widget_action`'s closed list of actions (D-405 §15), as the catalog has it.
  static const widgetActions = {'run', 'do_it', 'allow', 'deny', 'stop', 'ask', 'talk'};

  /// A widget's or control's button, carried out by the app (D-405 §15): the event, and the
  /// feature once a day.
  static void widgetAction(String action) {
    assert(widgetActions.contains(action), 'Unknown widget action: $action');
    log('widget_action', {'action': action});
    feature('widget_action');
  }

  /// Siri or Shortcuts acted through the app (docs/SIRI-AI-PLAN.md §15): the action, how it ended
  /// and the wait in seconds. Never any words.
  static void siriAction(String action, String outcome, [num? waitS]) {
    log('siri_action', {'action': action, 'outcome': outcome, 'wait_s': ?waitS});
    feature('siri_action');
  }

  /// Gemini acted through Casama's AppFunctions on Android (docs/ANDROID-APPFUNCTIONS-PLAN.md §17):
  /// the action, how it ended and the wait in seconds. Never any words.
  static void geminiAction(String action, String outcome, [num? waitS]) {
    log('gemini_action', {'action': action, 'outcome': outcome, 'wait_s': ?waitS});
    feature('gemini_action');
  }

  /// Pages that count as using a feature when opened (the route template, never ids).
  static const routeFeatures = {
    '/search': 'search',
    '/pages': 'pages',
    // The Library took over Pages (D-274); it counts as the same feature.
    '/library': 'pages',
    '/projects': 'projects',
    '/tasks': 'tasks_board',
    '/inbox': 'inbox',
    '/computer/live': 'computer_live',
    '/teach/:id': 'teach',
    '/groups/:id': 'group_chat',
    '/quick-ask': 'quick_ask',
  };

  /// [featureUsed] without waiting, for UI handlers.
  static void feature(String name) => unawaited(featureUsed(name));

  /// Counts a page as feature use, when it is one.
  static void routeFeature(String route) {
    final f = routeFeatures[route];
    if (f != null) unawaited(featureUsed(f));
  }

  /// Emits feature_used at most once per feature per day per device.
  static Future<void> featureUsed(String feature) async {
    assert(features.contains(feature), 'Unknown feature: $feature');
    if (!features.contains(feature)) return;
    if (_sinks.isEmpty) return;
    final consent = await isConsentEnabled();
    if (!consent) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now().toUtc().toIso8601String().substring(0, 10);
      final key = 'casama.feature_used.$feature.$today';
      if (prefs.getBool(key) == true) return;

      await prefs.setBool(key, true);
      await capture('feature_used', properties: {'feature': feature});
    } catch (_) {}
  }
}
