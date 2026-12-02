import 'package:casama/core/backend.dart';
import 'package:casama/core/local_cache.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/computer/live_activity_tray.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;
import 'fake_backend.dart';

class _TestChatController extends ChatController {
  _TestChatController(super.botId, this._initial);

  final ChatState _initial;
  final List<String> sent = [];
  int cancelCount = 0;

  @override
  ChatState build() => _initial;

  @override
  Future<void> open(String? conversationId, {String? around}) async {}

  @override
  Future<void> send(
    String text, {
    List<AttachmentRef> attachments = const [],
    Map<String, Object?>? uiAction,
    List<String> skills = const [],
    List<MessageAppMention> apps = const [],
    Future<bool>? uploads,
    String? idempotencyKey,
  }) async {
    sent.add(text);
    state = state.copyWith(
      entries: [
        ...state.entries,
        MessageEntry(id: 'u-${sent.length}', role: 'user', text: text),
      ],
    );
  }

  @override
  Future<void> cancel() async {
    cancelCount++;
    state = state.copyWith(clearActiveRun: true, sending: false);
  }
}

void main() {
  testWidgets('shows live tool narration, active URL, Stop button, and expands to recent messages + quick reply', (
    tester,
  ) async {
    await setSize(tester, const Size(400, 820));
    final backend = FakeBackend()..pendingApprovals = [];
    final chat = _TestChatController(
      botId,
      const ChatState(
        conversationId: 'conv-1',
        activeRunId: 'run-1',
        entries: [
          MessageEntry(id: 'm1', role: 'user', text: 'Check my Stripe balance'),
          MessageEntry(id: 'm2', role: 'assistant', text: 'Opening Stripe dashboard now.'),
          ToolEntry(
            callId: 't1',
            tool: 'browser.open',
            args: {'url': 'https://www.stripe.com/login'},
            status: ToolStatus.running,
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          localCacheProvider.overrideWithValue(const NoCache()),
          approvalsProvider.overrideWith((_) async => const []),
          takeoversProvider.overrideWith((_) async => const []),
          chatControllerProvider(botId).overrideWith(() => chat),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: LiveActivityTray(
                botId: botId,
                computerId: computerId,
                controlling: false,
                onTakeControl: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // Collapsed header shows live tool step, active domain, and Stop button.
    expect(find.byKey(const Key('liveActivityTray')), findsOneWidget);
    expect(find.text('Opening stripe.com/login'), findsOneWidget);
    expect(find.text('stripe.com/login'), findsOneWidget);
    expect(find.byKey(const Key('liveTrayStop')), findsOneWidget);
    expect(find.byKey(const Key('liveTrayExpanded')), findsNothing);

    // Tapping Stop cancels the active run.
    await tester.tap(find.byKey(const Key('liveTrayStop')));
    await tester.pump();
    expect(chat.cancelCount, 1);
    expect(find.byKey(const Key('liveTrayStop')), findsNothing);

    // Tapping the tray header expands recent messages + quick reply.
    await tester.tap(find.byKey(const Key('liveTrayToggle')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byKey(const Key('liveTrayExpanded')), findsOneWidget);
    expect(find.text('Check my Stripe balance'), findsOneWidget);
    expect(find.text('Opening Stripe dashboard now.'), findsOneWidget);

    // Quick reply sends straight to the bot's chat controller.
    await tester.enterText(find.byKey(const Key('liveTrayReplyField')), 'Use my work email');
    await tester.tap(find.byKey(const Key('liveTrayReplySend')));
    await tester.pump();
    expect(chat.sent, ['Use my work email']);
  });

  testWidgets('shows inline approval and takeover blockers with 1-tap actions', (tester) async {
    await setSize(tester, const Size(400, 820));
    final backend = FakeBackend();
    var tookControl = 0;

    final approval = Approval(
      id: 'appr1',
      botId: botId,
      runId: runId,
      toolName: 'browser.click',
      argsRedacted: const {},
      summary: 'Submit invoice payment',
      risk: Risk.high,
      status: ApprovalStatusEnum.pending,
      decidedAt: null,
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
      createdAt: DateTime.now(),
    );
    backend.pendingApprovals = [approval];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(backend),
          localCacheProvider.overrideWithValue(const NoCache()),
          approvalsProvider.overrideWith((_) async => [approval]),
          takeoversProvider.overrideWith((_) async => const []),
          chatControllerProvider(botId).overrideWith(
            () => _TestChatController(botId, const ChatState(conversationId: 'conv-1')),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: LiveActivityTray(
                botId: botId,
                computerId: computerId,
                controlling: false,
                onTakeControl: () => tookControl++,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byKey(const Key('liveTrayApprovalBanner')), findsOneWidget);
    expect(find.text('Submit invoice payment'), findsOneWidget);

    await tester.tap(find.byKey(const Key('liveTrayApprove')));
    await tester.pump();
    expect(backend.decisions['appr1'], 'approved');

    // Takeover strip when no approval is blocking.
    final takeover = TakeoverRequest(
      id: 'tk1',
      botId: botId,
      runId: runId,
      computerId: computerId,
      reason: 'Sign in to Google',
      status: TakeoverRequestStatusEnum.pending,
      note: null,
      expiresAt: DateTime.now().add(const Duration(hours: 24)),
      createdAt: DateTime.now(),
    );

    await tester.pumpWidget(
      ProviderScope(
        key: const ValueKey('takeover'),
        overrides: [
          backendProvider.overrideWithValue(backend),
          localCacheProvider.overrideWithValue(const NoCache()),
          approvalsProvider.overrideWith((_) async => const []),
          takeoversProvider.overrideWith((_) async => [takeover]),
          chatControllerProvider(botId).overrideWith(
            () => _TestChatController(botId, const ChatState(conversationId: 'conv-1')),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: LiveActivityTray(
                botId: botId,
                computerId: computerId,
                controlling: false,
                onTakeControl: () => tookControl++,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byKey(const Key('liveTrayTakeoverBanner')), findsOneWidget);
    expect(find.text('Sign in to Google'), findsOneWidget);
    await tester.tap(find.byKey(const Key('liveTrayTakeControl')));
    await tester.pump();
    expect(tookControl, 1);
  });

  testWidgets('landscape immersive pill appears while running and opens full tray sheet on tap', (
    tester,
  ) async {
    await setSize(tester, const Size(844, 390));
    final chat = _TestChatController(
      botId,
      const ChatState(
        conversationId: 'conv-1',
        activeRunId: 'run-1',
        entries: [
          ToolEntry(
            callId: 't1',
            tool: 'browser.click',
            args: {'text': 'Continue'},
            status: ToolStatus.running,
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backendProvider.overrideWithValue(FakeBackend()..pendingApprovals = []),
          localCacheProvider.overrideWithValue(const NoCache()),
          approvalsProvider.overrideWith((_) async => const []),
          takeoversProvider.overrideWith((_) async => const []),
          chatControllerProvider(botId).overrideWith(() => chat),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Center(
              child: LiveActivityImmersivePill(
                botId: botId,
                computerId: computerId,
                controlling: false,
                onTakeControl: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byKey(const Key('liveActivityImmersivePill')), findsOneWidget);
    expect(find.text('Clicking Continue'), findsOneWidget);

    await tester.tap(find.byKey(const Key('liveActivityImmersivePill')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('liveActivityTray')), findsOneWidget);
    expect(find.byKey(const Key('liveTrayReplyField')), findsOneWidget);
  });
}
