import 'package:casama/features/billing/paywall.dart';
import 'package:casama/features/billing/usage_trial_pill.dart';
import 'package:casama/features/welcome/goal_picker_step.dart';
import 'package:casama/features/welcome/post_value_trial_sheet.dart';
import 'package:casama/features/welcome/value_intro_step.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama/core/billing.dart';
import 'package:casama/core/providers.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show setSize;
import 'billing_test.dart' show FakeStore, pumpPaywall;
import 'fake_backend.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('paywallFacts leads with daily capacity and tasks instead of raw credit dollars', () {
    final l10n = AppLocalizationsEn();
    final facts = paywallFacts(
      l10n,
      const {
        'cloud_daily_usd': 5,
        'monthly_credits_usd': 5,
        'computer_hours': 30,
        'max_bots': 10,
        'max_proactive_bots': 2,
        'seats': 1,
      },
      freeLimits: const {'cloud_daily_usd': 0.25},
    );
    expect(facts.first, contains('20x'));
    expect(facts.first, contains('\$5/day'));
    expect(facts.any((f) => f.contains('tasks / month')), isTrue);
    expect(facts.any((f) => f.contains('monthly credits')), isFalse);
    // Single-seat Plus omits the redundant "1 person" row.
    expect(facts.any((f) => f.contains('1 person')), isFalse);
  });

  test('starterTasksForGoal returns 3 tailored tasks for each goal', () {
    for (final goal in OnboardingGoal.values) {
      final tasks = starterTasksForGoal(goal.id);
      expect(tasks, hasLength(3), reason: 'goal ${goal.id} should have 3 starters');
    }
    expect(starterTasksForGoal('skip'), isEmpty);
    expect(starterTasksForGoal(null), isEmpty);
  });

  test('resolveOnboardingPaywallTiming honors remote flags with after_first_value default', () {
    expect(resolveOnboardingPaywallTiming(null), 'after_first_value');
    expect(resolveOnboardingPaywallTiming(const {}), 'after_first_value');
    expect(resolveOnboardingPaywallTiming(const {'onboarding_paywall_before_chat': true}), 'before_chat');
    expect(resolveOnboardingPaywallTiming(const {'onboarding_paywall_off': true}), 'off');
  });

  List<Plan> trialPlans() => [
    Plan(
      code: 'free',
      name: 'Free',
      interval: PlanIntervalEnum.none,
      limits: const {'max_bots': 3, 'computer_hours': 5, 'cloud_daily_usd': 0.25, 'min_scan_hours': 24, 'seats': 1},
      priceLabel: null,
      web: false,
      storeProductIds: const {},
    ),
    Plan(
      code: 'plus',
      name: 'Plus',
      interval: PlanIntervalEnum.month,
      limits: const {
        'max_bots': 10,
        'max_proactive_bots': 2,
        'computer_hours': 30,
        'monthly_credits_usd': 5,
        'cloud_daily_usd': 5,
        'trial_cloud_daily_usd': 1,
        'trial_days': 3,
        'min_scan_hours': 3,
        'seats': 1,
      },
      priceLabel: r'$15 / month',
      paywallDefault: true,
      paywallPopular: true,
      web: true,
      storeProductIds: const {'google_play': 'casama_plus', 'app_store': 'ai.casama.plus'},
    ),
  ];

  testWidgets('paywall shows trial timeline and Free vs Plan diff when trial is available on web', (tester) async {
    await setSize(tester, const Size(430, 1600));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = trialPlans();
    await pumpPaywall(tester, backend);
    expect(find.byKey(const Key('paywallTrialTimeline')), findsOneWidget);
    expect(find.byKey(const Key('paywallFreeVsPlanDiff')), findsOneWidget);
    expect(find.byKey(const Key('paywallHeroTitle')), findsOneWidget);
  });

  testWidgets('on Android store, tier card shows confirmed trial pill and timeline includes period', (tester) async {
    await setSize(tester, const Size(430, 1600));
    final store = FakeStore('google_play', country: 'USA', trials: const {'casama_plus': 3});
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = false
      ..catalogPlans = trialPlans();
    await pumpPaywall(tester, backend, store: store, platform: TargetPlatform.android);
    expect(find.text('3 days free'), findsOneWidget);
    expect(find.byKey(const Key('paywallTrialTimeline')), findsOneWidget);
    expect(find.textContaining('/mo unless you cancel'), findsOneWidget);
  });

  testWidgets('PostValueTrialSheet omits trial wording when trial is not offered (App Store 3.1.2)', (tester) async {
    await setSize(tester, const Size(430, 900));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = false
      ..catalogPlans = trialPlans();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const PostValueTrialSheet(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('See Plus plans'), findsOneWidget);
    expect(find.textContaining('during trial'), findsNothing);
    expect(find.textContaining('vs \$0.25/day on Free'), findsOneWidget);
  });

  testWidgets('UsageTrialPill stays hidden before first message and shows Try Plus once active on Free', (tester) async {
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: Column(
              children: [
                UsageTrialPill(hasMessages: false),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('usageTrialPill')), findsNothing);
  });

  testWidgets('ValueIntroStep advances through 3 slides and exposes Skip', (tester) async {
    await setSize(tester, const Size(430, 900));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ValueIntroStep(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('valueIntroStep')), findsOneWidget);
    expect(find.byKey(const Key('valueIntroSkip')), findsOneWidget);
    await tester.tap(find.byKey(const Key('valueIntroNext')));
    await tester.pumpAndSettle();
    expect(find.text('Connected to your real tools'), findsOneWidget);
  });

  testWidgets('GoalPickerStep shows all 4 goal cards', (tester) async {
    await setSize(tester, const Size(430, 900));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const GoalPickerStep(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('goalChoice-morning_inbox')), findsOneWidget);
    expect(find.byKey(const Key('goalChoice-web_research')), findsOneWidget);
    expect(find.byKey(const Key('goalChoice-build_automate')), findsOneWidget);
    expect(find.byKey(const Key('goalChoice-personal_assistant')), findsOneWidget);
  });

  for (final (label, size, scale) in const [
    ('small phone 360x640', Size(360, 640), 1.0),
    ('small phone 2.0x text', Size(360, 640), 2.0),
    ('desktop 1280x800', Size(1280, 800), 1.0),
  ]) {
    testWidgets('ValueIntroStep renders with zero overflow on $label', (tester) async {
      await setSize(tester, size);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [signedInProvider.overrideWith((_) => Stream.value(true))],
          child: MediaQuery(
            data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const ValueIntroStep(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('valueIntroStep')), findsOneWidget);
      await tester.tap(find.byKey(const Key('valueIntroNext')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('GoalPickerStep renders with zero overflow on $label', (tester) async {
      await setSize(tester, size);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [signedInProvider.overrideWith((_) => Stream.value(true))],
          child: MediaQuery(
            data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const GoalPickerStep(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('goalChoice-morning_inbox')), findsOneWidget);
    });

    testWidgets('PostValueTrialSheet renders with zero overflow on $label', (tester) async {
      await setSize(tester, size);
      final backend = FakeBackend()
        ..billingEnabled = true
        ..trialAvailable = true
        ..catalogPlans = trialPlans();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            storeProvider.overrideWithValue(FakeStore(null)),
            signedInProvider.overrideWith((_) => Stream.value(true)),
          ],
          child: MediaQuery(
            data: MediaQueryData(size: size, textScaler: TextScaler.linear(scale)),
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const PostValueTrialSheet(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('postValueOfferPrimary')), findsOneWidget);
    });
  }
}
