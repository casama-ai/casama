// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_integration_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpdateIntegrationRequestCWProxy {
  UpdateIntegrationRequest riskOverrides(
    Map<String, UpdateIntegrationRequestRiskOverridesEnum>? riskOverrides,
  );

  UpdateIntegrationRequest accountLabel(String? accountLabel);

  UpdateIntegrationRequest isDefault(bool? isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateIntegrationRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateIntegrationRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  UpdateIntegrationRequest call({
    Map<String, UpdateIntegrationRequestRiskOverridesEnum>? riskOverrides,
    String? accountLabel,
    bool? isDefault,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUpdateIntegrationRequest.copyWith(...)` or call `instanceOfUpdateIntegrationRequest.copyWith.fieldName(value)` for a single field.
class _$UpdateIntegrationRequestCWProxyImpl
    implements _$UpdateIntegrationRequestCWProxy {
  const _$UpdateIntegrationRequestCWProxyImpl(this._value);

  final UpdateIntegrationRequest _value;

  @override
  UpdateIntegrationRequest riskOverrides(
    Map<String, UpdateIntegrationRequestRiskOverridesEnum>? riskOverrides,
  ) => call(riskOverrides: riskOverrides);

  @override
  UpdateIntegrationRequest accountLabel(String? accountLabel) =>
      call(accountLabel: accountLabel);

  @override
  UpdateIntegrationRequest isDefault(bool? isDefault) =>
      call(isDefault: isDefault);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UpdateIntegrationRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UpdateIntegrationRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UpdateIntegrationRequest call({
    Object? riskOverrides = const $CopyWithPlaceholder(),
    Object? accountLabel = const $CopyWithPlaceholder(),
    Object? isDefault = const $CopyWithPlaceholder(),
  }) {
    return UpdateIntegrationRequest(
      riskOverrides: riskOverrides == const $CopyWithPlaceholder()
          ? _value.riskOverrides
          // ignore: cast_nullable_to_non_nullable
          : riskOverrides
                as Map<String, UpdateIntegrationRequestRiskOverridesEnum>?,
      accountLabel: accountLabel == const $CopyWithPlaceholder()
          ? _value.accountLabel
          // ignore: cast_nullable_to_non_nullable
          : accountLabel as String?,
      isDefault: isDefault == const $CopyWithPlaceholder()
          ? _value.isDefault
          // ignore: cast_nullable_to_non_nullable
          : isDefault as bool?,
    );
  }
}

extension $UpdateIntegrationRequestCopyWith on UpdateIntegrationRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUpdateIntegrationRequest.copyWith(...)` or `instanceOfUpdateIntegrationRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpdateIntegrationRequestCWProxy get copyWith =>
      _$UpdateIntegrationRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateIntegrationRequest _$UpdateIntegrationRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UpdateIntegrationRequest',
  json,
  ($checkedConvert) {
    final val = UpdateIntegrationRequest(
      riskOverrides: $checkedConvert(
        'risk_overrides',
        (v) => (v as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(
            k,
            $enumDecode(_$UpdateIntegrationRequestRiskOverridesEnumEnumMap, e),
          ),
        ),
      ),
      accountLabel: $checkedConvert('account_label', (v) => v as String?),
      isDefault: $checkedConvert('is_default', (v) => v as bool?),
    );
    return val;
  },
  fieldKeyMap: const {
    'riskOverrides': 'risk_overrides',
    'accountLabel': 'account_label',
    'isDefault': 'is_default',
  },
);

Map<String, dynamic> _$UpdateIntegrationRequestToJson(
  UpdateIntegrationRequest instance,
) => <String, dynamic>{
  'risk_overrides': ?instance.riskOverrides?.map(
    (k, e) =>
        MapEntry(k, _$UpdateIntegrationRequestRiskOverridesEnumEnumMap[e]!),
  ),
  'account_label': ?instance.accountLabel,
  'is_default': ?instance.isDefault,
};

const _$UpdateIntegrationRequestRiskOverridesEnumEnumMap = {
  UpdateIntegrationRequestRiskOverridesEnum.low: 'low',
  UpdateIntegrationRequestRiskOverridesEnum.medium: 'medium',
  UpdateIntegrationRequestRiskOverridesEnum.high: 'high',
};
