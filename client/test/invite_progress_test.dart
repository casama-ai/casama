// Invite Friends' progress block (docs/SHARE-GROWTH-PLAN.md §2.7).
import 'package:casama/features/referrals/invite_friends.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets(
    'joined, qualified, earned and invites left, with the reward bar',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await setSize(tester, const Size(430, 1600));
      final backend = FakeBackend()
        ..referralState = Referral(
          enabled: true,
          code: 'K7M2QX',
          link: 'https://casama.ai/i/K7M2QX',
          rewardUsd: 2,
          welcomeUsd: 2,
          rewardCap: 20,
          invited: 5,
          rewarded: 3,
          pending: 2,
          earnedUsd: 6,
          invitedBy: null,
          redeemUntil: null,
          invites: ReferralInvites(total: 3, used: 1, left: 2, unlocked: true),
        );
      await tester.pumpWidget(harness(backend, const InviteFriendsScreen()));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('inviteProgress')), findsOneWidget);
      String stat(String key) => tester
          .widgetList<Text>(
            find.descendant(
              of: find.byKey(Key(key)),
              matching: find.byType(Text),
            ),
          )
          .first
          .data!;
      expect(stat('inviteStatJoined'), '5');
      expect(stat('inviteStatQualified'), '3');
      expect(stat('inviteStatEarned'), '\$6');
      expect(stat('inviteStatLeft'), '2');
      expect(find.text('17 more friends can earn you a reward'), findsOneWidget);
      expect(find.text("2 haven't finished a first chat yet"), findsOneWidget);
      expect(find.text('2 invites left'), findsOneWidget);
    },
  );
}
