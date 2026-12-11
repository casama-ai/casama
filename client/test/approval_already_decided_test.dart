import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/chat/widgets/chat_widgets.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:casama_api/casama_api.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_backend.dart';

/// The server says the card was already decided (elsewhere, or a routine's card the run stopped
/// waiting for, 2026-12-10).
class _DecidedBackend extends FakeBackend {
  @override
  Future<Approval> decideApproval(
    String approvalId, {
    required bool approve,
    bool alwaysAllow = false,
    ApprovalDecisionRequestBundle? bundle,
    ApprovalDecisionRequestSurfaceEnum? surface,
  }) async {
    final options = RequestOptions(path: '/v1/approvals/$approvalId/decision');
    throw DioException(
      requestOptions: options,
      response: Response(
        requestOptions: options,
        statusCode: 409,
        data: {
          'type': 'about:blank',
          'title': 'Conflict',
          'status': 409,
          'code': 'approval_already_decided',
          'detail': 'This approval was already decided',
        },
      ),
    );
  }
}

void main() {
  testWidgets(
    'an approval card already decided folds instead of showing an error',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [backendProvider.overrideWithValue(_DecidedBackend())],
          child: MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: ApprovalPrompt(
                entry: ApprovalEntry(
                  approvalId: 'appr1',
                  tool: 'shell.run',
                  args: {'command': 'ls'},
                  risk: 'low',
                ),
                botName: 'Kelly',
              ),
            ),
          ),
        ),
      );
      expect(find.byKey(const Key('chatApprove')), findsOneWidget);
      await tester.tap(find.byKey(const Key('chatApprove')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('chatApprove')), findsNothing);
      expect(find.textContaining('already decided'), findsNothing);
    },
  );
}
