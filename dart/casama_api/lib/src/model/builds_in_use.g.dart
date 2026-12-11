// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'builds_in_use.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BuildsInUseCWProxy {
  BuildsInUse platforms(List<BuildsInUsePlatform> platforms);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUse(...).copyWith(id: 12, name: "My name")
  /// ```
  BuildsInUse call({List<BuildsInUsePlatform> platforms});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBuildsInUse.copyWith(...)` or call `instanceOfBuildsInUse.copyWith.fieldName(value)` for a single field.
class _$BuildsInUseCWProxyImpl implements _$BuildsInUseCWProxy {
  const _$BuildsInUseCWProxyImpl(this._value);

  final BuildsInUse _value;

  @override
  BuildsInUse platforms(List<BuildsInUsePlatform> platforms) =>
      call(platforms: platforms);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BuildsInUse call({Object? platforms = const $CopyWithPlaceholder()}) {
    return BuildsInUse(
      platforms: platforms == const $CopyWithPlaceholder() || platforms == null
          ? _value.platforms
          // ignore: cast_nullable_to_non_nullable
          : platforms as List<BuildsInUsePlatform>,
    );
  }
}

extension $BuildsInUseCopyWith on BuildsInUse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBuildsInUse.copyWith(...)` or `instanceOfBuildsInUse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BuildsInUseCWProxy get copyWith => _$BuildsInUseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuildsInUse _$BuildsInUseFromJson(Map<String, dynamic> json) => $checkedCreate(
  'BuildsInUse',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['platforms']);
    final val = BuildsInUse(
      platforms: $checkedConvert(
        'platforms',
        (v) => (v as List<dynamic>)
            .map((e) => BuildsInUsePlatform.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$BuildsInUseToJson(BuildsInUse instance) =>
    <String, dynamic>{
      'platforms': instance.platforms.map((e) => e.toJson()).toList(),
    };
