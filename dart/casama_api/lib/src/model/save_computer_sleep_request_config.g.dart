// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_computer_sleep_request_config.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SaveComputerSleepRequestConfigCWProxy {
  SaveComputerSleepRequestConfig overrides(
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveComputerSleepRequestConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveComputerSleepRequestConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  SaveComputerSleepRequestConfig call({
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSaveComputerSleepRequestConfig.copyWith(...)` or call `instanceOfSaveComputerSleepRequestConfig.copyWith.fieldName(value)` for a single field.
class _$SaveComputerSleepRequestConfigCWProxyImpl
    implements _$SaveComputerSleepRequestConfigCWProxy {
  const _$SaveComputerSleepRequestConfigCWProxyImpl(this._value);

  final SaveComputerSleepRequestConfig _value;

  @override
  SaveComputerSleepRequestConfig overrides(
    List<SaveClientTuningRequestConfigAllOfOverridesInner>? overrides,
  ) => call(overrides: overrides);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveComputerSleepRequestConfig(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveComputerSleepRequestConfig(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SaveComputerSleepRequestConfig call({
    Object? overrides = const $CopyWithPlaceholder(),
  }) {
    return SaveComputerSleepRequestConfig(
      overrides: overrides == const $CopyWithPlaceholder()
          ? _value.overrides
          // ignore: cast_nullable_to_non_nullable
          : overrides
                as List<SaveClientTuningRequestConfigAllOfOverridesInner>?,
    );
  }
}

extension $SaveComputerSleepRequestConfigCopyWith
    on SaveComputerSleepRequestConfig {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSaveComputerSleepRequestConfig.copyWith(...)` or `instanceOfSaveComputerSleepRequestConfig.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SaveComputerSleepRequestConfigCWProxy get copyWith =>
      _$SaveComputerSleepRequestConfigCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveComputerSleepRequestConfig _$SaveComputerSleepRequestConfigFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SaveComputerSleepRequestConfig', json, ($checkedConvert) {
  final val = SaveComputerSleepRequestConfig(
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

Map<String, dynamic> _$SaveComputerSleepRequestConfigToJson(
  SaveComputerSleepRequestConfig instance,
) => <String, dynamic>{
  'overrides': ?instance.overrides?.map((e) => e.toJson()).toList(),
};
