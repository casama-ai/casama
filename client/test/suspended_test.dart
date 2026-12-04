import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:casama/core/telemetry.dart';
import 'package:casama/features/home/home_shell.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('a suspended workspace shows a banner above the screen', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend()..orgSuspended = true;
    await tester.pumpWidget(harness(backend, const HomeShell(location: '/settings/privacy', child: Text('screen'))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('suspendedBanner')), findsOneWidget);
    expect(find.text('screen'), findsOneWidget);
  });

  testWidgets('on Casama Cloud the banner says why and offers support', (tester) async {
    await setSize(tester, const Size(500, 900));
    final prev = Telemetry.serverKind;
    Telemetry.serverKind = 'cloud';
    addTearDown(() => Telemetry.serverKind = prev);
    final backend = FakeBackend()..orgSuspended = true;
    await tester.pumpWidget(harness(backend, const HomeShell(location: '/settings/privacy', child: Text('screen'))));
    await tester.pumpAndSettle();
    expect(find.textContaining("broke Casama's terms of use"), findsOneWidget);
    expect(find.byKey(const Key('suspendedBannerSupport')), findsOneWidget);
    expect(find.textContaining('whoever runs this server'), findsNothing);
  });

  testWidgets('a self-hosted server points at whoever runs it, with no support button', (tester) async {
    await setSize(tester, const Size(500, 900));
    final backend = FakeBackend()..orgSuspended = true;
    await tester.pumpWidget(harness(backend, const HomeShell(location: '/settings/privacy', child: Text('screen'))));
    await tester.pumpAndSettle();
    expect(find.textContaining('whoever runs this server'), findsOneWidget);
    expect(find.byKey(const Key('suspendedBannerSupport')), findsNothing);
  });

  testWidgets('no banner otherwise', (tester) async {
    await setSize(tester, const Size(500, 900));
    await tester.pumpWidget(harness(FakeBackend(), const HomeShell(location: '/settings/privacy', child: Text('screen'))));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('suspendedBanner')), findsNothing);
  });
}
