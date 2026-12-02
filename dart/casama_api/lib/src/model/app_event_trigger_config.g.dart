// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_event_trigger_config.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AppEventTriggerConfigCWProxy {
  AppEventTriggerConfig integrationId(String integrationId);

  AppEventTriggerConfig accountId(String? accountId);

  AppEventTriggerConfig toolkit(String toolkit);

  AppEventTriggerConfig triggerSlug(String triggerSlug);

  AppEventTriggerConfig triggerConfig(Map<String, Object?>? triggerConfig);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AppEventTriggerConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AppEventTriggerConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  AppEventTriggerConfig call({
    String integrationId,
    String? accountId,
    String toolkit,
    String triggerSlug,
    Map<String, Object?>? triggerConfig,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAppEventTriggerConfig.copyWith(...)` or call `instanceOfAppEventTriggerConfig.copyWith.fieldName(value)` for a single field.
class _$AppEventTriggerConfigCWProxyImpl
    implements _$AppEventTriggerConfigCWProxy {
  const _$AppEventTriggerConfigCWProxyImpl(this._value);

  final AppEventTriggerConfig _value;

  @override
  AppEventTriggerConfig integrationId(String integrationId) =>
      call(integrationId: integrationId);

  @override
  AppEventTriggerConfig accountId(String? accountId) =>
      call(accountId: accountId);

  @override
  AppEventTriggerConfig toolkit(String toolkit) => call(toolkit: toolkit);

  @override
  AppEventTriggerConfig triggerSlug(String triggerSlug) =>
      call(triggerSlug: triggerSlug);

  @override
  AppEventTriggerConfig triggerConfig(Map<String, Object?>? triggerConfig) =>
      call(triggerConfig: triggerConfig);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AppEventTriggerConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AppEventTriggerConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AppEventTriggerConfig call({
    Object? integrationId = const $CopyWithPlaceholder(),
    Object? accountId = const $CopyWithPlaceholder(),
    Object? toolkit = const $CopyWithPlaceholder(),
    Object? triggerSlug = const $CopyWithPlaceholder(),
    Object? triggerConfig = const $CopyWithPlaceholder(),
  }) {
    return AppEventTriggerConfig(
      integrationId:
          integrationId == const $CopyWithPlaceholder() || integrationId == null
          ? _value.integrationId
          // ignore: cast_nullable_to_non_nullable
          : integrationId as String,
      accountId: accountId == const $CopyWithPlaceholder()
          ? _value.accountId
          // ignore: cast_nullable_to_non_nullable
          : accountId as String?,
      toolkit: toolkit == const $CopyWithPlaceholder() || toolkit == null
          ? _value.toolkit
          // ignore: cast_nullable_to_non_nullable
          : toolkit as String,
      triggerSlug:
          triggerSlug == const $CopyWithPlaceholder() || triggerSlug == null
          ? _value.triggerSlug
          // ignore: cast_nullable_to_non_nullable
          : triggerSlug as String,
      triggerConfig: triggerConfig == const $CopyWithPlaceholder()
          ? _value.triggerConfig
          // ignore: cast_nullable_to_non_nullable
          : triggerConfig as Map<String, Object?>?,
    );
  }
}

extension $AppEventTriggerConfigCopyWith on AppEventTriggerConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAppEventTriggerConfig.copyWith(...)` or `instanceOfAppEventTriggerConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AppEventTriggerConfigCWProxy get copyWith =>
      _$AppEventTriggerConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppEventTriggerConfig _$AppEventTriggerConfigFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AppEventTriggerConfig',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['integration_id', 'toolkit', 'trigger_slug'],
    );
    final val = AppEventTriggerConfig(
      integrationId: $checkedConvert('integration_id', (v) => v as String),
      accountId: $checkedConvert('account_id', (v) => v as String?),
      toolkit: $checkedConvert('toolkit', (v) => v as String),
      triggerSlug: $checkedConvert('trigger_slug', (v) => v as String),
      triggerConfig: $checkedConvert(
        'trigger_config',
        (v) => v as Map<String, dynamic>?,
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'integrationId': 'integration_id',
    'accountId': 'account_id',
    'triggerSlug': 'trigger_slug',
    'triggerConfig': 'trigger_config',
  },
);

Map<String, dynamic> _$AppEventTriggerConfigToJson(
  AppEventTriggerConfig instance,
) => <String, dynamic>{
  'integration_id': instance.integrationId,
  'account_id': ?instance.accountId,
  'toolkit': instance.toolkit,
  'trigger_slug': instance.triggerSlug,
  'trigger_config': ?instance.triggerConfig,
};
