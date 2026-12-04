import 'package:casama/core/backend.dart';
import 'package:casama/features/app_browser/app_browser_flag.dart'
    show appBrowserBuildProvider;
import 'package:casama/features/billing/billing_screen.dart'
    show platformProvider;
import 'package:casama/features/devices/device_collector.dart';
import 'package:casama/features/devices/device_connections_screen.dart';
import 'package:casama/features/devices/device_sync.dart';
import 'package:casama/features/privacy/ai_consent_step.dart';
import 'package:casama/features/settings/name_step.dart';
import 'package:casama/features/siri/siri_bridge.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets(
    'consent comes before the name step, and nothing waits once agreed',
    (tester) async {
      await setSize(tester, const Size(400, 800));
      final backend = FakeBackend()
        ..aiConsent = null
        ..about = const AboutYouView(
          displayName: '',
          nameAsked: false,
        );
      await tester.pumpWidget(
        harness(
          backend,
          const _Steps(),
          overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('aiConsentStep')), findsOneWidget);
      expect(find.byKey(const Key('nameStep')), findsNothing);
      expect(find.textContaining('OpenRouter'), findsOneWidget);
      expect(find.textContaining('DeepSeek'), findsOneWidget);
      expect(find.textContaining('TypeSafe'), findsOneWidget);
      expect(find.textContaining('Perplexity'), findsOneWidget);
      expect(find.textContaining('Google Gemini Live'), findsOneWidget);
      expect(find.text('Decline and Sign Out'), findsOneWidget);

      await tester.tap(find.byKey(const Key('aiConsentAgree')));
      await tester.pumpAndSettle();
      expect(backend.aiConsent, isNotNull);
      expect(find.byKey(const Key('aiConsentStep')), findsNothing);
      expect(find.byKey(const Key('nameStep')), findsOneWidget);
    },
  );

  testWidgets(
    'only the App Store apps ask: never on Android, web or the Mac download',
    (tester) async {
      await setSize(tester, const Size(400, 800));
      for (final platform in [
        TargetPlatform.android,
        TargetPlatform.macOS,
        TargetPlatform.windows,
      ]) {
        final backend = FakeBackend()..aiConsent = null;
        await tester.pumpWidget(
          harness(
            backend,
            const _Steps(),
            overrides: [platformProvider.overrideWithValue(platform)],
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.byKey(const Key('aiConsentStep')),
          findsNothing,
          reason: '$platform',
        );
      }
    },
  );

  testWidgets('people who agreed never see the consent step', (tester) async {
    await setSize(tester, const Size(400, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(
        backend,
        const _Steps(),
        overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('aiConsentStep')), findsNothing);
  });

  testWidgets('withdrawing brings the step back and clears voice consents', (tester) async {
    SharedPreferences.setMockInitialValues({
      'voice.aiConsent.v1': true,
      'voice.dictationConsent.v1': true,
    });
    await setSize(tester, const Size(400, 800));
    final backend = FakeBackend();
    await tester.pumpWidget(
      harness(
        backend,
        const _Steps(),
        overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
      ),
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(_Steps)),
    );
    await container.read(aiConsentProvider.notifier).set(false);
    await tester.pumpAndSettle();
    expect(backend.aiConsent, isNull);
    expect(find.byKey(const Key('aiConsentStep')), findsOneWidget);
    // The call and dictation screens' own yes for voice go too, so the next call/dictation asks again.
    final prefs = await tester.runAsync(SharedPreferences.getInstance);
    expect(prefs!.containsKey('voice.aiConsent.v1'), isFalse);
    expect(prefs.containsKey('voice.dictationConsent.v1'), isFalse);
  });

  testWidgets(
    'earlier-version users see the updated consent once with the updated notice',
    (tester) async {
      await setSize(tester, const Size(400, 800));
      final backend = FakeBackend()
        ..aiConsent = DateTime.utc(2026, 1, 1)
        ..aiConsentVer = 2;
      await tester.pumpWidget(
        harness(
          backend,
          const _Steps(),
          overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('aiConsentStep')), findsOneWidget);
      expect(find.byKey(const Key('aiConsentUpdatedNotice')), findsOneWidget);
      expect(find.text('We updated our AI providers and data disclosure.'), findsOneWidget);
      expect(find.textContaining('web pages bots open'), findsOneWidget);

      await tester.tap(find.byKey(const Key('aiConsentAgree')));
      await tester.pumpAndSettle();
      expect(backend.aiConsentVersion, kAiConsentVersion);
      expect(find.byKey(const Key('aiConsentStep')), findsNothing);
    },
  );

  testWidgets('Siri refuses ask, send, and run before AI consent on iOS', (tester) async {
    final testBridgeProvider = Provider<SiriBridge>(
      (ref) => SiriBridge(ref, const MethodChannel(siriChannelName)),
    );
    final backend = FakeBackend()..aiConsent = null;
    await tester.pumpWidget(
      harness(
        backend,
        const _Steps(),
        overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
      ),
    );
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(_Steps)),
    );
    final bridge = container.read(testBridgeProvider);
    for (final call in const [
      MethodCall('ask', {'text': 'Hello bot'}),
      MethodCall('send', {'bot_id': 'b1', 'text': 'Hello bot'}),
      MethodCall('run', {'routine_id': 'r1:b1', 'name': 'Morning brief'}),
    ]) {
      final res = await bridge.handle(call) as Map<String, Object?>;
      expect(res['status'], SiriStatus.openApp, reason: call.method);
      expect(res['open'], '/', reason: call.method);
    }
    expect(backend.sent, isEmpty);
  });

  testWidgets('Decline and Sign Out signs the user out without granting AI consent', (tester) async {
    await setSize(tester, const Size(400, 800));
    final backend = FakeBackend()..aiConsent = null;
    await tester.pumpWidget(
      harness(
        backend,
        const _Steps(),
        overrides: [platformProvider.overrideWithValue(TargetPlatform.iOS)],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('aiConsentSignOut')));
    await tester.pumpAndSettle();
    expect(backend.aiConsent, isNull);
    expect(backend.isSignedIn, isFalse);
  });

  testWidgets('DeviceConnectionsScreen asks AI consent before enabling a device kind on iOS', (tester) async {
    await setSize(tester, const Size(400, 800));
    final backend = FakeBackend();
    final collector = _FakeDeviceCollector({DeviceKind.calendar});
    await tester.pumpWidget(
      harness(
        backend,
        const DeviceConnectionsScreen(),
        overrides: [
          platformProvider.overrideWithValue(TargetPlatform.iOS),
          deviceCollectorProvider.overrideWithValue(collector),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('deviceSwitch-calendar')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('deviceAiConsentAgree-calendar')), findsOneWidget);
    expect(find.textContaining('OpenRouter'), findsOneWidget);
    expect(collector.requested, isEmpty);

    // Declining does not request OS permission.
    await tester.tap(find.text('Not Now'));
    await tester.pumpAndSettle();
    expect(collector.requested, isEmpty);

    // Allowing proceeds to OS permission.
    await tester.tap(find.byKey(const Key('deviceSwitch-calendar')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('deviceAiConsentAgree-calendar')));
    await tester.pumpAndSettle();
    expect(collector.requested, contains(DeviceKind.calendar));
  });

  testWidgets('Android and Linux never ask, even with the in-app browser', (
    tester,
  ) async {
    await setSize(tester, const Size(400, 800));
    for (final platform in [TargetPlatform.android, TargetPlatform.linux]) {
      final backend = FakeBackend()..aiConsent = null;
      await tester.pumpWidget(
        harness(
          backend,
          const _Steps(),
          overrides: [
            platformProvider.overrideWithValue(platform),
            appBrowserBuildProvider.overrideWithValue(true),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('aiConsentStep')),
        findsNothing,
        reason: '$platform with appBrowserBuildProvider=true',
      );
    }
  });
}

class _FakeDeviceCollector implements DeviceCollector {
  _FakeDeviceCollector(this.supported);
  @override
  final Set<DeviceKind> supported;
  final requested = <DeviceKind>[];

  @override
  Future<bool> requestPermission(DeviceKind kind, {DeviceKindSettings? settings}) async {
    requested.add(kind);
    return true;
  }

  @override
  Future<List<DeviceReadingInput>> collect(
    DeviceKind kind,
    DateTime from,
    DateTime to, {
    DeviceKindSettings? settings,
  }) async => const [];

  @override
  Future<Map<String, Object?>> write(String action, Map<String, Object?> params) async => const {};
}

class _Steps extends ConsumerWidget {
  const _Steps();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Stack(
    children: [
      const Scaffold(body: Text('app')),
      if (ref.watch(aiConsentNeededProvider))
        const Positioned.fill(child: AiConsentStep())
      else if (ref.watch(nameStepNeededProvider) ?? false)
        const Positioned.fill(child: NameStep()),
    ],
  );
}
