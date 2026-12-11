// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'builds_in_use_build.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BuildsInUseBuildCWProxy {
  BuildsInUseBuild build(int build);

  BuildsInUseBuild installs(int installs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUseBuild(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUseBuild(...).copyWith(id: 12, name: "My name")
  /// ```
  BuildsInUseBuild call({int build, int installs});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBuildsInUseBuild.copyWith(...)` or call `instanceOfBuildsInUseBuild.copyWith.fieldName(value)` for a single field.
class _$BuildsInUseBuildCWProxyImpl implements _$BuildsInUseBuildCWProxy {
  const _$BuildsInUseBuildCWProxyImpl(this._value);

  final BuildsInUseBuild _value;

  @override
  BuildsInUseBuild build(int build) => call(build: build);

  @override
  BuildsInUseBuild installs(int installs) => call(installs: installs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUseBuild(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUseBuild(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BuildsInUseBuild call({
    Object? build = const $CopyWithPlaceholder(),
    Object? installs = const $CopyWithPlaceholder(),
  }) {
    return BuildsInUseBuild(
      build: build == const $CopyWithPlaceholder() || build == null
          ? _value.build
          // ignore: cast_nullable_to_non_nullable
          : build as int,
      installs: installs == const $CopyWithPlaceholder() || installs == null
          ? _value.installs
          // ignore: cast_nullable_to_non_nullable
          : installs as int,
    );
  }
}

extension $BuildsInUseBuildCopyWith on BuildsInUseBuild {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBuildsInUseBuild.copyWith(...)` or `instanceOfBuildsInUseBuild.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BuildsInUseBuildCWProxy get copyWith => _$BuildsInUseBuildCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuildsInUseBuild _$BuildsInUseBuildFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BuildsInUseBuild', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['build', 'installs']);
      final val = BuildsInUseBuild(
        build: $checkedConvert('build', (v) => (v as num).toInt()),
        installs: $checkedConvert('installs', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$BuildsInUseBuildToJson(BuildsInUseBuild instance) =>
    <String, dynamic>{'build': instance.build, 'installs': instance.installs};
