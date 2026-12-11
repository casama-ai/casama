import 'package:casama/features/admin/workspace_detail_view.dart';
import 'package:casama/features/admin/workspaces_tab.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

/// Admin → Workspaces paging and the workspace detail (docs/ADMIN-VISIBILITY-PLAN.md §2-§4).
class _ManyOrgs extends FakeBackend {
  @override
  Future<List<AdminOrg>> adminOrgs() async => [
    for (var i = 0; i < 60; i++)
      AdminOrg(
        id: 'org-$i',
        name: 'Workspace $i',
        planCode: 'pro',
        limits: const {},
        members: 1,
        bots: 1,
        cost30dUsd: 1,
        suspendedAt: null,
        suspendedReason: null,
        team: false,
        createdAt:
            '2026-11-${(i % 28 + 1).toString().padLeft(2, '0')}T00:00:00Z',
      ),
    AdminOrg(
      id: 'org-team',
      name: 'Our team',
      planCode: 'pro',
      limits: const {},
      members: 1,
      bots: 1,
      cost30dUsd: 100,
      suspendedAt: null,
      suspendedReason: null,
      team: true,
    ),
  ];
}

Future<void> _detail(WidgetTester tester, FakeBackend backend) async {
  await setSize(tester, const Size(900, 2400));
  final oid = (await backend.adminOrgs()).first.id;
  await tester.pumpWidget(
    harness(
      backend,
      Scaffold(
        body: AdminWorkspaceDetailView(orgId: oid, onClose: () {}),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'the workspace list pages from the server and its totals leave out team spend',
    (tester) async {
      await setSize(tester, const Size(1300, 900));
      await tester.pumpWidget(
        harness(_ManyOrgs(), const Scaffold(body: WorkspacesTab())),
      );
      await tester.pumpAndSettle();
      expect(find.text('Showing 50 of 61'), findsOneWidget);
      // 61 workspaces, and $60 of spend: the team's $100 isn't a customer's.
      expect(find.text('61'), findsWidgets);
      expect(find.textContaining(r'$60'), findsWidgets);
      expect(find.text('Team'), findsWidgets);

      final more = find.byKey(const Key('adminWorkspacesLoadMore'));
      await tester.scrollUntilVisible(
        more,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(more);
      await tester.pumpAndSettle();
      expect(find.text('Showing 50 of 61'), findsNothing);
      expect(find.byKey(const Key('adminWorkspacesLoadMore')), findsNothing);
    },
  );

  testWidgets(
    'the workspace detail shows plan, models, people and per-bot activity',
    (tester) async {
      await _detail(tester, FakeBackend());
      expect(find.text('Plan status'), findsOneWidget);
      expect(find.text('Top models (30d)'), findsOneWidget);
      expect(find.text('openai/gpt-4o'), findsOneWidget);
      expect(find.byKey(const Key('wsRunsSparkline')), findsOneWidget);
      expect(find.textContaining('Joined'), findsWidgets);
      final bot = find.byKey(
        const Key('wsBot-00000000-0000-4000-8000-000000000000'),
      );
      expect(bot, findsOneWidget);
      expect(
        find.descendant(
          of: bot,
          matching: find.textContaining('12 runs (1 failed)'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bot, matching: find.textContaining('telegram')),
        findsOneWidget,
      );
      // Further down the list, which builds rows as they scroll in.
      await tester.scrollUntilVisible(
        find.byKey(const Key('wsComputer-00000000-0000-4000-a000-000000000001')),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('Channels', findRichText: true), findsOneWidget);
      expect(find.textContaining('Computers', findRichText: true), findsOneWidget);
      expect(find.textContaining('2.5 h in 30d'), findsOneWidget);
      // Nothing is capped, so nothing to show in whole.
      expect(find.byKey(const Key('wsShowAll-bots')), findsNothing);
    },
  );

  testWidgets('a capped list counts every row and opens in whole', (
    tester,
  ) async {
    final backend = FakeBackend()..orgDetailBots = 60;
    await _detail(tester, backend);
    final showAll = find.byKey(const Key('wsShowAll-bots'));
    expect(showAll, findsOneWidget);
    expect(find.text('Show all 60'), findsOneWidget);
    expect(
      find.byKey(const Key('wsBot-00000000-0000-4000-8000-000000000059')),
      findsNothing,
    );

    await tester.ensureVisible(showAll);
    await tester.tap(showAll);
    await tester.pumpAndSettle();
    final sheet = find.byKey(const Key('wsFullList-bots'));
    expect(sheet, findsOneWidget);
    final last = find.descendant(
      of: sheet,
      matching: find.byKey(
        const Key('wsBot-00000000-0000-4000-8000-000000000059'),
      ),
    );
    await tester.scrollUntilVisible(
      last,
      400,
      scrollable: find
          .descendant(of: sheet, matching: find.byType(Scrollable))
          .first,
    );
    expect(last, findsOneWidget);
  });
}
