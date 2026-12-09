import 'package:casama/features/settings/qa_wipe.dart';
import 'package:flutter_test/flutter_test.dart';

// SHA-256 of 'qa@example.com'; the real QA accounts stay out of this open-source test.
const _hashes = {
  '70a842432bd857c020c4ee849fe8921160e218e274ce0225b96d1ea9c939deee',
};

void main() {
  test('debug builds always offer the QA wipe', () {
    expect(qaWipeOffered(null, debug: true), isTrue);
    expect(qaWipeOffered('someone@example.com', debug: true), isTrue);
  });

  test(
    'release builds offer it only to the listed accounts, any case or spacing',
    () {
      expect(
        qaWipeOffered('qa@example.com', debug: false, hashes: _hashes),
        isTrue,
      );
      expect(
        qaWipeOffered('  QA@Example.com ', debug: false, hashes: _hashes),
        isTrue,
      );
      expect(
        qaWipeOffered('someone@example.com', debug: false, hashes: _hashes),
        isFalse,
      );
      expect(qaWipeOffered('', debug: false, hashes: _hashes), isFalse);
      expect(qaWipeOffered(null, debug: false, hashes: _hashes), isFalse);
      expect(qaWipeOffered('someone@example.com', debug: false), isFalse);
    },
  );
}
