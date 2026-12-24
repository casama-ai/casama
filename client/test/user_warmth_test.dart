import 'package:casama/core/country_warmth.dart';
import 'package:casama/core/cultural_calendar.dart';
import 'package:casama/core/rhythm_greeting.dart';
import 'package:casama/core/user_warmth.dart';
import 'package:casama/features/chat/widgets/user_warmth_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('CountryWarmthCatalog', () {
    test('curates top 31 countries with proper article grammar and PPP flags', () {
      expect(CountryWarmthCatalog.codes.length, 31);

      final ph = CountryWarmthCatalog.lookup('ph')!;
      expect(ph.flag, '🇵🇭');
      expect(ph.displayNameWithArticle, 'the Philippines');
      expect(ph.pppTier, isTrue);
      expect(ph.greeting, 'Kumusta');
      expect(ph.codeSwitchOffer, contains('Taglish'));
      expect(
        ph.paywallNote(regionalPricingActive: true),
        contains('adjusted our pricing for your region'),
      );
      expect(
        ph.paywallNote(regionalPricingActive: false),
        isNot(contains('adjusted our pricing')),
      );

      final jp = CountryWarmthCatalog.lookup('JP')!;
      expect(jp.pppTier, isFalse);
      expect(jp.displayNameWithArticle, 'Japan');
      expect(
        jp.paywallNote(regionalPricingActive: true),
        isNot(contains('adjusted our pricing')),
      );

      final gb = CountryWarmthCatalog.lookup('GB')!;
      expect(gb.displayNameWithArticle, 'the UK');
      expect(gb.paywallNote(regionalPricingActive: false), contains('our UK community'));
    });

    test('returns null cleanly for unknown, XX, T1, or unmapped codes', () {
      expect(CountryWarmthCatalog.lookup(null), isNull);
      expect(CountryWarmthCatalog.lookup(''), isNull);
      expect(CountryWarmthCatalog.lookup('XX'), isNull);
      expect(CountryWarmthCatalog.lookup('T1'), isNull);
      expect(CountryWarmthCatalog.lookup('ZZ'), isNull);
      expect(CountryWarmthCatalog.lookup('USA'), isNull);
    });

    test('resolves country in priority order: storefront -> server -> locale', () {
      expect(
        CountryWarmthCatalog.resolveCountry(
          storefrontCountry: 'PH',
          serverCountry: 'US',
          localeCountry: 'JP',
        ),
        'PH',
      );
      expect(
        CountryWarmthCatalog.resolveCountry(
          storefrontCountry: 'XX',
          serverCountry: 'BR',
          localeCountry: 'JP',
        ),
        'BR',
      );
      expect(
        CountryWarmthCatalog.resolveCountry(
          storefrontCountry: null,
          serverCountry: 'T1',
          localeCountry: 'IN',
        ),
        'IN',
      );
    });

    test('localizes USD example amounts for non-USD countries', () {
      expect(
        CountryWarmthCatalog.localizeCurrencyExamples(
          'Track flights under \$200',
          countryCode: 'PH',
        ),
        'Track flights under ₱10,000',
      );
      expect(
        CountryWarmthCatalog.localizeCurrencyExamples(
          'Track flights under \$200',
          countryCode: 'JP',
        ),
        'Track flights under ¥30,000',
      );
      expect(
        CountryWarmthCatalog.localizeCurrencyExamples(
          'Track flights under \$200',
          countryCode: 'US',
        ),
        'Track flights under \$200',
      );
    });
  });

  group('rhythmGreeting & goalMirrorSubline', () {
    test('classifies all 5 day rhythm buckets accurately', () {
      expect(dayRhythmFor(DateTime(2026, 12, 24, 6)), DayRhythm.earlyMorning);
      expect(dayRhythmFor(DateTime(2026, 12, 24, 9)), DayRhythm.morning);
      expect(dayRhythmFor(DateTime(2026, 12, 24, 14)), DayRhythm.afternoon);
      expect(dayRhythmFor(DateTime(2026, 12, 24, 19)), DayRhythm.evening);
      expect(dayRhythmFor(DateTime(2026, 12, 24, 23)), DayRhythm.lateNight);
      expect(dayRhythmFor(DateTime(2026, 12, 24, 2)), DayRhythm.lateNight);
    });

    test('uses local greeting on first run when available', () {
      final ph = CountryWarmthCatalog.lookup('PH')!;
      expect(
        rhythmGreeting(
          now: DateTime(2026, 12, 24, 9),
          firstName: 'Oliver',
          country: ph,
          preferLocalGreeting: true,
        ),
        '🇵🇭 Kumusta, Oliver!',
      );
    });

    test('mirrors all 4 onboarding goals', () {
      expect(goalMirrorSubline('morning_inbox'), isNotNull);
      expect(goalMirrorSubline('web_research'), isNotNull);
      expect(goalMirrorSubline('build_automate'), isNotNull);
      expect(goalMirrorSubline('personal_assistant'), isNotNull);
      expect(goalMirrorSubline('skip'), isNull);
    });
  });

  group('culturalMomentFor', () {
    test('matches country-specific holidays and ignores non-matching countries', () {
      final phDec = culturalMomentFor(DateTime(2026, 12, 24), countryCode: 'PH');
      expect(phDec?.id, 'simbang_gabi');

      final usDec = culturalMomentFor(DateTime(2026, 12, 24), countryCode: 'US');
      expect(usDec?.id, 'holiday_season');

      final inDiwali = culturalMomentFor(DateTime(2026, 11, 8), countryCode: 'IN');
      expect(inDiwali?.id, 'diwali');
      expect(culturalMomentFor(DateTime(2026, 11, 8), countryCode: 'US'), isNull);

      final jpGw = culturalMomentFor(DateTime(2026, 5, 1), countryCode: 'JP');
      expect(jpGw?.id, 'golden_week');
    });
  });

  group('UserWarmthStore', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('triggers welcome-back only after >= 7 days away and respects 14d cooldown', () async {
      final t0 = DateTime.utc(2026, 12, 1);
      expect(await UserWarmthStore.checkAndTouchActive('u1', now: t0), isNull);

      final t3 = t0.add(const Duration(days: 3));
      expect(await UserWarmthStore.checkAndTouchActive('u1', now: t3), isNull);

      final t11 = t3.add(const Duration(days: 8));
      final wb = await UserWarmthStore.checkAndTouchActive('u1', now: t11);
      expect(wb, isNotNull);
      expect(wb!.bucket, '7_13');

      await UserWarmthStore.dismissWelcomeBack('u1', now: t11);
      final t20 = t11.add(const Duration(days: 9));
      expect(await UserWarmthStore.checkAndTouchActive('u1', now: t20), isNull);
    });

    test('unlocks value milestones at most once each', () async {
      final t0 = DateTime.utc(2026, 11, 1);
      await UserWarmthStore.checkAndTouchActive('u2', now: t0);

      final m1 = await UserWarmthStore.recordCompletedTask('u2', completedRoutines: 1, now: t0);
      expect(m1, ValueMilestoneId.firstRoutineRan);

      final m1Again = await UserWarmthStore.recordCompletedTask('u2', completedRoutines: 1, now: t0);
      expect(m1Again, isNull);

      final m5 = await UserWarmthStore.recordCompletedTask('u2', completedRoutines: 5, now: t0);
      expect(m5, ValueMilestoneId.routines5);
    });
  });

  group('User warmth widgets', () {
    testWidgets('RegionalWarmthBanner renders PH PPP copy and JP non-PPP copy', (tester) async {
      final ph = CountryWarmthCatalog.lookup('PH')!;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RegionalWarmthBanner(country: ph, regionalPricingActive: true),
          ),
        ),
      );
      expect(find.text('Built for the Philippines too'), findsOneWidget);
      expect(find.textContaining('adjusted our pricing'), findsOneWidget);

      final jp = CountryWarmthCatalog.lookup('JP')!;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RegionalWarmthBanner(country: jp, regionalPricingActive: false),
          ),
        ),
      );
      expect(find.text('Built for Japan'), findsOneWidget);
      expect(find.textContaining('adjusted our pricing'), findsNothing);
    });

    testWidgets('WelcomeBackBanner and MemorySavedChip fire callbacks', (tester) async {
      var resumed = false;
      var edited = false;
      var forgot = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                WelcomeBackBanner(
                  firstName: 'Oliver',
                  onResume: () => resumed = true,
                  onStartFresh: () {},
                  onDismiss: () {},
                ),
                MemorySavedChip(
                  about: 'person',
                  onEdit: () => edited = true,
                  onForget: () => forgot = true,
                ),
              ],
            ),
          ),
        ),
      );
      expect(find.text('Good to see you back, Oliver.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('welcomeBackResume')));
      expect(resumed, isTrue);

      await tester.tap(find.byKey(const Key('memorySavedEdit-person')));
      expect(edited, isTrue);
      await tester.tap(find.byKey(const Key('memorySavedForget-person')));
      expect(forgot, isTrue);
    });
  });
}
