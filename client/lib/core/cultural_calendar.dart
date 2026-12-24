import 'country_warmth.dart';

/// A curated cultural or seasonal moment matched by date and country (USER-WARMTH-PLAN §3.4).
class CulturalMoment {
  const CulturalMoment({
    required this.id,
    required this.emoji,
    required this.greeting,
  });

  /// Stable identifier for analytics and once-per-year dismissal (e.g. `simbang_gabi`, `diwali`).
  final String id;

  /// Subtle celebratory emoji shown next to the greeting.
  final String emoji;

  /// One-line warm greeting.
  final String greeting;
}

class _HolidayRule {
  const _HolidayRule({
    required this.id,
    required this.emoji,
    required this.greeting,
    required this.countries,
    required this.windows,
  });

  final String id;
  final String emoji;
  final String greeting;
  /// Empty set means global (any country).
  final Set<String> countries;
  /// Inclusive `(year, startMonth, startDay, endMonth, endDay)` windows; year 0 = every year.
  final List<(int, int, int, int, int)> windows;

  bool matches(DateTime d, String? countryCode) {
    if (countries.isNotEmpty && (countryCode == null || !countries.contains(countryCode))) {
      return false;
    }
    for (final (y, sm, sd, em, ed) in windows) {
      if (y != 0 && y != d.year) continue;
      final start = DateTime(d.year, sm, sd);
      final end = DateTime(d.year, em, ed, 23, 59, 59);
      if (!d.isBefore(start) && !d.isAfter(end)) return true;
    }
    return false;
  }
}

const List<_HolidayRule> _rules = [
  _HolidayRule(
    id: 'new_year',
    emoji: '✨',
    greeting: 'Happy New Year — wishing you a calm, focused year ahead.',
    countries: {},
    windows: [(0, 1, 1, 1, 2)],
  ),
  _HolidayRule(
    id: 'lunar_new_year',
    emoji: '🧧',
    greeting: 'Happy Lunar New Year — wishing you health and good fortune.',
    countries: {'SG', 'MY', 'VN', 'KR', 'PH', 'ID', 'TH'},
    windows: [
      (2026, 2, 16, 2, 19),
      (2027, 2, 5, 2, 8),
      (2028, 1, 25, 1, 28),
    ],
  ),
  _HolidayRule(
    id: 'carnaval',
    emoji: '🎉',
    greeting: 'Feliz Carnaval — hope you get some joy and rest this week.',
    countries: {'BR'},
    windows: [
      (2026, 2, 14, 2, 17),
      (2027, 2, 6, 2, 9),
    ],
  ),
  _HolidayRule(
    id: 'eid_al_fitr',
    emoji: '🌙',
    greeting: 'Eid Mubarak — wishing you peace and joy with the people you love.',
    countries: {'ID', 'MY', 'TR', 'EG', 'PK', 'BD', 'NG', 'IN', 'SG'},
    windows: [
      (2026, 3, 19, 3, 21),
      (2027, 3, 9, 3, 11),
    ],
  ),
  _HolidayRule(
    id: 'songkran',
    emoji: '💦',
    greeting: 'Sawasdee Pee Mai — wishing you a refreshing Songkran!',
    countries: {'TH'},
    windows: [(0, 4, 13, 4, 15)],
  ),
  _HolidayRule(
    id: 'golden_week',
    emoji: '🌿',
    greeting: 'Happy Golden Week — hope you get a great break.',
    countries: {'JP'},
    windows: [(0, 4, 29, 5, 5)],
  ),
  _HolidayRule(
    id: 'eid_al_adha',
    emoji: '🌙',
    greeting: 'Eid Mubarak — wishing you a peaceful and joyful celebration.',
    countries: {'ID', 'MY', 'TR', 'EG', 'PK', 'BD', 'NG', 'IN', 'SG'},
    windows: [
      (2026, 5, 26, 5, 28),
      (2027, 5, 16, 5, 18),
    ],
  ),
  _HolidayRule(
    id: 'chuseok',
    emoji: '🌕',
    greeting: 'Happy Chuseok — wishing you a warm holiday with family.',
    countries: {'KR'},
    windows: [
      (2026, 9, 24, 9, 26),
      (2027, 9, 14, 9, 16),
    ],
  ),
  _HolidayRule(
    id: 'diwali',
    emoji: '🪔',
    greeting: 'Happy Diwali — wishing you light, warmth, and a bright year ahead.',
    countries: {'IN', 'SG', 'MY'},
    windows: [
      (2026, 11, 7, 11, 9),
      (2027, 10, 28, 10, 30),
    ],
  ),
  _HolidayRule(
    id: 'dia_de_muertos',
    emoji: '🌼',
    greeting: 'Warm wishes for Día de Muertos.',
    countries: {'MX'},
    windows: [(0, 11, 1, 11, 2)],
  ),
  _HolidayRule(
    id: 'simbang_gabi',
    emoji: '⭐',
    greeting: 'Maligayang Pasko — wishing you a warm holiday season in the Philippines!',
    countries: {'PH'},
    windows: [(0, 12, 16, 12, 26)],
  ),
  _HolidayRule(
    id: 'holiday_season',
    emoji: '✨',
    greeting: 'Warm holiday wishes — hope you get a peaceful break.',
    countries: {'US', 'GB', 'CA', 'AU', 'DE', 'FR', 'ES', 'IT', 'NL', 'PT', 'BR', 'MX', 'CO', 'AR', 'PL', 'ZA', 'UA'},
    windows: [(0, 12, 24, 12, 26)],
  ),
];

/// Returns the first matching [CulturalMoment] for [localDate] and [countryCode], or null.
CulturalMoment? culturalMomentFor(DateTime localDate, {String? countryCode}) {
  final normalized = CountryWarmthCatalog.normalizeCode(countryCode);
  for (final rule in _rules) {
    if (rule.matches(localDate, normalized)) {
      return CulturalMoment(
        id: rule.id,
        emoji: rule.emoji,
        greeting: rule.greeting,
      );
    }
  }
  return null;
}
