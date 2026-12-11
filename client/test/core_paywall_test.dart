import 'package:casama/core/analytics.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/billing/billing_screen.dart';
import 'package:casama/features/billing/paywall.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show setSize;
import 'billing_test.dart' show FakeStore, pumpPaywall, revealInPaywall;
import 'fake_backend.dart';

List<Plan> _threePeriodPlans({bool withTrial = true}) {
  Plan p(String code, String name, PlanIntervalEnum interval, String price, {int trialDays = 0}) => Plan(
    code: code,
    name: name,
    interval: interval,
    limits: {
      'max_bots': code.startsWith('pro') ? 10 : 3,
      'monthly_credits_usd': code.startsWith('pro') ? 39 : 15,
      'cloud_daily_usd': code.startsWith('pro') ? 15 : 5,
      'computer_hours': code.startsWith('pro') ? 100 : 30,
      if (trialDays > 0) 'trial_days': trialDays,
    },
    priceLabel: price,
    web: true,
    storeProductIds: {'app_store': 'ai.casama.$code', 'google_play': 'casama_$code'},
  );
  return [
    Plan(
      code: 'free',
      name: 'Free',
      interval: PlanIntervalEnum.none,
      limits: const {'max_bots': 2, 'cloud_daily_usd': 1},
      priceLabel: null,
      web: false,
      storeProductIds: const {},
    ),
    p('plus_weekly', 'Plus', PlanIntervalEnum.week, r'$7.99 / week'),
    p('plus', 'Plus', PlanIntervalEnum.month, r'$15 / month'),
    p('plus_yearly', 'Plus', PlanIntervalEnum.year, r'$150 / year', trialDays: withTrial ? 7 : 0),
    p('pro_weekly', 'Pro', PlanIntervalEnum.week, r'$19.99 / week'),
    p('pro', 'Pro', PlanIntervalEnum.month, r'$39 / month', trialDays: withTrial ? 7 : 0),
    p('pro_yearly', 'Pro', PlanIntervalEnum.year, r'$390 / year', trialDays: withTrial ? 7 : 0),
  ];
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('video hero, BEST VALUE ribbon, More plans toggle, and analytics work on phone', (tester) async {
    await setSize(tester, const Size(430, 932));
    final events = <(String, Map<String, Object?>?)>[];
    Analytics.onCaptureForTest = (event, props) => events.add((event, props));
    addTearDown(() => Analytics.onCaptureForTest = null);

    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = _threePeriodPlans();
    await pumpPaywall(tester, backend, platform: TargetPlatform.linux, weeklyFirst: true);

    expect(find.byKey(const Key('paywallWallpaper')), findsOneWidget);
    expect(find.byKey(const Key('paywallVideoHero')), findsOneWidget);
    expect(find.byKey(const Key('paywallTierIcon-plus')), findsOneWidget);
    expect(find.byKey(const Key('paywallTierIcon-pro')), findsOneWidget);
    expect(find.byKey(const Key('paywall-featured-ribbon')), findsOneWidget);
    expect(find.text('BEST VALUE'), findsOneWidget);
    expect(find.text('Save 16%'), findsOneWidget);

    // Weekly, Yearly, Monthly: weekly has no trial, so it opens on yearly (the first with one).
    expect(
      events.where((e) => e.$1 == 'paywall_view').map((e) => e.$2?['default_plan']).toList(),
      ['plus_yearly'],
    );
    expect(find.byKey(const Key('paywallInterval-week')), findsOneWidget);
    expect(find.byKey(const Key('paywallInterval-year')), findsOneWidget);
    expect(
      tester.getTopLeft(find.byKey(const Key('paywallInterval-week'))).dy,
      lessThan(tester.getTopLeft(find.byKey(const Key('paywallInterval-year'))).dy),
    );
    // Monthly is collapsed behind "More plans" by default.
    expect(find.byKey(const Key('paywallInterval-month')), findsNothing);
    await revealInPaywall(tester, find.byKey(const Key('paywall-more-plans')));
    expect(find.text('More plans'), findsOneWidget);
    await tester.tap(find.byKey(const Key('paywall-more-plans')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('paywallInterval-month')), findsOneWidget);
    expect(
      tester.getTopLeft(find.byKey(const Key('paywallInterval-year'))).dy,
      lessThan(tester.getTopLeft(find.byKey(const Key('paywallInterval-month'))).dy),
    );
    expect(find.text('Fewer plans'), findsOneWidget);
    expect(
      events.where((e) => e.$1 == 'paywall_more_plans_toggled').map((e) => e.$2).toList(),
      [{'expanded': true, 'source': 'limit'}],
    );
  });

  testWidgets('web prices show in Dodo\'s local currency (DODO-LOCALIZATION-PLAN)', (tester) async {
    await setSize(tester, const Size(430, 932));
    final events = <(String, Map<String, Object?>?)>[];
    Analytics.onCaptureForTest = (event, props) => events.add((event, props));
    addTearDown(() => Analytics.onCaptureForTest = null);

    const php = {
      'plus_weekly': 449,
      'plus': 899,
      'plus_yearly': 8999,
      'pro_weekly': 1149,
      'pro': 2299,
      'pro_yearly': 22999,
    };
    final plans = [
      for (final p in _threePeriodPlans())
        php[p.code] == null
            ? p
            : p.copyWith(
                priceLabel: '₱${php[p.code]}',
                priceAmount: php[p.code],
                priceCurrency: 'PHP',
              ),
    ];
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = plans;
    await pumpPaywall(tester, backend, platform: TargetPlatform.linux, weeklyFirst: true);

    final view = events.firstWhere((e) => e.$1 == 'paywall_view').$2!;
    expect(view['price_currency'], 'PHP');
    expect(view['localized'], true);
    final texts = tester.widgetList<Text>(find.byType(Text)).map((t) => t.data ?? '').join('\n');
    expect(texts, contains('₱'));
    expect(texts, isNot(contains(r'$8,999')));
    expect(texts, isNot(contains(r'$899')));
  });

  testWidgets('trial toggle shows on Android/desktop, hides on iOS/macOS, and switches to trial plan', (tester) async {
    final events = <(String, Map<String, Object?>?)>[];
    Analytics.onCaptureForTest = (event, props) => events.add((event, props));
    addTearDown(() => Analytics.onCaptureForTest = null);

    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = _threePeriodPlans();

    // iOS: trial toggle never renders.
    await setSize(tester, const Size(430, 932));
    await pumpPaywall(
      tester,
      backend,
      store: FakeStore('app_store', country: 'GBR', priced: true, trials: const {'ai.casama.plus_yearly': 7}),
      platform: TargetPlatform.iOS,
      weeklyFirst: true,
    );
    expect(find.byKey(const Key('paywall-trial-toggle')), findsNothing);

    // Android / web: opens on the trial plan with the toggle on; off goes to weekly, on goes back.
    await tester.pumpWidget(const SizedBox.shrink());
    await pumpPaywall(tester, backend, platform: TargetPlatform.linux, weeklyFirst: true);
    expect(find.byKey(const Key('paywall-trial-toggle')), findsOneWidget);
    expect(find.text('Free trial enabled'), findsOneWidget);
    expect(find.byKey(const Key('paywallTrialTimeline')), findsOneWidget);
    expect(find.text('Start 7-Day Free Trial'), findsOneWidget);
    expect(find.text(r'$0 today, then $150/year. Cancel anytime.'), findsOneWidget);

    final toggle = find.descendant(of: find.byKey(const Key('paywall-trial-toggle')), matching: find.byType(Switch));
    await revealInPaywall(tester, find.byKey(const Key('paywall-trial-toggle')));
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text('Enable free trial'), findsOneWidget);
    expect(find.byKey(const Key('paywallTrialTimeline')), findsNothing);
    expect(find.text('Start 7-Day Free Trial'), findsNothing);

    await revealInPaywall(tester, find.byKey(const Key('paywall-trial-toggle')));
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(find.text('Free trial enabled'), findsOneWidget);
    expect(find.text('Start 7-Day Free Trial'), findsOneWidget);
    expect(
      events.where((e) => e.$1 == 'paywall_trial_toggled').map((e) => e.$2).toList(),
      [{'enabled': false, 'source': 'limit'}, {'enabled': true, 'source': 'limit'}],
    );
  });

  testWidgets('opens on weekly when no plan has a trial for this person', (tester) async {
    await setSize(tester, const Size(430, 932));
    final events = <(String, Map<String, Object?>?)>[];
    Analytics.onCaptureForTest = (event, props) => events.add((event, props));
    addTearDown(() => Analytics.onCaptureForTest = null);

    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = false
      ..catalogPlans = _threePeriodPlans();
    await pumpPaywall(tester, backend, platform: TargetPlatform.android, weeklyFirst: true);

    expect(
      events.where((e) => e.$1 == 'paywall_view').map((e) => e.$2?['default_plan']).toList(),
      ['plus_weekly'],
    );
    expect(find.text('Start 7-Day Free Trial'), findsNothing);
  });

  testWidgets('openPaywall uses dialog on large screens, fullscreen on phone, and legacy: true opens LegacyPaywallScreen', (tester) async {
    final backend = FakeBackend()
      ..billingEnabled = true
      ..catalogPlans = _threePeriodPlans(withTrial: false);

    Future<void> pumpLauncher({required Size size, required bool legacy}) async {
      await tester.pumpWidget(const SizedBox.shrink());
      await setSize(tester, size);
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [
            backendProvider.overrideWithValue(backend),
            platformProvider.overrideWithValue(TargetPlatform.macOS),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => openPaywall(context, source: 'settings', legacy: legacy),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
    }

    // Large screen: centered dialog.
    await pumpLauncher(size: const Size(1280, 900), legacy: false);
    expect(find.byKey(const Key('paywallDialog')), findsOneWidget);
    expect(find.byType(PaywallScreen), findsOneWidget);
    await tester.tap(find.byKey(const Key('paywallClose')));
    await tester.pumpAndSettle();

    // Phone: fullscreen (no dialog wrapper).
    await pumpLauncher(size: const Size(430, 900), legacy: false);
    expect(find.byKey(const Key('paywallDialog')), findsNothing);
    expect(find.byType(PaywallScreen), findsOneWidget);
    await tester.tap(find.byKey(const Key('paywallClose')));
    await tester.pumpAndSettle();

    // Legacy fallback: opens LegacyPaywallScreen.
    await pumpLauncher(size: const Size(1280, 900), legacy: true);
    expect(find.byType(LegacyPaywallScreen), findsOneWidget);
    expect(find.byKey(const Key('paywallDialog')), findsNothing);
  });
}
