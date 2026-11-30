import 'package:casama/features/chat/media/slide_deck_view.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The customer's build 128 round on Windows: the arrow keys didn't change slides, since nothing
/// in the deck had focus.
Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pump();
}

void main() {
  Future<List<int>> pumpDeck(
    WidgetTester tester, {
    int count = 5,
    int start = 0,
  }) async {
    final went = <int>[];
    final focus = FocusNode();
    addTearDown(focus.dispose);
    var current = start;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              // Something else that could hold focus (the preview's top bar).
              TextButton(
                key: const Key('other'),
                onPressed: () {},
                child: const Text('Save'),
              ),
              Expanded(
                child: StatefulBuilder(
                  builder: (context, setState) => SlideDeckKeys(
                    focusNode: focus,
                    current: current,
                    count: count,
                    onGo: (i) => setState(() {
                      went.add(i);
                      current = i;
                    }),
                    child: const ColoredBox(
                      key: Key('deck'),
                      color: Color(0x01000000),
                      child: SizedBox.expand(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    return went;
  }

  testWidgets('the deck takes the keys as soon as it shows', (tester) async {
    final went = await pumpDeck(tester);
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(went, [1, 2, 1]);
  });

  testWidgets(
    'Page Up/Down, Up/Down, Space, Home and End move through the deck',
    (tester) async {
      final went = await pumpDeck(tester, count: 5, start: 2);
      await press(tester, LogicalKeyboardKey.pageDown);
      await press(tester, LogicalKeyboardKey.pageUp);
      await press(tester, LogicalKeyboardKey.arrowDown);
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.space);
      await press(tester, LogicalKeyboardKey.home);
      await press(tester, LogicalKeyboardKey.end);
      expect(went, [3, 2, 3, 2, 3, 0, 4]);
    },
  );

  testWidgets('it stops at the ends', (tester) async {
    final went = await pumpDeck(tester, count: 3);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.home);
    await press(tester, LogicalKeyboardKey.end);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(went, [2]);
  });

  testWidgets('a click in the deck takes the keys back from a button', (
    tester,
  ) async {
    final went = await pumpDeck(tester);
    await tester.tap(find.byKey(const Key('other')));
    await tester.pump();
    // Focus moved to the button: give it focus explicitly, as a keyboard user would.
    Focus.of(tester.element(find.text('Save'))).requestFocus();
    await tester.pump();
    await tester.tap(find.byKey(const Key('deck')));
    await tester.pump();
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(went, [1]);
  });
}
