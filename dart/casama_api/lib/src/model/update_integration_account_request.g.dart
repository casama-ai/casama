// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_integration_account_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateIntegrationAccountRequestCWProxy {
  UpdateIntegrationAccountRequest label(String? label);

  UpdateIntegrationAccountRequest isDefault(bool? isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateIntegrationAccountRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateIntegrationAccountRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  UpdateIntegrationAccountRequest call({String? label, bool? isDefault});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUpdateIntegrationAccountRequest.copyWith(...)` or call `instanceOfUpdateIntegrationAccountRequest.copyWith.fieldName(value)` for a single field.
class _$UpdateIntegrationAccountRequestCWProxyImpl
    implements _$UpdateIntegrationAccountRequestCWProxy {
  const _$UpdateIntegrationAccountRequestCWProxyImpl(this._value);

  final UpdateIntegrationAccountRequest _value;

  @override
  UpdateIntegrationAccountRequest label(String? label) => call(label: label);

  @override
  UpdateIntegrationAccountRequest isDefault(bool? isDefault) =>
      call(isDefault: isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateIntegrationAccountRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateIntegrationAccountRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UpdateIntegrationAccountRequest call({
    Object? label = const $CopyWithPlaceholder(),
    Object? isDefault = const $CopyWithPlaceholder(),
  }) {
    return UpdateIntegrationAccountRequest(
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String?,
      isDefault: isDefault == const $CopyWithPlaceholder()
          ? _value.isDefault
          // ignore: cast_nullable_to_non_nullable
          : isDefault as bool?,
    );
  }
}

extension $UpdateIntegrationAccountRequestCopyWith
    on UpdateIntegrationAccountRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUpdateIntegrationAccountRequest.copyWith(...)` or `instanceOfUpdateIntegrationAccountRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateIntegrationAccountRequestCWProxy get copyWith =>
      _$UpdateIntegrationAccountRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateIntegrationAccountRequest _$UpdateIntegrationAccountRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UpdateIntegrationAccountRequest', json, ($checkedConvert) {
  final val = UpdateIntegrationAccountRequest(
    label: $checkedConvert('label', (v) => v as String?),
    isDefault: $checkedConvert('is_default', (v) => v as bool?),
  );
  return val;
}, fieldKeyMap: const {'isDefault': 'is_default'});

Map<String, dynamic> _$UpdateIntegrationAccountRequestToJson(
  UpdateIntegrationAccountRequest instance,
) => <String, dynamic>{
  'label': ?instance.label,
  'is_default': ?instance.isDefault,
};
