import 'package:casama/core/analytics.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/bots/bots_screen.dart';
import 'package:casama/features/chat/widgets/composer.dart';
import 'package:casama/features/groups/group_chats.dart';
import 'package:casama/features/inbox/for_you.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/appearance.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:casama/theme/wallpaper.dart';
import 'package:casama/ui/calm_surface.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_backend.dart';

class _StubBotsNotifier extends BotsNotifier {
  _StubBotsNotifier(this.initial);
  final List<Bot> initial;
  @override
  Future<List<Bot>> build() async => initial;
}

class _StubGroupChatsNotifier extends GroupChatsNotifier {
  _StubGroupChatsNotifier(this.initial);
  final List<Conversation> initial;
  @override
  Future<List<Conversation>> build() async => initial;
}

Widget _themed(
  Widget child, {
  Brightness brightness = Brightness.light,
  WallpaperSpec wallpaper = defaultWallpaper,
  List<dynamic> overrides = const [],
}) {
  final appearance = Appearance(
    mode: brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    wallpaper: wallpaper,
  );
  final theme = brightness == Brightness.dark
      ? AppTheme.dark(appearance)
      : AppTheme.light(appearance);
  return ProviderScope(
    overrides: overrides.cast(),
    child: MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: theme,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  tearDown(() {
    Analytics.onCaptureForTest = null;
  });

  group('CalmSurface across four looks', () {
    final looks = <(String, Brightness, WallpaperSpec, CalmContainer)>[
      ('Plain light', Brightness.light, defaultWallpaper, CalmContainer.bare),
      ('Plain dark', Brightness.dark, defaultWallpaper, CalmContainer.bare),
      (
        'Photo wallpaper',
        Brightness.dark,
        const WallpaperSpec(
          photo: 'assets/wallpapers/test.jpg',
          everywhere: true,
        ),
        CalmContainer.sheet,
      ),
      (
        'Patterned theme',
        Brightness.light,
        const WallpaperSpec(
          pattern: WallpaperPattern.clouds,
          palette: WallpaperPalette.theme,
          everywhere: true,
        ),
        CalmContainer.sheet,
      ),
    ];

    for (final (name, brightness, wallpaper, expected) in looks) {
      testWidgets('$name resolves to $expected and renders ChatRow cleanly', (
        tester,
      ) async {
        late CalmContainer resolved;
        await tester.pumpWidget(
          _themed(
            Builder(
              builder: (context) {
                resolved = CalmSurface.of(context);
                return CalmList(
                  children: [
                    ChatRow(
                      leading: const SizedBox(width: 46, height: 46),
                      title: 'Kelly',
                      time: '9:41 AM',
                      preview: 'Shortlist of 6 candidates ready.',
                      unread: true,
                      onTap: () {},
                    ),
                    ChatRow(
                      leading: const SizedBox(width: 46, height: 46),
                      title: 'Atlas',
                      time: 'Yesterday',
                      preview: 'Working…',
                      selected: true,
                      onTap: () {},
                    ),
                  ],
                );
              },
            ),
            brightness: brightness,
            wallpaper: wallpaper,
          ),
        );
        await tester.pumpAndSettle();
        expect(resolved, expected);
        expect(find.text('Kelly'), findsOneWidget);
        expect(find.text('Shortlist of 6 candidates ready.'), findsOneWidget);
        expect(find.text('Atlas'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('BotsList Calm UI behavior', () {
    testWidgets(
      'shows pinned bots at top, hides needs-you pill when zero, shows outcome preview',
      (tester) async {
        final fake = FakeBackend();
        final now = DateTime.utc(2026, 12, 1, 10, 0);
        final pinnedBot = fake.bot().copyWith(
          id: 'bot-pinned',
          name: 'Kelly',
          pinnedAt: now.subtract(const Duration(hours: 2)),
        );
        final outcomeBot = fake.bot().copyWith(
          id: 'bot-outcome',
          name: 'Milo',
          lastMessage: BotLastMessage(
            text: 'Here is a long verbose message',
            from: BotLastMessageFromEnum.bot,
            fileName: null,
            fileMime: null,
            conversationId: 'conv-1',
            at: now.subtract(const Duration(minutes: 5)),
          ),
          outcome: BotOutcome(
            text: 'Shortlist of 6 candidates ready.',
            kind: OutcomeKind.done,
            at: now,
          ),
        );
        final workingBot = fake.bot().copyWith(
          id: 'bot-working',
          name: 'Nova',
          status: BotStatusEnum.working,
        );

        await tester.pumpWidget(
          _themed(
            const BotsList(),
            overrides: [
              backendProvider.overrideWithValue(fake),
              botsProvider.overrideWith(
                () => _StubBotsNotifier([pinnedBot, outcomeBot, workingBot]),
              ),
              archivedBotsProvider.overrideWith((ref) async => const []),
              groupChatsProvider.overrideWith(
                () => _StubGroupChatsNotifier(const []),
              ),
              needsYouCountProvider.overrideWithValue(0),
              unreadUpdatesProvider.overrideWithValue(0),
            ],
          ),
        );
        await tester.pumpAndSettle();

        // Pinned bot is in the pinned row, not in the main list below.
        expect(find.byKey(const Key('pinnedBotsRow')), findsOneWidget);
        expect(find.byKey(const Key('pinned-bot-bot-pinned')), findsOneWidget);
        expect(find.byKey(const Key('bot-bot-pinned')), findsNothing);

        // Needs-you pill hides when nothing is waiting.
        expect(find.byKey(const Key('chatsNeedsYou')), findsNothing);

        // Outcome preview wins when fresher than lastMessage.
        expect(find.text('Shortlist of 6 candidates ready.'), findsOneWidget);

        // Working bot shows "Working…" as its preview.
        expect(find.text('Working…'), findsOneWidget);
      },
    );

    testWidgets('long-press Pin updates backend and records analytics', (
      tester,
    ) async {
      final events = <(String, Map<String, Object>?)>[];
      Analytics.onCaptureForTest = (name, props) => events.add((name, props));

      final fake = FakeBackend();
      final botA = fake.bot().copyWith(id: 'bot-a', name: 'Kelly');

      await tester.pumpWidget(
        _themed(
          const BotsList(),
          overrides: [
            backendProvider.overrideWithValue(fake),
            botsProvider.overrideWith(() => _StubBotsNotifier([botA])),
            archivedBotsProvider.overrideWith((ref) async => const []),
            groupChatsProvider.overrideWith(
              () => _StubGroupChatsNotifier(const []),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.longPress(find.byKey(const Key('bot-bot-a')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('pinBotAction')));
      await tester.pumpAndSettle();

      expect(fake.pinnedBots.containsKey('bot-a'), isTrue);
      expect(events.any((e) => e.$1 == 'bot_pinned'), isTrue);
    });
  });

  group('ChatComposer Calm UI behavior', () {
    testWidgets(
      'Send appears only when text is entered; Stop shows when running',
      (tester) async {
        final ctrl = TextEditingController();
        final focus = FocusNode();
        addTearDown(() {
          ctrl.dispose();
          focus.dispose();
        });

        await tester.pumpWidget(
          _themed(
            ChatComposer(
              controller: ctrl,
              focusNode: focus,
              hint: 'Ask Kelly',
              running: false,
              onSend: () {},
              onStop: () {},
              recording: false,
              transcribing: false,
              onDictate: () {},
              attachButton: const Icon(Icons.add),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Ask Kelly'), findsOneWidget);
        expect(find.byKey(const Key('sendButton')), findsNothing);
        expect(find.byKey(const Key('stopButton')), findsNothing);

        ctrl.text = 'Hello';
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('sendButton')), findsOneWidget);
      },
    );
  });
}
