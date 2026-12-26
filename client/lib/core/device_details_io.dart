import 'dart:io' show Platform;

import 'package:device_info_plus/device_info_plus.dart';

/// Cleans an OS version string so Meta's `extinfo[4]` receives a plain version like `"26.7.3"` or
/// `"15"`, rather than Dart's verbose `"Version 26.7.3 (Build 23H131)"`. Returns null if blank.
String? normalizeOsVersion(String? raw) {
  final v = raw?.trim();
  if (v == null || v.isEmpty) return null;
  final m = RegExp(
    r'^(?:Version|iOS|iPadOS|Android|macOS)?\s*(\d+(?:\.\d+)*)\b',
    caseSensitive: false,
  ).firstMatch(v);
  final out = m?.group(1);
  if (out == null || out.isEmpty) return null;
  return out.length > 32 ? out.substring(0, 32) : out;
}

/// The OS version text for the ads attribution install record (iOS, macOS, Windows, Linux).
/// Android's `Platform.operatingSystemVersion` is the kernel's, not the Android version, so use
/// [deviceDetails] for Android.
String? deviceOsVersion() {
  try {
    if (Platform.isAndroid) return null;
    return normalizeOsVersion(Platform.operatingSystemVersion);
  } catch (_) {
    return null;
  }
}

/// The device OS release version and model name/identifier for the ads attribution install record.
/// Uses `device_info_plus` on Android and iOS so Android reports `Build.VERSION.RELEASE` and
/// `Build.MODEL`, and iOS reports `systemVersion` and `utsname.machine`.
Future<({String? osVersion, String? deviceModel})> deviceDetails() async {
  String? clip(String? s, int max) {
    final v = s?.trim();
    if (v == null || v.isEmpty) return null;
    return v.length > max ? v.substring(0, max) : v;
  }

  try {
    final plugin = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final info = await plugin.androidInfo;
      return (
        osVersion: normalizeOsVersion(info.version.release),
        deviceModel: clip(info.model, 64),
      );
    }
    if (Platform.isIOS) {
      final info = await plugin.iosInfo;
      return (
        osVersion: normalizeOsVersion(info.systemVersion),
        deviceModel: clip(info.utsname.machine, 64),
      );
    }
  } catch (_) {
    // Fall back to Dart's Platform API (e.g. in tests or desktop platforms).
  }
  return (osVersion: deviceOsVersion(), deviceModel: null);
}

/// The number of CPU cores, for the ads attribution install record.
int? deviceCpuCores() {
  try {
    return Platform.numberOfProcessors;
  } catch (_) {
    return null;
  }
}
