import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:casama/core/config.dart';
import 'package:casama/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pumps until [finder] is on screen. A playing splash loop never goes idle, so this does not use
/// pumpAndSettle.
Future<void> pumpUntil(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 50));
    if (finder.evaluate().isNotEmpty) return;
  }
  fail('not found: $finder');
}

void main() {
  testWidgets('startup shows progress, then a retry when the server cannot be reached', (tester) async {
    SharedPreferences.setMockInitialValues({});
    var attempts = 0;
    Future<Widget> connect(AppConfig _) async {
      attempts++;
      if (attempts == 1) throw StateError('connection refused');
      return const MaterialApp(home: Text('app ready'));
    }

    await tester.pumpWidget(StartupGate(config: const AppConfig(apiUrl: 'http://casama.invalid'), connect: connect));
    await pumpUntil(tester, find.text("Can't reach your Casama server"));
    expect(find.text('casama.invalid'), findsOneWidget);
    expect(find.text('Trying again in 5s'), findsOneWidget);
    await tester.tap(find.byKey(const Key('startupRetry')));
    await pumpUntil(tester, find.text('app ready'));
    for (var i = 0; i < 20 && find.byKey(const Key('startupSplash')).evaluate().isNotEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.text('app ready'), findsOneWidget);
    expect(find.byKey(const Key('startupSplash')), findsNothing);
    expect(attempts, 2);
  });

  testWidgets('a start that gets no answer tries once more by itself before the error screen', (tester) async {
    SharedPreferences.setMockInitialValues({});
    StartupGate.connectRetryWait = const Duration(milliseconds: 100);
    addTearDown(() => StartupGate.connectRetryWait = const Duration(seconds: 2));
    var attempts = 0;
    Future<Widget> connect(AppConfig _) async {
      attempts++;
      if (attempts == 1) {
        throw DioException(requestOptions: RequestOptions(path: '/v1/config'), type: DioExceptionType.connectionError);
      }
      return const MaterialApp(home: Text('app ready'));
    }

    await tester.pumpWidget(StartupGate(config: const AppConfig(apiUrl: 'http://casama.invalid'), connect: connect));
    await pumpUntil(tester, find.text('app ready'));
    expect(find.text("Can't reach your Casama server"), findsNothing);
    expect(attempts, 2);
  });

  testWidgets('a start that keeps getting no answer shows the error screen with Try again', (tester) async {
    SharedPreferences.setMockInitialValues({});
    StartupGate.connectRetryWait = const Duration(milliseconds: 100);
    addTearDown(() => StartupGate.connectRetryWait = const Duration(seconds: 2));
    var attempts = 0;
    Future<Widget> connect(AppConfig _) async {
      attempts++;
      throw DioException(requestOptions: RequestOptions(path: '/v1/config'), type: DioExceptionType.connectionError);
    }

    await tester.pumpWidget(StartupGate(config: const AppConfig(apiUrl: 'http://casama.invalid'), connect: connect));
    await pumpUntil(tester, find.text("Can't reach your Casama server"));
    expect(find.byKey(const Key('startupRetry')), findsOneWidget);
    expect(attempts, 2);
  });
}
