import 'package:casama/core/providers.dart';
import 'package:casama/core/remote_config.dart';
import 'package:casama/features/devices/web_native_prompt.dart';
import 'package:casama/features/welcome/first_value_gate.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fake_backend.dart';

Widget _testApp({required Widget home}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

class _FixedMilestones extends OnboardingMilestonesNotifier {
  _FixedMilestones(this._initial);
  final OnboardingMilestonesState _initial;

  @override
  OnboardingMilestonesState build() => _initial;
}

class _FixedRemoteConfig extends RemoteConfigNotifier {
  _FixedRemoteConfig(this._config);
  final RemoteAppConfig _config;

  @override
  Future<RemoteAppConfig?> build() async => _config;
}

void main() {
  final l10n = AppLocalizationsEn();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FirstRunOverlayState.resetAll();
  });

  group('webHostPlatformSpec', () {
    test('returns null when not running on web', () {
      for (final p in TargetPlatform.values) {
        expect(
          webHostPlatformSpec(l10n: l10n, platform: p, isWeb: false),
          isNull,
        );
      }
    });

    test('resolves Mac, Windows, Linux, Android with evergreen /get/* URLs', () {
      final mac = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.macOS,
        isWeb: true,
      )!;
      expect(mac.hostOs, 'macos');
      expect(mac.isDesktop, isTrue);
      expect(mac.primaryUrl.path, '/get/mac-dmg');
      expect(mac.homebrewCommand, isNotNull);

      final win = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.windows,
        isWeb: true,
      )!;
      expect(win.hostOs, 'windows');
      expect(win.primaryUrl.path, '/get/windows');
      expect(win.secondaryUrl?.path, '/get/windows-installer');

      final linux = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.linux,
        isWeb: true,
      )!;
      expect(linux.hostOs, 'linux');
      expect(linux.primaryUrl.path, '/get/linux');
      expect(linux.secondaryUrl?.host, 'snapcraft.io');

      final android = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.android,
        isWeb: true,
      )!;
      expect(android.hostOs, 'android');
      expect(android.isDesktop, isFalse);
      expect(android.primaryUrl.path, '/get/android');
      expect(android.cardEligible, isTrue);
    });

    test('gates iOS card eligibility on iosAppStoreLive or iosTestflightPrompt', () {
      final held = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.iOS,
        isWeb: true,
        iosAppStoreLive: false,
        iosTestflightPrompt: false,
      )!;
      expect(held.cardEligible, isFalse);
      expect(held.primaryButtonLabel, contains('TestFlight'));

      final live = webHostPlatformSpec(
        l10n: l10n,
        platform: TargetPlatform.iOS,
        isWeb: true,
        iosAppStoreLive: true,
      )!;
      expect(live.cardEligible, isTrue);
      expect(live.primaryButtonLabel, contains('App Store'));
    });
  });

  group('WebSidebarGetAppItem & WebGetAppSheet', () {
    testWidgets('shows on desktop web without native desktop app and opens WebGetAppSheet', (
      tester,
    ) async {
      final backend = FakeBackend()..registeredPlatforms = {'web'};
      final opened = <Uri>[];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.macOS),
            webNativeUrlOpenerProvider.overrideWithValue((u) async => opened.add(u)),
          ],
          child: _testApp(
            home: const Scaffold(body: WebSidebarGetAppItem()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('sidebarGetNativeApp')), findsOneWidget);
      expect(find.text('Get Mac app'), findsOneWidget);

      await tester.tap(find.byKey(const Key('sidebarGetNativeApp')));
      await tester.pumpAndSettle();

      expect(find.text('Get Casama for Mac'), findsOneWidget);
      expect(find.byKey(const Key('webGetAppPhoneQr')), findsOneWidget);
      expect(find.byKey(const Key('webGetAppCopyHomebrew')), findsOneWidget);

      await tester.tap(find.byKey(const Key('webGetAppPrimary_macos')));
      await tester.pump();
      expect(opened.single.path, '/get/mac-dmg');

      // Hide from sidebar permanently removes the sidebar item.
      await tester.ensureVisible(find.byKey(const Key('webGetAppHideSidebar')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('webGetAppHideSidebar')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sidebarGetNativeApp')), findsNothing);
    });

    testWidgets('auto-hides sidebar item once account has a native desktop platform', (
      tester,
    ) async {
      final backend = FakeBackend()..registeredPlatforms = {'web', 'macos'};

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.macOS),
          ],
          child: _testApp(
            home: const Scaffold(body: WebSidebarGetAppItem()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('sidebarGetNativeApp')), findsNothing);
    });
  });

  group('WebNativeAppCard & WebOpenInAppBar', () {
    testWidgets('stays hidden before Reply #2 / Session 2, shows after Reply #2, and dismisses', (
      tester,
    ) async {
      final backend = FakeBackend()..registeredPlatforms = {'web'};

      // Session 1, 1 reply: hidden.
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.android),
            onboardingMilestonesProvider.overrideWith(
              () => _FixedMilestones(
                const OnboardingMilestonesState(
                  completedReplies: 1,
                  sessionCount: 1,
                  loaded: true,
                ),
              ),
            ),
          ],
          child: _testApp(
            home: const Scaffold(body: WebNativeAppCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('webNativeAppCard')), findsNothing);

      // Session 1, 2 replies: visible and dismissible.
      await tester.pumpWidget(
        ProviderScope(
          key: const ValueKey('after-reply-2'),
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.android),
            onboardingMilestonesProvider.overrideWith(
              () => _FixedMilestones(
                const OnboardingMilestonesState(
                  completedReplies: 2,
                  sessionCount: 1,
                  loaded: true,
                ),
              ),
            ),
          ],
          child: _testApp(
            home: const Scaffold(body: WebNativeAppCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('webNativeAppCard')), findsOneWidget);
      expect(find.text('Get Casama for Android'), findsOneWidget);

      await tester.tap(find.byKey(const Key('webNativeAppCardClose')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('webNativeAppCard')), findsNothing);
    });

    testWidgets('shows WebOpenInAppBar on mobile web when user already has native mobile app', (
      tester,
    ) async {
      final backend = FakeBackend()..registeredPlatforms = {'web', 'android'};
      final opened = <(Uri, Uri)>[];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.android),
            webOpenAppOrStoreProvider.overrideWithValue(
              ({required appUrl, required storeUrl}) => opened.add((appUrl, storeUrl)),
            ),
            onboardingMilestonesProvider.overrideWith(
              () => _FixedMilestones(
                const OnboardingMilestonesState(
                  completedReplies: 3,
                  sessionCount: 2,
                  loaded: true,
                ),
              ),
            ),
          ],
          child: _testApp(
            home: const Scaffold(
              body: Column(
                children: [WebOpenInAppBar(), WebNativeAppCard()],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('webNativeAppCard')), findsNothing);
      expect(find.byKey(const Key('webOpenInAppBar')), findsOneWidget);

      await tester.tap(find.byKey(const Key('webOpenInAppAction')));
      await tester.pump();
      final (appUrl, storeUrl) = opened.single;
      expect(storeUrl.path, '/get/android');
      expect(storeUrl.queryParameters['utm_content'], 'open_in_app');
      expect(appUrl.scheme, 'intent');
      expect(appUrl.toString(), contains('scheme=casama;package=ai.casama.app;'));
      expect(
        appUrl.toString(),
        contains('S.browser_fallback_url=${Uri.encodeComponent(storeUrl.toString())};end'),
      );
    });

    test('iOS opens the app with casama://app/', () {
      final store = Uri.parse('https://casama.ai/get/ios');
      expect(webOpenInAppUri(TargetPlatform.iOS, store).toString(), 'casama://app/');
    });

    testWidgets('activates iOS web card when ios_app_store_live Remote Config flag is true', (
      tester,
    ) async {
      final backend = FakeBackend()..registeredPlatforms = {'web'};
      final cfg = RemoteAppConfig.fromJson({
        'min_versions': const <String, dynamic>{},
        'update_urls': const <String, dynamic>{},
        'maintenance': const {'enabled': false, 'message': ''},
        'announcements': const <dynamic>[],
        'flags': const {'ios_app_store_live': true},
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            signedInProvider.overrideWith((_) => Stream.value(true)),
            webNativeIsWebProvider.overrideWithValue(true),
            webNativePlatformProvider.overrideWithValue(TargetPlatform.iOS),
            remoteConfigProvider.overrideWith(() => _FixedRemoteConfig(cfg)),
            onboardingMilestonesProvider.overrideWith(
              () => _FixedMilestones(
                const OnboardingMilestonesState(
                  completedReplies: 2,
                  sessionCount: 1,
                  loaded: true,
                ),
              ),
            ),
          ],
          child: _testApp(
            home: const Scaffold(body: WebNativeAppCard()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('webNativeAppCard')), findsOneWidget);
      expect(find.text('Get on the App Store'), findsOneWidget);
    });
  });
}
