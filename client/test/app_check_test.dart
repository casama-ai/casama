import 'dart:async';

import 'package:casama/core/app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('App Check runs only in native release builds with Firebase (D-692 Phase 4)', () {
    bool s({
      bool web = false,
      bool release = true,
      bool firebase = true,
      TargetPlatform p = TargetPlatform.android,
    }) => AppCheckProof.supported(
      isWeb: web,
      release: release,
      firebase: firebase,
      platform: p,
    );
    expect(s(), isTrue);
    expect(s(p: TargetPlatform.iOS), isTrue);
    expect(s(p: TargetPlatform.macOS), isTrue);
    expect(s(p: TargetPlatform.windows), isFalse);
    expect(s(p: TargetPlatform.linux), isFalse);
    expect(s(web: true), isFalse);
    expect(s(release: false), isFalse);
    expect(s(firebase: false), isFalse);
  });

  test('a token becomes an app_check proof', () async {
    final p = await AppCheckProof.tokenProof(
      use: AppCheckUse.signup,
      getToken: () async => 'jwt',
    );
    expect(p, {'kind': 'app_check', 'token': 'jwt'});
  });

  test('no token, an error or a slow token falls back to the puzzle', () async {
    expect(
      await AppCheckProof.tokenProof(
        use: AppCheckUse.emailTicket,
        getToken: () async => null,
      ),
      isNull,
    );
    expect(
      await AppCheckProof.tokenProof(
        use: AppCheckUse.emailTicket,
        getToken: () async => '',
      ),
      isNull,
    );
    expect(
      await AppCheckProof.tokenProof(
        use: AppCheckUse.emailTicket,
        getToken: () async => throw StateError('x'),
      ),
      isNull,
    );
    final never = Completer<String?>();
    expect(
      await AppCheckProof.tokenProof(
        use: AppCheckUse.signup,
        getToken: () => never.future,
        wait: const Duration(milliseconds: 10),
      ),
      isNull,
    );
  });

  test('without the server asking, or outside a release build, no proof is fetched', () async {
    expect(
      await AppCheckProof.proof(serverTakes: false, use: AppCheckUse.signup),
      isNull,
    );
    // Tests run in debug mode, so this build can't ask either.
    expect(
      await AppCheckProof.proof(serverTakes: true, use: AppCheckUse.signup),
      isNull,
    );
  });
}
