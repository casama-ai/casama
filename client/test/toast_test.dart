import 'package:casama/core/widgets.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:casama/l10n/delegates.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  String? clipboard;
  setUp(() {
    clipboard = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            clipboard = (call.arguments as Map)['text'] as String?;
          }
          return null;
        });
  });

  Widget app(void Function(BuildContext) onTap) => MaterialApp(
    localizationsDelegates: testLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => onTap(context),
          child: const Text('Go'),
        ),
      ),
    ),
  );

  testWidgets('an error message has a Copy button that copies its full text', (
    tester,
  ) async {
    await tester.pumpWidget(
      app((c) => showError(c, StateError('token refresh failed'))),
    );
    await tester.tap(find.text('Go'));
    await tester.pumpAndSettle();

    expect(find.byIcon(LucideIcons.circleAlert), findsOneWidget);
    expect(find.byTooltip('Copy'), findsOneWidget);
    await tester.tap(find.byKey(const Key('toastCopy')));
    await tester.pump();
    expect(clipboard, contains('token refresh failed'));
    expect(find.byIcon(LucideIcons.check), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byIcon(LucideIcons.copy), findsOneWidget);
  });

  testWidgets(
    'success, warning and plain messages have their own icon and no Copy button',
    (tester) async {
      for (final (show, icon) in [
        ((BuildContext c) => showSuccess(c, 'Saved'), LucideIcons.circleCheck),
        (
          (BuildContext c) => showWarning(c, 'Check the email'),
          LucideIcons.triangleAlert,
        ),
        ((BuildContext c) => showMessage(c, 'Copied'), LucideIcons.info),
      ]) {
        await tester.pumpWidget(app(show));
        await tester.tap(find.text('Go'));
        await tester.pumpAndSettle();
        expect(find.byIcon(icon), findsOneWidget);
        expect(find.byKey(const Key('toastCopy')), findsNothing);
        ScaffoldMessenger.of(tester.element(find.text('Go')))
            .removeCurrentSnackBar();
        await tester.pumpAndSettle();
      }
    },
  );

  testWidgets(
    'billing/upgrade error toasts show an Upgrade button that opens the paywall or credits flow',
    (tester) async {
      final prevPaywall = onPaymentRequired;
      final prevCredits = onOutOfCredits;
      addTearDown(() {
        onPaymentRequired = prevPaywall;
        onOutOfCredits = prevCredits;
      });

      String? paywallReason;
      String? paywallSource;
      var creditsOpened = 0;
      onPaymentRequired = (_, msg, source) async {
        paywallReason = msg;
        paywallSource = source;
      };
      onOutOfCredits = (_) async => creditsOpened++;

      DioException httpError(int status, String code, String message) {
        final req = RequestOptions(path: '/v1/computers/c1/start');
        return DioException.badResponse(
          statusCode: status,
          requestOptions: req,
          response: Response<Map<String, dynamic>>(
            requestOptions: req,
            statusCode: status,
            data: <String, dynamic>{
              'type': 'about:blank',
              'status': status,
              'code': code,
              'title': message,
              'detail': message,
            },
          ),
        );
      }

      // 1. computer_hours_exceeded (402) shows Upgrade and opens paywall.
      await tester.pumpWidget(
        app(
          (c) => showError(
            c,
            httpError(
              402,
              'computer_hours_exceeded',
              'The workspace used its computer hours for this month.',
            ),
          ),
        ),
      );
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();
      expect(find.text('Upgrade'), findsOneWidget);
      await tester.tap(find.text('Upgrade'));
      await tester.pumpAndSettle();
      expect(paywallReason, contains('computer hours'));
      expect(paywallSource, 'limit_toast');

      // 2. out_of_credits (402) shows Upgrade and opens credits flow.
      await tester.pumpWidget(
        app(
          (c) => showError(
            c,
            httpError(402, 'out_of_credits', 'Out of credits'),
          ),
        ),
      );
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();
      expect(find.text('Upgrade'), findsOneWidget);
      await tester.tap(find.text('Upgrade'));
      await tester.pumpAndSettle();
      expect(creditsOpened, 1);

      // 3. Self-hosted license error (402) does not show Upgrade.
      await tester.pumpWidget(
        app(
          (c) => showError(
            c,
            httpError(402, 'license_expired', 'License expired'),
          ),
        ),
      );
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();
      expect(find.text('Upgrade'), findsNothing);
    },
  );
}
