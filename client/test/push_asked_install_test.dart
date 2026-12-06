import 'package:casama/core/push.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('askedOnThisInstall', () {
    test('a mark from this install counts', () {
      expect(
        PushRegistrar.askedOnThisInstall('1733200000000', '1733200000000'),
        isTrue,
      );
    });

    test('a mark restored from another install does not', () {
      expect(
        PushRegistrar.askedOnThisInstall('1700000000000', '1733200000000'),
        isFalse,
      );
    });

    test('an old true is trusted only where there is no install time', () {
      expect(PushRegistrar.askedOnThisInstall(true, '1733200000000'), isFalse);
      expect(PushRegistrar.askedOnThisInstall(true, null), isTrue);
    });

    test('nothing stored means not asked', () {
      expect(PushRegistrar.askedOnThisInstall(null, '1733200000000'), isFalse);
      expect(PushRegistrar.askedOnThisInstall(null, null), isFalse);
    });
  });
}
