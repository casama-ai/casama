import 'dart:ui' show PlatformDispatcher;

/// Curated country-level warmth metadata for Casama's top 31 markets
/// (docs/USER-WARMTH-PLAN.md §2.2, D1/D2).
///
/// Every entry uses hand-checked article grammar ("the Philippines", "the UK", "Japan")
/// and truthful PPP vs. non-PPP framing so store paywalls stay compliant.
class CountryWarmth {
  const CountryWarmth({
    required this.code,
    required this.flag,
    required this.displayName,
    required this.displayNameWithArticle,
    required this.currencySymbol,
    required this.currencyScale,
    required this.greeting,
    required this.pppTier,
    this.codeSwitchOffer,
    this.communityLabel,
  });

  /// ISO 3166-1 alpha-2 uppercase country code (e.g. `PH`, `JP`, `BR`).
  final String code;

  /// Flag emoji for visual warmth (e.g. `🇵🇭`).
  final String flag;

  /// Short country name (e.g. `Philippines`, `United Kingdom`).
  final String displayName;

  /// Country name with natural English article (e.g. `the Philippines`, `the UK`, `Japan`).
  final String displayNameWithArticle;

  /// Narrow currency symbol for localized starter examples (e.g. `₱`, `₹`, `R$`, `¥`, `$`).
  final String currencySymbol;

  /// Approximate multiplier from USD for everyday example amounts (e.g. 55 for PHP).
  final int currencyScale;

  /// Warm, natural local greeting word (e.g. `Kumusta`, `Olá`, `Halo`).
  final String greeting;

  /// True for PPP-adjusted markets where regional pricing copy applies when local prices are active.
  final bool pppTier;

  /// Optional natural code-switching / bilingual hint offered on first chat.
  final String? codeSwitchOffer;

  /// Optional community phrasing for non-PPP countries (e.g. `our UK community`).
  final String? communityLabel;

  /// Headline for the paywall regional warmth banner.
  String get paywallBadge => pppTier
      ? 'Built for $displayNameWithArticle too'
      : 'Built for $displayNameWithArticle';

  /// Body copy for the paywall regional warmth banner.
  ///
  /// Only mentions adjusted regional pricing when both [pppTier] and [regionalPricingActive]
  /// are true, preventing inaccurate discount claims on storefronts billed at standard tiers.
  String paywallNote({required bool regionalPricingActive}) {
    if (pppTier && regionalPricingActive) {
      return 'We truly love $displayNameWithArticle and want you to experience the best of Casama, '
          'so we\'ve adjusted our pricing for your region.';
    }
    if (communityLabel != null) {
      return 'We truly love $communityLabel and want you to experience the best of Casama, '
          'crafted around your day and local currency.';
    }
    return 'We truly love $displayNameWithArticle and want you to experience the best of Casama, '
        'crafted for your language, time zone, and local currency.';
  }

  /// Short social-proof subtitle near paywall testimonials.
  String get socialProofLine =>
      'Loved in $displayNameWithArticle and 100+ countries';

  /// Optional founder post-purchase note tailored to the user's country.
  String get founderThankYouLine =>
      'Thank you for backing Casama from $displayNameWithArticle — every subscription directly '
      'helps our small team build this for you. Hit support anytime; I read every note.';
}

/// Curated catalog of Casama's top 31 countries (18 PPP + 13 non-PPP).
abstract final class CountryWarmthCatalog {
  static const Map<String, CountryWarmth> _entries = {
    // --- PPP-adjusted markets (18) ---
    'PH': CountryWarmth(
      code: 'PH',
      flag: '🇵🇭',
      displayName: 'Philippines',
      displayNameWithArticle: 'the Philippines',
      currencySymbol: '₱',
      currencyScale: 55,
      greeting: 'Kumusta',
      pppTier: true,
      codeSwitchOffer: 'English, Tagalog, or Taglish',
    ),
    'ID': CountryWarmth(
      code: 'ID',
      flag: '🇮🇩',
      displayName: 'Indonesia',
      displayNameWithArticle: 'Indonesia',
      currencySymbol: 'Rp',
      currencyScale: 15000,
      greeting: 'Halo',
      pppTier: true,
      codeSwitchOffer: 'English or Bahasa Indonesia',
    ),
    'IN': CountryWarmth(
      code: 'IN',
      flag: '🇮🇳',
      displayName: 'India',
      displayNameWithArticle: 'India',
      currencySymbol: '₹',
      currencyScale: 85,
      greeting: 'Namaste',
      pppTier: true,
      codeSwitchOffer: 'English, Hindi, or Hinglish',
    ),
    'BR': CountryWarmth(
      code: 'BR',
      flag: '🇧🇷',
      displayName: 'Brazil',
      displayNameWithArticle: 'Brazil',
      currencySymbol: 'R\$',
      currencyScale: 5,
      greeting: 'Olá',
      pppTier: true,
      codeSwitchOffer: 'Portuguese or English',
    ),
    'MX': CountryWarmth(
      code: 'MX',
      flag: '🇲🇽',
      displayName: 'Mexico',
      displayNameWithArticle: 'Mexico',
      currencySymbol: 'MX\$',
      currencyScale: 18,
      greeting: 'Hola',
      pppTier: true,
      codeSwitchOffer: 'Spanish or English',
    ),
    'VN': CountryWarmth(
      code: 'VN',
      flag: '🇻🇳',
      displayName: 'Vietnam',
      displayNameWithArticle: 'Vietnam',
      currencySymbol: '₫',
      currencyScale: 25000,
      greeting: 'Xin chào',
      pppTier: true,
      codeSwitchOffer: 'Vietnamese or English',
    ),
    'TH': CountryWarmth(
      code: 'TH',
      flag: '🇹🇭',
      displayName: 'Thailand',
      displayNameWithArticle: 'Thailand',
      currencySymbol: '฿',
      currencyScale: 35,
      greeting: 'Sawasdee',
      pppTier: true,
      codeSwitchOffer: 'Thai or English',
    ),
    'MY': CountryWarmth(
      code: 'MY',
      flag: '🇲🇾',
      displayName: 'Malaysia',
      displayNameWithArticle: 'Malaysia',
      currencySymbol: 'RM',
      currencyScale: 4,
      greeting: 'Hai',
      pppTier: true,
      codeSwitchOffer: 'English, Bahasa Melayu, or Manglish',
    ),
    'TR': CountryWarmth(
      code: 'TR',
      flag: '🇹🇷',
      displayName: 'Türkiye',
      displayNameWithArticle: 'Türkiye',
      currencySymbol: '₺',
      currencyScale: 35,
      greeting: 'Merhaba',
      pppTier: true,
      codeSwitchOffer: 'Turkish or English',
    ),
    'PL': CountryWarmth(
      code: 'PL',
      flag: '🇵🇱',
      displayName: 'Poland',
      displayNameWithArticle: 'Poland',
      currencySymbol: 'zł',
      currencyScale: 4,
      greeting: 'Cześć',
      pppTier: true,
      codeSwitchOffer: 'Polish or English',
    ),
    'CO': CountryWarmth(
      code: 'CO',
      flag: '🇨🇴',
      displayName: 'Colombia',
      displayNameWithArticle: 'Colombia',
      currencySymbol: 'COP ',
      currencyScale: 4000,
      greeting: 'Hola',
      pppTier: true,
      codeSwitchOffer: 'Spanish or English',
    ),
    'AR': CountryWarmth(
      code: 'AR',
      flag: '🇦🇷',
      displayName: 'Argentina',
      displayNameWithArticle: 'Argentina',
      currencySymbol: 'ARS ',
      currencyScale: 1000,
      greeting: 'Hola',
      pppTier: true,
      codeSwitchOffer: 'Spanish or English',
    ),
    'NG': CountryWarmth(
      code: 'NG',
      flag: '🇳🇬',
      displayName: 'Nigeria',
      displayNameWithArticle: 'Nigeria',
      currencySymbol: '₦',
      currencyScale: 1500,
      greeting: 'How far',
      pppTier: true,
      codeSwitchOffer: 'English or Nigerian Pidgin',
    ),
    'ZA': CountryWarmth(
      code: 'ZA',
      flag: '🇿🇦',
      displayName: 'South Africa',
      displayNameWithArticle: 'South Africa',
      currencySymbol: 'R',
      currencyScale: 18,
      greeting: 'Howzit',
      pppTier: true,
    ),
    'EG': CountryWarmth(
      code: 'EG',
      flag: '🇪🇬',
      displayName: 'Egypt',
      displayNameWithArticle: 'Egypt',
      currencySymbol: 'E£',
      currencyScale: 50,
      greeting: 'Ahlan',
      pppTier: true,
      codeSwitchOffer: 'Arabic or English',
    ),
    'PK': CountryWarmth(
      code: 'PK',
      flag: '🇵🇰',
      displayName: 'Pakistan',
      displayNameWithArticle: 'Pakistan',
      currencySymbol: 'Rs',
      currencyScale: 280,
      greeting: 'Assalam-o-Alaikum',
      pppTier: true,
      codeSwitchOffer: 'English, Urdu, or Roman Urdu',
    ),
    'BD': CountryWarmth(
      code: 'BD',
      flag: '🇧🇩',
      displayName: 'Bangladesh',
      displayNameWithArticle: 'Bangladesh',
      currencySymbol: '৳',
      currencyScale: 120,
      greeting: 'Hello',
      pppTier: true,
      codeSwitchOffer: 'English or Bengali',
    ),
    'UA': CountryWarmth(
      code: 'UA',
      flag: '🇺🇦',
      displayName: 'Ukraine',
      displayNameWithArticle: 'Ukraine',
      currencySymbol: '₴',
      currencyScale: 40,
      greeting: 'Pryvit',
      pppTier: true,
      codeSwitchOffer: 'Ukrainian or English',
    ),

    // --- Non-PPP top markets (13) ---
    'US': CountryWarmth(
      code: 'US',
      flag: '🇺🇸',
      displayName: 'United States',
      displayNameWithArticle: 'the US',
      currencySymbol: '\$',
      currencyScale: 1,
      greeting: 'Hey',
      pppTier: false,
      communityLabel: 'our US community',
    ),
    'GB': CountryWarmth(
      code: 'GB',
      flag: '🇬🇧',
      displayName: 'United Kingdom',
      displayNameWithArticle: 'the UK',
      currencySymbol: '£',
      currencyScale: 1,
      greeting: 'Hey',
      pppTier: false,
      communityLabel: 'our UK community',
    ),
    'CA': CountryWarmth(
      code: 'CA',
      flag: '🇨🇦',
      displayName: 'Canada',
      displayNameWithArticle: 'Canada',
      currencySymbol: 'CA\$',
      currencyScale: 1,
      greeting: 'Hey',
      pppTier: false,
      communityLabel: 'our Canadian community',
    ),
    'AU': CountryWarmth(
      code: 'AU',
      flag: '🇦🇺',
      displayName: 'Australia',
      displayNameWithArticle: 'Australia',
      currencySymbol: 'A\$',
      currencyScale: 2,
      greeting: 'G\'day',
      pppTier: false,
      communityLabel: 'our Australian community',
    ),
    'DE': CountryWarmth(
      code: 'DE',
      flag: '🇩🇪',
      displayName: 'Germany',
      displayNameWithArticle: 'Germany',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Hallo',
      pppTier: false,
      codeSwitchOffer: 'German or English',
    ),
    'FR': CountryWarmth(
      code: 'FR',
      flag: '🇫🇷',
      displayName: 'France',
      displayNameWithArticle: 'France',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Bonjour',
      pppTier: false,
      codeSwitchOffer: 'French or English',
    ),
    'ES': CountryWarmth(
      code: 'ES',
      flag: '🇪🇸',
      displayName: 'Spain',
      displayNameWithArticle: 'Spain',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Hola',
      pppTier: false,
      codeSwitchOffer: 'Spanish or English',
    ),
    'IT': CountryWarmth(
      code: 'IT',
      flag: '🇮🇹',
      displayName: 'Italy',
      displayNameWithArticle: 'Italy',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Ciao',
      pppTier: false,
      codeSwitchOffer: 'Italian or English',
    ),
    'NL': CountryWarmth(
      code: 'NL',
      flag: '🇳🇱',
      displayName: 'Netherlands',
      displayNameWithArticle: 'the Netherlands',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Hoi',
      pppTier: false,
      codeSwitchOffer: 'Dutch or English',
    ),
    'PT': CountryWarmth(
      code: 'PT',
      flag: '🇵🇹',
      displayName: 'Portugal',
      displayNameWithArticle: 'Portugal',
      currencySymbol: '€',
      currencyScale: 1,
      greeting: 'Olá',
      pppTier: false,
      codeSwitchOffer: 'Portuguese or English',
    ),
    'JP': CountryWarmth(
      code: 'JP',
      flag: '🇯🇵',
      displayName: 'Japan',
      displayNameWithArticle: 'Japan',
      currencySymbol: '¥',
      currencyScale: 150,
      greeting: 'Konnichiwa',
      pppTier: false,
      codeSwitchOffer: 'Japanese or English',
    ),
    'KR': CountryWarmth(
      code: 'KR',
      flag: '🇰🇷',
      displayName: 'South Korea',
      displayNameWithArticle: 'South Korea',
      currencySymbol: '₩',
      currencyScale: 1400,
      greeting: 'Annyeonghaseyo',
      pppTier: false,
      codeSwitchOffer: 'Korean or English',
    ),
    'SG': CountryWarmth(
      code: 'SG',
      flag: '🇸🇬',
      displayName: 'Singapore',
      displayNameWithArticle: 'Singapore',
      currencySymbol: 'S\$',
      currencyScale: 1,
      greeting: 'Hey',
      pppTier: false,
      codeSwitchOffer: 'English or Singlish',
    ),
  };

  /// All curated ISO-2 country codes in the catalog.
  static Iterable<String> get codes => _entries.keys;

  /// Normalizes an ISO-2 country code; returns null for unknown, Tor (`T1`), or `XX`.
  static String? normalizeCode(String? raw) {
    if (raw == null) return null;
    final clean = raw.trim().toUpperCase();
    if (clean.length != 2 || clean == 'XX' || clean == 'T1') return null;
    for (final unit in clean.codeUnits) {
      if (unit < 65 || unit > 90) return null;
    }
    return clean;
  }

  /// Looks up curated warmth metadata by ISO-2 code; null for unmapped or unknown codes.
  static CountryWarmth? lookup(String? rawCode) {
    final code = normalizeCode(rawCode);
    return code == null ? null : _entries[code];
  }

  /// Resolves the best available ISO-2 country code using the priority order in
  /// USER-WARMTH-PLAN §2.1: storefront (mobile billing) -> server `CF-IPCountry` -> device locale.
  static String? resolveCountry({
    String? storefrontCountry,
    String? serverCountry,
    String? localeCountry,
  }) {
    return normalizeCode(storefrontCountry) ??
        normalizeCode(serverCountry) ??
        normalizeCode(localeCountry ?? PlatformDispatcher.instance.locale.countryCode);
  }

  static final _usdAmountPattern = RegExp(r'\$(\d+(?:,\d{3})*)');

  /// Adapts simple USD example amounts in starter prompts (e.g. `$200`) to a round local
  /// equivalent for the user's country (e.g. `₱11,000` for PH, `¥30,000` for JP).
  static String localizeCurrencyExamples(String text, {String? countryCode}) {
    final entry = lookup(countryCode);
    if (entry == null || entry.currencySymbol == '\$') return text;
    return text.replaceAllMapped(_usdAmountPattern, (match) {
      final rawDigits = match.group(1)?.replaceAll(',', '');
      final usd = int.tryParse(rawDigits ?? '');
      if (usd == null) return match.group(0)!;
      final scaled = _roundNice(usd * entry.currencyScale);
      return '${entry.currencySymbol}${_withCommas(scaled)}';
    });
  }

  static int _roundNice(int value) {
    if (value >= 100000) return ((value + 25000) ~/ 50000) * 50000;
    if (value >= 10000) return ((value + 2500) ~/ 5000) * 5000;
    if (value >= 1000) return ((value + 250) ~/ 500) * 500;
    if (value >= 100) return ((value + 25) ~/ 50) * 50;
    return value;
  }

  static String _withCommas(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
