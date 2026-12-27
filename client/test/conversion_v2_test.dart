import 'package:casama_sdk/casama_sdk.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:casama/features/billing/paywall.dart';
import 'package:casama/features/chat/widgets/error_details.dart';
import 'package:casama/features/chat/widgets/limit_card.dart';
import 'package:casama/features/billing/limit_offer.dart';
import 'package:casama/features/chat/widgets/home_action_tiles.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Plan _plan(String code, String name, PlanIntervalEnum interval, {bool def = false}) => Plan(
  code: code,
  name: name,
  interval: interval,
  limits: const {'monthly_credits_usd': 1.5, 'computer_hours': 0},
  priceLabel: '\$49.99 / year',
  web: true,
  storeProductIds: const {},
  paywallDefault: def,
  paywallPopular: def,
);

void main() {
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

  test('Phase 0 limit codes include plan_required, out_of_credits, and computer_hours_exceeded', () {
    expect(limitCardCodes.contains('plan_required'), isTrue);
    expect(limitErrors.contains('plan_required'), isTrue);
    expect(limitOfferKeys.containsKey('plan_required'), isTrue);
    expect(limitOfferKeys.containsKey('out_of_credits'), isTrue);
    expect(limitOfferKeys.containsKey('computer_hours_exceeded'), isTrue);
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
}
