import 'package:casama/core/admin_device_key.dart';
import 'package:casama/features/admin/activity_log.dart';
import 'package:casama/features/admin/security_tab.dart';
import 'package:casama_sdk/casama_sdk.dart' show AdminAuditEntry;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

/// The owner action log (ADMIN-VISIBILITY-PLAN §4.5): Security's card, the full list and History.
void main() {
  AdminAuditEntry entry(
    int i, {
    String kind = 'owner',
    int status = 200,
    String? targetType,
    String? targetId,
  }) => AdminAuditEntry(
    id: 'a$i',
    at: DateTime.now().subtract(Duration(minutes: i)),
    actorId: 'u1',
    actorEmail: 'owner@example.com',
    kind: kind,
    method: 'PUT',
    route: '/v1/admin/models',
    operation: 'op$i',
    targetType: targetType,
    targetId: targetId,
    summary: 'Action $i',
    status: status,
    details: const {},
    ipCountry: 'PH',
    userAgent: null,
  );

  Finder logList() => find
      .descendant(
        of: find.byType(AdminActivityLogScreen),
        matching: find.byType(Scrollable),
      )
      .first;

  testWidgets(
    'Security shows the latest five and the full list pages and filters',
    (tester) async {
      final backend = FakeBackend();
      backend.adminAuditEntries.addAll([
        for (var i = 0; i < 60; i++)
          entry(
            i,
            kind: i == 3 ? 'agent' : 'owner',
            status: i == 4 ? 403 : 200,
          ),
      ]);
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(body: AdminSecurityTab()),
          overrides: [adminDeviceKeysProvider.overrideWithValue(_NoChip())],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Activity log'), findsOneWidget);
      expect(find.byKey(const ValueKey('adminAudit-a4')), findsOneWidget);
      expect(find.byKey(const ValueKey('adminAudit-a5')), findsNothing);

      await tester.scrollUntilVisible(
        find.byKey(const Key('adminAuditAll')),
        200,
      );
      await tester.tap(find.byKey(const Key('adminAuditAll')));
      await tester.pumpAndSettle();
      expect(find.text('Showing 50 of 60'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byKey(const Key('adminAuditMore')),
        400,
        scrollable: logList(),
      );
      await tester.tap(find.byKey(const Key('adminAuditMore')));
      await tester.pumpAndSettle();
      // Every row is loaded and there's nothing more to load.
      expect(find.byKey(const Key('adminAuditMore')), findsNothing);
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('adminAudit-a59')),
        400,
        scrollable: logList(),
      );

      await tester.scrollUntilVisible(
        find.byKey(const Key('adminFilter-_AuditFilter.refused')),
        -400,
        scrollable: logList(),
      );
      await tester.tap(
        find.byKey(const Key('adminFilter-_AuditFilter.refused')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Showing 1 of 1'), findsOneWidget);
      expect(find.text('Action 4'), findsOneWidget);
    },
  );

  testWidgets('History lists only actions on that target, hidden when none', (
    tester,
  ) async {
    final backend = FakeBackend();
    backend.adminAuditEntries.addAll([
      entry(1, targetType: 'user', targetId: 'u9'),
      entry(2, targetType: 'org', targetId: 'o1'),
    ]);
    await tester.pumpWidget(
      harness(
        backend,
        const Scaffold(
          body: Column(
            children: [
              AdminTargetHistory(targetType: 'user', targetId: 'u9'),
              AdminTargetHistory(targetType: 'org', targetId: 'nothing'),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('History'), findsOneWidget);
    expect(find.text('Action 1'), findsOneWidget);
    expect(find.text('Action 2'), findsNothing);
  });
}

class _NoChip extends AdminDeviceKeys {
  @override
  Future<bool> available() async => false;
  @override
  Future<String?> keyId(String? userId) async => null;
}
