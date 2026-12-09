// The New bot dialog (the customer's build 117 report, N7): Create stays in sight at any window
// height, says why it can't be used yet, a key without a default model gets one from its list, a
// rejected key is marked, and a click outside doesn't throw away what was typed. Since the
// two-step sheet (docs/NEW-BOT-SHEET-PLAN.md): a persona makes a bot in two taps, a sentence is
// drafted, imports live in the sheet.
import 'package:casama/features/bots/bots_screen.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

/// One xAI key, which has no default model on the server.
class _XaiBackend extends FakeBackend {
  _XaiBackend({this.lastTestOk});
  final bool? lastTestOk;

  @override
  Future<List<Credential>> credentials(String orgId) async => [
    Credential(
      id: 'xai',
      orgId: orgId,
      provider: ProviderId.xai,
      label: 'Grok',
      baseUrl: null,
      keyHint: '9999',
      lastTestedAt: null,
      lastTestOk: lastTestOk,
      ownerUserId: null,
      status: CredentialStatus.ok,
      account: null,
      fallbackOnLimit: false,
      embeddingModel: null,
      createdAt: DateTime(2026),
    ),
  ];
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> open(WidgetTester tester, FakeBackend backend, Size size) async {
    await setSize(tester, size);
    await tester.pumpWidget(
      harness(
        backend,
        Scaffold(
          body: Consumer(
            builder: (context, ref, _) => TextButton(
              onPressed: () => showCreateBot(context, ref),
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.byType(CreateBotSheet), findsOneWidget);
  }

  Finder createButton() => find.byKey(const Key('createBotButton'));

  /// Step 1 → Step 2 with a blank bot.
  Future<void> toMeet(WidgetTester tester) async {
    await tester.tap(find.byKey(const Key('newBotBlank')));
    await tester.pumpAndSettle();
  }

  for (final size in const [Size(1470, 868), Size(1100, 620), Size(390, 700)]) {
    testWidgets(
      'Create is in sight without scrolling at ${size.width.toInt()}×${size.height.toInt()}',
      (tester) async {
        await open(tester, FakeBackend(), size);
        await toMeet(tester);
        final rect = tester.getRect(createButton());
        expect(rect.bottom, lessThanOrEqualTo(size.height));
        expect(rect.top, greaterThanOrEqualTo(0));
        // Nothing covers it: a tap at its centre lands on the button.
        final hit = tester.hitTestOnBinding(rect.center);
        final target = tester.renderObject(createButton());
        expect(hit.path.any((e) => e.target == target), isTrue);
      },
    );
  }

  testWidgets('a persona makes a bot in two taps, named and with its instructions', (tester) async {
    final backend = FakeBackend();
    await open(tester, backend, const Size(1470, 868));
    await tester.tap(find.byKey(const Key('personaCard-daily-briefing')));
    await tester.pumpAndSettle();
    // Step 2 says what it does and the button names the bot.
    expect(find.text('A morning summary of what changed.'), findsOneWidget);
    expect(find.textContaining('Create '), findsOneWidget);
    await tester.tap(createButton());
    await tester.pumpAndSettle();
    expect(backend.createdBotTemplate, 'daily-briefing');
    expect(backend.createdBotPath, CreateBotPath.personaQuick);
  });

  testWidgets('a sentence is drafted into a bot: name, summary, starters and mascot', (tester) async {
    final backend = FakeBackend();
    await open(tester, backend, const Size(390, 800));
    await tester.enterText(find.byKey(const Key('newBotDescribe')), 'Watch my inbox and draft replies');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotContinue')));
    await tester.pumpAndSettle();
    expect(backend.draftedFrom, 'Watch my inbox and draft replies');
    expect(find.text('Ivy'), findsOneWidget);
    expect(find.text('Watches your inbox and drafts replies'), findsOneWidget);
    expect(find.text('What needs a reply today?'), findsOneWidget);
    // Customize holds the instructions the draft wrote.
    await tester.tap(find.byKey(const Key('newBotCustomize')));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byKey(const Key('botInstructions'))).controller!.text,
      'You watch the inbox and draft replies.',
    );
    await tester.ensureVisible(createButton());
    await tester.tap(createButton());
    await tester.pumpAndSettle();
    expect(backend.createdBot?.name, 'Ivy');
    expect(backend.createdBotAvatar, 'mascot:winky');
    expect(backend.createdBotPath, CreateBotPath.describe);
  });

  testWidgets('with no draft, the sentence becomes the instructions and it says so', (tester) async {
    final backend = FakeBackend()..draft = null;
    await open(tester, backend, const Size(390, 800));
    await tester.enterText(find.byKey(const Key('newBotDescribe')), 'Plan my meals');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotContinue')));
    await tester.pumpAndSettle();
    expect(find.textContaining("Couldn't draft it"), findsOneWidget);
    await tester.ensureVisible(createButton());
    await tester.tap(createButton());
    await tester.pumpAndSettle();
    expect(backend.createdBotPersona, 'Plan my meals');
    expect(backend.createdBot?.name, 'Chief');
  });

  testWidgets('back keeps what was typed', (tester) async {
    await open(tester, FakeBackend(), const Size(390, 800));
    await tester.enterText(find.byKey(const Key('newBotDescribe')), 'Track my habits');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotContinue')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('newBotBack')));
    await tester.pumpAndSettle();
    expect(find.text('Track my habits'), findsOneWidget);
  });

  testWidgets('Import a bot offers file, agent folder and paste', (tester) async {
    await open(tester, FakeBackend(), const Size(390, 800));
    await tester.ensureVisible(find.byKey(const Key('newBotImport')));
    await tester.tap(find.byKey(const Key('newBotImport')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('newBotImportFile')), findsOneWidget);
    expect(find.byKey(const Key('newBotImportAgent')), findsOneWidget);
    expect(find.byKey(const Key('newBotImportPaste')), findsOneWidget);
  });

  testWidgets('a click outside with something typed asks before closing', (
    tester,
  ) async {
    await open(tester, FakeBackend(), const Size(1470, 868));
    await tester.enterText(find.byKey(const Key('newBotDescribe')), 'Scout the news');
    await tester.pumpAndSettle();

    // Just below the dialog, on the barrier.
    await tester.tapAt(const Offset(10, 860));
    await tester.pumpAndSettle();
    expect(find.text('Discard This Bot?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(CreateBotSheet), findsOneWidget);
    expect(find.text('Scout the news'), findsWidgets);

    await tester.tapAt(const Offset(10, 860));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('createBotDiscard')));
    await tester.pumpAndSettle();
    expect(find.byType(CreateBotSheet), findsNothing);
  });

  testWidgets('a click outside an untouched dialog just closes it', (
    tester,
  ) async {
    await open(tester, FakeBackend(), const Size(1470, 868));
    await tester.tapAt(const Offset(10, 860));
    await tester.pumpAndSettle();
    expect(find.byType(CreateBotSheet), findsNothing);
  });

  testWidgets(
    'a key with no default model gets the first recommended one, so Create works',
    (tester) async {
      await open(tester, _XaiBackend(lastTestOk: true), const Size(1470, 868));
      await toMeet(tester);
      expect(find.text('DeepSeek: DeepSeek V4.1 Flash 1017'), findsOneWidget);
      expect(find.byKey(const Key('createBotMissing')), findsNothing);
      final button = tester.widget<ButtonStyleButton>(
        createButton(),
      );
      expect(button.onPressed, isNotNull);
    },
  );

  testWidgets(
    'a rejected key is marked, its models are not picked, and Create says why',
    (tester) async {
      await open(tester, _XaiBackend(lastTestOk: false), const Size(1470, 868));
      await toMeet(tester);
      expect(find.byKey(const Key('createBotMissing')), findsOneWidget);
      expect(
        find.textContaining('The provider rejected this key'),
        findsWidgets,
      );
      final button = tester.widget<ButtonStyleButton>(
        createButton(),
      );
      expect(button.onPressed, isNull);
      // The model list shows the reason and its rows can't be picked.
      await tester.ensureVisible(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('modelPicker')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('modelKeyRejected')), findsOneWidget);
      final row = tester.widget<ListTile>(
        find.byKey(const Key('model-meta/muse-ember')),
      );
      expect(row.enabled, isFalse);
    },
  );
}
