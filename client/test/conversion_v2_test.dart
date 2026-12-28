import 'package:casama/core/billing.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/billing/billing_screen.dart';
import 'package:casama/features/billing/limit_offer.dart';
import 'package:casama/features/billing/paywall.dart';
import 'package:casama/features/billing/usage_trial_pill.dart';
import 'package:casama/features/chat/widgets/chat_markdown.dart';
import 'package:casama/features/chat/widgets/error_details.dart';
import 'package:casama/features/chat/widgets/home_action_tiles.dart';
import 'package:casama/features/chat/widgets/limit_card.dart';
import 'package:casama/features/computer/computer_hours_notice.dart';
import 'package:casama/features/welcome/guest_preview_sheet.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show setSize;
import 'billing_test.dart' show FakeStore;
import 'fake_backend.dart';

OrganizationWithRole _ownerOrg() => OrganizationWithRole(
  id: 'org-1',
  name: 'Personal',
  slug: 'personal',
  plan: 'free',
  region: 'us-east',
  role: OrgRole.owner,
  createdAt: DateTime.utc(2026, 12, 1),
);

Plan _plan(
  String code,
  String name,
  PlanIntervalEnum interval, {
  bool def = false,
  String priceLabel = '\$49.99 / year',
  num? priceAmount,
  String? priceCurrency,
  Map<String, num>? limits,
}) => Plan(
  code: code,
  name: name,
  interval: interval,
  limits: limits ?? const {'monthly_credits_usd': 1.5, 'computer_hours': 0},
  priceLabel: priceLabel,
  priceAmount: priceAmount,
  priceCurrency: priceCurrency,
  web: true,
  storeProductIds: const {},
  paywallDefault: def,
  paywallPopular: def,
);

List<Plan> _liteAndPlusPlans({bool jpy = false}) => [
  Plan(
    code: 'free',
    name: 'Free',
    interval: PlanIntervalEnum.none,
    limits: const {'max_bots': 2, 'cloud_daily_usd': 0.25, 'computer_hours': 0},
    priceLabel: null,
    web: false,
    storeProductIds: const {},
  ),
  _plan(
    'lite_weekly',
    'Lite',
    PlanIntervalEnum.week,
    priceLabel: jpy ? '¥483 / week' : r'$4.99 / week',
    priceAmount: jpy ? 483 : 4.99,
    priceCurrency: jpy ? 'JPY' : 'USD',
    limits: const {
      'max_bots': 5,
      'monthly_credits_usd': 1.5,
      'cloud_daily_usd': 1.5,
      'computer_hours': 0,
    },
  ),
  _plan(
    'lite',
    'Lite',
    PlanIntervalEnum.month,
    priceLabel: jpy ? '¥679 / month' : r'$6.99 / month',
    priceAmount: jpy ? 679 : 6.99,
    priceCurrency: jpy ? 'JPY' : 'USD',
    limits: const {
      'max_bots': 5,
      'monthly_credits_usd': 1.5,
      'cloud_daily_usd': 1.5,
      'computer_hours': 0,
      'trial_days': 7,
    },
  ),
  _plan(
    'lite_yearly',
    'Lite',
    PlanIntervalEnum.year,
    def: true,
    priceLabel: jpy ? '¥4,854 / year' : r'$49.99 / year',
    priceAmount: jpy ? 4854 : 49.99,
    priceCurrency: jpy ? 'JPY' : 'USD',
    limits: const {
      'max_bots': 5,
      'monthly_credits_usd': 1.5,
      'cloud_daily_usd': 1.5,
      'computer_hours': 0,
      'trial_days': 7,
    },
  ),
  _plan(
    'lite_1time_yearly',
    'Lite (1-year pass)',
    PlanIntervalEnum.year,
    priceLabel: jpy ? '¥1,940 / year' : r'$19.99 / year',
    priceAmount: jpy ? 1940 : 19.99,
    priceCurrency: jpy ? 'JPY' : 'USD',
    limits: const {
      'max_bots': 5,
      'monthly_credits_usd': 0.8,
      'cloud_daily_usd': 1.0,
      'computer_hours': 0,
    },
  ),
  _plan(
    'plus_yearly',
    'Plus',
    PlanIntervalEnum.year,
    priceLabel: jpy ? '¥14,567 / year' : r'$150 / year',
    priceAmount: jpy ? 14567 : 150,
    priceCurrency: jpy ? 'JPY' : 'USD',
    limits: const {
      'max_bots': 10,
      'monthly_credits_usd': 5,
      'cloud_daily_usd': 5,
      'computer_hours': 30,
      'trial_days': 7,
    },
  ),
];

RemoteAppConfig _withFlags(RemoteAppConfig base, Map<String, bool> flags) => RemoteAppConfig(
  minVersions: base.minVersions,
  updateUrls: base.updateUrls,
  maintenance: base.maintenance,
  announcements: base.announcements,
  flags: {...base.flags, ...flags},
);

class _ZeroHoursBackend extends FakeBackend {
  _ZeroHoursBackend() {
    billingEnabled = true;
    trialAvailable = true;
    catalogPlans = _liteAndPlusPlans();
  }

  @override
  Future<BillingSummary> billing(String orgId) async => (await super.billing(orgId)).copyWith(
    computerHours: BillingSummaryComputerHours(
      usedHours: 0,
      limitHours: 0,
      resetsAt: DateTime.utc(2027, 1, 1),
    ),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('Conversion V2 plan parsing isolates regular tiers from sale and 1-time offers', () {
    final plans = [
      _plan('lite_weekly', 'Lite', PlanIntervalEnum.week),
      _plan('lite', 'Lite', PlanIntervalEnum.month),
      _plan('lite_yearly', 'Lite (yearly)', PlanIntervalEnum.year, def: true),
      _plan('lite_yearly_sale', 'Lite (sale)', PlanIntervalEnum.year),
      _plan('lite_1time_yearly', 'Lite (1-year pass)', PlanIntervalEnum.year),
      _plan('plus', 'Plus', PlanIntervalEnum.month),
    ];

    expect(paywallTierOf('lite_1time_yearly'), 'lite');
    expect(paywallTierOf('lite_yearly_sale'), 'lite');
    expect(paywallOfferKindOf('lite_1time_yearly'), 'prepaid_1time');
    expect(paywallOfferKindOf('lite_yearly_sale'), 'sale');
    expect(paywallOfferKindOf('lite_yearly'), 'regular');

    final tiers = paywallTiers(plans);
    expect(tiers.map((t) => t.code), ['lite', 'plus']);
    // Regular yearly must stay lite_yearly, never overwritten by sale or 1-time.
    expect(tiers.first.yearly?.code, 'lite_yearly');

    final offer = winBackOfferPlan(plans, tier: 'lite');
    expect(offer?.code, 'lite_1time_yearly');
  });

  test('paywallFacts omits 0 computer hours on Lite and highlights zero-computer perks', () {
    final l10n = AppLocalizationsEn();
    final facts = paywallFacts(
      l10n,
      const {
        'cloud_daily_usd': 1.5,
        'monthly_credits_usd': 1.5,
        'computer_hours': 0,
        'max_bots': 5,
      },
      freeLimits: const {'cloud_daily_usd': 0.25},
      tierCode: 'lite',
    );
    expect(facts.any((f) => f.contains('0 computer hours')), isFalse);
    expect(facts, contains('AI image creation & editing'));
    expect(facts, contains('Casama Pages, slides & file tools'));
    expect(isZeroDecimalCurrency('JPY'), isTrue);
    expect(isZeroDecimalCurrency('KRW'), isTrue);
    expect(isZeroDecimalCurrency('USD'), isFalse);
  });

  test('Phase 0 limit codes include plan_required, out_of_credits, and computer_hours_exceeded', () {
    expect(limitCardCodes.contains('plan_required'), isTrue);
    expect(limitErrors.contains('plan_required'), isTrue);
    expect(limitOfferKeys.containsKey('plan_required'), isTrue);
    expect(limitOfferKeys.containsKey('out_of_credits'), isTrue);
    expect(limitOfferKeys.containsKey('computer_hours_exceeded'), isTrue);
  });

  testWidgets('Lite paywall shows Lite hero, no 0 computer hours, and 0-decimal JPY weekly price', (tester) async {
    await setSize(tester, const Size(430, 932));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = _liteAndPlusPlans(jpy: true);
    backend.remoteConfig = _withFlags(backend.remoteConfig, {
      'lite_tier_enabled': true,
      'paywall_weekly_first': false,
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          platformProvider.overrideWithValue(TargetPlatform.linux),
          currentOrgProvider.overrideWithValue(_ownerOrg()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const PaywallScreen(source: 'onboarding_offer'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Everyday AI, images & apps'), findsOneWidget);
    expect(find.textContaining('0 computer hours'), findsNothing);
    expect(find.textContaining('cloud computer'), findsNothing);
    expect(find.text('AI image creation & editing'), findsOneWidget);
    expect(find.textContaining('¥93/week'), findsOneWidget);
    expect(find.textContaining('¥93.09'), findsNothing);
  });

  testWidgets('Dismissing openPaywall on Free opens WinBackOfferSheet after route completes', (tester) async {
    await setSize(tester, const Size(1280, 900));
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = _liteAndPlusPlans(jpy: true);
    backend.remoteConfig = _withFlags(backend.remoteConfig, {
      'lite_tier_enabled': true,
      'paywall_weekly_first': false,
      'paywall_dismiss_offer_enabled': true,
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          platformProvider.overrideWithValue(TargetPlatform.macOS),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                key: const Key('launchPaywall'),
                onPressed: () => openPaywall(context, source: 'settings'),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('launchPaywall')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('paywallDialog')), findsOneWidget);

    await tester.tap(find.byKey(const Key('paywallClose')));
    await tester.pumpAndSettle();

    // WinBackOfferSheet must now appear cleanly after PaywallScreen disposes.
    expect(find.text('Prefer no subscription?'), findsOneWidget);
    expect(find.text('Get 1-Year Pass — ¥1,940'), findsOneWidget);
    expect(find.byKey(const Key('winBackKeepFree')), findsOneWidget);
    await tester.tap(find.byKey(const Key('winBackKeepFree')));
    await tester.pumpAndSettle();
    expect(find.text('Prefer no subscription?'), findsNothing);
  });

  testWidgets('UsageTrialPill shows Try Lite when lite_tier_enabled is true', (tester) async {
    final backend = FakeBackend()
      ..billingEnabled = true
      ..trialAvailable = true
      ..catalogPlans = _liteAndPlusPlans();
    backend.remoteConfig = _withFlags(backend.remoteConfig, {'lite_tier_enabled': true});
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          storeProvider.overrideWithValue(FakeStore(null)),
          platformProvider.overrideWithValue(TargetPlatform.linux),
          signedInProvider.overrideWith((_) => Stream.value(true)),
          currentOrgProvider.overrideWithValue(_ownerOrg()),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: UsageTrialPill(hasMessages: true)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Try Lite'), findsOneWidget);
    expect(find.text('Try Plus'), findsNothing);
  });

  testWidgets('ComputerHoursCard explains Plus cloud computers instead of reset date when limitHours is 0', (tester) async {
    final backend = _ZeroHoursBackend();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          signedInProvider.overrideWith((_) => Stream.value(true)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: ComputerHoursCard()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Cloud computers come with Plus'), findsOneWidget);
    expect(find.textContaining('Resets on'), findsNothing);
  });

  testWidgets('HomeActionTiles renders all 3 high-intent actions and opens Create Studio', (tester) async {
    String? asked;
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: HomeActionTiles(
              onAsk: (p) => asked = p,
              onQuickAsk: () => asked = 'quick',
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const Key('homeActionCreateEdit')), findsOneWidget);
    expect(find.byKey(const Key('homeActionQuickAsk')), findsOneWidget);
    expect(find.byKey(const Key('homeActionConnectApp')), findsOneWidget);

    await tester.tap(find.byKey(const Key('homeActionQuickAsk')));
    expect(asked, 'quick');

    await tester.tap(find.byKey(const Key('homeActionCreateEdit')));
    await tester.pumpAndSettle();
    expect(find.text('Create & Edit Studio'), findsOneWidget);
    await tester.tap(find.text('Build a Website Page'));
    await tester.pumpAndSettle();
    expect(asked, contains('Casama Page'));
  });

  testWidgets('GuestPreviewSheet renders assistant replies as Markdown, not raw syntax', (tester) async {
    await setSize(tester, const Size(390, 844));
    addTearDown(GuestPreviewState.reset);
    GuestPreviewState.reset();
    GuestPreviewState.completedGuestTurn = true;
    GuestPreviewState.history.addAll(const [
      (role: 'user', text: 'Plan my *morning*'),
      (
        role: 'assistant',
        text: '### Morning Plan\n\n- **9:00 AM**: Ship `v1` fix\n- Check [Casama](https://casama.ai)',
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                key: const Key('openGuestPreview'),
                onPressed: () => showGuestPreviewSheet(context),
                child: const Text('Try'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('openGuestPreview')));
    await tester.pumpAndSettle();

    // Assistant reply uses ChatMarkdown instead of plain Text showing literal ** / ### / `.
    expect(find.byType(ChatMarkdown), findsOneWidget);
    expect(find.textContaining('### Morning Plan'), findsNothing);
    expect(find.textContaining('**9:00 AM**'), findsNothing);
    expect(find.textContaining('`v1`'), findsNothing);
    // Parsed rich text contains the formatted words, while user prompt stays literal plain text.
    final richText = find
        .byType(RichText)
        .evaluate()
        .map((e) => (e.widget as RichText).text.toPlainText())
        .join('\n');
    expect(richText, contains('Morning Plan'));
    expect(richText, contains('9:00 AM'));
    expect(richText, contains('Ship v1 fix'));
    expect(find.text('Plan my *morning*'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
