// Fix 16: an approval (or another notification that needs the person) arriving while the app is
// open shows a banner on every platform, not only a badge.
import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/home/home_shell.dart';
import 'package:casama/features/inbox/in_app_alert.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';
import 'package:casama/l10n/delegates.dart';

NotificationView _n(
  String id,
  String kind, {
  String? link,
  String title = 'Ada needs approval',
  String? botId,
  String? conversationId,
}) => NotificationView(
  id: id,
  kind: kind,
  title: title,
  body: 'Send the invoice to Acme?',
  link: link,
  createdAt: DateTime.now(),
  botId: botId,
  conversationId: conversationId,
);

Widget _app(FakeBackend backend, {String start = '/'}) {
  final router = GoRouter(
    initialLocation: start,
    routes: [
      ShellRoute(
        builder: (_, s, child) =>
            InAppAlertBanner(location: s.uri.path, child: child),
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const Scaffold(body: Text('home')),
          ),
          GoRoute(
            path: '/bots/:id/chat',
            builder: (_, s) => Scaffold(
              body: Text('chat ${s.pathParameters['id']} ${s.uri.queryParameters['c']}'),
            ),
          ),
          GoRoute(
            path: '/approvals/:id',
            builder: (_, s) =>
                Scaffold(body: Text('approval ${s.pathParameters['id']}')),
          ),
        ],
      ),
    ],
  );
  return ProviderScope(
    overrides: [backendProvider.overrideWithValue(backend)],
    child: MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: testLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
}

void main() {
  testWidgets('an approval that arrives shows a banner that opens it', (
    tester,
  ) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
    backend.notificationsController.add(
      _n('n9', 'approval_request', link: '/approvals/a9'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsOneWidget);
    expect(find.text('Ada needs approval'), findsOneWidget);
    await tester.tap(find.byKey(const Key('inAppAlertOpen')));
    await tester.pumpAndSettle();
    expect(find.text('approval a9'), findsOneWidget);
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
    expect(backend.readNotifications, contains('n9'));
  });

  testWidgets('an approval asked in a chat opens that chat, where its card is', (
    tester,
  ) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n8', 'approval_request', link: '/approvals/a8', botId: 'b1', conversationId: 'c1'),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('inAppAlertOpen')));
    await tester.pumpAndSettle();
    expect(find.text('chat b1 c1'), findsOneWidget);
  });

  // Build 134 (Mac U1, Windows U2, Linux U9): the banner covered the chat header and its buttons,
  // and didn't say whose it was. On a desktop it sits bottom right and names the bot.
  testWidgets('on a desktop the banner sits bottom right, clear of the header, and names its bot', (
    tester,
  ) async {
    await setSize(tester, const Size(1200, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n7', 'approval_request', link: '/approvals/appr1', botId: botId, conversationId: 'c1'),
    );
    await tester.pumpAndSettle();
    final box = tester.getRect(find.byKey(const Key('inAppAlert')));
    expect(box.bottom, greaterThan(700), reason: 'docked to the bottom');
    expect(box.top, greaterThan(400), reason: 'nowhere near the chat header');
    expect(box.right, greaterThan(1100), reason: 'on the right');
    expect(find.byKey(const Key('inAppAlertChatLabel')), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('inAppAlertChatLabel'))).data,
      'Ada',
    );
  });

  testWidgets('on a phone the banner stays at the top, clear of the message box', (tester) async {
    await setSize(tester, const Size(390, 844));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    backend.notificationsController.add(_n('n6', 'approval_request', link: '/approvals/a6'));
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byKey(const Key('inAppAlert'))).top, lessThan(200));
  });

  // The customer's build 117 round (Windows): "needs your approval" popped up after Allow.
  testWidgets('an approval already decided when its notice arrives shows no banner', (tester) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend()..decisions['appr1'] = 'approved';
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n7', 'approval_request', link: '/approvals/appr1', botId: botId),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
  });

  testWidgets('a pending approval shows, and goes once it is decided elsewhere', (tester) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n8', 'approval_request', link: '/approvals/appr1', botId: botId),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsOneWidget);
    // Allowed from the chat card (or another device): the pending list reloads without it.
    await backend.decideApproval('appr1', approve: true);
    final container = ProviderScope.containerOf(tester.element(find.byKey(const Key('inAppAlert'))));
    container.invalidate(approvalsProvider);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
    expect(container.read(inAppAlertProvider), isNull);
  });

  test('alertApprovalId reads the approval from the link, for approvals only', () {
    expect(alertApprovalId(_n('a', 'approval_request', link: '/approvals/x1')), 'x1');
    expect(alertApprovalId(_n('b', 'takeover', link: '/approvals/x1')), isNull);
    expect(alertApprovalId(_n('c', 'approval_request', link: '/bots/b/chat')), isNull);
  });

  testWidgets('it hides itself, can be dismissed, and skips plain updates', (
    tester,
  ) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend));
    await tester.pumpAndSettle();
    // A plain reply is a badge, not a banner.
    backend.notificationsController.add(
      _n('n1', 'bot_message', title: 'Ada replied'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);

    backend.notificationsController.add(
      _n('n2', 'takeover', title: 'Ada needs your hands'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsOneWidget);
    await tester.tap(find.byKey(const Key('inAppAlertDismiss')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);

    backend.notificationsController.add(
      _n('n3', 'secret', title: 'Ada needs a key'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsOneWidget);
    await tester.pump(InAppAlertBanner.showFor + const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
  });

  testWidgets('no banner for the screen already open', (tester) async {
    await setSize(tester, const Size(1000, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(_app(backend, start: '/approvals/a9'));
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n9', 'approval_request', link: '/approvals/a9'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsNothing);
  });

  testWidgets('the app shell carries the banner', (tester) async {
    await setSize(tester, const Size(1200, 900));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(
        backend,
        const HomeShell(location: '/settings/privacy', child: Text('screen')),
      ),
    );
    await tester.pumpAndSettle();
    backend.notificationsController.add(
      _n('n9', 'approval_request', link: '/approvals/a9'),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('inAppAlert')), findsOneWidget);
  });
}
