import 'package:flutter/foundation.dart';

import 'snap_env_stub.dart' if (dart.library.io) 'snap_env_io.dart';

/// How this build is distributed:
/// - Desktop / web: `direct` (default; signed download, every feature), `appstore` (Mac App Store),
///   `setapp` (Setapp, scripts/package-macos-setapp.sh, docs/SETAPP-PLAN.md) or `msstore`
///   (Microsoft Store, scripts/package-windows.ps1 with CASAMA_MSSTORE=1).
/// - Android: `play` (or `direct` default on Android -> Google Play), `apk` (direct APK: GitHub
///   Releases, Obtainium, Aptoide, APKPure, Uptodown; Dodo web checkout), `galaxy` (Samsung
///   Galaxy Store; web checkout), `amazon` (Amazon Appstore, Fire tablets: no Google services, no
///   web checkout; docs/AMAZON-APPSTORE-PLAN.md), or `foss` (F-Droid / open-source flavor: no
///   Google Play services, Firebase, Meta, or Play Billing; Dodo web checkout).
/// - Linux: the snap is `snap` at run time (snap/snapcraft.yaml sets the variable; [isSnapBuild]),
///   everything else `direct`.
/// Set with `--dart-define=CASAMA_DISTRIBUTION=...` (scripts/package-macos-appstore.sh,
/// scripts/package-android.sh).
const kDistribution = String.fromEnvironment('CASAMA_DISTRIBUTION', defaultValue: 'direct');

/// The Mac App Store build. In its sandbox it can't control this Mac for bots, run a local server
/// (Docker), read other apps' windows or selection, or watch folders; purchases go through StoreKit.
bool get isMacAppStoreBuild => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS && kDistribution == 'appstore';

/// Lets tests force the Setapp build on or off; null (the app) reads [kDistribution].
@visibleForTesting
bool? debugSetappBuild;

/// The Setapp build (docs/SETAPP-PLAN.md): a Setapp member pays Setapp, never us, so the app shows no
/// paywall, trial, in-app purchase, plan comparison, gift-code field or "upgrade" button (Setapp's
/// rules), and Setapp, not Sparkle, updates it. It isn't sandboxed, so local models, the local
/// server, your own keys and your own sandbox providers all work, and they cost Casama nothing.
bool get isSetappBuild =>
    debugSetappBuild ?? (!kIsWeb && defaultTargetPlatform == TargetPlatform.macOS && kDistribution == 'setapp');

/// Whether the app may sell or promote a plan: false in the Setapp build, true everywhere else.
/// Every paywall, upgrade sheet, limit offer and "see plans" button reads this.
bool get upsellsAllowed => !isSetappBuild;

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

/// An app-store build: iPhone and iPad, Google Play, Galaxy Store, Amazon Appstore, the Mac App Store, Setapp or the
/// Microsoft Store. Adult sites
/// (D-522) are never offered in these, and the app tells the server with each message it sends.
bool get isStoreBuild {
  if (kIsWeb) return false;
  return switch (defaultTargetPlatform) {
    TargetPlatform.iOS => true,
    TargetPlatform.android => const {'play', 'galaxy', 'amazon'}.contains(androidDistribution()),
    TargetPlatform.macOS => kDistribution == 'appstore' || isSetappBuild,
    TargetPlatform.windows => kDistribution == 'msstore',
    _ => false,
  };
}

/// Whether this is an Amazon Appstore build (Fire tablets, Fire OS).
bool get isAmazonBuild =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android && androidDistribution() == 'amazon';

/// Whether this is the F-Droid / FOSS Android build (no proprietary Google, Firebase, Meta, or
/// Play Billing libraries).
bool get isFossBuild =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android && androidDistribution() == 'foss';

/// Whether this build runs on devices with Google Play services: Google's sign-in sheet and
/// Firebase Cloud Messaging pushes need them. Fire OS (`amazon`) and the F-Droid (`foss`) build
/// have none, so they hide Google sign-in and never start FCM. True on every other build.
bool googleServicesExpected({TargetPlatform? platform, bool? isWeb, String? distribution}) {
  if (isWeb ?? kIsWeb) return true;
  if ((platform ?? defaultTargetPlatform) != TargetPlatform.android) return true;
  return !const {'amazon', 'foss'}.contains(androidDistribution(distribution ?? kDistribution));
}

/// Android distributions that use Dodo web checkout instead of an in-app store SDK.
bool androidUsesWebBilling([String distribution = kDistribution]) =>
    const {'apk', 'galaxy', 'foss'}.contains(androidDistribution(distribution));
