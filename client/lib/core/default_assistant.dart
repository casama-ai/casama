import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'analytics.dart';

/// Outcome of opening Android's default digital assistant picker / settings.
class DefaultAssistantResult {
  const DefaultAssistantResult({required this.opened, required this.isDefault});
  final String opened;
  final bool isDefault;
}

/// Native bridge for Android's Default Digital Assistant role (`RoleManager.ROLE_ASSISTANT`).
///
/// On non-Android platforms every call is a safe no-op returning `false` / `opened: 'none'`.
class DefaultAssistant {
  static const MethodChannel _channel = MethodChannel('casama/default_assistant');

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<bool> isDefault() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('isDefault') ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<DefaultAssistantResult> openSettings() async {
    if (!isSupported) {
      return const DefaultAssistantResult(opened: 'none', isDefault: false);
    }
    try {
      final raw = await _channel.invokeMapMethod<Object?, Object?>('openSettings');
      final opened = raw?['opened']?.toString() ?? 'none';
      final isDef = raw?['isDefault'] == true;
      return DefaultAssistantResult(opened: opened, isDefault: isDef);
    } on PlatformException {
      return const DefaultAssistantResult(opened: 'none', isDefault: false);
    } on MissingPluginException {
      return const DefaultAssistantResult(opened: 'none', isDefault: false);
    }
  }
}

/// Whether Casama is currently the active Android Default Digital Assistant.
final defaultAssistantProvider =
    AsyncNotifierProvider<DefaultAssistantNotifier, bool>(DefaultAssistantNotifier.new);

class DefaultAssistantNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => DefaultAssistant.isDefault();

  Future<void> refresh() async {
    if (!DefaultAssistant.isSupported) return;
    final active = await DefaultAssistant.isDefault();
    state = AsyncData(active);
  }

  Future<DefaultAssistantResult> openSettings() async {
    final already = state.value ?? false;
    Analytics.log('android_assistant_settings_tapped', {'already_default': already});
    final res = await DefaultAssistant.openSettings();
    Analytics.log('android_assistant_role_result', {
      'opened': res.opened,
      'is_default': res.isDefault,
    });
    if (res.isDefault) Analytics.feature('android_assistant');
    state = AsyncData(res.isDefault);
    return res;
  }
}
