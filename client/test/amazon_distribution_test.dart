import 'package:casama/core/billing.dart';
import 'package:casama/core/distribution.dart';
import 'package:casama/core/push.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;
import 'billing_test.dart' show pumpPaywall;
import 'fake_backend.dart';

/// The Amazon Appstore build (CASAMA_DISTRIBUTION=amazon, Fire tablets; docs/AMAZON-APPSTORE-PLAN.md).
void main() {
  group('Fire OS has no Google services', () {
    test('Google sign-in and FCM push are off on amazon and foss', () {
      bool services(TargetPlatform p, String d, {bool web = false}) =>
          googleServicesExpected(platform: p, isWeb: web, distribution: d);
      expect(services(TargetPlatform.android, 'amazon'), isFalse);
      expect(services(TargetPlatform.android, 'foss'), isFalse);
      for (final d in ['direct', 'play', 'apk', 'galaxy']) {
        expect(services(TargetPlatform.android, d), isTrue, reason: d);
      }
      // The distribution only matters on Android.
      expect(services(TargetPlatform.iOS, 'amazon'), isTrue);
      expect(services(TargetPlatform.android, 'amazon', web: true), isTrue);
    });

    test('push is skipped on amazon without touching Firebase', () {
      expect(PushRegistrar.pushSupportedOnBuild(platform: TargetPlatform.android, isWeb: false, distribution: 'amazon'), isFalse);
      expect(PushRegistrar.pushSupportedOnBuild(platform: TargetPlatform.android, isWeb: false, distribution: 'play'), isTrue);
      expect(PushRegistrar.pushSupportedOnBuild(platform: TargetPlatform.iOS, isWeb: false, distribution: 'amazon'), isTrue);
    });
  });

  test('amazon uses neither web billing nor the Play default', () {
    expect(androidDistribution('amazon'), 'amazon');
    expect(androidUsesWebBilling('amazon'), isFalse);
    expect(androidUsesWebBilling('apk'), isTrue);
  });

  // The paywall and sign-in read the compiled-in distribution, so this runs only in a build made
  // with `flutter test --dart-define=CASAMA_DISTRIBUTION=amazon test/amazon_distribution_test.dart`.
  group('on a build compiled as amazon', () {
    final skip = kDistribution == 'amazon' ? null : 'needs --dart-define=CASAMA_DISTRIBUTION=amazon';

    testWidgets('the paywall sells nothing and says the store has no plans', (tester) async {
      await setSize(tester, const Size(430, 1400));
      await pumpPaywall(tester, FakeBackend()..billingEnabled = true, platform: TargetPlatform.android);
      expect(find.byKey(const Key('paywallEmpty-store')), findsOneWidget);
      expect(find.byKey(const Key('paywallTier-pro')), findsNothing);
      // Nothing to buy: the button stays disabled, and no web checkout is offered instead.
      expect(tester.widget<FilledButton>(find.byKey(const Key('paywallBuy'))).onPressed, isNull);
    }, skip: skip != null);

    test('it is an Amazon build with web checkout and gift codes off', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      expect(isAmazonBuild, isTrue);
      expect(isStoreBuild, isTrue);
      expect(isGooglePlayBuild, isFalse);
      expect(purchaseChannels(platform: TargetPlatform.android, isWeb: false), [PurchaseChannel.amazon]);
      expect(giftCodesAllowed(platform: TargetPlatform.android, isWeb: false), isFalse);
      expect(defaultStore(() => null, platform: TargetPlatform.android, isWeb: false), isA<NoStore>());
    }, skip: skip != null);
  });
}
