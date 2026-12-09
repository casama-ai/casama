// A stray `%` in a link, a shared address or a file name never throws (ERROR-CLEANUP-PLAN 4.4).
import 'package:casama/core/partner_code.dart';
import 'package:casama/core/safe_uri.dart';
import 'package:casama/features/auth/invite_gate.dart';
import 'package:casama/features/files/file_preview.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('valid percent-encoding decodes as usual', () {
    expect(safeDecodeComponent('a%20b%2Fc'), 'a b/c');
    expect(safeDecodeFull('https://x.com/a%20b'), 'https://x.com/a b');
    expect(safeDecodeComponent('plain'), 'plain');
  });

  test('broken percent-encoding comes back as written', () {
    for (final raw in ['100%', '%zz', 'a%2', '%E0%A4', 'report%']) {
      expect(safeDecodeComponent(raw), raw, reason: raw);
      expect(safeDecodeFull(raw), raw, reason: raw);
    }
  });

  test('the call sites that read links and typed text keep going', () {
    expect(computerPathFromLink('workspace/100% done.md'), isNotNull);
    expect(inviteCodeFrom('https://casama.ai/i/AB%zz'), 'AB%zz');
    expect(partnerCodeFromReferrer('utm_source%3Dx%26partner%3DMAYA%'), isNull);
  });
}
