import 'package:casama/features/admin/admin_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'admin_test_helpers.dart';
import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

// Admin → Revenue (docs/ADMIN-VISIBILITY-PLAN.md §4 items 1 and 9).
void main() {
  AdminRevenuePeriod period({int fresh = 0, int ended = 0}) =>
      AdminRevenuePeriod(
        charges: 3,
        grossUsd: 165,
        netUsd: 153,
        refundedUsd: 20,
        refunds: 1,
        unpricedCharges: 0,
        payingUsers: 2,
        arpuUsd: 82.5,
        newSubscribers: fresh,
        reactivated: 1,
        churned: ended,
        trialsStarted: 4,
        trialsConverted: 1,
        mrrEndUsd: 27.5,
      );

  for (final size in [const Size(1200, 2400), const Size(390, 2400)]) {
    testWidgets(
      'Revenue shows MRR, moves, plans, countries and promotions at ${size.width.toInt()} wide',
      (tester) async {
        await setSize(tester, size);
        final backend = FakeBackend()
          ..billingEnabled = true
          ..revenue = fakeAdminRevenue(
            mrrUsd: 27.5,
            paying: 2,
            current: period(fresh: 1, ended: 1),
            byPlan: [
              AdminRevenuePlan(
                planCode: 'plus',
                name: 'Plus',
                subscribers: 1,
                mrrUsd: 15,
                charges: 1,
                grossUsd: 10,
                netUsd: 9,
                previousGrossUsd: 0,
              ),
            ],
            byCountry: [
              for (var i = 0; i < 12; i++)
                AdminRevenueCountry(
                  country: 'C$i',
                  payingUsers: 1,
                  charges: 1,
                  grossUsd: 12 - i,
                  netUsd: 10,
                  previousGrossUsd: 0,
                ),
            ],
            promotions: AdminRevenuePromotions(
              codes: [
                AdminRevenueCode(
                  code: 'SPRING',
                  charges: 1,
                  redeemers: 1,
                  grossUsd: 10,
                  netUsd: 9,
                  discountUsd: 5,
                  retained: 1,
                ),
              ],
              compsStarted: 3,
              compsPaid: 1,
              resets: [
                AdminRevenueReset(
                  campaignId: 'c1',
                  name: 'Spring reset',
                  used: 2,
                  upgraded: 1,
                ),
              ],
            ),
          );
        await tester.pumpWidget(harness(backend, const AdminScreen()));
        await tester.pumpAndSettle();
        await unlockAdmin(tester);
        await openAdminSection(tester, 'revenue');
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(backend.revenueQueries.last, (days: 30, from: null, to: null));
        expect(find.byKey(const Key('revenueMrr')), findsOneWidget);
        expect(find.text(r'$27.50'), findsWidgets);
        expect(find.text(r'$330.00'), findsOneWidget);
        expect(find.text('1 of 4 (25%)'), findsOneWidget);
        expect(find.byKey(const Key('revenueMrrChart')), findsOneWidget);
        expect(find.byKey(const Key('revenuePlan-plus')), findsOneWidget);
        // Ten countries, then the rest behind "+2 more".
        expect(find.byKey(const Key('revenueCountry-C9')), findsOneWidget);
        expect(find.byKey(const Key('revenueCountry-C10')), findsNothing);
        await tester.ensureVisible(find.text('+2 more'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(TextButton, '+2 more'));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('revenueCountry-C11')), findsOneWidget);
        expect(find.byKey(const Key('revenueCode-SPRING')), findsOneWidget);
        expect(find.text('1 of 3 (33%)'), findsOneWidget); // free plans → paid
        expect(find.text('1 of 2'), findsOneWidget);

        // Back to the top of the (lazy) list, where the range chips are.
        await tester.fling(
          find.byKey(const Key('revenuePromotions')),
          const Offset(0, 4000),
          6000,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('1 year'));
        await tester.pumpAndSettle();
        expect(backend.revenueQueries.last, (days: 365, from: null, to: null));
        expect(tester.takeException(), isNull);
      },
    );
  }
}
