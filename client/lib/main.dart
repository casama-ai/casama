import 'dart:async';
import 'dart:ui' show DartPluginRegistrant;

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lottie/lottie.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/linux_file_dialogs.dart';
import 'core/local_cache.dart';
import 'core/ads_attribution.dart';
import 'core/tracking_permission.dart';
import 'core/ai_consent_device.dart';
import 'core/client_tuning.dart';
import 'core/config.dart';
import 'core/desktop_window.dart';
import 'core/inline_replies.dart';
import 'core/open_links.dart';
import 'core/link_browser.dart';
import 'core/providers.dart';
import 'core/server_address.dart';
import 'core/server_config_cache.dart';
import 'core/server_reachability.dart';
import 'core/startup_assets.dart';
import 'core/supabase_backend.dart';
import 'core/telemetry.dart';
import 'core/timeout_http_client.dart';
import 'core/theme.dart';
import 'features/app_lock/app_lock.dart';
import 'features/app_lock/session_store.dart';
import 'features/community/community.dart';
import 'features/app_functions/app_functions_headless.dart';
import 'features/devices/device_events.dart' show connectBackgroundBackend;
import 'package:casama_sdk/casama_link.dart' show RemoteAccessSettings;
import 'features/desktop/stay_awake.dart';
import 'features/selfhost/local_server.dart' show localServerSupported;
import 'features/selfhost/guided_setup.dart';
import 'theme/appearance.dart';
import 'theme/bundled_font_loader.dart';
import 'theme/fonts.dart';
import 'l10n/generated/app_localizations.dart';
import 'l10n/delegates.dart';
import 'ui/bot_avatar.dart';
import 'ui/brand_splash.dart';
import 'ui/splash_scene.dart';
import 'ui/server_unreachable_view.dart';
import 'ui/text_scale.dart';
import 'ui/friendly_error_view.dart';
import 'core/analytics.dart';
import 'core/app_language.dart';
import 'core/attribution.dart';
import 'core/install_tracker.dart';
import 'core/web_page.dart';
import 'core/provider_retry.dart';

/// Connects to the API and Supabase and returns the app widget with its backend.
///
/// Supabase settings come from the API, so a build only needs the API URL. They are saved, and a
/// later launch starts from the saved ones at once (no network wait, and it opens offline with the
/// offline cache) while the server's are fetched in the background (D-158). If the server has
/// moved to another Supabase project since, [onServerMoved] reconnects.
/// Which part of start-up runs now, for `app_startup_failed.step` (ERROR-CLEANUP-PLAN 6.1):
/// `config` (the server's address and settings), `session` (the saved sign-in), `connect` (the
/// API), or `unknown`.
var _bootStep = 'unknown';

Future<(Widget, SupabaseBackend)> bootstrap(AppConfig config, {VoidCallback? onServerMoved}) async {
  // Capture first-touch web UTMs/referrer before GoRouter changes the address bar (D-533).
  Attribution.captureInitial();
  // The saved look and its Google Fonts load alongside the connection, so the app's first frame
  // already draws them and no text swaps fonts a moment later.
  final look = _savedLookWithFonts();
  final selectedOrg = SelectedOrg.preload();
  final setup = GuidedSetup.preload();
  final pendingOpen = PendingOpenLink.preload();
  final linkBrowser = LinkBrowserInApp.preload();
  // The chosen language, before the first request says which language to answer in.
  await AppLanguage.preload();
  // The app lock (D-375) is read before the first frame, so a locked app never shows itself.
  final appLock = AppLockSettingsNotifier.preload();
  // Whether this device agreed to AI providers, so an app that agreed never flashes the step.
  final aiConsentDevice = AiConsentDevice.preload();
  _bootStep = 'config';
  final saved = await ServerConfigCache.read(config.apiUrl);
  final server = saved ?? (await CasamaClient.connect(config.apiUrl)).config;
  if (saved == null) unawaited(ServerConfigCache.write(config.apiUrl, server));
  unawaited(Telemetry.updateServerKind(apiUrl: config.apiUrl, billingEnabled: server.billingEnabled));
  unawaited(Analytics.dailyPing());
  _bootStep = 'session';
  await Supabase.initialize(
    url: server.supabaseUrl,
    publishableKey: server.supabaseAnonKey,
    httpClient: TimeoutHttpClient(),
    // While the app lock is on, the sign-in lives in the keychain (D-375).
    authOptions: FlutterAuthClientOptions(localStorage: AuthSessionStore.create(server.supabaseUrl)),
  );
  final supabase = Supabase.instance.client;
  _bootStep = 'connect';
  final api = await SupabaseBackend.connectApi(config.apiUrl, supabase, config: server);
  final backend = SupabaseBackend(supabase, api, config: server);
  final cloud = Telemetry.resolveServerKind(apiUrl: config.apiUrl, billingEnabled: server.billingEnabled) == 'cloud';
  // The first open on this install, for the instance owner's Live activity (D-537).
  unawaited(InstallTracker.start(cloud: cloud, send: backend.postInstallEvent));
  // Ads attribution (docs/ADS-ATTRIBUTION-PLAN.md): Casama Cloud only, after sign-in.
  AdsAttribution.cloud = cloud;
  AdsAttribution.backend = backend;
  // Apple's tracking prompt (D-589): the official iPhone and iPad app on Casama Cloud only.
  TrackingPermissionNotifier.cloud = cloud;
  // Bot pictures are served by this server; avatars everywhere ask it for them.
  BotAvatar.imageUrl = backend.botImageUrl;
  if (saved != null) unawaited(_refreshServerConfig(config.apiUrl, api, backend, saved, onServerMoved));
  // Keep this computer awake while bots or phones need it, if its owner chose so (D-296, D-675).
  // A server on this computer is one need; companion mode adds the other when it starts.
  if (localServerSupported && RemoteAccessSettings.isLoopback(Uri.tryParse(config.apiUrl)?.host ?? '')) {
    StayAwake.instance.setNeed('server', true);
  }
  unawaited(StayAwake.instance.restore());
  final appearance = await look;
  await selectedOrg;
  await setup;
  await pendingOpen;
  await linkBrowser;
  await appLock;
  await aiConsentDevice;
  final app = ProviderScope(
    retry: appProviderRetry,
    overrides: [
      backendProvider.overrideWithValue(backend),
      // Casama Cloud or not, for the community card and the one-time star ask (D-577).
      casamaCloudProvider.overrideWithValue(cloud),
      localCacheProvider.overrideWithValue(openLocalCache()),
      appearanceProvider.overrideWith(() => AppearanceNotifier(appearance)),
    ],
    child: const CasamaApp(),
  );
  return (app as Widget, backend);
}

/// The look saved on this device once its Google Fonts have loaded (see [preloadFonts]); null when
/// preferences are slow or unreadable, and the app then reads the look itself, as before.
Future<Appearance?> _savedLookWithFonts() async {
  try {
    final look = await AppearanceNotifier.readSaved().timeout(const Duration(seconds: 2));
    if (look != null) await preloadFonts(heading: look.headingFont, body: look.bodyFont);
    return look;
  } catch (_) {
    return null;
  }
}

/// Replaces the saved server settings with the server's; offline, the saved ones stay.
Future<void> _refreshServerConfig(String apiUrl, CasamaClient api, SupabaseBackend backend, PublicConfig saved, VoidCallback? onServerMoved) async {
  try {
    final fresh = (await api.system.getConfig(headers: await clientTargetHeaders())).data;
    if (fresh == null) return;
    await ServerConfigCache.write(apiUrl, fresh);
    backend.config = fresh;
    if (ServerConfigCache.moved(saved, fresh)) onServerMoved?.call();
  } catch (_) {}
}

/// Whether a startup failure is a tunnel saying the computer behind it doesn't answer: Cloudflare
/// answers 530 for a tunnel with no connector (a Casama Link address whose computer is asleep,
/// off or offline, D-296), and 502 to 504 when the connector is up but the server behind it isn't.
/// The phone's own connection is fine in all of these. Only for a server someone runs themselves:
/// on Casama Cloud there is no computer of theirs to wake.
bool tunnelSaysOffline(Object? error, String apiUrl) {
  if (error is! DioException) return false;
  if (isCasamaCloud(apiUrl)) return false;
  final status = error.response?.statusCode;
  return status == 530 || status == 502 || status == 503 || status == 504;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // The accessibility tree is turned on by the Windows and Mac runners, not here: a semantics handle
  // taken in Dart makes the framework send its tree before the engine has anywhere to put it, and
  // the framework never sends it whole again (D-616 kept Windows empty; see the runners).
  // A widget that fails to build shows a calm "Something went wrong" in the app's colors instead of
  // Flutter's red screen (debug) or an empty grey box (release). Telemetry still reports the error.
  ErrorWidget.builder = (details) => FriendlyErrorView(details: details);
  // Linux without a desktop portal: file dialogs fall back to GTK's own (linux_file_dialogs.dart).
  useLinuxFileDialogFallback();
  // Desktop: a window sized for the sidebar, chat and computer panel, or where it was last.
  await setUpDesktopWindow();
  // Draw at once; connecting happens behind the startup gate (never block runApp on the network).
  await Telemetry.run(const StartupGate(config: AppConfig.fromEnvironment));
}

/// The Dart side of Casama's AppFunctions when Gemini calls one while the app isn't open
/// (docs/ANDROID-APPFUNCTIONS-PLAN.md §7.2, D-567): `AppFunctionsBridge.kt` starts a headless engine
/// on this entry point. It connects only what the Gemini bridge needs (the saved session, the same
/// backend) with no window and no app tree, so the bridge listens on `casama/app_functions` and says
/// `ready` (the full startup took 13 s cold in Phase 0); the engine closes again when idle.
@pragma('vm:entry-point')
Future<void> appFunctionsMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  appFunctionsContainer = await startAppFunctionsHeadless(AppConfig.fromEnvironment);
}

/// The headless Gemini container, held for the engine's life.
ProviderContainer? appFunctionsContainer;

/// The Dart side of an iPhone notification reply typed while Casama isn't running
/// (docs/APPLE-INTEGRATIONS-PLAN.md §5.3): iOS starts the app in the background with no scene, so
/// the app's engine never starts, and `NotificationsBridge` in AppDelegate.swift starts a headless
/// engine on this entry point. It connects only the saved sign-in and the same backend, with no
/// window and no app tree, sends the queued replies as the app does, and native code stops the
/// engine once they're answered.
@pragma('vm:entry-point')
Future<void> inlineReplyMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  // The plugins' Dart halves (preferences, the keychain): a no-op when the engine has already
  // registered them for this entry point.
  DartPluginRegistrant.ensureInitialized();
  await runHeadlessInlineReplies(connectBackgroundBackend);
}

/// Connects to the server. The first frame is the launch cloud, which then plays; a failure offers a retry.
class StartupGate extends StatefulWidget {
  const StartupGate({super.key, required this.config, this.connect});
  final AppConfig config;

  /// Builds the connected app (tests pass their own); defaults to [bootstrap].
  final Future<Widget> Function(AppConfig)? connect;

  /// The wait before a start that got no answer tries once more (see `_connectTries`).
  @visibleForTesting
  static Duration connectRetryWait = const Duration(seconds: 2);

  @override
  State<StartupGate> createState() => _StartupGateState();
}

class _StartupGateState extends State<StartupGate> {
  Widget? _app;
  Object? _error;
  late AppConfig _config = widget.config;

  /// The first screens' pictures, decoding while the app connects (see [precacheStartupAssets]).
  Future<void>? _assets;

  /// The brand loop, decoded while the launch still is up. Null until then; the still stands in.
  LottieComposition? _brand;

  /// Stays up over the ready app until the cloud has faded out.
  var _splash = true;

  /// A try from the error screen is under way; the error screen stays up while it runs.
  var _retrying = false;

  /// Failed tries in a row, for the wait before the next automatic one.
  var _failures = 0;
  var _scenePrecached = false;
  Timer? _autoRetry;
  DateTime? _nextRetryAt;

  /// Tries again as soon as the app comes back to the front.
  late final _lifecycle = AppLifecycleListener(onResume: () {
    if (_error != null) _retry();
  });

  /// Waits between automatic tries, longest last.
  static const _retryDelays = [5, 10, 20, 30, 60];

  /// Tries of one start before the error screen shows, and the wait between them: a phone whose
  /// connection is just back often fails its first request at once.
  static const _connectTries = 2;

  @override
  void initState() {
    super.initState();
    // Self-hosters point the app at their own server (D-076); the choice is remembered.
    onChangeServer = _switchServer;
    unawaited(_loadBrand());
    _lifecycle;
    _start();
  }

  @override
  void dispose() {
    _autoRetry?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  /// Tries again with the error screen still up, so a failure doesn't flash the splash.
  Future<void> _retry() async {
    if (_retrying) return;
    _autoRetry?.cancel();
    setState(() {
      _retrying = true;
      _nextRetryAt = null;
    });
    await _start(keepError: true);
    if (mounted) setState(() => _retrying = false);
  }

  void _scheduleRetry() {
    final seconds = _retryDelays[(_failures - 1).clamp(0, _retryDelays.length - 1)];
    _autoRetry?.cancel();
    _autoRetry = Timer(Duration(seconds: seconds), _retry);
    _nextRetryAt = DateTime.now().add(Duration(seconds: seconds));
  }

  Future<void> _loadBrand() async {
    try {
      final composition = await AssetLottie(BrandSplash.lottieAsset).load();
      if (mounted) setState(() => _brand = composition);
    } catch (_) {}
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _assets ??= precacheStartupAssets(context);
  }

  Future<void> _start({bool keepError = false}) async {
    _autoRetry?.cancel();
    if (!keepError) setState(() => _error = null);
    try {
      _bootStep = 'config';
      _config = await ServerAddress.load(fallback: widget.config);
      final connect = widget.connect ?? (c) async => (await bootstrap(c, onServerMoved: _reconnect)).$1;
      Widget app;
      for (var attempt = 1; ; attempt++) {
        _bootStep = 'connect';
        try {
          app = await connect(_config).timeout(const Duration(seconds: 20));
          break;
        } catch (e) {
          // No answer at all came back quickly: one more try after a short wait. A timeout has
          // waited long enough already; the error screen's own retries take over.
          if (attempt >= _connectTries || !_unreachable(e)) rethrow;
          await Future<void>.delayed(StartupGate.connectRetryWait);
          if (!mounted) return;
        }
      }
      // The first screen opens with its pictures decoded; never more than half a second's wait.
      await (_assets ?? Future<void>.value()).timeout(const Duration(milliseconds: 500), onTimeout: () {});
      _failures = 0;
      // A reload for a stale web build that got here: say so (ERROR-CLEANUP-PLAN 4.7).
      reportStaleReload();
      // Code's mono face isn't a launch font (see lazyBundledFonts): fetch it once the app shows.
      WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(loadBundledFont(AppFonts.mono)));
      if (mounted) {
        setState(() {
          _app = app;
          _error = null;
          _nextRetryAt = null;
        });
      }
    } catch (e) {
      // Analytics only: an offline device or an unreachable server is not a crash to report.
      final online = browserOnline();
      Analytics.log('app_startup_failed', {
        'reason': e is TimeoutException ? 'timeout' : (_unreachable(e) ? 'unreachable' : 'error'),
        'step': _bootStep,
        'online': ?online,
      });
      _failures++;
      if (mounted) {
        setState(() {
          _error = e;
          _scheduleRetry();
        });
      }
    }
  }

  static bool _unreachable(Object e) => e is DioException && e.response == null;

  Future<void> _switchServer(String url) async {
    await ServerAddress.save(url);
    await _reconnect();
  }

  /// Starts over with a fresh Supabase client (another server, or the server moved projects).
  Future<void> _reconnect() async {
    try {
      await Supabase.instance.dispose();
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _app = null;
      _splash = true;
    });
    await _start();
  }

  @override
  Widget build(BuildContext context) {
    final app = _app;
    // The same splash element stays mounted when the app arrives underneath it, so the loop and
    // the delayed label are not rebuilt for the fade. Keys keep that element when the stack gains
    // the app as a sibling. The app stays in this stack after the splash has gone: returning it
    // on its own would mount it a second time, restarting every provider and the router (which
    // then dropped the page a reload opened on, and fetched everything twice).
    if (app != null && !_splash) {
      return Stack(alignment: Alignment.topLeft, fit: StackFit.expand, children: [KeyedSubtree(key: const ValueKey('startup-app'), child: app)]);
    }
    final gate = SplashHandoff(
      key: const ValueKey('startup-splash'),
      leaving: app != null && _error == null,
      onLeft: () {
        if (mounted) setState(() => _splash = false);
      },
      child: _frame(),
    );
    return Stack(
      alignment: Alignment.topLeft,
      fit: StackFit.expand,
      children: [
        if (app != null) KeyedSubtree(key: const ValueKey('startup-app'), child: app),
        gate,
      ],
    );
  }

  Widget _frame() {
    return MaterialApp(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      localizationsDelegates: appLocalizationsDelegates,
      locale: AppLanguage.chosen,
      supportedLocales: AppLanguage.supported,
      // The splash has its own navigator rather than the app's (no `home`). On the web a root
      // navigator switches the browser to single-entry history, and handing over to the router
      // later rewinds the address to "/", so a reload on /settings landed on /bots.
      builder: (context, _) => limitTextScale(
        context,
        Navigator(
          pages: [MaterialPage<void>(key: const ValueKey('startup-splash-page'), child: Builder(builder: _splashPage))],
          onDidRemovePage: (_) {},
        ),
      ),
    );
  }

  Widget _splashPage(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (!_scenePrecached) {
      // Start decoding the painted scene now; the splash shows plain until it's ready.
      _scenePrecached = true;
      SplashScene.precache(context);
    }
    final failed = _error != null;
    return Scaffold(
      key: failed ? null : const Key('startupSplash'),
      backgroundColor: BrandSplash.backgroundOf(context),
      body: failed
          ? ServerUnreachableView(
              apiUrl: _config.apiUrl,
              serverOffline: tunnelSaysOffline(_error, _config.apiUrl),
              retrying: _retrying,
              nextRetryAt: _nextRetryAt,
              onRetry: _retry,
              onChangeServer: () => changeServerDialog(
                context,
                _config.apiUrl,
                title: l10n.server,
                label: l10n.serverAddress,
                cancel: l10n.cancel,
                connect: l10n.connect,
              ),
            )
          : Stack(
              fit: StackFit.expand,
              children: [
                // The painted scene, faded in once decoded; the welcome screen shows the same one.
                SplashScene(
                  brightness: MediaQuery.platformBrightnessOf(context),
                  background: BrandSplash.backgroundOf(context),
                ),
                BrandSplash(
                  composition: _brand,
                  label: Text(l10n.connectingToServer, key: const Key('startupConnecting'), textAlign: TextAlign.center),
                ),
              ],
            ),
    );
  }
}
