import 'dart:io';

import 'package:casama/core/app_update/app_update.dart' show debugCurrentBuild;
import 'package:casama/features/welcome/first_value_gate.dart' show FirstRunOverlayState;
import 'package:casama/features/whats_new/whats_new.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

/// The app's version and build from pubspec.yaml ("version: 0.1.0+162").
final _pubspec = RegExp(
  r'^version:\s*([^+\s]+)\+(\d+)',
  multiLine: true,
).firstMatch(File('pubspec.yaml').readAsStringSync())!;
final _appVersion = _pubspec.group(1)!;
final _appBuild = int.parse(_pubspec.group(2)!);

void main() {
  final l10n = AppLocalizationsEn();
  // The newest build that has lines, and the build these tests run as.
  final newest = whatsNewByBuild(l10n).keys.reduce((a, b) => a > b ? a : b);

  setUp(() {
    // The gate stays quiet while a first-run page covers the app or a paywall is up; both are
    // statics an earlier test in a shared worker may leave set (app.dart writes `covered`).
    FirstRunOverlayState.resetAll();
    debugCurrentBuild = newest;
    PackageInfo.setMockInitialValues(
      appName: 'Casama',
      packageName: 'ai.casama.app',
      version: _appVersion,
      buildNumber: '$newest',
      buildSignature: '',
    );
  });
  tearDown(() => debugCurrentBuild = null);

  test("what's-new entries are builds no newer than pubspec's (D14)", () {
    for (final build in whatsNewByBuild(l10n).keys) {
      expect(
        build,
        lessThanOrEqualTo(_appBuild + 1),
        reason: 'whatsNewByBuild has $build, past pubspec build $_appBuild',
      );
      expect(whatsNewByBuild(l10n)[build], isNotEmpty);
    }
  });

  test('someone who skipped updates sees everything since the build they last saw, newest first', () {
    const log = {
      30: ['c'],
      20: ['a', 'b'],
      10: ['old'],
    };
    expect(unseenChanges(lastSeen: 10, current: 30, changelog: log), [
      'c',
      'a',
      'b',
    ]);
    expect(unseenChanges(lastSeen: 20, current: 30, changelog: log), ['c']);
    expect(unseenChanges(lastSeen: 25, current: 29, changelog: log), isEmpty);
    expect(unseenChanges(lastSeen: 30, current: 30, changelog: log), isEmpty);
    // A downgrade: nothing.
    expect(unseenChanges(lastSeen: 30, current: 20, changelog: log), isEmpty);
  });

  Future<void> openApp(WidgetTester tester) async {
    final backend = FakeBackend();
    // The name page was answered, so nothing sits above the app.
    backend.about = backend.about.copyWith(nameAsked: true);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      harness(backend, const WhatsNewGate(child: Scaffold(body: Text('home')))),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  }

  testWidgets('a fresh install shows nothing and remembers this build', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await openApp(tester);
    expect(find.byKey(const Key('whatsNewSheet')), findsNothing);
    expect(
      (await SharedPreferences.getInstance()).getInt(whatsNewSeenKey),
      newest,
    );
  });

  testWidgets('an install from before build keys sees the lines since then', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'whatsNew.lastSeenVersion': '0.1.0',
    });
    await openApp(tester);
    expect(find.byKey(const Key('whatsNewSheet')), findsOneWidget);
    expect(find.text(whatsNewByBuild(l10n)[newest]!.first), findsOneWidget);
  });

  testWidgets('after an update the new lines come up once', (tester) async {
    SharedPreferences.setMockInitialValues({whatsNewSeenKey: newest - 1});
    await openApp(tester);
    expect(find.byKey(const Key('whatsNewSheet')), findsOneWidget);
    expect(
      find.text(l10n.whatsNewTitle('$_appVersion ($newest)')),
      findsOneWidget,
    );
    expect(find.text(whatsNewByBuild(l10n)[newest]!.first), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getInt(whatsNewSeenKey),
      newest,
    );
    await tester.tap(find.byKey(const Key('whatsNewDone')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('whatsNewSheet')), findsNothing);
    // The next open: nothing new.
    await openApp(tester);
    expect(find.byKey(const Key('whatsNewSheet')), findsNothing);
  });
}
