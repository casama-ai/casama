import 'package:casama/core/client_tuning.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => ClientTuning.applyRemote(null));

  test('ClientTuning.applyRemote applies clamped server values and resets on null', () {
    expect(ClientTuning.hasRemote, isFalse);
    expect(ClientTuning.maxFileBytes, 25 * 1024 * 1024);
    expect(ClientTuning.maxGroupBots, 10);

    ClientTuning.applyRemote(
      PublicConfigClientTuning(
        maxFileBytes: 50 * 1024 * 1024,
        packMaxBytes: 20 * 1024 * 1024,
        maxGroupBots: 25,
        glanceGapSeconds: 30,
        cloudModelsRefreshSeconds: 600,
        reviewMinDays: 3,
        reviewGapDays: 60,
        payFeedbackMinDays: 4,
        inviteMinReplies: 5,
        inviteGapDays: 14,
        starMinDays: 10,
        starMinReplies: 25,
        starGapDays: 10,
        testimonialMinDays: 7,
        testimonialMinReplies: 20,
        testimonialGapDays: 60,
      ),
    );

    expect(ClientTuning.hasRemote, isTrue);
    expect(ClientTuning.maxFileBytes, 50 * 1024 * 1024);
    expect(ClientTuning.packMaxBytes, 20 * 1024 * 1024);
    expect(ClientTuning.maxGroupBots, 25);
    expect(ClientTuning.glanceGap, const Duration(seconds: 30));
    expect(ClientTuning.cloudModelsRefresh, const Duration(seconds: 600));
    expect(ClientTuning.reviewMinDays, 3);
    expect(ClientTuning.payFeedbackMinDays, 4);
    expect(ClientTuning.inviteMinReplies, 5);
    expect(ClientTuning.starMinReplies, 25);
    expect(ClientTuning.testimonialGapDays, 60);

    ClientTuning.applyRemote(null);
    expect(ClientTuning.hasRemote, isFalse);
    expect(ClientTuning.maxFileBytes, 25 * 1024 * 1024);
    expect(ClientTuning.maxGroupBots, 10);
  });
}
