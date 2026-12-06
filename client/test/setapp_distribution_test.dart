import 'package:casama/core/billing.dart';
import 'package:casama/core/distribution.dart';
import 'package:casama/core/updater.dart';
import 'package:casama/features/billing/out_of_credits.dart';
import 'package:casama/features/billing/paywall.dart';
import 'package:casama/features/billing/setapp_membership.dart';
import 'package:casama/features/billing/upgrade_prompt.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;

/// The Setapp build (docs/SETAPP-PLAN.md): Setapp's rules forbid our own paywall, trial, purchase,
/// plan comparison, gift code or "upgrade" button, and Setapp (not Sparkle) updates the app.
void main() {
  tearDown(() {
    debugSetappBuild = null;
    debugDefaultTargetPlatformOverride = null;
  });

  group('the Setapp distribution', () {
    test('is off unless it is the Setapp build, and then upsells are off', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(isSetappBuild, isFalse);
      expect(upsellsAllowed, isTrue);
      debugSetappBuild = true;
      expect(isSetappBuild, isTrue);
      expect(upsellsAllowed, isFalse);
    });

    test('sells nothing: no purchase channel, no gift codes, no store, no updater', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      debugSetappBuild = true;
      expect(purchaseChannels(platform: TargetPlatform.macOS, isWeb: false), isEmpty);
      expect(purchaseChannels(platform: TargetPlatform.macOS, isWeb: false, storefront: 'USA'), isEmpty);
      expect(giftCodesAllowed(platform: TargetPlatform.macOS, isWeb: false), isFalse);
      expect(defaultStore(() => null, platform: TargetPlatform.macOS, isWeb: false, distribution: 'setapp'), isA<NoStore>());
      expect(selfUpdating, isFalse);
    });

    test('is a store build for content rules, but not sandboxed: local models and servers still work', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      debugSetappBuild = true;
      expect(isStoreBuild, isTrue);
      expect(isMacAppStoreBuild, isFalse);
      expect(isSandboxedDesktopBuild, isFalse);
    });

    test('leaves every other distribution as it was', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      debugSetappBuild = false;
      expect(purchaseChannels(platform: TargetPlatform.macOS, isWeb: false), [PurchaseChannel.web]);
      expect(giftCodesAllowed(platform: TargetPlatform.macOS, isWeb: false), isTrue);
      expect(selfUpdating, isTrue);
      expect(isStoreBuild, isFalse);
      // The same switch on another platform does nothing: Setapp is a Mac store.
      debugSetappBuild = null;
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      expect(isSetappBuild, isFalse);
    });
  });

  Widget harness(Future<void> Function(BuildContext) opener, {GoRouter? router}) {
    final home = Builder(builder: (context) => TextButton(onPressed: () => opener(context), child: const Text('Open')));
    final router0 =
        router ??
        GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => Scaffold(body: home)),
            GoRoute(path: '/settings/keys', builder: (_, _) => const Scaffold(body: Text('model keys page'))),
          ],
        );
    return MaterialApp.router(
      routerConfig: router0,
      localizationsDelegates: testLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }

  group('limits never open a paywall in the Setapp build', () {
    testWidgets('openPaywall says what to do instead, and reports no upgrade', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 900));
      bool? result;
      await tester.pumpWidget(harness((c) async => result = await openPaywall(c, reason: 'You used all of today\'s free runs.', source: 'limit')));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('setappLimitNotice')), findsOneWidget);
      expect(find.byType(PaywallScreen), findsNothing);
      expect(find.text('You\'ve used Casama Cloud\'s free allowance'), findsOneWidget);
      expect(find.byKey(const Key('setappAddKey')), findsOneWidget);
      await tester.tap(find.byKey(const Key('setappLimitDismiss')));
      await tester.pumpAndSettle();
      expect(result, isFalse);
      expect(find.byKey(const Key('setappLimitNotice')), findsNothing);
    });

    testWidgets('a reason that talks about plans is never repeated', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 900));
      await tester.pumpWidget(harness((c) => showSetappLimitNotice(c, reason: 'Upgrade to Pro for more runs.')));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Upgrade'), findsNothing);
      expect(find.textContaining('Pro'), findsNothing);
      expect(find.textContaining('model key'), findsWidgets);
    });

    testWidgets('the paid-feature sheet becomes the same notice, with no See plans button', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 900));
      await tester.pumpWidget(
        harness((c) => showUpgradePrompt(c, feature: 'bots', title: 'More bots', description: 'Run a fourth bot.', planName: 'Plus')),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('setappLimitNotice')), findsOneWidget);
      expect(find.byKey(const Key('upgradePromptSeePlans-bots')), findsNothing);
      expect(find.text('See plans'), findsNothing);
    });

    testWidgets('out of credits offers no packs or plans', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 900));
      await tester.pumpWidget(harness((c) => openOutOfCredits(c)));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('setappLimitNotice')), findsOneWidget);
      expect(find.byType(OutOfCreditsSheet), findsNothing);
    });

    testWidgets('Add a model key goes to Model keys: the way on that costs Casama nothing', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 900));
      await tester.pumpWidget(harness((c) => openPaywall(c, source: 'own_provider_required')));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('setappAddKey')));
      await tester.pumpAndSettle();
      expect(find.text('model keys page'), findsOneWidget);
    });
  });

  group('Settings → Casama on Setapp', () {
    testWidgets('lists what the membership includes and sells nothing', (tester) async {
      debugSetappBuild = true;
      await setSize(tester, const Size(430, 1000));
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: testLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SetappMembershipScreen(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('setappMembershipCard')), findsOneWidget);
      expect(find.textContaining('Local models'), findsOneWidget);
      expect(find.textContaining('Your own keys'), findsOneWidget);
      expect(find.textContaining('Your own server'), findsOneWidget);
      expect(find.byKey(const Key('setappMembershipKeys')), findsOneWidget);
      for (final word in ['\$', 'Upgrade', 'trial', 'Trial', 'See plans', 'Buy', 'Subscribe', 'credit pack']) {
        expect(find.textContaining(word), findsNothing, reason: 'the Setapp page mentions "$word"');
      }
    });
  });
}
