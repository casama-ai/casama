// No endless animation runs while a desktop window is in the background (D-615): the customer's
// build 108 Mac used 61–67% CPU hidden with every bot idle.
import 'package:casama/core/background_tickers.dart';
import 'package:casama/core/idle_frame_watch.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  bool tickersOn(WidgetTester tester) =>
      TickerMode.valuesOf(tester.element(find.byKey(const Key('probe')))).enabled;

  testWidgets('a desktop window mutes animations while it is not in front', (
    tester,
  ) async {
    await tester.pumpWidget(
      const BackgroundTickers(
        desktop: true,
        child: SizedBox(key: Key('probe')),
      ),
    );
    expect(tickersOn(tester), isTrue);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(tickersOn(tester), isFalse);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(tickersOn(tester), isTrue);
  });

  testWidgets('a Mac window that is closed, minimised or covered mutes animations while the app stays resumed', (
    tester,
  ) async {
    // Build 128 R1: File > Close Window left Casama the active app (still resumed) and every
    // animation kept drawing behind the closed window.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() {
      debugDefaultTargetPlatformOverride = null;
      desktopWindowShown.value = true;
    });
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      const BackgroundTickers(
        desktop: true,
        child: SizedBox(key: Key('probe')),
      ),
    );
    expect(tickersOn(tester), isTrue);
    Future<void> native(bool shown) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      BackgroundTickers.windowChannel.name,
      BackgroundTickers.windowChannel.codec.encodeMethodCall(MethodCall('visibility', shown)),
      (_) {},
    );

    await native(false);
    await tester.pump();
    expect(WidgetsBinding.instance.lifecycleState, AppLifecycleState.resumed);
    expect(tickersOn(tester), isFalse);

    await native(true);
    await tester.pump();
    expect(tickersOn(tester), isTrue);

    // A click in the window means it is on screen, whatever was said last.
    await native(false);
    await tester.pump();
    await tester.tapAt(const Offset(5, 5));
    await tester.pump();
    expect(tickersOn(tester), isTrue);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets(
    'a phone keeps its animations (it stops drawing when hidden anyway)',
    (tester) async {
      await tester.pumpWidget(
        const BackgroundTickers(
          desktop: false,
          child: SizedBox(key: Key('probe')),
        ),
      );
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(tickersOn(tester), isTrue);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
    },
  );

  testWidgets('debug app exemption keeps animations running when unfocused', (tester) async {
    await tester.pumpWidget(
      const BackgroundTickers(
        desktop: true,
        keepRunningInDebug: true,
        child: SizedBox(key: Key('probe')),
      ),
    );
    expect(tickersOn(tester), isTrue);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    expect(tickersOn(tester), isTrue);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
  });

  testWidgets('IdleFrameWatch skips logging while active work is in progress', (tester) async {
    var active = true;
    final logs = <String>[];
    final prevPrint = debugPrint;
    debugPrint = (String? msg, {int? wrapWidth}) {
      if (msg != null) logs.add(msg);
    };
    addTearDown(() => debugPrint = prevPrint);

    final watch = IdleFrameWatch(every: Duration.zero, isActive: () => active);
    // Start a real repeating animation so transientCallbackCount > 0.
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: CircularProgressIndicator(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 50));

    watch.check();
    expect(logs, isEmpty);

    active = false;
    watch.check();
    expect(logs.any((l) => l.contains('[idle-frames]')), isTrue);
  });
}
