import 'package:casama/features/admin/admin_screen.dart';
import 'package:casama/features/admin/health_tab.dart';
import 'package:casama/features/admin/promotions_tab.dart';
import 'package:casama/features/admin/trust_safety_tab.dart';
import 'package:casama/features/admin/user_detail_view.dart';
import 'package:casama/features/admin/workspace_detail_view.dart';
import 'package:casama/features/owner_live/owner_live_journey.dart';
import 'package:casama/features/owner_live/owner_live_models.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'admin_test_helpers.dart';
import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('AdminUserDetailView displays spend, messages, workspaces and actions', (tester) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    final users = await backend.adminUsers();
    final uid = users.first.id;
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(body: AdminUserDetailView(userId: uid, onClose: () {})),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(Key('adminUserDetail-$uid')), findsOneWidget);
    expect(find.text('30d Spend'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
    expect(find.text('Usage & Spend'), findsOneWidget);
  });

  testWidgets('AdminWorkspaceDetailView displays members and usage', (tester) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    final orgs = await backend.adminOrgs();
    final oid = orgs.first.id;
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(body: AdminWorkspaceDetailView(orgId: oid, onClose: () {})),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(Key('adminOrgDetail-$oid')), findsOneWidget);
    expect(find.text('Usage & Spend'), findsOneWidget);
  });

  testWidgets('AdminScreen deep-links straight to user detail via ?tab=users&user=<id>', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = FakeBackend();
    final uid = (await backend.adminUsers()).first.id;
    await tester.pumpWidget(
      harness(backend, AdminScreen(tab: 'users', user: uid)),
    );
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    expect(find.byKey(const Key('adminInspectorPanel')), findsOneWidget);
    expect(find.byKey(Key('adminUserDetail-$uid')), findsOneWidget);
  });

  testWidgets('AdminScreen omnibox finds users and opens detail panel', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = FakeBackend();
    final u = (await backend.adminUsers()).first;
    final query = (u.email ?? u.id).substring(0, 4);
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    await tester.enterText(find.byKey(const Key('adminConsoleSearch')), query);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    final hit = find.byKey(Key('adminEntityFind-user-${u.id}'));
    expect(hit, findsOneWidget);
    await tester.tap(hit);
    await tester.pumpAndSettle();
    expect(find.byKey(Key('adminUserDetail-${u.id}')), findsOneWidget);
  });

  testWidgets('omnibox finds waitlist entries and opens a kind with more results with the query filled', (tester) async {
    await setSize(tester, const Size(1300, 900));
    final backend = FakeBackend()..searchMore = {'waitlist': true};
    await tester.pumpWidget(harness(backend, const AdminScreen()));
    await tester.pumpAndSettle();
    await unlockAdmin(tester);
    await tester.enterText(find.byKey(const Key('adminConsoleSearch')), 'ben@ex');
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminEntityFind-waitlist-e2')), findsOneWidget);
    await tester.tap(find.byKey(const Key('adminSeeAll-waitlist')));
    await tester.pumpAndSettle();
    // The Waitlist section opened and asked the server for the query.
    expect(backend.waitlistQueries.last, 'ben@ex');
  });

  testWidgets('TrustSafetyTab switches between Reports, Abuse, and Rules & Overrides', (tester) async {
    await setSize(tester, const Size(1000, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const Scaffold(body: TrustSafetyTab())));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('trustSafetySubTabs')), findsOneWidget);
    await tester.tap(find.text('Rules & Overrides'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminAbuseSettingsCard')), findsOneWidget);
    expect(find.byKey(const Key('addAbuseOverrideBtn')), findsOneWidget);
  });

  testWidgets('PromotionsTab switches between Discounts, Free plans, and Resets', (tester) async {
    await setSize(tester, const Size(1000, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(harness(backend, const Scaffold(body: PromotionsTab())));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('promotionsSubTabs')), findsOneWidget);
  });

  testWidgets('HealthTab shows Failed Runs sub-tab', (tester) async {
    await setSize(tester, const Size(1000, 900));
    final backend = FakeBackend()
      ..fakeFailedRuns = [
        AdminFailedRun(
          id: '11111111-1111-4111-8111-111111111111',
          createdAt: DateTime.now().toUtc(),
          orgId: '00000000-0000-4000-8000-000000000001',
          orgName: 'Test Org',
          userId: null,
          userEmail: null,
          botId: null,
          botName: 'Helper',
          trigger: 'chat',
          model: 'openai/gpt-4o',
          errorCode: 'upstream_timeout',
          errorMessage: 'Provider timed out',
        ),
      ];
    await tester.pumpWidget(harness(backend, const Scaffold(body: HealthTab(initialSubTab: 'failures'))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminFailedRunsList')), findsOneWidget);
    // Once as the error-code chip at the top, once on the run.
    expect(find.text('upstream_timeout'), findsNWidgets(2));
    expect(find.byKey(const Key('failedRunsByCode')), findsOneWidget);
    expect(find.text('1 failed run'), findsOneWidget);
    // Team runs are left out until asked for.
    expect(backend.failedRunsPageCalls.last, '24:0:false:');
    await tester.tap(find.byKey(const Key('failedRunsIncludeTeam')));
    await tester.pumpAndSettle();
    expect(backend.failedRunsPageCalls.last, '24:0:true:');
  });

  testWidgets('HealthTab failed runs page past 200 and filter by error code', (tester) async {
    await setSize(tester, const Size(1000, 900));
    AdminFailedRun run(int i, String code) => AdminFailedRun(
      id: '11111111-1111-4111-8111-${i.toString().padLeft(12, '0')}',
      createdAt: DateTime.now().toUtc(),
      orgId: '00000000-0000-4000-8000-000000000001',
      orgName: 'Test Org',
      userId: null,
      userEmail: null,
      botId: null,
      botName: null,
      trigger: null,
      model: null,
      errorCode: code,
      errorMessage: null,
    );
    final backend = FakeBackend()..fakeFailedRuns = [for (var i = 0; i < 230; i++) run(i, i < 210 ? 'boom' : 'slow')];
    await tester.pumpWidget(harness(backend, const Scaffold(body: HealthTab(initialSubTab: 'failures'))));
    await tester.pumpAndSettle();
    expect(find.text('Showing 200 of 230'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('failedRunsLoadMore')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('failedRunsLoadMore')));
    await tester.pumpAndSettle();
    expect(backend.failedRunsPageCalls, contains('24:200:false:'));
    expect(find.byKey(const Key('failedRunsLoadMore')), findsNothing);
    await tester.ensureVisible(find.byKey(const Key('failedRunsCode-slow')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('failedRunsCode-slow')));
    await tester.pumpAndSettle();
    expect(backend.failedRunsPageCalls.last, '24:0:false:slow');
    expect(find.text('20 failed runs'), findsOneWidget);
  });

  testWidgets('LiveJourneySheet displays enriched usage stats and Full profile button', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend();
    backend.liveJourneys['j-1'] = LiveJourneyDetail(
        journey: const LiveJourney(id: 'j-1'),
        events: const [],
        person: LiveJourneyPerson(
          userId: 'u-123',
          email: 'alice@example.com',
          name: 'Alice',
          messages: 15,
          bots: 2,
          cost30dUsd: 3.45,
          activeDays30d: 6,
          topModel: 'anthropic/claude-sonnet',
        ),
      );
    await tester.pumpWidget(
      harness(backend, const Scaffold(body: LiveJourneySheet(journeyId: 'j-1'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('\$3.45'), findsOneWidget);
    expect(find.text('anthropic/claude-sonnet'), findsOneWidget);
    expect(find.text('Full profile & usage'), findsOneWidget);
  });

  testWidgets('AdminUserDetailView wipes account after email confirmation and optional eligibility reset', (
    tester,
  ) async {
    await setSize(tester, const Size(900, 1200));
    final backend = FakeBackend();
    final users = await backend.adminUsers();
    final target = users.firstWhere((u) => u.owner != true);
    var closed = false;
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(
          body: AdminUserDetailView(
            userId: target.id,
            onClose: () => closed = true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('userDetailWipeBtn')));
    await tester.pumpAndSettle();

    // Confirm button starts disabled until email matches.
    final confirmBtn = find.byKey(const Key('confirmWipeUser'));
    expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNull);

    await tester.tap(find.byKey(const Key('wipeResetEligibility')));
    await tester.pumpAndSettle();

    final expected = target.email ?? target.id;
    await tester.enterText(find.byKey(const Key('wipeConfirmEmailInput')), expected);
    await tester.pumpAndSettle();

    // Paid workspace requires explicit allowPaid opt-in before confirm is enabled.
    if (find.byKey(const Key('wipeAllowPaid')).evaluate().isNotEmpty) {
      expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNull);
      await tester.tap(find.byKey(const Key('wipeAllowPaid')));
      await tester.pumpAndSettle();
    }
    expect(tester.widget<FilledButton>(confirmBtn).onPressed, isNotNull);

    await tester.tap(confirmBtn);
    await tester.pumpAndSettle();

    expect(backend.wipedUsers, hasLength(1));
    expect(backend.wipedUsers.single.userId, target.id);
    expect(backend.wipedUsers.single.confirmEmail, expected);
    expect(backend.wipedUsers.single.resetEligibility, isTrue);
    expect(backend.wipedUsers.single.allowPaid, isTrue);
    expect(closed, isTrue);
  });
}
