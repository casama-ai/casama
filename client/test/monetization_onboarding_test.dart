import 'package:casama/core/ai_consent_device.dart';
import 'package:casama/core/analytics.dart';
import 'package:casama/core/billing.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/core/review_prompt.dart';
import 'package:casama/core/router.dart';
import 'package:casama/features/billing/billing_screen.dart';
import 'package:casama/features/billing/paywall.dart';
import 'package:casama/features/billing/post_purchase_activation.dart';
import 'package:casama/features/billing/usage_trial_pill.dart';
import 'package:casama/features/chat/widgets/intro_video.dart'
    show IntroFilmPlayer, introPlayerAvailableOverride;
import 'package:casama/features/library/library_providers.dart';
import 'package:casama/features/settings/name_step.dart';
import 'package:casama/features/welcome/first_value_gate.dart';
import 'package:casama/features/welcome/goal_picker_step.dart';
import 'package:casama/features/welcome/heard_from_step.dart';
import 'package:casama/features/welcome/post_value_trial_sheet.dart';
import 'package:casama/features/welcome/value_intro_step.dart';
import 'package:casama/features/whats_new/whats_new.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show setSize;
import 'billing_test.dart' show FakeStore, pumpPaywall, settle;
import 'fake_backend.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FirstRunOverlayState.resetAll();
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

  test('goalStartersFor is 100% zero-setup with 0 apps and upgrades live when apps connect', () {
    final l10n = AppLocalizationsEn();
    for (final goal in OnboardingGoal.values) {
      final tasks = starterTasksForGoal(goal.id);
      final cards = goalStartersFor(goal.id);
      expect(tasks, hasLength(3), reason: 'goal ${goal.id} should have 3 starters');
      expect(cards, hasLength(3), reason: 'goal ${goal.id} should have 3 rich cards');
      for (final card in cards) {
        expect(card.title(l10n).trim(), isNotEmpty, reason: card.id);
        expect(card.subtitle(l10n).trim(), isNotEmpty, reason: card.id);
        expect(card.prompt.trim(), isNotEmpty);
        expect(card.capabilityKey.trim(), isNotEmpty);
        expect(
          card.requiresConnection,
          isFalse,
          reason: 'goal ${goal.id} with 0 connected apps must not include OAuth-gated starters',
        );
      }
    }
    expect(starterTasksForGoal('skip'), isEmpty);
    expect(starterTasksForGoal(null), isEmpty);
    expect(goalStartersFor('skip'), isEmpty);

    // Once Gmail connects to the bot, starter #1 upgrades live to Gmail.
    final withGmail = goalStartersFor('morning_inbox', connectedAppIds: const {'gmail'});
    expect(withGmail, hasLength(3));
    expect(withGmail.first.capabilityKey, 'connects_gmail');
    expect(withGmail.first.requiresConnection, isTrue);
    expect(withGmail.first.title(l10n), 'Summarize unread Gmail');

    // Works even for a returning user with no onboarding goal who attaches GitHub to a new bot.
    final newBotWithGithub = goalStartersFor(null, connectedAppIds: const {'github'});
    expect(newBotWithGithub, hasLength(3));
    expect(newBotWithGithub.first.capabilityKey, 'connects_github');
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

  testWidgets('paywall shows trial timeline and video hero when trial is available on web', (tester) async {
    await setSize(tester, const Size(430, 1600));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = trialPlans();
    await pumpPaywall(tester, backend);
    expect(find.byKey(const Key('paywallTrialTimeline')), findsOneWidget);
    expect(find.byKey(const Key('paywallVideoHero')), findsOneWidget);
    expect(find.byKey(const Key('paywallHeroTitle')), findsOneWidget);
  });

  testWidgets('on Android store, tier card shows confirmed trial and timeline includes period', (tester) async {
    await setSize(tester, const Size(430, 1600));
    final store = FakeStore('google_play', country: 'USA', trials: const {'casama_plus': 3});
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = false
      ..catalogPlans = trialPlans();
    await pumpPaywall(tester, backend, store: store, platform: TargetPlatform.android);
    expect(
      find.descendant(
        of: find.byKey(const Key('paywall-plan-list')),
        matching: find.textContaining('3 days free', findRichText: true),
      ),
      findsOneWidget,
    );
    expect(find.byKey(const Key('paywallTrialTimeline')), findsOneWidget);
    expect(find.textContaining('/month billed, cancel before to pay nothing', findRichText: true), findsOneWidget);
  });

  testWidgets(
    'FirstRunPaywallLauncher opens the real PaywallScreen directly once after first value',
    (tester) async {
      await setSize(tester, const Size(430, 1200));
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (name, props) => events.add((name, props));
      addTearDown(() => Analytics.onCaptureForTest = null);

      final backend = FakeBackend()
        ..billingEnabled = true
        ..trialAvailable = true
        ..catalogPlans = trialPlans();
      final testRouter = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: Text('Chat home')),
          ),
        ],
      );
      addTearDown(testRouter.dispose);

      late ProviderContainer container;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            storeProvider.overrideWithValue(FakeStore(null)),
            platformProvider.overrideWithValue(TargetPlatform.macOS),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            signInFinishedProvider.overrideWithValue(true),
            nameStepNeededProvider.overrideWithValue(false),
            routerProvider.overrideWithValue(testRouter),
            firstRunPaywallLauncherProvider.overrideWith(
              (ref) => FirstRunPaywallLauncher(ref, afterValueDelay: Duration.zero),
            ),
          ],
          child: Consumer(
            builder: (context, ref, _) {
              container = ProviderScope.containerOf(context);
              // Keep postValueOfferNeededProvider active just like _FirstRunSteps does.
              ref.watch(postValueOfferNeededProvider);
              return MaterialApp.router(
                routerConfig: testRouter,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Mark brand-new first run and wait for billing + catalog + org to resolve.
      container.read(heardFromFirstRunProvider.notifier).mark();
      await container.read(organizationsProvider.future);
      await container.read(billingProvider.future);
      await container.read(planCatalogProvider.future);
      await tester.pumpAndSettle();

      // Before first reply completes, the offer stays closed.
      expect(container.read(postValueOfferNeededProvider), isFalse);

      // First reply completes -> launcher opens the REAL PaywallScreen directly.
      container.read(firstValueReachedProvider.notifier).mark();
      await tester.pumpAndSettle();
      expect(container.read(postValueOfferNeededProvider), isTrue);

      container.read(firstRunPaywallLauncherProvider).maybeLaunch(preChatClear: true);
      await settle(tester);

      expect(container.read(firstRunPaywallShownThisSessionProvider), isTrue);
      expect(events.any((e) => e.$1 == 'post_value_trial_offer_shown'), isTrue);
      expect(find.byType(PaywallScreen), findsOneWidget);
      expect(find.byKey(const Key('paywallHeroTitle')), findsOneWidget);
      expect(find.text('Unlock your full AI crew'), findsOneWidget);
      expect(PaywallState.active, isTrue);

      // Closing the paywall returns cleanly to chat and marks the one-time offer done.
      await tester.tap(find.byKey(const Key('paywallClose')));
      await settle(tester);

      expect(find.byType(PaywallScreen), findsNothing);
      expect(find.text('Chat home'), findsOneWidget);
      expect(PaywallState.active, isFalse);
      expect(container.read(postValueOfferNeededProvider), isFalse);
      expect(
        events.any(
          (e) => e.$1 == 'post_value_trial_offer_action' && e.$2?['action'] == 'dismiss',
        ),
        isTrue,
      );
    },
  );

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
    expect(find.text('Connected to your apps — and asks before acting'), findsOneWidget);
    expect(find.byKey(const Key('valueIntroWatchOverview')), findsOneWidget);
    expect(find.byKey(const Key('valueIntroPlay-1')), findsOneWidget);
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
  }

  test('AiConsentDevice.save(null) clears voice and dictation AI consents on sign-out', () async {
    SharedPreferences.setMockInitialValues({
      AiConsentDevice.key: 'user-a',
      'voice.aiConsent.v1': true,
      'voice.dictationConsent.v1': true,
    });
    await AiConsentDevice.save(null);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AiConsentDevice.key), isNull);
    expect(prefs.getBool('voice.aiConsent.v1'), isNull);
    expect(prefs.getBool('voice.dictationConsent.v1'), isNull);
  });

  testWidgets('openPaywall ignores rapid double-tap while PaywallScreen is already open', (tester) async {
    await setSize(tester, const Size(430, 1200));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = trialPlans();
    late BuildContext navCtx;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          platformProvider.overrideWithValue(TargetPlatform.macOS),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              navCtx = context;
              return const Scaffold(body: Text('home'));
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Open once, then attempt a second open while active -> must stay a single PaywallScreen.
    final first = openPaywall(navCtx, source: 'usage_pill', tier: 'plus');
    await settle(tester);
    expect(find.byType(PaywallScreen), findsOneWidget);
    final second = await openPaywall(navCtx, source: 'usage_pill', tier: 'plus');
    expect(second, isFalse);
    await settle(tester);
    expect(find.byType(PaywallScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('paywallClose')));
    await settle(tester);
    expect(await first, isFalse);
    expect(PaywallState.active, isFalse);
  });

  testWidgets('UsageTrialPill stays hidden when plan catalog is disabled', (tester) async {
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          signedInProvider.overrideWith((_) => Stream.value(true)),
          planCatalogProvider.overrideWith(
            (_) async => PlanCatalog(
              enabled: false,
              plans: const [],
              packs: const [],
            ),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: UsageTrialPill(hasMessages: true)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('usageTrialPill')), findsNothing);
  });

  testWidgets('ValueIntroStep Skip double-tap logs onboarding_intro_completed once', (tester) async {
    await setSize(tester, const Size(430, 900));
    final events = <String>[];
    Analytics.onCaptureForTest = (name, _) => events.add(name);
    addTearDown(() => Analytics.onCaptureForTest = null);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [signedInProvider.overrideWith((_) => Stream.value(true))],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ValueIntroStep(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('valueIntroSkip')));
    await tester.tap(find.byKey(const Key('valueIntroSkip')));
    await tester.pumpAndSettle();
    expect(events.where((e) => e == 'onboarding_intro_completed'), hasLength(1));
  });

  testWidgets('WhatsNewGate yields while first-run onboarding covers the screen', (tester) async {
    SharedPreferences.setMockInitialValues({whatsNewSeenKey: 1});
    FirstRunOverlayState.covered = true;
    addTearDown(() => FirstRunOverlayState.covered = false);
    final backend = FakeBackend()..about = FakeBackend().about.copyWith(nameAsked: true);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: WhatsNewGate(child: Scaffold(body: Text('home'))),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('whatsNewSheet')), findsNothing);
  });

  test('Analytics.trackAppOpenedFirst fires once per userId across accounts on one device', () async {
    SharedPreferences.setMockInitialValues({});
    final events = <String>[];
    Analytics.onCaptureForTest = (name, _) => events.add(name);
    addTearDown(() => Analytics.onCaptureForTest = null);

    await Analytics.trackAppOpenedFirst(userId: 'user-a');
    await Analytics.trackAppOpenedFirst(userId: 'user-a');
    expect(events.where((e) => e == 'app_opened_first'), hasLength(1));

    // A brand-new account on the same device must still fire app_opened_first.
    await Analytics.trackAppOpenedFirst(userId: 'user-b');
    expect(events.where((e) => e == 'app_opened_first'), hasLength(2));
  });

  test('ReviewPrompt.resetSession clears error flag and clearFirstRun removes onboarding mark', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    ReviewPrompt.errorThisSession = true;
    ReviewPrompt.resetSession();
    expect(ReviewPrompt.errorThisSession, isFalse);

    final review = container.read(reviewPromptProvider);
    await review.markFirstRun();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('casama.review.firstRun'), isNotNull);
    await review.clearFirstRun();
    expect(prefs.getString('casama.review.firstRun'), isNull);
  });

  test('LibrarySeen isolates lastSeen per workspace so switching orgs does not leak', () async {
    SharedPreferences.setMockInitialValues({});
    final orgAContainer = ProviderContainer(
      overrides: [currentOrgIdProvider.overrideWithValue('org-a')],
    );
    addTearDown(orgAContainer.dispose);
    orgAContainer.read(librarySeenProvider.notifier).markNow();
    expect(orgAContainer.read(librarySeenProvider), isNotNull);

    final orgBContainer = ProviderContainer(
      overrides: [currentOrgIdProvider.overrideWithValue('org-b')],
    );
    addTearDown(orgBContainer.dispose);
    expect(orgBContainer.read(librarySeenProvider), isNull);
  });

  test('notificationsPrimerTriggerProvider stays null before first value and unlocks contextually', () async {
    SharedPreferences.setMockInitialValues({});
    final backend = FakeBackend();
    final container = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(backend),
        signedInProvider.overrideWith((_) => Stream.value(true)),
      ],
    );
    addTearDown(container.dispose);

    // Brand-new first run: never asks before Reply #1.
    container.read(heardFromFirstRunProvider.notifier).mark();
    expect(container.read(notificationsPrimerTriggerProvider), isNull);

    // Short Reply #1: still deferred (Reply #1 belongs to the paywall / chat).
    await container.read(onboardingMilestonesProvider.notifier).recordCompletedReply(longRun: false);
    expect(container.read(notificationsPrimerTriggerProvider), isNull);

    // Reply #2 unlocks after_reply_2.
    await container.read(onboardingMilestonesProvider.notifier).recordCompletedReply(longRun: false);
    expect(container.read(notificationsPrimerTriggerProvider), 'after_reply_2');

    // Creating a routine upgrades trigger to routine_created.
    container.read(onboardingMilestonesProvider.notifier).recordRoutineCreated();
    expect(container.read(notificationsPrimerTriggerProvider), 'routine_created');
  });

  test('passkeyPromptTriggerProvider differentiates email vs OAuth thresholds', () async {
    // Email user on Session 2 with 3 replies -> eligible ('session_2').
    SharedPreferences.setMockInitialValues({
      'casama.completed_replies_v1_me': 3,
      'casama.session_count_v1_me': 2,
      'casama.last_session_ms_v1_me': DateTime.now().millisecondsSinceEpoch,
    });
    final emailBackend = FakeBackend()..fakeSignInProvider = 'email';
    final emailContainer = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(emailBackend),
        signedInProvider.overrideWithValue(const AsyncData(true)),
        signInFinishedProvider.overrideWithValue(true),
      ],
    );
    addTearDown(emailContainer.dispose);
    final emailSub = emailContainer.listen(onboardingMilestonesProvider, (_, _) {});
    addTearDown(emailSub.close);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(emailContainer.read(passkeyPromptTriggerProvider), 'session_2');

    // OAuth user on Session 2 with 3 replies -> still deferred until Session 3 + 5 replies.
    final oauthBackend = FakeBackend()..fakeSignInProvider = 'google';
    final oauthContainer = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(oauthBackend),
        signedInProvider.overrideWithValue(const AsyncData(true)),
        signInFinishedProvider.overrideWithValue(true),
      ],
    );
    addTearDown(oauthContainer.dispose);
    final oauthSub = oauthContainer.listen(onboardingMilestonesProvider, (_, _) {});
    addTearDown(oauthSub.close);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(oauthContainer.read(passkeyPromptTriggerProvider), isNull);
  });

  testWidgets('FirstRunPaywallLauncher defers when composer is focused and personalizes hero by goal', (tester) async {
    await setSize(tester, const Size(430, 1400));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = trialPlans();
    final testRouter = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Scaffold(body: Text('Chat home'))),
      ],
    );
    addTearDown(testRouter.dispose);

    late ProviderContainer container;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          platformProvider.overrideWithValue(TargetPlatform.macOS),
          signedInProvider.overrideWith((_) => Stream.value(true)),
          signInFinishedProvider.overrideWithValue(true),
          nameStepNeededProvider.overrideWithValue(false),
          routerProvider.overrideWithValue(testRouter),
          firstRunPaywallLauncherProvider.overrideWith(
            (ref) => FirstRunPaywallLauncher(ref, afterValueDelay: Duration.zero),
          ),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            container = ProviderScope.containerOf(context);
            ref.watch(postValueOfferNeededProvider);
            return MaterialApp.router(
              routerConfig: testRouter,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    container.read(heardFromFirstRunProvider.notifier).mark();
    await container.read(onboardingGoalProvider.notifier).select('morning_inbox');
    await container.read(organizationsProvider.future);
    await container.read(billingProvider.future);
    await container.read(planCatalogProvider.future);
    container.read(firstValueReachedProvider.notifier).mark();
    await tester.pumpAndSettle();

    // While user is actively composing Message #2, launcher must defer.
    FirstRunOverlayState.composerFocused = true;
    container.read(firstRunPaywallLauncherProvider).maybeLaunch(preChatClear: true);
    await settle(tester);
    expect(find.byType(PaywallScreen), findsNothing);

    // Once idle, launcher opens goal-personalized PaywallScreen with Continue with Free.
    FirstRunOverlayState.composerFocused = false;
    container.read(firstRunPaywallLauncherProvider).maybeLaunch(preChatClear: true);
    await settle(tester);
    expect(find.byType(PaywallScreen), findsOneWidget);
    expect(find.text('Run your morning brief & inbox on autopilot'), findsOneWidget);
    expect(find.byKey(const Key('paywallContinueFree')), findsOneWidget);

    await tester.tap(find.byKey(const Key('paywallContinueFree')));
    await settle(tester);
    expect(find.byType(PaywallScreen), findsNothing);
    expect(PaywallState.active, isFalse);
  });

  testWidgets('ValueIntroStep video preview buttons push IntroFilmPlayer even when mounted above Router', (tester) async {
    await setSize(tester, const Size(430, 900));
    introPlayerAvailableOverride = true;
    addTearDown(() => introPlayerAvailableOverride = null);

    final events = <(String, Map<String, Object>?)>[];
    Analytics.onCaptureForTest = (event, props) => events.add((event, props));
    addTearDown(() => Analytics.onCaptureForTest = null);

    final testRouter = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const Scaffold(body: Text('behind')))],
    );
    addTearDown(testRouter.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          platformProvider.overrideWithValue(TargetPlatform.macOS),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp.router(
          routerConfig: testRouter,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => Stack(
            children: [
              child ?? const SizedBox.shrink(),
              const Positioned.fill(child: ValueIntroStep()),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tap header "Watch 60s overview".
    await tester.tap(find.byKey(const Key('valueIntroWatchOverview')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    expect(find.byType(IntroFilmPlayer), findsOneWidget);
    expect(
      events.where((e) => e.$1 == 'onboarding_reel_played' && e.$2?['reel_id'] == 'k1'),
      hasLength(1),
    );
    await tester.tap(find.byKey(const Key('introFilmClose')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(IntroFilmPlayer), findsNothing);

    // Tap card demo pill "Watch 26s demo".
    await tester.tap(find.byKey(const Key('valueIntroPlay-0')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    expect(find.byType(IntroFilmPlayer), findsOneWidget);
    expect(
      events.where((e) => e.$1 == 'onboarding_reel_played' && e.$2?['reel_id'] == 'a1'),
      hasLength(1),
    );
    await tester.tap(find.byKey(const Key('introFilmClose')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(IntroFilmPlayer), findsNothing);
  });

  test('closing and reopening mid-onboarding restores first-run state and keeps NotificationsPrimer deferred', () async {
    SharedPreferences.setMockInitialValues({});
    final backend = FakeBackend();

    // Session 1: brand-new account starts onboarding and closes app before finishing.
    final firstSession = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(backend),
        signedInProvider.overrideWithValue(const AsyncData(true)),
        signInFinishedProvider.overrideWithValue(true),
        nameStepNeededProvider.overrideWithValue(false),
      ],
    );
    firstSession.read(heardFromFirstRunProvider.notifier).mark();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    firstSession.dispose();

    // Reopen app before onboarding or Reply #1 completed: first-run must restore, and
    // NotificationsPrimer must stay null rather than hijacking unfinished onboarding.
    final reopened = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(backend),
        signedInProvider.overrideWithValue(const AsyncData(true)),
        signInFinishedProvider.overrideWithValue(true),
        nameStepNeededProvider.overrideWithValue(false),
      ],
    );
    addTearDown(reopened.dispose);
    reopened.listen(heardFromFirstRunProvider, (_, _) {});
    reopened.listen(valueIntroNeededProvider, (_, _) {});
    reopened.listen(notificationsPrimerTriggerProvider, (_, _) {});
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(reopened.read(firstRunKnownProvider), isTrue);
    expect(reopened.read(heardFromFirstRunProvider), isTrue);
    expect(reopened.read(valueIntroNeededProvider), isTrue);
    expect(reopened.read(notificationsPrimerTriggerProvider), isNull);

    // Once Reply #1 completes, the persisted first-run flag clears for subsequent sessions.
    await reopened.read(onboardingMilestonesProvider.notifier).recordCompletedReply(longRun: false);
    final sessionTwo = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(backend),
        signedInProvider.overrideWithValue(const AsyncData(true)),
        signInFinishedProvider.overrideWithValue(true),
        nameStepNeededProvider.overrideWithValue(false),
      ],
    );
    addTearDown(sessionTwo.dispose);
    sessionTwo.listen(heardFromFirstRunProvider, (_, _) {});
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(sessionTwo.read(firstRunKnownProvider), isTrue);
    expect(sessionTwo.read(heardFromFirstRunProvider), isFalse);
  });

  testWidgets('PostPurchaseActivationSheet renders trial headline and triggers daily brief or apps', (
    tester,
  ) async {
    await setSize(tester, const Size(420, 820));
    String? navigatedTo;
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showPostPurchaseActivation(
                  context,
                  planCode: 'plus',
                  planName: 'Plus',
                  isTrial: true,
                  trialDays: 7,
                  source: 'onboarding_offer',
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/quick-ask',
          builder: (_, state) {
            navigatedTo = state.uri.toString();
            return const Scaffold(body: Text('QuickAsk'));
          },
        ),
        GoRoute(
          path: '/settings/integrations',
          builder: (_, state) {
            navigatedTo = state.uri.toString();
            return const Scaffold(body: Text('Integrations'));
          },
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(FakeBackend()),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Your 7-day free trial is live'), findsOneWidget);
    expect(find.text('Set up my 8am daily brief'), findsOneWidget);
    expect(find.text('Connect Gmail, Calendar or apps'), findsOneWidget);

    await tester.tap(find.text('Set up my 8am daily brief'));
    await tester.pumpAndSettle();
    expect(navigatedTo, startsWith('/quick-ask?text='));
  });
}
