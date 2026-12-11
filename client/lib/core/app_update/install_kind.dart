import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

import '../distribution.dart';
import '../linux_desktop_entry.dart';

/// Where this copy of Casama came from, which decides how it learns of a newer build and how it
/// updates (docs/UPDATE-PROMPTS-PLAN.md §4).
enum InstallKind {
  web,
  googlePlay,
  appStore,
  macAppStore,
  macDownload,
  microsoftStore,
  windowsDownload,
  linuxDownload,
  androidApk,
  snap,
  setapp,
  amazon,
  galaxy,
  foss,
  unknown;

  /// Installs whose own store updates them: no nudge, only the required cover (D11).
  bool get storeManaged =>
      const {snap, setapp, amazon, galaxy, foss, unknown}.contains(this);
}

/// Tests set the install kind; null reads the build.
@visibleForTesting
InstallKind? debugInstallKind;

/// This install's kind.
InstallKind installKind() {
  final forced = debugInstallKind;
  if (forced != null) return forced;
  if (kIsWeb) return InstallKind.web;
  // Widget tests run on the host's platform: no store to ask there.
  if (Platform.environment.containsKey('FLUTTER_TEST')) {
    return InstallKind.unknown;
  }
  if (Platform.isIOS) return InstallKind.appStore;
  if (Platform.isAndroid) {
    return switch (androidDistribution()) {
      'play' => InstallKind.googlePlay,
      'apk' => InstallKind.androidApk,
      'amazon' => InstallKind.amazon,
      'galaxy' => InstallKind.galaxy,
      'foss' => InstallKind.foss,
      _ => InstallKind.unknown,
    };
  }
  if (Platform.isMacOS) {
    if (isMacAppStoreBuild) return InstallKind.macAppStore;
    if (isSetappBuild) return InstallKind.setapp;
    return InstallKind.macDownload;
  }
  if (Platform.isWindows) {
    return isMicrosoftStoreBuild
        ? InstallKind.microsoftStore
        : InstallKind.windowsDownload;
  }
  if (Platform.isLinux) {
    return linuxStorePackage() ? InstallKind.snap : InstallKind.linuxDownload;
  }
  return InstallKind.unknown;
}

/// The distribution name the update events carry.
String installDistribution(InstallKind kind) => switch (kind) {
  InstallKind.web => 'web',
  InstallKind.googlePlay => 'play',
  InstallKind.appStore => 'app_store',
  InstallKind.macAppStore => 'mac_app_store',
  InstallKind.macDownload => 'direct',
  InstallKind.microsoftStore => 'msstore',
  InstallKind.windowsDownload => 'direct',
  InstallKind.linuxDownload => 'direct',
  InstallKind.androidApk => 'apk',
  InstallKind.snap => 'snap',
  InstallKind.setapp => 'setapp',
  InstallKind.amazon => 'amazon',
  InstallKind.galaxy => 'galaxy',
  InstallKind.foss => 'foss',
  InstallKind.unknown => 'unknown',
};

/// Casama's public TestFlight link: iPhone installs update there until the App Store page is live.
const kTestFlightUrl = 'https://testflight.apple.com/join/n21dCaRu';

/// Where Update goes for each install when the app can't update in place (D12). The server's
/// `update_urls` wins over these.
Uri? builtInUpdateLink(InstallKind kind) => switch (kind) {
  InstallKind.googlePlay => Uri.parse(
    'https://play.google.com/store/apps/details?id=ai.casama.app',
  ),
  InstallKind.appStore => Uri.parse('https://apps.apple.com/app/id6833509960'),
  InstallKind.macAppStore => Uri.parse(
    'macappstore://apps.apple.com/app/id6833509960',
  ),
  InstallKind.microsoftStore => Uri.parse(
    'ms-windows-store://pdp/?productid=9N433Z49THVD',
  ),
  InstallKind.windowsDownload => Uri.parse('https://casama.ai/get/windows-zip'),
  InstallKind.linuxDownload => Uri.parse('https://casama.ai/get/linux'),
  // Every processor's APK: /get/android-apk is the 64-bit Arm one only.
  InstallKind.androidApk => Uri.parse('https://casama.ai/get/android-releases'),
  InstallKind.macDownload => Uri.parse('https://casama.ai/get/mac-dmg'),
  InstallKind.snap => Uri.parse('snap://casama'),
  InstallKind.amazon => Uri.parse('amzn://apps/android?p=ai.casama.app'),
  // F-Droid signs its own builds: the Play or GitHub APK wouldn't install over one.
  InstallKind.foss => Uri.parse('https://f-droid.org/packages/ai.casama.app/'),
  InstallKind.setapp ||
  InstallKind.galaxy ||
  InstallKind.web ||
  InstallKind.unknown => null,
};
