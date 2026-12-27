import 'dart:async';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'analytics.dart' show Analytics;
import 'push.dart' show PushConfig;

/// What a proof is for, as the `app_check_fallback` event names it.
enum AppCheckUse { signup, emailTicket, guestTurn }

/// A Firebase App Check proof for sign-up and sign-in emails (AUTH-EMAIL-PROOF-PLAN Phase 4,
/// D-692): Play Integrity on Android, DeviceCheck on iPhone and Mac. Release builds with Firebase
/// only; anywhere else, or when the token doesn't come in time, the caller solves the puzzle
/// instead, and the miss is counted.
class AppCheckProof {
  AppCheckProof._();

  /// How long a proof may take before the puzzle is used.
  static const timeout = Duration(seconds: 6);

  /// Whether this build can ask for a token at all.
  static bool get available => supported(
    isWeb: kIsWeb,
    release: kReleaseMode,
    firebase: PushConfig.enabled,
    platform: defaultTargetPlatform,
  );

  @visibleForTesting
  static bool supported({
    required bool isWeb,
    required bool release,
    required bool firebase,
    required TargetPlatform platform,
  }) =>
      !isWeb &&
      release &&
      firebase &&
      (platform == TargetPlatform.android ||
          platform == TargetPlatform.iOS ||
          platform == TargetPlatform.macOS);

  static Future<void>? _activated;

  /// `{kind: app_check, token}` when this build and the server both take App Check, else null.
  static Future<Map<String, Object?>?> proof({
    required bool serverTakes,
    required AppCheckUse use,
  }) async {
    if (!serverTakes || !available) return null;
    return tokenProof(use: use, getToken: _token);
  }

  /// [proof] with the token source given (tests).
  @visibleForTesting
  static Future<Map<String, Object?>?> tokenProof({
    required AppCheckUse use,
    required Future<String?> Function() getToken,
    Duration wait = timeout,
  }) async {
    String reason;
    try {
      final token = await getToken().timeout(wait);
      if (token != null && token.isNotEmpty) {
        return {'kind': 'app_check', 'token': token};
      }
      reason = 'no_token';
    } on TimeoutException {
      reason = 'timeout';
    } catch (_) {
      reason = 'error';
    }
    Analytics.log('app_check_fallback', {
      'reason': reason,
      'use': switch (use) {
        AppCheckUse.signup => 'signup',
        AppCheckUse.emailTicket => 'email_ticket',
        AppCheckUse.guestTurn => 'guest_turn',
      },
    });
    return null;
  }

  static Future<String?> _token() async {
    _activated ??= () async {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(options: PushConfig.options);
      }
      await FirebaseAppCheck.instance.activate(
        providerAndroid: const AndroidPlayIntegrityProvider(),
        providerApple: const AppleDeviceCheckProvider(),
      );
    }();
    try {
      await _activated;
    } catch (_) {
      _activated = null; // try again next time
      rethrow;
    }
    return FirebaseAppCheck.instance.getToken();
  }
}
