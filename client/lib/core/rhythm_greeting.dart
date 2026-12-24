import 'country_warmth.dart';

/// Local-clock time-of-day buckets for subtle, human greetings (USER-WARMTH-PLAN §3.2).
enum DayRhythm {
  earlyMorning,
  morning,
  afternoon,
  evening,
  lateNight,
}

/// Classifies [localTime] into a [DayRhythm] bucket.
DayRhythm dayRhythmFor(DateTime localTime) {
  final h = localTime.hour;
  if (h >= 5 && h < 8) return DayRhythm.earlyMorning;
  if (h >= 8 && h < 12) return DayRhythm.morning;
  if (h >= 12 && h < 17) return DayRhythm.afternoon;
  if (h >= 17 && h < 22) return DayRhythm.evening;
  return DayRhythm.lateNight;
}

/// Returns a warm, single-line greeting combining local time-of-day, optional first name,
/// and optional country greeting on first run.
String rhythmGreeting({
  required DateTime now,
  String? firstName,
  CountryWarmth? country,
  bool preferLocalGreeting = false,
}) {
  final name = firstName?.trim();
  final hasName = name != null && name.isNotEmpty;

  if (preferLocalGreeting && country != null && country.greeting != 'Hey') {
    return hasName
        ? '${country.flag} ${country.greeting}, $name!'
        : '${country.flag} ${country.greeting}!';
  }

  return switch (dayRhythmFor(now)) {
    DayRhythm.earlyMorning =>
      hasName ? 'Early start, $name — quick plan for the day?' : 'Early start — quick plan for the day?',
    DayRhythm.morning =>
      hasName ? 'Good morning, $name' : 'Good morning',
    DayRhythm.afternoon =>
      hasName ? 'Good afternoon, $name' : 'Good afternoon',
    DayRhythm.evening =>
      hasName ? 'Good evening, $name' : 'Good evening',
    DayRhythm.lateNight =>
      hasName
          ? 'Still up, $name? Let\'s keep this quick.'
          : 'Still up? Let\'s keep this quick.',
  };
}

/// Mirrors the onboarding goal the person just chose in the empty chat subline
/// (USER-WARMTH-PLAN §3.1). Returns null when no goal was selected.
String? goalMirrorSubline(String? goalId) => switch (goalId) {
  'morning_inbox' =>
    'Ready to clear your morning? Pick one below or tell me what\'s on your plate.',
  'web_research' =>
    'Ready to dig in? Drop a link, topic, or price to watch below.',
  'build_automate' =>
    'Ready to build? Tell me what you want to ship or automate first.',
  'personal_assistant' =>
    'I\'ve got your back — dump whatever is on your mind and we\'ll sort it out.',
  _ => null,
};
