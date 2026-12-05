// Icon-only buttons carry a label, not only a tooltip: macOS VoiceOver and System Events read a
// button's label, so the sidebar's search and + and the chat header's call button came out
// nameless on the Mac (the customer's build 117 round, after N13).
import 'package:casama/app.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:casama/features/live/live_surface_chrome.dart';
import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void _expectLabel(WidgetTester tester, String key, String? label) {
  final node = tester.getSemantics(
    find.descendant(of: find.byKey(Key(key)), matching: find.byType(IconButton), matchRoot: true).first,
  );
  // iOS and Android read the tooltip already; a label too would be said twice there.
  expect(node.label, label ?? isEmpty, reason: key);
  expect(node.tooltip, isNotEmpty, reason: key);
}

void main() {
  testWidgets('the Mac sidebar names its search and + buttons for screen readers', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final semantics = tester.ensureSemantics();
    await setSize(tester, const Size(1600, 1000));
    await tester.pumpWidget(ProviderScope(overrides: [backendProvider.overrideWithValue(FakeBackend())], child: const CasamaApp()));
    await tester.pumpAndSettle();
    _expectLabel(tester, 'openSearch', 'Search');
    _expectLabel(tester, 'createMenu', 'New bot');
    // The tooltip still shows the shortcut on hover.
    expect(find.byTooltip(RegExp(r'^Search \(')), findsOneWidget);
    semantics.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the chat header and composer name their icon buttons on the Mac, and only by tooltip on a phone', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final semantics = tester.ensureSemantics();
    await setSize(tester, const Size(390, 844));
    await tester.pumpWidget(harness(FakeBackend(), const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    _expectLabel(tester, 'callButton', 'Start a voice call');
    _expectLabel(tester, 'attachButton', 'Attach');
    _expectLabel(tester, 'dictateButton', 'Dictate');
    await tester.enterText(find.byType(TextField).first, 'hi');
    await tester.pumpAndSettle();
    _expectLabel(tester, 'sendButton', 'Send');

    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(harness(FakeBackend(), const ChatScreen(botId: botId, conversationId: convId)));
    await tester.pumpAndSettle();
    _expectLabel(tester, 'callButton', null);
    _expectLabel(tester, 'dictateButton', null);
    await tester.enterText(find.byType(TextField).first, 'hi');
    await tester.pumpAndSettle();
    _expectLabel(tester, 'sendButton', null);
    semantics.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('right-panel browser toolbar buttons carry desktop accessibility labels', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      harness(
        FakeBackend(),
        Scaffold(
          body: LiveBrowserToolbar(
            backKey: const Key('appBrowserBack'),
            forwardKey: const Key('appBrowserForward'),
            reloadKey: const Key('appBrowserReload'),
            onBack: () {},
            onForward: () {},
            onReload: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    _expectLabel(tester, 'appBrowserBack', 'Back');
    _expectLabel(tester, 'appBrowserForward', 'Forward');
    _expectLabel(tester, 'appBrowserReload', 'Reload');
    semantics.dispose();
    debugDefaultTargetPlatformOverride = null;
  });
}
