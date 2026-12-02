// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_app_trigger.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AvailableAppTriggerCWProxy {
  AvailableAppTrigger integrationId(String integrationId);

  AvailableAppTrigger toolkit(String toolkit);

  AvailableAppTrigger appId(String? appId);

  AvailableAppTrigger appName(String appName);

  AvailableAppTrigger slug(String slug);

  AvailableAppTrigger label(String label);

  AvailableAppTrigger description(String description);

  AvailableAppTrigger defaultUsesComputer(bool defaultUsesComputer);

  AvailableAppTrigger configFields(
    List<AvailableAppTriggerConfigFieldsInner>? configFields,
  );

  AvailableAppTrigger accounts(
    List<AvailableAppTriggerAccountsInner>? accounts,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTrigger(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTrigger(...).copyWith(id: 12, name: "My name")
  /// ```
  AvailableAppTrigger call({
    String integrationId,
    String toolkit,
    String? appId,
    String appName,
    String slug,
    String label,
    String description,
    bool defaultUsesComputer,
    List<AvailableAppTriggerConfigFieldsInner>? configFields,
    List<AvailableAppTriggerAccountsInner>? accounts,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAvailableAppTrigger.copyWith(...)` or call `instanceOfAvailableAppTrigger.copyWith.fieldName(value)` for a single field.
class _$AvailableAppTriggerCWProxyImpl implements _$AvailableAppTriggerCWProxy {
  const _$AvailableAppTriggerCWProxyImpl(this._value);

  final AvailableAppTrigger _value;

  @override
  AvailableAppTrigger integrationId(String integrationId) =>
      call(integrationId: integrationId);

  @override
  AvailableAppTrigger toolkit(String toolkit) => call(toolkit: toolkit);

  @override
  AvailableAppTrigger appId(String? appId) => call(appId: appId);

  @override
  AvailableAppTrigger appName(String appName) => call(appName: appName);

  @override
  AvailableAppTrigger slug(String slug) => call(slug: slug);

  @override
  AvailableAppTrigger label(String label) => call(label: label);

  @override
  AvailableAppTrigger description(String description) =>
      call(description: description);

  @override
  AvailableAppTrigger defaultUsesComputer(bool defaultUsesComputer) =>
      call(defaultUsesComputer: defaultUsesComputer);

  @override
  AvailableAppTrigger configFields(
    List<AvailableAppTriggerConfigFieldsInner>? configFields,
  ) => call(configFields: configFields);

  @override
  AvailableAppTrigger accounts(
    List<AvailableAppTriggerAccountsInner>? accounts,
  ) => call(accounts: accounts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTrigger(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTrigger(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AvailableAppTrigger call({
    Object? integrationId = const $CopyWithPlaceholder(),
    Object? toolkit = const $CopyWithPlaceholder(),
    Object? appId = const $CopyWithPlaceholder(),
    Object? appName = const $CopyWithPlaceholder(),
    Object? slug = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? description = const $CopyWithPlaceholder(),
    Object? defaultUsesComputer = const $CopyWithPlaceholder(),
    Object? configFields = const $CopyWithPlaceholder(),
    Object? accounts = const $CopyWithPlaceholder(),
  }) {
    return AvailableAppTrigger(
      integrationId:
          integrationId == const $CopyWithPlaceholder() || integrationId == null
          ? _value.integrationId
          // ignore: cast_nullable_to_non_nullable
          : integrationId as String,
      toolkit: toolkit == const $CopyWithPlaceholder() || toolkit == null
          ? _value.toolkit
          // ignore: cast_nullable_to_non_nullable
          : toolkit as String,
      appId: appId == const $CopyWithPlaceholder()
          ? _value.appId
          // ignore: cast_nullable_to_non_nullable
          : appId as String?,
      appName: appName == const $CopyWithPlaceholder() || appName == null
          ? _value.appName
          // ignore: cast_nullable_to_non_nullable
          : appName as String,
      slug: slug == const $CopyWithPlaceholder() || slug == null
          ? _value.slug
          // ignore: cast_nullable_to_non_nullable
          : slug as String,
      label: label == const $CopyWithPlaceholder() || label == null
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String,
      description:
          description == const $CopyWithPlaceholder() || description == null
          ? _value.description
          // ignore: cast_nullable_to_non_nullable
          : description as String,
      defaultUsesComputer:
          defaultUsesComputer == const $CopyWithPlaceholder() ||
              defaultUsesComputer == null
          ? _value.defaultUsesComputer
          // ignore: cast_nullable_to_non_nullable
          : defaultUsesComputer as bool,
      configFields: configFields == const $CopyWithPlaceholder()
          ? _value.configFields
          // ignore: cast_nullable_to_non_nullable
          : configFields as List<AvailableAppTriggerConfigFieldsInner>?,
      accounts: accounts == const $CopyWithPlaceholder()
          ? _value.accounts
          // ignore: cast_nullable_to_non_nullable
          : accounts as List<AvailableAppTriggerAccountsInner>?,
    );
  }
}

extension $AvailableAppTriggerCopyWith on AvailableAppTrigger {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAvailableAppTrigger.copyWith(...)` or `instanceOfAvailableAppTrigger.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AvailableAppTriggerCWProxy get copyWith =>
      _$AvailableAppTriggerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableAppTrigger _$AvailableAppTriggerFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AvailableAppTrigger',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'integration_id',
            'toolkit',
            'app_id',
            'app_name',
            'slug',
            'label',
            'description',
            'default_uses_computer',
          ],
        );
        final val = AvailableAppTrigger(
          integrationId: $checkedConvert('integration_id', (v) => v as String),
          toolkit: $checkedConvert('toolkit', (v) => v as String),
          appId: $checkedConvert('app_id', (v) => v as String?),
          appName: $checkedConvert('app_name', (v) => v as String),
          slug: $checkedConvert('slug', (v) => v as String),
          label: $checkedConvert('label', (v) => v as String),
          description: $checkedConvert('description', (v) => v as String),
          defaultUsesComputer: $checkedConvert(
            'default_uses_computer',
            (v) => v as bool,
          ),
          configFields: $checkedConvert(
            'config_fields',
            (v) => (v as List<dynamic>?)
                ?.map(
                  (e) => AvailableAppTriggerConfigFieldsInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
          accounts: $checkedConvert(
            'accounts',
            (v) => (v as List<dynamic>?)
                ?.map(
                  (e) => AvailableAppTriggerAccountsInner.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'integrationId': 'integration_id',
        'appId': 'app_id',
        'appName': 'app_name',
        'defaultUsesComputer': 'default_uses_computer',
        'configFields': 'config_fields',
      },
    );

Map<String, dynamic> _$AvailableAppTriggerToJson(
  AvailableAppTrigger instance,
) => <String, dynamic>{
  'integration_id': instance.integrationId,
  'toolkit': instance.toolkit,
  'app_id': instance.appId,
  'app_name': instance.appName,
  'slug': instance.slug,
  'label': instance.label,
  'description': instance.description,
  'default_uses_computer': instance.defaultUsesComputer,
  'config_fields': ?instance.configFields?.map((e) => e.toJson()).toList(),
  'accounts': ?instance.accounts?.map((e) => e.toJson()).toList(),
};
