import 'dart:async';

import 'package:auto_updater/auto_updater.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../features/voice/active_call.dart' show activeCallProvider;
import '../analytics.dart';
import '../remote_config.dart';
import '../updater.dart';
import '../web_page.dart' as web_page;
import 'install_kind.dart';
import 'update_sources.dart';

export 'install_kind.dart';
export 'update_sources.dart' show UpdateOffer, UpdateSourceKind;

/// Keeping every install on the newest build (docs/UPDATE-PROMPTS-PLAN.md): one model for every
/// platform. Each kind of install learns of a newer build from its own source (§4), and the
/// rules here decide between nothing, a nudge and the required cover.

/// The build this app runs. The web compiles it in (`CASAMA_BUILD`, scripts/build-web.sh):
/// PackageInfo there reads the server's version.json, which is the newest deploy.
const kCompiledBuild = int.fromEnvironment('CASAMA_BUILD');

/// Tests set the running build; null reads it.
@visibleForTesting
int? debugCurrentBuild;

Future<int?> readCurrentBuild() async {
  if (debugCurrentBuild != null) return debugCurrentBuild;
  if (kIsWeb && kCompiledBuild > 0) return kCompiledBuild;
  try {
    return int.tryParse((await PackageInfo.fromPlatform()).buildNumber);
  } catch (_) {
    return null;
  }
}

/// How many days a newer build waits before the nudge, how long Later lasts, and the web's
/// timings: the server's `update_nudge` over these defaults.
@immutable
class NudgeSettings {
  const NudgeSettings({
    this.afterDays = 3,
    this.snoozeDays = 7,
    this.webIdleMinutes = 10,
    this.webCheckMinutes = 15,
  });
  final int afterDays;
  final int snoozeDays;
  final int webIdleMinutes;
  final int webCheckMinutes;

  static NudgeSettings fromJson(Object? json) {
    if (json is! Map) return const NudgeSettings();
    int pick(String key, int fallback, int min, int max) {
      final v = json[key];
      return v is num ? v.toInt().clamp(min, max) : fallback;
    }

    return NudgeSettings(
      afterDays: pick('after_days', 3, 0, 60),
      snoozeDays: pick('snooze_days', 7, 1, 90),
      webIdleMinutes: pick('web_idle_minutes', 10, 1, 240),
      webCheckMinutes: pick('web_check_minutes', 15, 5, 240),
    );
  }
}

/// The server's minimum build for [platform] (`min_builds`), from the settings' JSON.
int? minBuildFrom(Map<String, dynamic>? configJson, String platform) {
  final m = configJson?['min_builds'];
  final v = m is Map ? m[platform] : null;
  return v is num && v > 0 ? v.toInt() : null;
}

/// How many days [offer] has been out: Play counts itself; otherwise from its date, else from
/// when this app first heard of it.
int daysOut(UpdateOffer offer, {required DateTime now, DateTime? firstSeen}) {
  if (offer.daysOut != null) return offer.daysOut!;
  final since = offer.publishedAt ?? firstSeen;
  return since == null ? 0 : now.difference(since).inDays;
}

/// Whether the nudge shows (D3): the offer is old enough, Later has run out, and the install is
/// past its first day.
bool shouldNudge({
  required UpdateOffer? offer,
  required InstallKind kind,
  required DateTime now,
  required NudgeSettings settings,
  DateTime? firstSeen,
  DateTime? snoozedUntil,
  DateTime? installedAt,
}) {
  if (offer == null || kind.storeManaged || kind == InstallKind.web) {
    return false;
  }
  if (installedAt != null &&
      now.difference(installedAt) < const Duration(days: 1)) {
    return false;
  }
  if (snoozedUntil != null && now.isBefore(snoozedUntil)) return false;
  return daysOut(offer, now: now, firstSeen: firstSeen) >= settings.afterDays;
}

final Set<Object> _reloadHolds = {};

/// [owner] has work a reload would lose under way (an upload, a recording) when [on]: the web
/// doesn't reload until it ends (D4). Call again with false when it ends.
void holdWebReload(Object owner, bool on) {
  if (!kIsWeb) return;
  on ? _reloadHolds.add(owner) : _reloadHolds.remove(owner);
}

/// Something holds the web's reload.
bool get webReloadHeld => _reloadHolds.isNotEmpty;

/// Whether the web may reload now without anyone losing anything (D4). [required] reloads
/// through anything but a call, an upload or a recording ([held]). A [blurred] tab (visible but
/// without focus: a file picker or another window in front) never counts as idle: the person
/// may still be choosing a file for it, however long that takes.
bool webReloadSafe({
  required bool inCall,
  required bool hidden,
  required Duration idle,
  required bool covered,
  required int idleMinutes,
  bool held = false,
  bool blurred = false,
  bool required = false,
}) {
  if (inCall || held) return false;
  if (required) return true;
  if (covered) return false;
  if (hidden) return true;
  return !blurred && idle >= Duration(minutes: idleMinutes);
}

@immutable
class AppUpdateState {
  const AppUpdateState({
    required this.kind,
    this.current,
    this.offer,
    this.minBuild,
    this.nudge = false,
    this.webChip = false,
  });

  final InstallKind kind;
  final int? current;
  final UpdateOffer? offer;
  final int? minBuild;

  /// The nudge banner may show (the banner adds the screen's own checks).
  final bool nudge;

  /// The web found a newer deploy but couldn't reload yet: "Casama was updated · Reload".
  final bool webChip;

  bool get belowMin =>
      current != null && minBuild != null && current! < minBuild!;

  int get buildsBehind {
    final latest = offer?.latestBuild;
    return latest == null || current == null
        ? 0
        : (latest - current!).clamp(0, 1 << 30);
  }

  AppUpdateState copyWith({
    int? current,
    UpdateOffer? offer,
    bool clearOffer = false,
    int? minBuild,
    bool clearMin = false,
    bool? nudge,
    bool? webChip,
  }) => AppUpdateState(
    kind: kind,
    current: current ?? this.current,
    offer: clearOffer ? null : (offer ?? this.offer),
    minBuild: clearMin ? null : (minBuild ?? this.minBuild),
    nudge: nudge ?? this.nudge,
    webChip: webChip ?? this.webChip,
  );
}

/// Where a prompt showed: the `kind` of the prompt events.
enum UpdatePromptKind {
  banner('banner'),
  settingsRow('settings_row'),
  cover('cover'),
  webChip('web_chip'),
  restartBanner('restart_banner');

  const UpdatePromptKind(this.value);
  final String value;
}

/// The home shell sets this while something covers it (a sheet, a dialog, onboarding): the web
/// never reloads under an open form.
final ValueNotifier<bool> updateShellCovered = ValueNotifier(false);

const _lastBuildKey = 'appUpdate.lastBuild';
const _installedAtKey = 'appUpdate.installedAt';
const _viaKey = 'appUpdate.via';
const _firstSeenKey = 'appUpdate.firstSeen';
const _announcedKey = 'appUpdate.announced';
const _snoozeKey = 'appUpdate.snoozedUntil';
const _webReloadKey = 'appUpdate.webReload';
const _appleBaselineKey = 'appUpdate.appleBaseline';

final appUpdateProvider = NotifierProvider<AppUpdateController, AppUpdateState>(
  AppUpdateController.new,
);

class AppUpdateController extends Notifier<AppUpdateState>
    with UpdaterListener {
  Timer? _timer;
  Timer? _webTimer;
  AppLifecycleListener? _lifecycle;
  DateTime _lastInput = DateTime.now();
  DateTime? _lastCheck;
  final Set<String> _shownThisRun = {};
  bool _sparkleListening = false;
  bool _immediateTried = false;
  bool _restartDismissed = false;
  bool _checkFailReported = false;
  bool _checking = false;
  bool _disposed = false;

  /// Tests check without waiting.
  @visibleForTesting
  static Duration startDelay = const Duration(seconds: 5);

  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  @override
  AppUpdateState build() {
    final kind = installKind();
    ref.onDispose(_dispose);
    // The server's minimum and timings follow the remote settings.
    ref.listen(
      remoteConfigProvider,
      (_, next) => _applyConfig(next.value?.toJson()),
      fireImmediately: false,
    );
    _lifecycle = AppLifecycleListener(
      onResume: () {
        // Focus coming back (a file picker closing, the person switching back) is activity:
        // the time away doesn't count toward the idle reload.
        _lastInput = clock();
        unawaited(check(force: false));
      },
      onHide: _onHidden,
    );
    if (kIsWeb) {
      GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
      HardwareKeyboard.instance.addHandler(_onKey);
    }
    if (kind == InstallKind.googlePlay) {
      playUpdateChannel.setMethodCallHandler((call) async {
        if (call.method == 'downloaded') {
          final offer =
              state.offer ?? const UpdateOffer(source: UpdateSourceKind.play);
          state = state.copyWith(offer: offer.copyWith(downloaded: true));
          unawaited(_refreshNudge());
        }
      });
    }
    if (selfUpdating) {
      autoUpdater.addListener(this);
      _sparkleListening = true;
    }
    unawaited(_start());
    return AppUpdateState(
      kind: kind,
      minBuild: minBuildFrom(
        ref.read(remoteConfigProvider).value?.toJson(),
        remotePlatform(),
      ),
    );
  }

  void _dispose() {
    _disposed = true;
    _timer?.cancel();
    _webTimer?.cancel();
    _lifecycle?.dispose();
    if (kIsWeb) {
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
      HardwareKeyboard.instance.removeHandler(_onKey);
    }
    if (_sparkleListening) autoUpdater.removeListener(this);
  }

  NudgeSettings get _settings => NudgeSettings.fromJson(
    ref.read(remoteConfigProvider).value?.toJson()['update_nudge'],
  );

  void _onPointer(PointerEvent _) => _lastInput = clock();
  bool _onKey(KeyEvent _) {
    _lastInput = clock();
    return false;
  }

  /// [force]: act on the minimum even when it hasn't changed (the running build just became known).
  void _applyConfig(Map<String, dynamic>? json, {bool force = false}) {
    final min = minBuildFrom(json, remotePlatform());
    if (min == state.minBuild && !force) return;
    state = min == null
        ? state.copyWith(clearMin: true)
        : state.copyWith(minBuild: min);
    if (state.belowMin) unawaited(_onBelowMin());
  }

  Future<void> _start() async {
    final current = await readCurrentBuild();
    if (current == null || _disposed) return;
    state = state.copyWith(current: current);
    _applyConfig(ref.read(remoteConfigProvider).value?.toJson(), force: true);
    await _recordLaunch(current);
    if (kIsWeb) await loadReloadMark();
    if (_disposed) return;
    // A timer, not a delay: disposing the controller cancels it.
    _timer = Timer(startDelay, () {
      unawaited(check(force: true));
      final every = kIsWeb
          ? Duration(minutes: _settings.webCheckMinutes)
          : const Duration(hours: 6);
      _timer = Timer.periodic(every, (_) => unawaited(check(force: true)));
    });
  }

  /// `update_installed` on the first launch of a newer build; remembers this build.
  Future<void> _recordLaunch(int current) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final last = prefs.getInt(_lastBuildKey);
      if (prefs.getInt(_installedAtKey) == null) {
        await prefs.setInt(_installedAtKey, clock().millisecondsSinceEpoch);
      }
      if (last != null && current > last) {
        final firstSeen = prefs.getInt(_firstSeenKey);
        Analytics.log('update_installed', {
          'from_build': last,
          'to_build': current,
          'via': prefs.getString(_viaKey) ?? 'unknown',
          'days_behind': firstSeen == null
              ? -1
              : clock()
                    .difference(DateTime.fromMillisecondsSinceEpoch(firstSeen))
                    .inDays,
        });
        await prefs.remove(_viaKey);
        await prefs.remove(_firstSeenKey);
        await prefs.remove(_announcedKey);
        await prefs.remove(_snoozeKey);
      }
      if (last != current) await prefs.setInt(_lastBuildKey, current);
    } catch (_) {}
  }

  /// Asks this install's source for a newer build. [force] skips the ten-minute spacing.
  Future<void> check({bool force = true}) async {
    final current = state.current;
    if (current == null || _checking) return;
    final now = clock();
    final spacing = kIsWeb
        ? const Duration(minutes: 1)
        : const Duration(minutes: 10);
    if (!force && _lastCheck != null && now.difference(_lastCheck!) < spacing) {
      return;
    }
    _checking = true;
    _lastCheck = now;
    try {
      final offer = await _fetch(state.kind, current);
      if (_disposed) return;
      // A downloaded Sparkle or Play update stays known while the feed says nothing new or offers
      // that same build (Sparkle's feed keeps offering what it already downloaded).
      final had = state.offer;
      var keep = offer;
      if (had != null && had.downloaded) {
        if (offer == null) {
          keep = had;
        } else if (!offer.downloaded &&
            (offer.latestBuild == null ||
                had.latestBuild == null ||
                offer.latestBuild == had.latestBuild)) {
          keep = offer.copyWith(downloaded: true);
        }
      }
      state = keep == null
          ? state.copyWith(clearOffer: true, nudge: false, webChip: false)
          : state.copyWith(offer: keep);
      if (keep != null) await _announce(keep);
      await _refreshNudge();
      if (kIsWeb && keep != null) _webConsiderReload();
      // Play's full-screen update was left half way: it picks up again (Play's own advice).
      if (keep?.inProgress == true && state.belowMin) {
        unawaited(_onBelowMin(resume: true));
      }
    } catch (e) {
      // Once a run: an offline tab or a store that can't be reached would fail every check.
      if (!_checkFailReported) {
        _checkFailReported = true;
        Analytics.log('update_failed', {
          'reason': _failReason(state.kind),
          'kind': 'check',
        });
      }
    } finally {
      _checking = false;
    }
  }

  static String _failReason(InstallKind kind) => switch (kind) {
    InstallKind.googlePlay => 'play_unavailable',
    InstallKind.appStore ||
    InstallKind.macAppStore ||
    InstallKind.microsoftStore => 'lookup_failed',
    _ => 'feed_unreadable',
  };

  Future<UpdateOffer?> _fetch(InstallKind kind, int current) async {
    switch (kind) {
      case InstallKind.web:
        return checkWebVersion(current);
      case InstallKind.googlePlay:
        return checkPlay();
      case InstallKind.appStore:
      case InstallKind.macAppStore:
        // TestFlight and development builds update through TestFlight and Xcode.
        if (await Analytics.isTestInstall()) return null;
        return checkAppleLookup(
          kind,
          baselineFor: (store) => _appleBaseline(current, store),
        );
      case InstallKind.microsoftStore:
        return checkMicrosoftStore();
      case InstallKind.macDownload:
      case InstallKind.windowsDownload:
        // Sparkle and WinSparkle download and install on their own; the app shows what they found.
        if (selfUpdating && (await updateFeedHasReleases() ?? false)) {
          final feed = await checkUpdateFeedDetails(current);
          if (feed.result == UpdateCheckResult.failed) {
            throw StateError('appcast');
          }
          if (feed.result != UpdateCheckResult.available) return null;
          return UpdateOffer(
            source: UpdateSourceKind.sparkle,
            latestBuild: feed.latestBuild,
            label: feed.latestBuild?.toString(),
          );
        }
        return kind == InstallKind.windowsDownload
            ? checkLatestJson(kind, current)
            : null;
      case InstallKind.linuxDownload:
      case InstallKind.androidApk:
        return checkLatestJson(kind, current);
      default:
        return null;
    }
  }

  /// The App Store's version when this build first ran (kept per build): a build that went out
  /// under a later version than its stamp then never reads as out of date (D6).
  Future<String?> _appleBaseline(int current, String store) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_appleBaselineKey);
      final prefix = '$current:';
      if (saved != null && saved.startsWith(prefix)) {
        return saved.substring(prefix.length);
      }
      await prefs.setString(_appleBaselineKey, '$prefix$store');
      return store;
    } catch (_) {
      return null;
    }
  }

  /// `update_available`, once per newer build; remembers when it was first seen.
  Future<void> _announce(UpdateOffer offer) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getString(_announcedKey) == offer.key) return;
      await prefs.setString(_announcedKey, offer.key);
      if (prefs.getInt(_firstSeenKey) == null) {
        await prefs.setInt(_firstSeenKey, clock().millisecondsSinceEpoch);
      }
      final firstSeen = DateTime.fromMillisecondsSinceEpoch(
        prefs.getInt(_firstSeenKey)!,
      );
      Analytics.log('update_available', {
        'platform': remotePlatform(),
        'distribution': installDistribution(state.kind),
        'current_build': state.current ?? -1,
        'latest_build': offer.latestBuild ?? -1,
        'builds_behind': state.buildsBehind,
        'days_out':
            offer.daysOut ??
            (offer.publishedAt == null
                ? -1
                : daysOut(offer, now: clock(), firstSeen: firstSeen)),
        'required': state.belowMin,
        'source': offer.source.value,
      });
    } catch (_) {}
  }

  Future<void> _refreshNudge() async {
    if (kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      DateTime? at(String key) {
        final v = prefs.getInt(key);
        return v == null ? null : DateTime.fromMillisecondsSinceEpoch(v);
      }

      // A downloaded update asks for a restart at once, until Not now this run.
      final offer = state.offer;
      final nudge = offer != null && offer.downloaded
          ? !_restartDismissed
          : shouldNudge(
              offer: state.offer,
              kind: state.kind,
              now: clock(),
              settings: _settings,
              firstSeen: at(_firstSeenKey),
              snoozedUntil: at(_snoozeKey),
              installedAt: at(_installedAtKey),
            );
      if (_disposed) return;
      if (nudge != state.nudge) state = state.copyWith(nudge: nudge);
    } catch (_) {}
  }

  // ------------------------------------------------------------------------------ prompts

  /// `update_prompt_shown`, once per kind each run.
  void promptShown(UpdatePromptKind kind) {
    if (!_shownThisRun.add(kind.value)) return;
    Analytics.log('update_prompt_shown', {
      'kind': kind.value,
      'required': state.belowMin,
      'builds_behind': state.buildsBehind,
    });
  }

  void _fail(String reason, UpdatePromptKind kind) =>
      Analytics.log('update_failed', {'reason': reason, 'kind': kind.value});

  /// Later: hides the nudge for the snooze days, or the restart banner for this run (the
  /// Settings row stays).
  Future<void> later([UpdatePromptKind kind = UpdatePromptKind.banner]) async {
    Analytics.log('update_prompt_action', {
      'action': 'later',
      'kind': kind.value,
    });
    state = state.copyWith(nudge: false);
    if (kind == UpdatePromptKind.restartBanner) {
      _restartDismissed = true;
      return;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(
        _snoozeKey,
        clock()
            .add(Duration(days: _settings.snoozeDays))
            .millisecondsSinceEpoch,
      );
    } catch (_) {}
  }

  /// Update, Restart or Reload, from [kind]: in place where the install can, else its link.
  Future<void> update(UpdatePromptKind kind) async {
    final offer = state.offer;
    final restart = offer?.downloaded == true;
    Analytics.log('update_prompt_action', {
      'action': state.kind == InstallKind.web
          ? 'reload'
          : (restart ? 'restart' : 'update'),
      'kind': kind.value,
    });
    await _setVia('prompt');
    switch (state.kind) {
      case InstallKind.web:
        await _reload();
        return;
      case InstallKind.googlePlay:
        try {
          if (restart) {
            await playUpdateChannel.invokeMethod<void>('complete');
            return;
          }
          final r = await playUpdateChannel.invokeMethod<String>(
            state.belowMin ? 'startImmediate' : 'startFlexible',
          );
          if (r == 'ok' || r == 'canceled') return;
          _fail(
            r == 'unavailable' ? 'play_unavailable' : 'play_flow_failed',
            kind,
          );
        } catch (_) {
          _fail('play_flow_failed', kind);
        }
      case InstallKind.microsoftStore:
        try {
          final r = await msStoreChannel.invokeMapMethod<String, Object?>(
            'installUpdates',
          );
          final result = r?['result'];
          if (result == 'completed' || result == 'canceled') return;
          if (result == 'none') {
            // Nothing left to install (it went in meanwhile): look again.
            unawaited(check());
            return;
          }
          _fail('store_install_failed', kind);
        } catch (_) {
          _fail('store_install_failed', kind);
        }
      case InstallKind.macDownload:
      case InstallKind.windowsDownload:
        if (offer?.source == UpdateSourceKind.sparkle) {
          try {
            // Sparkle's own window: install and relaunch.
            await checkForUpdatesNow();
            return;
          } catch (_) {}
        }
      default:
        break;
    }
    final link = await _link(offer);
    if (link == null) {
      _fail('no_link', kind);
      return;
    }
    await launchUrl(link, mode: LaunchMode.externalApplication);
  }

  /// The server's `update_urls` link for this platform, for installs without a store of their
  /// own (a store install opens its store whatever the link says).
  Uri? get _overrideLink {
    const overridable = {
      InstallKind.macDownload,
      InstallKind.windowsDownload,
      InstallKind.linuxDownload,
      InstallKind.setapp,
      InstallKind.galaxy,
      InstallKind.unknown,
    };
    if (!overridable.contains(state.kind)) return null;
    final override = ref
        .read(remoteConfigProvider)
        .value
        ?.toJson()['update_urls'];
    final url = override is Map ? override[remotePlatform()] : null;
    return url is String && url.isNotEmpty ? Uri.tryParse(url) : null;
  }

  /// Where Update goes when the install can't update in place. iPhones go to TestFlight until
  /// the App Store page is live (`ios_app_store_live`), and TestFlight installs always do.
  Future<Uri?> _link(UpdateOffer? offer) async {
    final override = _overrideLink;
    if (override != null) return override;
    final apple =
        state.kind == InstallKind.appStore ||
        state.kind == InstallKind.macAppStore;
    if (apple) {
      final storeLive =
          ref.read(remoteConfigProvider).value?.flags['ios_app_store_live'] ==
          true;
      if (await Analytics.isTestInstall() ||
          (state.kind == InstallKind.appStore && !storeLive)) {
        return Uri.parse(kTestFlightUrl);
      }
    }
    return offer?.link ?? builtInUpdateLink(state.kind);
  }

  /// Whether Update can do anything for this install: in place, or through a link. Without one
  /// the required cover says to update from where Casama was installed.
  bool get canUpdate {
    switch (state.kind) {
      case InstallKind.web:
      case InstallKind.googlePlay:
      case InstallKind.microsoftStore:
      case InstallKind.appStore:
      case InstallKind.macAppStore:
        return true;
      default:
        break;
    }
    return state.offer?.source == UpdateSourceKind.sparkle ||
        _overrideLink != null ||
        state.offer?.link != null ||
        builtInUpdateLink(state.kind) != null;
  }

  Future<void> _setVia(String via) async {
    try {
      await (await SharedPreferences.getInstance()).setString(_viaKey, via);
    } catch (_) {}
  }

  // -------------------------------------------------------------------- required (D3)

  /// [resume]: Play's full-screen update was left half way, so it starts again.
  Future<void> _onBelowMin({bool resume = false}) async {
    if (kIsWeb) {
      _webConsiderReload();
      return;
    }
    // Play replaces the app with the update right away.
    if (state.kind == InstallKind.googlePlay && (!_immediateTried || resume)) {
      _immediateTried = true;
      try {
        final r = await playUpdateChannel.invokeMethod<String>(
          'startImmediate',
        );
        if (r == 'failed') _fail('play_flow_failed', UpdatePromptKind.cover);
      } catch (_) {}
    }
  }

  // ------------------------------------------------------------------------- web (D4)

  void _onHidden() {
    if (kIsWeb && state.offer != null) _webConsiderReload();
  }

  void _webConsiderReload() {
    if (!kIsWeb) return;
    final newer = state.offer?.latestBuild;
    if (newer == null && !state.belowMin) return;
    // Hidden means the tab can't be seen. A blurred one (a file picker or another window in
    // front: "inactive") can be, and never counts as idle.
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final hidden =
        lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.paused;
    final safe = webReloadSafe(
      inCall: ref.read(activeCallProvider).live != null,
      held: webReloadHeld,
      hidden: hidden,
      blurred: lifecycle == AppLifecycleState.inactive,
      idle: clock().difference(_lastInput),
      covered: updateShellCovered.value,
      idleMinutes: _settings.webIdleMinutes,
      required: state.belowMin,
    );
    if (safe && !_reloadLooping(newer)) {
      unawaited(() async {
        await _setVia('auto_reload');
        await _reload(target: newer);
      }());
      return;
    }
    if (!state.webChip) state = state.copyWith(webChip: true);
    // Look again each minute: the next safe moment still reloads.
    _webTimer ??= Timer.periodic(
      const Duration(minutes: 1),
      (_) => _webConsiderReload(),
    );
  }

  /// Whether this tab already reloaded for [target] in the last ten minutes and still runs the
  /// old build (a CDN still serving it): then it waits instead of looping. A newer deploy than
  /// the one it reloaded for reloads at once.
  bool _reloadLooping(int? target) {
    final mark = _webReloadMark;
    if (mark == null) return false;
    final parts = mark.split(':');
    final at = parts.length == 2 ? int.tryParse(parts[1]) : null;
    if (at == null) return false;
    final reloadedFor = int.tryParse(parts[0]) ?? 0;
    if (target != null && target > reloadedFor) return false;
    final recent =
        clock().difference(DateTime.fromMillisecondsSinceEpoch(at)) <
        web_page.staleReloadAgainAfter;
    if (recent && !_loopReported) {
      _loopReported = true;
      _fail('reload_loop_guard', UpdatePromptKind.webChip);
    }
    return recent;
  }

  bool _loopReported = false;
  String? _webReloadMark;

  Future<void> _reload({int? target}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _webReloadKey,
        '${target ?? 0}:${clock().millisecondsSinceEpoch}',
      );
    } catch (_) {}
    web_page.reloadPageFresh();
  }

  /// Reads the last reload mark (kept across the reload in local storage).
  @visibleForTesting
  Future<void> loadReloadMark() async {
    try {
      _webReloadMark = (await SharedPreferences.getInstance()).getString(
        _webReloadKey,
      );
    } catch (_) {}
  }

  // ------------------------------------------------------------------- Sparkle (D10)

  @override
  void onUpdaterUpdateDownloaded(AppcastItem? appcastItem) {
    final v = appcastItem?.versionString ?? '';
    final build = int.tryParse(v.contains('+') ? v.split('+').last : v);
    final offer = UpdateOffer(
      source: UpdateSourceKind.sparkle,
      latestBuild: build,
      label: appcastItem?.displayVersionString ?? v,
      downloaded: true,
    );
    state = state.copyWith(offer: offer);
    unawaited(_announce(offer).then((_) => _refreshNudge()));
  }

  @override
  void onUpdaterError(UpdaterError? error) {}
  @override
  void onUpdaterCheckingForUpdate(Appcast? appcast) {}
  @override
  void onUpdaterUpdateAvailable(AppcastItem? appcastItem) {}
  @override
  void onUpdaterUpdateNotAvailable(UpdaterError? error) {}
  @override
  void onUpdaterBeforeQuitForUpdate(AppcastItem? appcastItem) {}
}
