import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:casama/core/default_assistant.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('casama/default_assistant');

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('non-Android platforms report unsupported and no-op safely', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(DefaultAssistant.isSupported, isFalse);
    expect(await DefaultAssistant.isDefault(), isFalse);
    final res = await DefaultAssistant.openSettings();
    expect(res.opened, 'none');
    expect(res.isDefault, isFalse);
  });

  test('Android reads isDefault and opens role dialog via MethodChannel', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    var active = false;
    final calls = <String>[];

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      if (call.method == 'isDefault') return active;
      if (call.method == 'openSettings') {
        active = true;
        return {'opened': 'role_dialog', 'isDefault': true};
      }
      return null;
    });

    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(await container.read(defaultAssistantProvider.future), isFalse);
    final res = await container.read(defaultAssistantProvider.notifier).openSettings();
    expect(res.opened, 'role_dialog');
    expect(res.isDefault, isTrue);
    expect(container.read(defaultAssistantProvider).value, isTrue);
    expect(calls, ['isDefault', 'openSettings']);
  });

  test('refresh updates provider state after returning from system settings', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    var active = false;

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'isDefault') return active;
      return null;
    });

    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(await container.read(defaultAssistantProvider.future), isFalse);
    active = true;
    await container.read(defaultAssistantProvider.notifier).refresh();
    expect(container.read(defaultAssistantProvider).value, isTrue);
  });
}
