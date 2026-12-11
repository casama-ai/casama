import 'package:casama/core/providers.dart' show backendProvider;
import 'package:casama/features/admin/admin_nav.dart';
import 'package:casama/features/admin/ui/admin_ui.dart';
import 'package:casama/features/admin/user_detail_view.dart';
import 'package:casama/features/admin/users_tab.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

/// Admin → Users drill-down, plan filters, saved views and export, and the user detail's runs,
/// payments and links (docs/ADMIN-VISIBILITY-PLAN.md §3-§5).
class _Backend extends FakeBackend {
  @override
  Future<List<AdminUser>> adminUsers() async => [
    _user('u1', 'payer@example.com', paid: true, plan: 'plus', platform: 'ios', country: 'PH', cost: 3.5),
    _user('u2', 'trial@example.com', trial: true, plan: 'plus', platform: 'android'),
    _user('u3', 'free@example.com'),
    _user('u4', 'team@example.com', team: true),
  ];
}

AdminUser _user(
  String id,
  String email, {
  bool paid = false,
  bool trial = false,
  bool team = false,
  String? plan,
  String? platform,
  String? country,
  num cost = 0,
}) => AdminUser(
  id: id,
  email: email,
  createdAt: DateTime.now().subtract(const Duration(days: 3)),
  lastSignInAt: null,
  orgs: 1,
  lastActiveAt: DateTime.now().subtract(const Duration(hours: 5)),
  inactivityState: AdminUserInactivityStateEnum.active,
  keep: false,
  team: team,
  owner: false,
  paid: paid,
  trial: trial,
  planCode: plan,
  platform: platform,
  country: country,
  cost30dUsd: cost,
  messages30d: 4,
);

Finder _inList(String text) => find.descendant(of: find.byKey(const Key('adminUsersList')), matching: find.text(text));

void main() {
  tearDown(() => debugAdminCsvShare = null);

  testWidgets('plan filters ask the server and rows show plan and platform', (tester) async {
    await setSize(tester, const Size(1300, 1000));
    final backend = _Backend();
    await tester.pumpWidget(harness(backend, const Scaffold(body: UsersTab())));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('adminUsersCard-paid')), findsOneWidget);
    expect(find.byKey(const Key('adminUsersCard-cameBack')), findsOneWidget);
    expect(find.textContaining('iOS'), findsWidgets);

    await tester.tap(find.byKey(const Key('adminFilter-_UserFilter.paid')));
    await tester.pumpAndSettle();
    expect(backend.usersPageCalls.last['filter'], 'paid');
    expect(_inList('payer@example.com'), findsOneWidget);
    expect(_inList('free@example.com'), findsNothing);

    await tester.tap(find.byKey(const Key('adminUsersCustomersOnly')));
    await tester.pumpAndSettle();
    expect(backend.usersPageCalls.last['excludeTeam'], true);
    expect(find.byKey(const Key('adminUsersClearNarrowing')), findsOneWidget);
  });

  testWidgets('a jump from another section opens the people behind the number', (tester) async {
    await setSize(tester, const Size(1300, 1000));
    final backend = _Backend();
    final container = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(container.dispose);
    container.read(adminUsersJumpProvider.notifier).set(const AdminUsersView(filter: 'trial', excludeTeam: true));
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: harness(backend, const Scaffold(body: UsersTab()))),
    );
    await tester.pumpAndSettle();
    final first = backend.usersPageCalls.first;
    expect(first['filter'], 'trial');
    expect(first['excludeTeam'], true);
  });

  testWidgets('the view survives leaving the section', (tester) async {
    await setSize(tester, const Size(1300, 1000));
    final backend = _Backend();
    final container = ProviderContainer(overrides: [backendProvider.overrideWithValue(backend)]);
    addTearDown(container.dispose);
    Widget app(Widget child) => UncontrolledProviderScope(container: container, child: harness(backend, Scaffold(body: child)));
    // harness makes its own scope; share the saved views by reading them from the outer one.
    final views = container.read(adminSavedViewsProvider);
    await tester.pumpWidget(
      app(ProviderScope(overrides: [adminSavedViewsProvider.overrideWithValue(views)], child: const UsersTab())),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('adminFilter-_UserFilter.free')));
    await tester.pumpAndSettle();
    expect(views.peek('users')?['filter'], 'free');

    await tester.pumpWidget(app(const SizedBox()));
    backend.usersPageCalls.clear();
    await tester.pumpWidget(
      app(ProviderScope(overrides: [adminSavedViewsProvider.overrideWithValue(views)], child: const UsersTab())),
    );
    await tester.pumpAndSettle();
    expect(backend.usersPageCalls.first['filter'], 'free');
  });

  testWidgets('CSV export takes every matching user from the server', (tester) async {
    await setSize(tester, const Size(1300, 1000));
    final backend = _Backend();
    String? csv;
    debugAdminCsvShare = (name, data) async => csv = data;
    await tester.pumpWidget(harness(backend, const Scaffold(body: UsersTab())));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('adminCsv-casama-users')));
    await tester.pumpAndSettle();
    expect(backend.usersPageCalls.last['limit'], 5000);
    expect(csv, startsWith('id,email,joined'));
    expect(csv, contains('payer@example.com'));
    expect(csv, contains('team@example.com'));
  });

  test('CSV cells are quoted when they need it', () {
    expect(adminCsv(['a', 'b'], [
      ['x,y', 'say "hi"'],
    ]), 'a,b\r\n"x,y","say ""hi"""');
  });

  testWidgets('user detail shows runs, payments, the funnel and links out', (tester) async {
    await setSize(tester, const Size(900, 2400));
    final backend = FakeBackend();
    final uid = (await backend.adminUsers()).first.id;
    await tester.pumpWidget(harness(backend, Scaffold(body: AdminUserDetailView(userId: uid, onClose: () {}))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('userDetailMessages30d')), findsOneWidget);
    expect(find.byKey(const Key('userDetailPosthog')), findsOneWidget);
    expect(find.byKey(const Key('userDetailSentry')), findsOneWidget);
    expect(find.text('Checkout started'), findsOneWidget);
    expect(find.textContaining('from hit_limit'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const Key('userRun-00000000-0000-0000-0000-0000000000r1')));
    await tester.pumpAndSettle();
    expect(find.textContaining('model_error'), findsOneWidget);
    await tester.tap(find.byKey(const Key('userRun-00000000-0000-0000-0000-0000000000r1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('userRunSheet-00000000-0000-0000-0000-0000000000r1')), findsOneWidget);
  });

  test('PostHog and Sentry links point at the person', () {
    expect(adminPosthogPersonUrl('abc').toString(), 'https://us.posthog.com/project/750357/person/abc');
    final sentry = adminSentryUserUrl('abc');
    expect(sentry.host, 'stackwares-founder.sentry.io');
    expect(sentry.queryParameters['query'], 'user.id:abc');
  });
}
