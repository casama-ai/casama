// The limit card names the next plan (docs/LIMIT-MOMENT-PLAN.md §2A).
import 'package:casama/core/analytics.dart';
import 'package:casama/core/billing.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/billing/billing_screen.dart'
    show planCatalogProvider, platformProvider;
import 'package:casama/features/billing/paywall.dart' show offeredTrialDays;
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/chat/widgets/limit_card.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

Plan _plan(
  String code,
  String name,
  PlanIntervalEnum interval,
  Map<String, num> limits,
  String? price,
) => Plan(
  code: code,
  name: name,
  interval: interval,
  limits: limits,
  priceLabel: price,
  web: true,
  storeProductIds: {
    'app_store': 'ai.casama.$code',
    'google_play': 'casama_$code',
  },
);

final _catalog = PlanCatalog(
  enabled: true,
  plans: [
    _plan('free', 'Free', PlanIntervalEnum.none, const {
      'cloud_daily_usd': 0.25,
      'max_steps': 40,
    }, null),
    _plan('plus', 'Plus', PlanIntervalEnum.month, const {
      'cloud_daily_usd': 5,
      'max_steps': 60,
      'trial_days': 3,
    }, r'$15 / month'),
    _plan('plus_yearly', 'Plus', PlanIntervalEnum.year, const {
      'cloud_daily_usd': 5,
      'max_steps': 60,
    }, r'$150 / year'),
    _plan('pro', 'Pro', PlanIntervalEnum.month, const {
      'cloud_daily_usd': 10,
      'max_steps': 100,
    }, r'$49 / month'),
    _plan('max', 'Max', PlanIntervalEnum.month, const {
      'cloud_daily_usd': 25,
      'max_steps': 150,
    }, r'$99 / month'),
  ],
  packs: const [],
);

BillingSummary _billing(
  String plan,
  Map<String, num> limits, {
  bool? trialAvailable,
  bool? sandbox,
}) => BillingSummary(
  enabled: true,
  planCode: plan,
  planName: plan,
  interval: plan == 'free' ? 'none' : 'month',
  limits: limits,
  unlimited: false,
  validUntil: null,
  source_: BillingSummarySource_Enum.default_,
  cancelAtPeriodEnd: false,
  creditsUsd: 1.0,
  daily: BillingSummaryDaily(
    usedUsd: 0.25,
    capUsd: 0.25,
    resetsAt: DateTime.now().toUtc().add(const Duration(hours: 6)),
  ),
  subscriptions: const [],
  providers: const [BillingSource.dodo],
  trialAvailable: trialAvailable,
  sandbox: sandbox,
);

OrganizationWithRole _org(OrgRole role) => OrganizationWithRole(
  id: 'org-1',
  name: 'Personal',
  slug: 'personal',
  plan: 'free',
  region: 'us-east',
  role: role,
  createdAt: DateTime.utc(2026, 12, 1),
);

final _free = _billing('free', const {
  'cloud_daily_usd': 0.25,
  'max_steps': 40,
});

Future<void> _pump(
  WidgetTester tester, {
  required String code,
  BillingSummary? billing,
  OrgRole role = OrgRole.owner,
  bool keepGoing = false,
  String run = '',
}) async {
  final backend = FakeBackend();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        backendProvider.overrideWithValue(backend),
        // The web build: web checkout, the web price label.
        platformProvider.overrideWithValue(TargetPlatform.linux),
        billingProvider.overrideWith((_) async => billing ?? _free),
        currentOrgProvider.overrideWithValue(_org(role)),
        planCatalogProvider.overrideWith((_) async => _catalog),
      ],
      child: harness(
        backend,
        Scaffold(
          body: SingleChildScrollView(
            child: LimitCard(
              entry: NoticeEntry(
                kind: NoticeKind.failed,
                text: 'Limit reached',
                errorCode: code,
                refId: 'run-$code-$role$run',
              ),
              canKeepGoing: keepGoing,
              onKeepGoing: keepGoing ? () {} : null,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  late List<(String, Map<String, Object>?)> events;
  setUp(() {
    events = [];
    Analytics.onCaptureForTest = (name, props) => events.add((name, props));
  });
  tearDown(() => Analytics.onCaptureForTest = null);

  testWidgets(
    'daily cap on Free: names Plus, its daily limit and price; Get Plus is the main button',
    (tester) async {
      await _pump(tester, code: 'cloud_daily_cap');
      expect(find.text(r'Plus: $5 a day instead of $0.25'), findsOneWidget);
      expect(find.text(r'$15 / month'), findsOneWidget);
      expect(
        tester.widget(find.byKey(const Key('limitOfferGet'))),
        isA<FilledButton>(),
      );
      expect(find.text('Get Plus'), findsOneWidget);
      expect(find.text('See all plans'), findsOneWidget);
      final shown = events.firstWhere((e) => e.$1 == 'limit_card_shown').$2!;
      expect(shown['offer'], 'plus');

      await tester.tap(find.byKey(const Key('limitOfferGet')));
      await tester.pump();
      final action = events.lastWhere((e) => e.$1 == 'limit_card_action').$2!;
      expect(action['action'], 'get_plan');
      expect(action['plan'], 'plus');
      await tester.pumpAndSettle();
    },
  );

  testWidgets('step limit: names the steps, Keep going stays first', (
    tester,
  ) async {
    await _pump(tester, code: 'max_steps_exceeded', keepGoing: true);
    expect(find.text('Plus: 60 steps per run instead of 40'), findsOneWidget);
    expect(find.byKey(const Key('noticeKeepGoing')), findsOneWidget);
    expect(find.text('Get Plus'), findsOneWidget);
  });

  testWidgets('on Plus the next plan is Pro', (tester) async {
    await _pump(
      tester,
      code: 'cloud_daily_cap',
      billing: _billing('plus', const {'cloud_daily_usd': 5, 'max_steps': 60}),
    );
    expect(find.text(r'Pro: $10 a day instead of $5'), findsOneWidget);
    expect(find.text(r'$49 / month'), findsOneWidget);
  });

  testWidgets(
    'test purchase (D-512): no upgrade offer and no plans button, titled as a tester limit',
    (tester) async {
      await _pump(
        tester,
        code: 'cloud_daily_cap',
        billing: _billing(
          'pro',
          const {'cloud_daily_usd': 1, 'max_steps': 100},
          sandbox: true,
        ),
        run: '-sandbox',
      );
      expect(find.byKey(const Key('limitOffer')), findsNothing);
      expect(find.byKey(const Key('limitOfferGet')), findsNothing);
      expect(find.byKey(const Key('noticeFix')), findsNothing);
      expect(find.text("Reached today's tester limit"), findsOneWidget);
      final shown = events.firstWhere((e) => e.$1 == 'limit_card_shown').$2!;
      expect(shown['offer'], 'none');
      expect(shown['test_purchase'], true);
    },
  );

  testWidgets('no offer for members', (tester) async {
    await _pump(tester, code: 'cloud_daily_cap', role: OrgRole.member);
    expect(find.byKey(const Key('limitOffer')), findsNothing);
    expect(find.text('See plans'), findsOneWidget);
    expect(
      events.firstWhere((e) => e.$1 == 'limit_card_shown').$2!['offer'],
      'none',
    );
  });

  testWidgets('no offer on the top plan', (tester) async {
    await _pump(
      tester,
      code: 'cloud_daily_cap',
      billing: _billing('max', const {'cloud_daily_usd': 25, 'max_steps': 150}),
    );
    expect(find.byKey(const Key('limitOffer')), findsNothing);
  });

  testWidgets('no offer for other limits', (tester) async {
    await _pump(tester, code: 'quota_exceeded');
    expect(find.byKey(const Key('limitOffer')), findsNothing);
  });

  // PLUS-TRIAL-PLAN: a person who can still get the trial is offered it on the card.
  testWidgets(
    'web, trial unused: Try Plus free for 3 days, logged with trial_days',
    (tester) async {
      await _pump(
        tester,
        code: 'cloud_daily_cap',
        run: '-trial',
        billing: _billing('free', const {
          'cloud_daily_usd': 0.25,
          'max_steps': 40,
        }, trialAvailable: true),
      );
      expect(find.text('Try Plus free for 3 days'), findsOneWidget);
      expect(find.text('Get Plus'), findsNothing);
      expect(
        events.firstWhere((e) => e.$1 == 'limit_card_shown').$2!['trial_days'],
        3,
      );
      await tester.tap(find.byKey(const Key('limitOfferGet')));
      await tester.pump();
      expect(
        events.lastWhere((e) => e.$1 == 'limit_card_action').$2!['trial_days'],
        3,
      );
      await tester.pumpAndSettle();
    },
  );

  testWidgets('web, trial used: Get Plus, trial_days 0', (tester) async {
    await _pump(
      tester,
      code: 'cloud_daily_cap',
      run: '-trial-used',
      billing: _billing('free', const {
        'cloud_daily_usd': 0.25,
        'max_steps': 40,
      }, trialAvailable: false),
    );
    expect(find.text('Get Plus'), findsOneWidget);
    expect(
      events.firstWhere((e) => e.$1 == 'limit_card_shown').$2!['trial_days'],
      0,
    );
  });

  test(
    'in a store, only the trial the store confirmed, and only from Free',
    () {
      final plus = _catalog.plans.firstWhere((p) => p.code == 'plus');
      const product = StoreProduct(id: 'ai.casama.plus', price: r'$14.99');
      int? days(BillingSummary b, Map<String, int> confirmed) =>
          offeredTrialDays(
            billing: b,
            plan: plus,
            storeChannel: true,
            source: 'app_store',
            products: const {'ai.casama.plus': product},
            storeTrials: confirmed,
          );
      final free = _billing('free', const {}, trialAvailable: true);
      expect(days(free, const {'ai.casama.plus': 3}), 3);
      // The plan's web trial is never promised in a store.
      expect(days(free, const {}), isNull);
      expect(
        days(_billing('plus', const {}), const {'ai.casama.plus': 3}),
        isNull,
      );
    },
  );
}
