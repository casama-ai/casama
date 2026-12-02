// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_client_tuning_request_config_all_of_overrides_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxy {
  SaveClientTuningRequestConfigAllOfOverridesInner platforms(
    List<String>? platforms,
  );

  SaveClientTuningRequestConfigAllOfOverridesInner minVersion(
    String? minVersion,
  );

  SaveClientTuningRequestConfigAllOfOverridesInner maxVersion(
    String? maxVersion,
  );

  SaveClientTuningRequestConfigAllOfOverridesInner minBuild(int? minBuild);

  SaveClientTuningRequestConfigAllOfOverridesInner maxBuild(int? maxBuild);

  SaveClientTuningRequestConfigAllOfOverridesInner values(
    Map<String, Object?> values,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequestConfigAllOfOverridesInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequestConfigAllOfOverridesInner(...).copyWith(id: 12, name: "My name")
  /// ```
  SaveClientTuningRequestConfigAllOfOverridesInner call({
    List<String>? platforms,
    String? minVersion,
    String? maxVersion,
    int? minBuild,
    int? maxBuild,
    Map<String, Object?> values,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSaveClientTuningRequestConfigAllOfOverridesInner.copyWith(...)` or call `instanceOfSaveClientTuningRequestConfigAllOfOverridesInner.copyWith.fieldName(value)` for a single field.
class _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxyImpl
    implements _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxy {
  const _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxyImpl(
    this._value,
  );

  final SaveClientTuningRequestConfigAllOfOverridesInner _value;

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner platforms(
    List<String>? platforms,
  ) => call(platforms: platforms);

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner minVersion(
    String? minVersion,
  ) => call(minVersion: minVersion);

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner maxVersion(
    String? maxVersion,
  ) => call(maxVersion: maxVersion);

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner minBuild(int? minBuild) =>
      call(minBuild: minBuild);

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner maxBuild(int? maxBuild) =>
      call(maxBuild: maxBuild);

  @override
  SaveClientTuningRequestConfigAllOfOverridesInner values(
    Map<String, Object?> values,
  ) => call(values: values);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequestConfigAllOfOverridesInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequestConfigAllOfOverridesInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SaveClientTuningRequestConfigAllOfOverridesInner call({
    Object? platforms = const $CopyWithPlaceholder(),
    Object? minVersion = const $CopyWithPlaceholder(),
    Object? maxVersion = const $CopyWithPlaceholder(),
    Object? minBuild = const $CopyWithPlaceholder(),
    Object? maxBuild = const $CopyWithPlaceholder(),
    Object? values = const $CopyWithPlaceholder(),
  }) {
    return SaveClientTuningRequestConfigAllOfOverridesInner(
      platforms: platforms == const $CopyWithPlaceholder()
          ? _value.platforms
          // ignore: cast_nullable_to_non_nullable
          : platforms as List<String>?,
      minVersion: minVersion == const $CopyWithPlaceholder()
          ? _value.minVersion
          // ignore: cast_nullable_to_non_nullable
          : minVersion as String?,
      maxVersion: maxVersion == const $CopyWithPlaceholder()
          ? _value.maxVersion
          // ignore: cast_nullable_to_non_nullable
          : maxVersion as String?,
      minBuild: minBuild == const $CopyWithPlaceholder()
          ? _value.minBuild
          // ignore: cast_nullable_to_non_nullable
          : minBuild as int?,
      maxBuild: maxBuild == const $CopyWithPlaceholder()
          ? _value.maxBuild
          // ignore: cast_nullable_to_non_nullable
          : maxBuild as int?,
      values: values == const $CopyWithPlaceholder() || values == null
          ? _value.values
          // ignore: cast_nullable_to_non_nullable
          : values as Map<String, Object?>,
    );
  }
}

extension $SaveClientTuningRequestConfigAllOfOverridesInnerCopyWith
    on SaveClientTuningRequestConfigAllOfOverridesInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSaveClientTuningRequestConfigAllOfOverridesInner.copyWith(...)` or `instanceOfSaveClientTuningRequestConfigAllOfOverridesInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxy get copyWith =>
      _$SaveClientTuningRequestConfigAllOfOverridesInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveClientTuningRequestConfigAllOfOverridesInner
_$SaveClientTuningRequestConfigAllOfOverridesInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'SaveClientTuningRequestConfigAllOfOverridesInner',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['values']);
    final val = SaveClientTuningRequestConfigAllOfOverridesInner(
      platforms: $checkedConvert(
        'platforms',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      minVersion: $checkedConvert('min_version', (v) => v as String?),
      maxVersion: $checkedConvert('max_version', (v) => v as String?),
      minBuild: $checkedConvert('min_build', (v) => (v as num?)?.toInt()),
      maxBuild: $checkedConvert('max_build', (v) => (v as num?)?.toInt()),
      values: $checkedConvert('values', (v) => v as Map<String, dynamic>),
    );
    return val;
  },
  fieldKeyMap: const {
    'minVersion': 'min_version',
    'maxVersion': 'max_version',
    'minBuild': 'min_build',
    'maxBuild': 'max_build',
  },
);

Map<String, dynamic> _$SaveClientTuningRequestConfigAllOfOverridesInnerToJson(
  SaveClientTuningRequestConfigAllOfOverridesInner instance,
) => <String, dynamic>{
  'platforms': ?instance.platforms,
  'min_version': ?instance.minVersion,
  'max_version': ?instance.maxVersion,
  'min_build': ?instance.minBuild,
  'max_build': ?instance.maxBuild,
  'values': instance.values,
};
