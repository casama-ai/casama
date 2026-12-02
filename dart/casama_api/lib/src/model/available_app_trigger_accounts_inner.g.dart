// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_app_trigger_accounts_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AvailableAppTriggerAccountsInnerCWProxy {
  AvailableAppTriggerAccountsInner id(String id);

  AvailableAppTriggerAccountsInner label(String? label);

  AvailableAppTriggerAccountsInner accountIdentifier(String? accountIdentifier);

  AvailableAppTriggerAccountsInner isDefault(bool isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerAccountsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerAccountsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  AvailableAppTriggerAccountsInner call({
    String id,
    String? label,
    String? accountIdentifier,
    bool isDefault,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAvailableAppTriggerAccountsInner.copyWith(...)` or call `instanceOfAvailableAppTriggerAccountsInner.copyWith.fieldName(value)` for a single field.
class _$AvailableAppTriggerAccountsInnerCWProxyImpl
    implements _$AvailableAppTriggerAccountsInnerCWProxy {
  const _$AvailableAppTriggerAccountsInnerCWProxyImpl(this._value);

  final AvailableAppTriggerAccountsInner _value;

  @override
  AvailableAppTriggerAccountsInner id(String id) => call(id: id);

  @override
  AvailableAppTriggerAccountsInner label(String? label) => call(label: label);

  @override
  AvailableAppTriggerAccountsInner accountIdentifier(
    String? accountIdentifier,
  ) => call(accountIdentifier: accountIdentifier);

  @override
  AvailableAppTriggerAccountsInner isDefault(bool isDefault) =>
      call(isDefault: isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerAccountsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerAccountsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AvailableAppTriggerAccountsInner call({
    Object? id = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? accountIdentifier = const $CopyWithPlaceholder(),
    Object? isDefault = const $CopyWithPlaceholder(),
  }) {
    return AvailableAppTriggerAccountsInner(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String?,
      accountIdentifier: accountIdentifier == const $CopyWithPlaceholder()
          ? _value.accountIdentifier
          // ignore: cast_nullable_to_non_nullable
          : accountIdentifier as String?,
      isDefault: isDefault == const $CopyWithPlaceholder() || isDefault == null
          ? _value.isDefault
          // ignore: cast_nullable_to_non_nullable
          : isDefault as bool,
    );
  }
}

extension $AvailableAppTriggerAccountsInnerCopyWith
    on AvailableAppTriggerAccountsInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAvailableAppTriggerAccountsInner.copyWith(...)` or `instanceOfAvailableAppTriggerAccountsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AvailableAppTriggerAccountsInnerCWProxy get copyWith =>
      _$AvailableAppTriggerAccountsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableAppTriggerAccountsInner _$AvailableAppTriggerAccountsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AvailableAppTriggerAccountsInner',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'label', 'account_identifier', 'is_default'],
    );
    final val = AvailableAppTriggerAccountsInner(
      id: $checkedConvert('id', (v) => v as String),
      label: $checkedConvert('label', (v) => v as String?),
      accountIdentifier: $checkedConvert(
        'account_identifier',
        (v) => v as String?,
      ),
      isDefault: $checkedConvert('is_default', (v) => v as bool),
    );
    return val;
  },
  fieldKeyMap: const {
    'accountIdentifier': 'account_identifier',
    'isDefault': 'is_default',
  },
);

Map<String, dynamic> _$AvailableAppTriggerAccountsInnerToJson(
  AvailableAppTriggerAccountsInner instance,
) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'account_identifier': instance.accountIdentifier,
  'is_default': instance.isDefault,
};
