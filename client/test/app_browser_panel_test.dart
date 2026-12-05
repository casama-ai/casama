import 'package:casama/core/providers.dart' show computersProvider;
import 'package:casama/features/app_browser/app_browser_chat.dart';
import 'package:casama/features/app_browser/app_browser_controller.dart';
import 'package:casama/features/app_browser/app_browser_panel.dart';
import 'package:casama/features/app_browser/app_browser_service.dart'
    show MemoryAppBrowserTokenStore;
import 'package:casama/features/app_browser/app_browser_view.dart';
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/library/made_here.dart' show SidePanelTabs;
import 'package:casama/ui/shell_layout.dart';
import 'package:casama_sdk/casama_sdk.dart' show ComputerInUseBy;
import 'package:flutter/foundation.dart'
    show debugDefaultTargetPlatformOverride;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_browser_fakes.dart';
import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

/// The in-app browser in the side panel on wide windows (APP-BROWSER-PANEL-PLAN): the panel shows
/// the page while a bot from this chat uses it, the chat's floating card steps aside, "Show
/// computer" goes back to the computer until the next page, and the run ending brings the computer
/// back.
void main() {
  late FakeBackend backend;
  late FakeAppBrowserChannel channel;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    backend = FakeBackend();
    channel = FakeAppBrowserChannel();
  });

  const computer = SizedBox.expand(key: Key('computer'));

  /// The chat and the panel beside it, as the wide shell lays them out.
  Widget chatWithPanel({bool panelOpen = true}) => harness(
    backend,
    Scaffold(
      body: Row(
        children: [
          const Expanded(
            child: AppBrowserChatOverlay(
              conversationId: 'conv1',
              layout: LayoutSize.desktop,
              running: true,
            ),
          ),
          if (panelOpen)
            const SizedBox(
              width: 420,
              child: AppBrowserSidePane(botId: 'bot1', computer: computer),
            ),
        ],
      ),
    ),
    overrides: appBrowserOverrides(
      channel: channel,
      focus: () => 'conv1',
      tokens: MemoryAppBrowserTokenStore(),
      timings: const AppBrowserTimings(),
    ),
  );

  Future<AppBrowserController> openChat(WidgetTester tester) async {
    final c = ProviderScope.containerOf(
      tester.element(find.byType(AppBrowserChatOverlay)),
    );
    await tester.runAsync(
      () => c.read(chatControllerProvider('bot1').notifier).open('conv1'),
    );
    await tester.pump();
    return c.read(appBrowserProvider.notifier);
  }

  testWidgets(
    'the panel shows the page during a run from this chat, and the computer after',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await tester.pumpWidget(chatWithPanel());
      await tester.pumpAndSettle();
      final browser = await openChat(tester);
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);

      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);
      expect(find.byKey(const Key('computer')), findsNothing);
      expect(find.byKey(const Key('fakeWebArea')), findsOneWidget);
      expect(find.text('shop.example'), findsOneWidget);
      expect(find.text('Ada is working'), findsOneWidget);
      // The page is in the panel, so no floating card over the chat.
      expect(find.byKey(const Key('appBrowserTile')), findsNothing);

      // Dragging the panel's edge shows a picture of the page in its place, then the page again.
      final c = ProviderScope.containerOf(
        tester.element(find.byType(AppBrowserChatOverlay)),
      );
      c.read(sidePanelDraggingProvider.notifier).set(true);
      await tester.pump();
      expect(find.byKey(const Key('appBrowserFrozen')), findsOneWidget);
      expect(find.byKey(const Key('fakeWebArea')), findsNothing);
      c.read(sidePanelDraggingProvider.notifier).set(false);
      await tester.pump();
      expect(find.byKey(const Key('appBrowserFrozen')), findsNothing);
      expect(find.byKey(const Key('fakeWebArea')), findsOneWidget);

      // Take Over and Hand Back from the panel's dock without shifting the web area.
      expect(find.byKey(const Key('appBrowserPanelNavBar')), findsOneWidget);
      final webRectWorking = tester.getRect(find.byKey(const Key('fakeWebArea')));
      await tester.tap(find.byKey(const Key('appBrowserTakeOver')));
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPausedBanner')), findsOneWidget);
      expect(
        tester.getRect(find.byKey(const Key('fakeWebArea'))),
        webRectWorking,
      );
      await tester.tap(find.byKey(const Key('appBrowserHandBack')));
      await tester.pump();
      expect(find.byKey(const Key('appBrowserTakeOver')), findsOneWidget);
      expect(
        tester.getRect(find.byKey(const Key('fakeWebArea'))),
        webRectWorking,
      );

      // Stop ends the run: back to the computer.
      await tester.tap(find.byKey(const Key('appBrowserStop')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      expect(find.byKey(const Key('computer')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    '"Show computer" holds until the next page; the run ending goes back too',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await tester.pumpWidget(chatWithPanel());
      await tester.pumpAndSettle();
      final browser = await openChat(tester);
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      await tester.pump();

      await tester.tap(find.byKey(const Key('appBrowserPanelComputer')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      // With the page out of the panel, the floating card comes back.
      expect(find.byKey(const Key('appBrowserTile')), findsOneWidget);

      // One tap back to the page.
      await tester.tap(find.byKey(const Key('appBrowserPanelBack')));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);

      // Chosen again, then the bot moves on to another page: the panel follows it.
      await tester.tap(find.byKey(const Key('appBrowserPanelComputer')));
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/cart'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);

      // The run ends: the computer, with no way "back" to a page nobody uses.
      await tester.runAsync(() async => browser.runOver('conv1'));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanelBack')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'a hand-over keeps the page and Hand Back in the panel for as long as the run waits (D-571)',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await tester.pumpWidget(chatWithPanel());
      await tester.pumpAndSettle();
      final browser = await openChat(tester);
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      // The person was looking at the computer when the bot handed the page over.
      await tester.tap(find.byKey(const Key('appBrowserPanelComputer')));
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);

      await tester.runAsync(
        () => browser.handle(
          browserCall('handoff', args: {'reason': 'Pick your seat'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);
      expect(find.text('Pick your seat'), findsWidgets);
      expect(find.byKey(const Key('appBrowserHandBackBanner')), findsNothing);
      expect(find.byKey(const Key('appBrowserHandBack')), findsOneWidget);

      // The run's call waits on the page until Hand Back; the panel stays on the page meanwhile.
      var answer = <String, Object?>{};
      late Future<void> held;
      await tester.runAsync(() async {
        held = browser.handle(browserCall('url')).then((r) => answer = r);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      });
      await tester.pump();
      expect(answer, isEmpty);
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);

      await tester.tap(find.byKey(const Key('appBrowserHandBack')));
      await tester.pump();
      await tester.runAsync(() => held);
      expect(answer['ok'], isTrue);
      // Handed back, the person's own "Show computer" holds again until the next page (§2.5).
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanelBack')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'a closed panel stays closed: the floating card shows the page as before',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await tester.pumpWidget(chatWithPanel(panelOpen: false));
      await tester.pumpAndSettle();
      final browser = await openChat(tester);
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      expect(find.byKey(const Key('appBrowserTile')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets("another chat's run leaves the panel on the computer", (
    tester,
  ) async {
    await setSize(tester, const Size(1400, 900));
    await tester.pumpWidget(chatWithPanel());
    await tester.pumpAndSettle();
    final browser = await openChat(tester);
    await tester.runAsync(
      () => browser.handle(
        browserCall(
          'open',
          args: {'url': 'https://shop.example/'},
          run: 'run2',
          conversation: 'conv2',
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('computer')), findsOneWidget);
    expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'Linux: closing the full view puts the page back over the panel (§3)',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      await setSize(tester, const Size(1400, 900));
      final nav = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        harness(
          backend,
          Navigator(
            key: nav,
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (_) => const Scaffold(
                body: Row(
                  children: [
                    Spacer(),
                    SizedBox(width: 420, child: AppBrowserWebArea()),
                  ],
                ),
              ),
            ),
          ),
          overrides: appBrowserOverrides(
            channel: channel,
            tokens: MemoryAppBrowserTokenStore(),
            timings: const AppBrowserTimings(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      Map<String, Object?> last() => channel.overlayBounds.last;
      expect(last()['visible'], true);
      expect(last()['width'], 420.0);

      nav.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: AppBrowserWebArea()),
        ),
      );
      await tester.pumpAndSettle();
      expect(last()['visible'], true);
      expect(last()['width'], 1400.0);

      nav.currentState!.pop();
      await tester.pumpAndSettle();
      // The full view's going away doesn't hide the page the panel shows.
      expect(last()['visible'], true);
      expect(last()['width'], 420.0);
      await tester.pumpWidget(const SizedBox());
      expect(last()['visible'], false);
      debugDefaultTargetPlatformOverride = null;
    },
  );

  testWidgets(
    'Desktop SidePanelTabs shows Browser | Computer | Made Here, auto-follows browser, and stays on Browser after finish',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await backend.pairAppBrowser(orgId, name: 'Mac', clientId: 'dev-mac', system: 'macos');
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: Row(
              children: [
                Expanded(
                  child: AppBrowserChatOverlay(
                    conversationId: 'conv1',
                    layout: LayoutSize.desktop,
                    running: true,
                  ),
                ),
                SizedBox(
                  width: 440,
                  child: SidePanelTabs(botId: 'bot1', computer: computer),
                ),
              ],
            ),
          ),
          overrides: appBrowserOverrides(
            channel: channel,
            focus: () => 'conv1',
            tokens: MemoryAppBrowserTokenStore(),
            timings: const AppBrowserTimings(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final browser = await openChat(tester);

      // All three desktop stage tabs are visible, defaulting to Browser (zero-cost) for new bots.
      expect(find.byKey(const Key('sidePanelBrowser')), findsOneWidget);
      expect(find.byKey(const Key('sidePanelComputer')), findsOneWidget);
      expect(find.byKey(const Key('sidePanelMadeHere')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);

      // Switching to Computer manually works, and a subsequent in-app browser run auto-follows back.
      await tester.tap(find.byKey(const Key('sidePanelComputer')));
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);

      // When a bot opens a page in the in-app browser, the stage auto-follows to Browser.
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);
      expect(find.byKey(const Key('computer')), findsNothing);

      // When the run finishes, Browser stays open beside Chat instead of snapping back to Computer.
      browser.runOver('conv1');
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);
      expect(find.byKey(const Key('computer')), findsNothing);

      // The person can still switch to Computer at any time with 1 tap.
      await tester.tap(find.byKey(const Key('sidePanelComputer')));
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'SidePanelTabs fits cleanly at 360px min width, shows browser empty state, and auto-follows VM computer runs',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await backend.pairAppBrowser(orgId, name: 'Mac', clientId: 'dev-mac', system: 'macos');
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: Row(
              children: [
                Expanded(child: SizedBox()),
                SizedBox(
                  width: 360,
                  child: SidePanelTabs(botId: 'bot1', computer: computer),
                ),
              ],
            ),
          ),
          overrides: appBrowserOverrides(
            channel: channel,
            focus: () => 'conv1',
            tokens: MemoryAppBrowserTokenStore(),
            timings: const AppBrowserTimings(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Switch manually to Browser at 360px min panel width with no URL loaded: calm empty state + address bar, zero overflow.
      await tester.tap(find.byKey(const Key('sidePanelBrowser')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanelEmpty')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserAddress')), findsOneWidget);

      // When this bot starts using its VM computer, the stage auto-follows back to Computer.
      backend.computerInUseBy = ComputerInUseBy(
        botId: 'bot1',
        botName: 'Ada',
        runId: 'vm-run-1',
        conversationId: 'conv1',
      );
      final c = ProviderScope.containerOf(
        tester.element(find.byType(SidePanelTabs)),
      );
      c.invalidate(computersProvider);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );

  // Build 134 (Windows U6, Mac U2, Linux U7): another chat's Browser tab showed Shop's page and
  // "Your turn" as if it were this chat's. It now names the bot and its chat, and once that run is
  // over it doesn't show its page unless asked.
  testWidgets(
    'a run from another chat is named in the panel, and its finished page stays hidden until asked',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: SizedBox(
              width: 440,
              child: AppBrowserPanel(botId: 'bot2', conversationId: 'conv2'),
            ),
          ),
          overrides: appBrowserOverrides(
            channel: channel,
            focus: () => 'conv1',
            tokens: MemoryAppBrowserTokenStore(),
            timings: const AppBrowserTimings(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final browser = ProviderScope.containerOf(
        tester.element(find.byType(AppBrowserPanel)),
      ).read(appBrowserProvider.notifier);
      await tester.runAsync(
        () => browser.handle(
          browserCall(
            'open',
            args: {'url': 'https://shop.example/'},
            bot: 'Shop',
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserOtherBotBanner')), findsOneWidget);
      expect(find.text('Shop is using this browser'), findsOneWidget);
      expect(find.byKey(const Key('appBrowserOpenOwnerChat')), findsOneWidget);

      browser.runOver('conv1');
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserOtherBotBanner')), findsNothing);
      expect(find.byKey(const Key('appBrowserPanelEmpty')), findsOneWidget);
      expect(find.text('Last used by Shop on shop.example'), findsOneWidget);
      expect(find.byKey(const Key('fakeWebArea')), findsNothing);

      await tester.tap(find.byKey(const Key('appBrowserShowOtherPage')));
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanelEmpty')), findsNothing);
      expect(find.byKey(const Key('fakeWebArea')), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets(
    'the stage follows a run into Browser once, not on every page it opens (Windows U6)',
    (tester) async {
      await setSize(tester, const Size(1400, 900));
      await backend.pairAppBrowser(orgId, name: 'Mac', clientId: 'dev-mac', system: 'macos');
      await tester.pumpWidget(
        harness(
          backend,
          const Scaffold(
            body: Row(
              children: [
                Expanded(
                  child: AppBrowserChatOverlay(
                    conversationId: 'conv1',
                    layout: LayoutSize.desktop,
                    running: true,
                  ),
                ),
                SizedBox(
                  width: 440,
                  child: SidePanelTabs(botId: 'bot1', computer: computer),
                ),
              ],
            ),
          ),
          overrides: appBrowserOverrides(
            channel: channel,
            focus: () => 'conv1',
            tokens: MemoryAppBrowserTokenStore(),
            timings: const AppBrowserTimings(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final browser = await openChat(tester);
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('appBrowserPanel')), findsOneWidget);

      // The person moves to Computer; the same run opening another page leaves them there.
      await tester.tap(find.byKey(const Key('sidePanelComputer')));
      await tester.pump();
      await tester.runAsync(
        () => browser.handle(
          browserCall('open', args: {'url': 'https://shop.example/cart'}),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.byKey(const Key('computer')), findsOneWidget);
      expect(find.byKey(const Key('appBrowserPanel')), findsNothing);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
