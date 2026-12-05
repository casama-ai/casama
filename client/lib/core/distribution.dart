import 'package:flutter/foundation.dart';

import 'snap_env_stub.dart' if (dart.library.io) 'snap_env_io.dart';

/// How this build is distributed:
/// - Desktop / web: `direct` (default; signed download, every feature), `appstore` (Mac App Store)
///   or `msstore` (Microsoft Store, scripts/package-windows.ps1 with CASAMA_MSSTORE=1).
/// - Android: `play` (or `direct` default on Android -> Google Play), `apk` (direct APK: GitHub
///   Releases, Obtainium, Aptoide, APKPure, Uptodown; Dodo web checkout), or `galaxy` (Samsung
///   Galaxy Store; web checkout).
/// - Linux: the snap is `snap` at run time (snap/snapcraft.yaml sets the variable; [isSnapBuild]),
///   everything else `direct`.
/// Set with `--dart-define=CASAMA_DISTRIBUTION=...` (scripts/package-macos-appstore.sh,
/// scripts/package-android.sh).
const kDistribution = String.fromEnvironment('CASAMA_DISTRIBUTION', defaultValue: 'direct');

/// The Mac App Store build. In its sandbox it can't control this Mac for bots, run a local server
/// (Docker), read other apps' windows or selection, or watch folders; purchases go through StoreKit.
bool get isMacAppStoreBuild => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS && kDistribution == 'appstore';

/// Lets tests force the strict snap on or off; null (the app) reads the environment.
@visibleForTesting
bool? debugSnapBuild;

bool? _snapBuild;

/// The strict-confinement snap (STRICT-SNAP-PLAN, D-643). One Linux bundle feeds the tarball,
/// AppImage, AUR package and snap, so the snap marks itself at run time, not at compile time. Its
/// sandbox can't control this computer for bots, run a local server (Docker) or read other apps'
/// windows.
bool get isSnapBuild {
  if (debugSnapBuild != null) return debugSnapBuild!;
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.linux) return false;
  return _snapBuild ??= strictSnapEnvironment();
}

/// A desktop build inside a store sandbox: the Mac App Store build or the strict snap. Gates the
/// features that need the whole machine: bots using this computer, the local server, desktop context.
bool get isSandboxedDesktopBuild => isMacAppStoreBuild || isSnapBuild;

/// The distribution as reported in analytics and support: [kDistribution], or `snap` for the snap.
String get effectiveDistribution => isSnapBuild ? 'snap' : kDistribution;

/// Lets tests force the Microsoft Store build on or off; null (the app) reads [kDistribution].
@visibleForTesting
bool? debugMicrosoftStoreBuild;

/// The Microsoft Store build: the Store installs and updates it, so it never starts WinSparkle.
bool get isMicrosoftStoreBuild =>
    debugMicrosoftStoreBuild ?? (!kIsWeb && defaultTargetPlatform == TargetPlatform.windows && kDistribution == 'msstore');

/// Normalizes [distribution] for Android: unset (`direct`) and `play` both mean Google Play so
/// local `flutter test` / `flutter run` keep Play behavior without extra flags.
String androidDistribution([String distribution = kDistribution]) =>
    distribution == 'direct' || distribution == 'play' ? 'play' : distribution;

/// Whether this is a Google Play Android build.
bool get isGooglePlayBuild =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android && androidDistribution() == 'play';

/// An app-store build: iPhone and iPad, Google Play, Galaxy Store, the Mac App Store or the
/// Microsoft Store. Adult sites
/// (D-522) are never offered in these, and the app tells the server with each message it sends.
bool get isStoreBuild {
  if (kIsWeb) return false;
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS => true,
    TargetPlatform.android => const {'play', 'galaxy'}.contains(androidDistribution()),
    TargetPlatform.macOS => kDistribution == 'appstore',
    TargetPlatform.windows => kDistribution == 'msstore',
    _ => false,
  };
}

/// Android distributions that use Dodo web checkout instead of an in-app store SDK.
bool androidUsesWebBilling([String distribution = kDistribution]) =>
    const {'apk', 'galaxy', 'foss'}.contains(androidDistribution(distribution));
