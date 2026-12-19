import 'dart:async';

import 'package:casama/core/local_cache.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/app_browser/app_browser_service.dart';
import 'package:casama/features/bots/bot_profile_screen.dart';
import 'package:casama/features/computer/computer_profile_switch.dart';
import 'package:casama/features/skills/skills_screen.dart';
import 'package:casama/features/welcome/value_intro_step.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

class _LockedKeychainTokenStore implements AppBrowserTokenStore {
  int readCalls = 0;

  @override
  Future<String?> read(String deviceId) async {
    readCalls++;
    throw PlatformException(
      code: 'Unexpected security result code',
      message: 'User interaction is not allowed',
      details: -25308,
    );
  }

  @override
  Future<void> write(String deviceId, String token) async {}

  @override
  Future<void> delete(String deviceId) async {}
}

class _UnmountingProfileSwitch extends ConsumerWidget {
  const _UnmountingProfileSwitch({
    required this.computer,
    required this.gate,
    required this.onStarted,
  });

  final Computer computer;
  final Completer<Computer?> gate;
  final VoidCallback onStarted;

  @override
  Widget build(BuildContext context, WidgetRef ref) => TextButton(
    key: const Key('switchBtn'),
    onPressed: () {
      onStarted();
      unawaited(
        switchComputerProfile(
          context,
          ref,
          computer,
          toDesktop: true,
          run: (_) => gate.future,
        ),
      );
    },
    child: const Text('Switch'),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'ValueIntroStep jumps cleanly when reduced motion disables animations (CASAMA-APP-4P)',
    (tester) async {
      await setSize(tester, const Size(420, 880));
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(FakeBackend()),
            localCacheProvider.overrideWithValue(const NoCache()),
          ],
          child: const MediaQuery(
            data: MediaQueryData(size: Size(420, 880), disableAnimations: true),
            child: MaterialApp(
              localizationsDelegates: testLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: ValueIntroStep(),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('valueIntroNext')));
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'switchComputerProfile does not throw when widget unmounts before request completes (CASAMA-APP-34)',
    (tester) async {
      final gate = Completer<Computer?>();
      final backend = FakeBackend();
      final computer = (await backend.computers(orgId)).first;
      var started = false;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [backendProvider.overrideWithValue(backend)],
          child: MaterialApp(
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: _UnmountingProfileSwitch(
                computer: computer,
                gate: gate,
                onStarted: () => started = true,
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.byKey(const Key('switchBtn')));
      await tester.pump();
      expect(started, isTrue);

      // Unmount the widget while the profile switch is still in flight.
      await tester.pumpWidget(const SizedBox.shrink());
      gate.complete(computer);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'BotProfileScreen disables save when bot name is empty (CASAMA-APP-77)',
    (tester) async {
      await setSize(tester, const Size(800, 2400));
      final backend = FakeBackend();
      final router = GoRouter(
        initialLocation: '/bots/$botId/settings',
        routes: [
          GoRoute(
            path: '/bots/:botId/settings',
            builder: (_, s) =>
                BotProfileScreen(botId: s.pathParameters['botId']!),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            backendProvider.overrideWithValue(backend),
            localCacheProvider.overrideWithValue(const NoCache()),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: testLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Clear the bot name field.
      await tester.enterText(find.byType(TextField).first, '   ');
      await tester.pumpAndSettle();

      final saveBtn = tester.widget<FilledButton>(
        find.byKey(const Key('botProfileSave')),
      );
      expect(saveBtn.onPressed, isNull);
    },
  );

  testWidgets(
    'Skill editor disables save when skill name violates skills_name_check (CASAMA-APP-72)',
    (tester) async {
      await setSize(tester, const Size(900, 1400));
      final backend = FakeBackend();
      await tester.pumpWidget(harness(backend, const SkillsScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('New skill'));
      await tester.pumpAndSettle();

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'Weekly Report');
      await tester.enterText(fields.at(1), 'Builds the weekly report');
      await tester.enterText(fields.at(2), '1. Gather metrics.');
      await tester.pumpAndSettle();

      final saveFinder = find.widgetWithText(FilledButton, 'Save');
      expect(tester.widget<FilledButton>(saveFinder).onPressed, isNull);

      await tester.enterText(fields.at(0), 'weekly-report');
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(saveFinder).onPressed, isNotNull);
    },
  );

  test('AppBrowserService._sync handles locked Keychain (-25308) without crashing (CASAMA-APP-1H)', () async {
    final store = _LockedKeychainTokenStore();
    final device = LocalDevice(
      id: 'dev-1',
      orgId: orgId,
      userId: 'me',
      computerId: 'local-computer',
      name: 'iPhone',
      platform: LocalDevicePlatformEnum.macos,
      system: LocalDeviceSystemEnum.ios,
      capabilities: LocalCapabilities(),
      allowedRoots: const [],
      allowedBotIds: const [],
      allowedCodingAgents: const [],
      enabled: true,
      online: false,
      lastSeenAt: null,
      createdAt: DateTime(2026),
    );
    final container = ProviderContainer(
      overrides: [
        backendProvider.overrideWithValue(FakeBackend()),
        appBrowserTokenStoreProvider.overrideWithValue(store),
        appBrowserStatusProvider.overrideWith(
          (ref) async =>
              AppBrowserState(available: true, reason: null, device: device),
        ),
      ],
    );
    addTearDown(container.dispose);

    // Instantiate service and wait for status listener to trigger _sync.
    container.read(appBrowserServiceProvider);
    await container.read(appBrowserStatusProvider.future);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(store.readCalls, greaterThanOrEqualTo(1));
  });
}
