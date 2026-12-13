import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:casama/core/analytics.dart';
import 'package:casama/core/distribution.dart';
import 'package:casama/core/snap_env_io.dart';
import 'package:casama/core/snap_plugs.dart';
import 'package:casama/features/desktop/full_app_row.dart';
import 'package:casama/features/selfhost/local_server.dart';
import 'package:casama/l10n/delegates.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  tearDown(() {
    debugSnapBuild = null;
    debugDefaultTargetPlatformOverride = null;
    Analytics.onCaptureForTest = null;
  });

  group('strictSnapEnvironment (D-643)', () {
    const exe = '/snap/casama/42/casama';
    test('the snap: the variable, SNAP, and the executable inside it', () {
      expect(
        strictSnapEnvironment(
          environment: {
            'CASAMA_DISTRIBUTION': 'snap',
            'SNAP': '/snap/casama/42',
          },
          executable: exe,
        ),
        isTrue,
      );
    });
    test(
      'a tarball or AppImage started with the variable stays a full build',
      () {
        expect(
          strictSnapEnvironment(
            environment: {'CASAMA_DISTRIBUTION': 'snap'},
            executable: '/opt/casama/casama',
          ),
          isFalse,
        );
        expect(
          strictSnapEnvironment(
            environment: {
              'CASAMA_DISTRIBUTION': 'snap',
              'SNAP': '/snap/other/1',
            },
            executable: '/home/a/casama/casama',
          ),
          isFalse,
        );
      },
    );
    test(
      'a snap without the variable (an old classic revision) is not strict',
      () {
        expect(
          strictSnapEnvironment(
            environment: {'SNAP': '/snap/casama/42'},
            executable: exe,
          ),
          isFalse,
        );
      },
    );
  });

  group('the snap hides what its sandbox blocks', () {
    test('local server off, sandboxed on, distribution snap', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      debugSnapBuild = false;
      expect(localServerPlatform, isTrue);
      expect(isSandboxedDesktopBuild, isFalse);
      expect(effectiveDistribution, kDistribution);

      debugSnapBuild = true;
      expect(localServerPlatform, isFalse);
      expect(isSandboxedDesktopBuild, isTrue);
      expect(effectiveDistribution, 'snap');
      // Not an app-store build: adult sites (D-522) and billing stay as on every Linux build.
      expect(isStoreBuild, isFalse);
    });

    test('outside Linux the snap is never on', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(isSnapBuild, isFalse);
    });

    test('the microphone check is a no-op outside the snap', () async {
      debugSnapBuild = false;
      expect(await snapMicMissing('dictation'), isFalse);
    });
  });

  testWidgets('the full-app row reports its view and its tap', (tester) async {
    final events = <String>[];
    Analytics.onCaptureForTest = (e, p) =>
        events.add('$e ${p?['feature']} ${p?['source']}');
    await tester.pumpWidget(
      MaterialApp(
        // The app's delegate answers at once; gen-l10n's waits on a deferred library, which a
        // fake-async test frame can't always see finish (flaky in a shared worker).
        localizationsDelegates: testLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: FullAppTile(
            feature: FullAppFeature.companion,
            source: 'settings',
            icon: LucideIcons.laptop,
            title: 'Use this computer for bots',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('full Linux app'), findsOneWidget);
    expect(events, ['full_app_prompt_viewed companion settings']);

    await tester.tap(find.byType(FullAppTile));
    await tester.pumpAndSettle();
    expect(events.last, 'full_app_prompt_opened companion settings');
  });
}
