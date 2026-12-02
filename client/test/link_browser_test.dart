import 'package:casama/core/link_browser.dart';
import 'package:casama/features/app_browser/app_browser_controller.dart';
import 'package:casama/features/app_browser/app_browser_screen.dart';
import 'package:casama/features/app_browser/app_browser_settings.dart';
import 'package:casama/features/home/home_shell.dart' show computerPanelProvider;
import 'package:casama/features/library/made_here.dart'
    show SidePanelTab, sidePanelTabProvider;
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_browser_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final launchedUrls = <(String url, String mode)>[];

  setUp(() {
    launchedUrls.clear();
    LinkBrowserInApp.debugSet(null);
    LinkBrowserInApp.desktopOpenHandler = null;
    LinkBrowserInApp.debugAltPressed = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/url_launcher'),
          (call) async {
            if (call.method == 'launch' || call.method == 'launchUrl') {
              final args = (call.arguments as Map).cast<String, dynamic>();
              final url = args['url'] as String? ?? '';
              final inApp = args['useSafariVC'] == true || args['useWebView'] == true;
              launchedUrls.add((url, inApp ? 'inApp' : 'external'));
              return true;
            }
            return true;
          },
        );
  });

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    LinkBrowserInApp.debugSet(null);
    LinkBrowserInApp.desktopOpenHandler = null;
    LinkBrowserInApp.debugAltPressed = null;
  });

  test('mobile defaults to opening links in the app until turned off', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    SharedPreferences.setMockInitialValues({});
    await LinkBrowserInApp.preload();
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(linkBrowserChoiceShown, isTrue);
    expect(container.read(linkBrowserInAppProvider), isTrue);
  });

  test('desktop defaults to external browser and exposes the choice in settings', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    SharedPreferences.setMockInitialValues({});
    await LinkBrowserInApp.preload();
    final container = ProviderContainer();
    addTearDown(container.dispose);
    expect(linkBrowserChoiceShown, isTrue);
    expect(container.read(linkBrowserInAppProvider), isFalse);
  });

  test('the choice is kept on the device and read at startup', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    SharedPreferences.setMockInitialValues({});
    await LinkBrowserInApp.preload();
    final first = ProviderContainer();
    await first.read(linkBrowserInAppProvider.notifier).set(false);
    first.dispose();
    expect(
      (await SharedPreferences.getInstance()).getBool('links.inApp'),
      isFalse,
    );

    LinkBrowserInApp.debugSet(true);
    await LinkBrowserInApp.preload();
    final next = ProviderContainer();
    addTearDown(next.dispose);
    expect(next.read(linkBrowserInAppProvider), isFalse);
  });

  test('only web addresses open', () async {
    expect(await openWebLink(Uri.parse('mailto:a@b.c')), isFalse);
    expect(await openWebLink(Uri.parse('javascript:alert(1)')), isFalse);
  });

  test('desktop openWebLink routes via default, toggle, Alt+Click, and context override', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    final desktopCalls = <(Uri, String)>[];
    var nextOutcome = DesktopLinkOutcome.sidePane;
    LinkBrowserInApp.desktopOpenHandler = (uri, {required trigger}) async {
      desktopCalls.add((uri, trigger));
      return nextOutcome;
    };

    final uri = Uri.parse('https://example.com/docs');

    // Default (off): opens externally, not via desktop handler.
    expect(await openWebLink(uri), isTrue);
    expect(desktopCalls, isEmpty);
    expect(launchedUrls.last, (uri.toString(), 'external'));

    // Opt/Alt + Click when off: inverts to in-app with trigger 'alt_click'.
    LinkBrowserInApp.debugAltPressed = () => true;
    expect(await openWebLink(uri), isTrue);
    expect(desktopCalls.last, (uri, 'alt_click'));

    // Setting turned on + normal click: opens in-app.
    LinkBrowserInApp.debugAltPressed = () => false;
    LinkBrowserInApp.debugSet(true);
    expect(await openWebLink(uri), isTrue);
    expect(desktopCalls.last, (uri, 'click'));

    // Setting turned on + Opt/Alt + Click: inverts to external.
    LinkBrowserInApp.debugAltPressed = () => true;
    final beforeExternal = launchedUrls.length;
    expect(await openWebLink(uri), isTrue);
    expect(launchedUrls.length, beforeExternal + 1);
    expect(launchedUrls.last, (uri.toString(), 'external'));

    // Explicit context menu override inApp: true when setting is off.
    LinkBrowserInApp.debugAltPressed = () => false;
    LinkBrowserInApp.debugSet(false);
    expect(
      await openWebLink(uri, inApp: true, trigger: 'context_menu'),
      isTrue,
    );
    expect(desktopCalls.last, (uri, 'context_menu'));

    // Active bot fallback: falls back to external browser without interrupting bot.
    nextOutcome = DesktopLinkOutcome.botActive;
    final beforeFallback = launchedUrls.length;
    expect(
      await openWebLink(uri, inApp: true, trigger: 'context_menu'),
      isTrue,
    );
    expect(launchedUrls.length, beforeFallback + 1);
    expect(launchedUrls.last, (uri.toString(), 'external'));
  });

  testWidgets(
    'openDesktopWebLinkInApp unhides right pane on wide desktop chat and uses Focus Mode on narrow windows',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      final channel = FakeAppBrowserChannel();
      late WidgetRef capturedRef;
      late BuildContext capturedContext;

      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(1400, 900);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...appBrowserOverrides(channel: channel).cast(),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Consumer(
              builder: (context, ref, _) {
                capturedRef = ref;
                capturedContext = context;
                return const Scaffold(body: SizedBox.shrink());
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Hide the right pane first to verify auto-unhide.
      capturedRef.read(computerPanelProvider.notifier).toggle();
      expect(capturedRef.read(computerPanelProvider), isFalse);

      final wideOutcome = await openDesktopWebLinkInApp(
        capturedContext,
        capturedRef,
        Uri.parse('https://example.com/article'),
        location: '/bots/bot-42/chat',
      );
      expect(wideOutcome, DesktopLinkOutcome.sidePane);
      expect(capturedRef.read(computerPanelProvider), isTrue);
      expect(
        capturedRef.read(sidePanelTabProvider)['bot-42'],
        SidePanelTab.browser,
      );
      expect(capturedRef.read(appBrowserProvider).person, isTrue);
      expect(
        channel.calls,
        contains('load https://example.com/article'),
      );

      // Narrow window -> Focus Mode (pushes AppBrowserScreen).
      tester.view.physicalSize = const Size(800, 700);
      await tester.pump();

      final narrowOutcome = await openDesktopWebLinkInApp(
        capturedContext,
        capturedRef,
        Uri.parse('https://example.com/narrow'),
        location: '/bots/bot-42/chat',
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(narrowOutcome, DesktopLinkOutcome.focusMode);
      expect(find.byType(AppBrowserScreen), findsOneWidget);

      // Clean up pushed route before tearDown.
      Navigator.of(capturedContext, rootNavigator: true).pop();
      await tester.pumpAndSettle();
      debugDefaultTargetPlatformOverride = null;
    },
  );
}
