import 'package:casama/core/providers.dart';
import 'package:casama/features/groups/group_chats.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

/// The customer's build 128 round, R5: a group's member count lagged minutes after a member
/// was archived, and one member read "1 bots are in this chat".
/// Answers a copy of the groups, as the server does, so a change here isn't seen until a read.
class _Backend extends FakeBackend {
  @override
  Future<List<Conversation>> groupChats(String orgId) async => List.of(groups);
}

void main() {
  Widget counts() => Consumer(
    builder: (context, ref, _) {
      final l10n = AppLocalizations.of(context);
      // The bots list must be live for its changes to reach the groups.
      ref.watch(botsProvider);
      final groups =
          ref.watch(groupChatsProvider).value ?? const <Conversation>[];
      return Scaffold(
        body: Column(
          children: [
            for (final g in groups)
              Text(
                l10n.groupBotCount(g.botIds.length),
                key: Key('count-${g.id}'),
              ),
          ],
        ),
      );
    },
  );

  /// What the server does after an archive: the archived member leaves the group's list.
  void serverArchives(FakeBackend backend, String id) {
    backend.archived.add(id);
    for (var i = 0; i < backend.groups.length; i++) {
      final g = backend.groups[i];
      backend.groups[i] = Conversation.fromJson({
        ...g.toJson(),
        'bot_ids': [
          for (final b in g.botIds)
            if (b != id) b,
        ],
      });
    }
  }

  testWidgets('a bot archived in the app leaves the group count at once', (
    tester,
  ) async {
    final backend = _Backend();
    backend.extraBots.add(backend.bot(id: 'bot-b', name: 'Bea'));
    final g = await backend.createGroupChat(botId, ['bot-b']);
    late WidgetRef ref;
    await tester.pumpWidget(
      harness(
        backend,
        Consumer(
          builder: (context, r, _) {
            ref = r;
            return counts();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2 bots'), findsOneWidget);
    // Archive from the sidebar or the profile: the bot is dropped from the list right away.
    serverArchives(backend, 'bot-b');
    await ref.read(botsProvider.notifier).drop('bot-b');
    await tester.pump();
    expect(
      find.descendant(
        of: find.byKey(Key('count-${g.id}')),
        matching: find.text('1 bot'),
        matchRoot: true,
      ),
      findsOneWidget,
    );
    await tester.pumpAndSettle();
    expect(find.text('1 bot'), findsOneWidget);
  });

  testWidgets(
    'a bot that archives itself on the server leaves the group count when the bots change',
    (tester) async {
      final backend = _Backend();
      backend.extraBots.add(backend.bot(id: 'bot-b', name: 'Bea'));
      await backend.createGroupChat(botId, ['bot-b']);
      await tester.pumpWidget(harness(backend, counts()));
      await tester.pumpAndSettle();
      expect(find.text('2 bots'), findsOneWidget);
      // The bot archived itself from a chat after an approval: only the live bots signal arrives.
      serverArchives(backend, 'bot-b');
      backend.botsChangedController.add(null);
      await tester.pump(
        BotsNotifier.changeSettle + const Duration(milliseconds: 50),
      );
      await tester.pumpAndSettle();
      expect(find.text('1 bot'), findsOneWidget);
      expect(find.text('2 bots'), findsNothing);
    },
  );

  test('the group says "1 bot is in this chat", not "1 bots"', () async {
    final en = await lookupAppLocalizations(const Locale('en'));
    expect(
      en.groupEmptySubtitle(1),
      '1 bot is in this chat. Each keeps its own memory and settings.',
    );
    expect(
      en.groupEmptySubtitle(3),
      '3 bots are in this chat. Each keeps its own memory and settings.',
    );
    // Every language has a form for one (or needs none).
    for (final locale in AppLocalizations.supportedLocales) {
      final l = await lookupAppLocalizations(locale);
      expect(
        l.groupEmptySubtitle(1),
        isNot(contains('bots are')),
        reason: '$locale',
      );
    }
  }, timeout: const Timeout(Duration(minutes: 2)));
}
