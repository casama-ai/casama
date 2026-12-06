import 'package:casama/core/billing.dart';
import 'package:casama/core/distribution.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FOSS Android distribution', () {
    test('disables Google Play services on Android foss builds', () {
      expect(
        googleServicesExpected(
          platform: TargetPlatform.android,
          isWeb: false,
          distribution: 'foss',
        ),
        isFalse,
      );
      expect(
        googleServicesExpected(
          platform: TargetPlatform.android,
          isWeb: false,
          distribution: 'play',
        ),
        isTrue,
      );
      expect(
        googleServicesExpected(
          platform: TargetPlatform.android,
          isWeb: false,
          distribution: 'apk',
        ),
        isTrue,
      );
    });

    test('uses web checkout instead of Play Billing', () {
      expect(androidUsesWebBilling('foss'), isTrue);
      expect(
        purchaseChannels(
          platform: TargetPlatform.android,
          isWeb: false,
          distribution: 'foss',
        ),
        equals(const [PurchaseChannel.web]),
      );
    });

    test('normalizes foss distribution without treating it as Play', () {
      expect(androidDistribution('foss'), 'foss');
    });
  });
}
