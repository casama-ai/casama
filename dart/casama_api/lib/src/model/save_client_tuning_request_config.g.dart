// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_client_tuning_request_config.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SaveClientTuningRequestConfigCWProxy {
  SaveClientTuningRequestConfig overrides(
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequestConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequestConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SaveClientTuningRequestConfig call({
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSaveClientTuningRequestConfig.copyWith(...)` or call `instanceOfSaveClientTuningRequestConfig.copyWith.fieldName(value)` for a single field.
class _$SaveClientTuningRequestConfigCWProxyImpl
    implements _$SaveClientTuningRequestConfigCWProxy {
  const _$SaveClientTuningRequestConfigCWProxyImpl(this._value);

  final SaveClientTuningRequestConfig _value;

  @override
  SaveClientTuningRequestConfig overrides(
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  ) => call(overrides: overrides);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequestConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequestConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SaveClientTuningRequestConfig call({
    Object? overrides = const $CopyWithPlaceholder(),
  }) {
    return SaveClientTuningRequestConfig(
      overrides: overrides == const $CopyWithPlaceholder()
          ? _value.overrides
          // ignore: cast_nullable_to_non_nullable
          : overrides
                as List<SaveClientTuningRequestConfigAllOfOverridesInner>?,
    );
  }
}

extension $SaveClientTuningRequestConfigCopyWith
    on SaveClientTuningRequestConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSaveClientTuningRequestConfig.copyWith(...)` or `instanceOfSaveClientTuningRequestConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SaveClientTuningRequestConfigCWProxy get copyWith =>
      _$SaveClientTuningRequestConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveClientTuningRequestConfig _$SaveClientTuningRequestConfigFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SaveClientTuningRequestConfig', json, ($checkedConvert) {
  final val = SaveClientTuningRequestConfig(
    overrides: $checkedConvert(
      'overrides',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => SaveClientTuningRequestConfigAllOfOverridesInner.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$SaveClientTuningRequestConfigToJson(
  SaveClientTuningRequestConfig instance,
) => <String, dynamic>{
  'overrides': ?instance.overrides?.map((e) => e.toJson()).toList(),
};
