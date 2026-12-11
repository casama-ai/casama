import 'package:casama/features/admin/users_tab.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

/// Admin → Users counts every account, not only the loaded page (ADMIN-VISIBILITY-PLAN).
class _Backend extends FakeBackend {
  _Backend({this.serverCounts = true});

  /// False plays an older server that returns no `counts` (and filters nothing itself here).
  final bool serverCounts;
  final filters = <String?>[];

  @override
  Future<List<AdminUser>> adminUsers() async => [
    // 55 active accounts fill the first page of 50; the 5 resting ones sit past it.
    for (var i = 0; i < 55; i++)
      _user('a$i', 'active$i@example.com', AdminUserInactivityStateEnum.active),
    for (var i = 0; i < 5; i++)
      _user(
        'r$i',
        'resting$i@example.com',
        AdminUserInactivityStateEnum.resting,
      ),
  ];

  @override
  Future<AdminUserList> adminUsersPage({
    String? query,
    String? filter,
    String? sort,
    String? platform,
    String? source,
    String? country,
    DateTime? joinedFrom,
    DateTime? joinedTo,
    bool excludeTeam = false,
    int limit = 200,
    int offset = 0,
  }) async {
    filters.add(filter);
    if (serverCounts) {
      return super.adminUsersPage(
        query: query,
        filter: filter,
        sort: sort,
        limit: limit,
        offset: offset,
      );
    }
    final page = await super.adminUsersPage(
      query: query,
      sort: sort,
      limit: limit,
      offset: offset,
    );
    return AdminUserList(
      items: page.items,
      total: page.total,
      hasMore: page.hasMore,
    );
  }
}

AdminUser _user(String id, String email, AdminUserInactivityStateEnum state) =>
    AdminUser(
      id: id,
      email: email,
      createdAt: DateTime(2026),
      lastSignInAt: null,
      orgs: 1,
      lastActiveAt: DateTime.now().subtract(const Duration(days: 1)),
      inactivityState: state,
      keep: false,
    );

Future<_Backend> _open(WidgetTester tester, _Backend backend) async {
  await setSize(tester, const Size(1300, 900));
  await tester.pumpWidget(harness(backend, const Scaffold(body: UsersTab())));
  await tester.pumpAndSettle();
  return backend;
}

Finder _chipCount(String filter, String count) => find.descendant(
  of: find.byKey(Key('adminFilter-_UserFilter.$filter')),
  matching: find.text(count),
);

void main() {
  testWidgets(
    'chips count every account and a filter lists accounts past the first page',
    (tester) async {
      final backend = await _open(tester, _Backend());
      expect(_chipCount('all', '60'), findsOneWidget);
      expect(_chipCount('resting', '5'), findsOneWidget);

      await tester.tap(
        find.byKey(const Key('adminFilter-_UserFilter.resting')),
      );
      await tester.pumpAndSettle();
      expect(backend.filters.last, 'resting');
      final list = find.byKey(const Key('adminUsersList'));
      expect(
        find.descendant(of: list, matching: find.text('resting4@example.com')),
        findsOneWidget,
      );
      // The other chips keep their full counts while one is picked.
      expect(_chipCount('all', '60'), findsOneWidget);
    },
  );

  testWidgets(
    'an older server without counts keeps filtering the loaded rows',
    (tester) async {
      final backend = await _open(tester, _Backend(serverCounts: false));
      await tester.tap(
        find.byKey(const Key('adminFilter-_UserFilter.resting')),
      );
      await tester.pumpAndSettle();
      expect(backend.filters.every((f) => f == 'all'), isTrue);
    },
  );
}
