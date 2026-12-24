import 'package:shared_preferences/shared_preferences.dart';

/// Value-based milestone IDs celebrated calmly without guilt streaks (USER-WARMTH-PLAN §4.1).
enum ValueMilestoneId {
  firstRoutineRan('first_routine_ran'),
  routines5('routines_5'),
  tasks10('tasks_10'),
  oneMonth('one_month');

  const ValueMilestoneId(this.id);
  final String id;

  String get title => switch (this) {
    ValueMilestoneId.firstRoutineRan => 'Your first routine ran while you were away',
    ValueMilestoneId.routines5 => '5 routines completed in the background',
    ValueMilestoneId.tasks10 => '10 things knocked out together',
    ValueMilestoneId.oneMonth => 'One month with Casama',
  };

  String get body => switch (this) {
    ValueMilestoneId.firstRoutineRan =>
      'Casama worked quietly in the background so you came back to answers, not chores.',
    ValueMilestoneId.routines5 =>
      'Your routines have run 5 times — quietly saving you time without you lifting a finger.',
    ValueMilestoneId.tasks10 =>
      'You\'ve knocked out 10 tasks together. Here\'s to many more calm days.',
    ValueMilestoneId.oneMonth =>
      'Thanks for letting Casama be part of your day for a whole month.',
  };
}

/// Welcome-back eligibility result when a returning user opens chat after >= 7 days away.
class WelcomeBackState {
  const WelcomeBackState({required this.daysAway, required this.bucket});

  final int daysAway;

  /// PII-free analytics bucket: `7_13`, `14_29`, or `30_plus`.
  final String bucket;
}

/// Persisted lightweight warmth state (welcome-back gap, cultural greeting dismissals,
/// language offer dismissals, and once-per-user value milestones).
abstract final class UserWarmthStore {
  static const int welcomeBackMinDays = 7;
  static const int welcomeBackCooldownDays = 14;

  static String _scope(String? userId) =>
      (userId == null || userId.isEmpty) ? 'anon' : userId;

  static String _lastActiveKey(String? u) => 'warmth_last_active_${_scope(u)}';
  static String _welcomeBackDismissedKey(String? u) => 'warmth_wb_dismissed_${_scope(u)}';
  static String _langOfferDismissedKey(String? u) => 'warmth_lang_offer_${_scope(u)}';
  static String _culturalDismissedKey(String? u, String id, int year) =>
      'warmth_cultural_${_scope(u)}_${id}_$year';
  static String _milestoneShownKey(String? u, ValueMilestoneId m) =>
      'warmth_milestone_${_scope(u)}_${m.id}';
  static String _taskCountKey(String? u) => 'warmth_task_count_${_scope(u)}';
  static String _firstSeenKey(String? u) => 'warmth_first_seen_${_scope(u)}';

  /// Bucketizes [daysAway] for analytics (`7_13`, `14_29`, `30_plus`).
  static String daysAwayBucket(int daysAway) {
    if (daysAway >= 30) return '30_plus';
    if (daysAway >= 14) return '14_29';
    return '7_13';
  }

  /// Checks whether this user qualifies for the warm welcome-back banner, then refreshes
  /// `last_active_at`. Never triggers on first run (when no previous timestamp exists).
  static Future<WelcomeBackState?> checkAndTouchActive(
    String? userId, {
    DateTime? now,
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    final t = (now ?? DateTime.now()).toUtc();
    final lastMs = p.getInt(_lastActiveKey(userId));
    final dismissedMs = p.getInt(_welcomeBackDismissedKey(userId));

    if (p.getInt(_firstSeenKey(userId)) == null) {
      await p.setInt(_firstSeenKey(userId), t.millisecondsSinceEpoch);
    }
    await p.setInt(_lastActiveKey(userId), t.millisecondsSinceEpoch);

    if (lastMs == null) return null;
    final daysAway = t.difference(DateTime.fromMillisecondsSinceEpoch(lastMs, isUtc: true)).inDays;
    if (daysAway < welcomeBackMinDays) return null;

    if (dismissedMs != null) {
      final sinceDismiss = t
          .difference(DateTime.fromMillisecondsSinceEpoch(dismissedMs, isUtc: true))
          .inDays;
      if (sinceDismiss < welcomeBackCooldownDays) return null;
    }

    return WelcomeBackState(daysAway: daysAway, bucket: daysAwayBucket(daysAway));
  }

  static Future<void> dismissWelcomeBack(
    String? userId, {
    DateTime? now,
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    final t = (now ?? DateTime.now()).toUtc();
    await p.setInt(_welcomeBackDismissedKey(userId), t.millisecondsSinceEpoch);
  }

  static Future<bool> isLanguageOfferDismissed(
    String? userId, {
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    return p.getBool(_langOfferDismissedKey(userId)) ?? false;
  }

  static Future<void> dismissLanguageOffer(
    String? userId, {
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    await p.setBool(_langOfferDismissedKey(userId), true);
  }

  static Future<bool> isCulturalGreetingDismissed(
    String? userId,
    String holidayId,
    int year, {
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    return p.getBool(_culturalDismissedKey(userId, holidayId, year)) ?? false;
  }

  static Future<void> dismissCulturalGreeting(
    String? userId,
    String holidayId,
    int year, {
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    await p.setBool(_culturalDismissedKey(userId, holidayId, year), true);
  }

  /// Increments the completed-task counter and returns a newly unlocked [ValueMilestoneId]
  /// if one was just crossed (at most once per milestone per user).
  static Future<ValueMilestoneId?> recordCompletedTask(
    String? userId, {
    int completedRoutines = 0,
    DateTime? now,
    SharedPreferences? prefs,
  }) async {
    final p = prefs ?? await SharedPreferences.getInstance();
    final t = (now ?? DateTime.now()).toUtc();
    final nextTasks = (p.getInt(_taskCountKey(userId)) ?? 0) + 1;
    await p.setInt(_taskCountKey(userId), nextTasks);

    final firstSeenMs = p.getInt(_firstSeenKey(userId));
    final daysSinceFirst = firstSeenMs == null
        ? 0
        : t.difference(DateTime.fromMillisecondsSinceEpoch(firstSeenMs, isUtc: true)).inDays;

    ValueMilestoneId? candidate;
    if (completedRoutines >= 5 && !(p.getBool(_milestoneShownKey(userId, ValueMilestoneId.routines5)) ?? false)) {
      candidate = ValueMilestoneId.routines5;
    } else if (completedRoutines >= 1 && !(p.getBool(_milestoneShownKey(userId, ValueMilestoneId.firstRoutineRan)) ?? false)) {
      candidate = ValueMilestoneId.firstRoutineRan;
    } else if (nextTasks >= 10 && !(p.getBool(_milestoneShownKey(userId, ValueMilestoneId.tasks10)) ?? false)) {
      candidate = ValueMilestoneId.tasks10;
    } else if (daysSinceFirst >= 30 && !(p.getBool(_milestoneShownKey(userId, ValueMilestoneId.oneMonth)) ?? false)) {
      candidate = ValueMilestoneId.oneMonth;
    }

    if (candidate != null) {
      await p.setBool(_milestoneShownKey(userId, candidate), true);
    }
    return candidate;
  }
}
