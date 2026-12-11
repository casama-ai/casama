// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'builds_in_use_platform.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BuildsInUsePlatformCWProxy {
  BuildsInUsePlatform platform(String platform);

  BuildsInUsePlatform distribution(String? distribution);

  BuildsInUsePlatform active7d(int active7d);

  BuildsInUsePlatform newestBuild24h(int? newestBuild24h);

  BuildsInUsePlatform newestBuild(int? newestBuild);

  BuildsInUsePlatform onNewest(int onNewest);

  BuildsInUsePlatform belowMin(int belowMin);

  BuildsInUsePlatform minBuild(int? minBuild);

  BuildsInUsePlatform builds(List<BuildsInUseBuild> builds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUsePlatform(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUsePlatform(...).copyWith(id: 12, name: "My name")
  /// ```
  BuildsInUsePlatform call({
    String platform,
    String? distribution,
    int active7d,
    int? newestBuild24h,
    int? newestBuild,
    int onNewest,
    int belowMin,
    int? minBuild,
    List<BuildsInUseBuild> builds,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBuildsInUsePlatform.copyWith(...)` or call `instanceOfBuildsInUsePlatform.copyWith.fieldName(value)` for a single field.
class _$BuildsInUsePlatformCWProxyImpl implements _$BuildsInUsePlatformCWProxy {
  const _$BuildsInUsePlatformCWProxyImpl(this._value);

  final BuildsInUsePlatform _value;

  @override
  BuildsInUsePlatform platform(String platform) => call(platform: platform);

  @override
  BuildsInUsePlatform distribution(String? distribution) =>
      call(distribution: distribution);

  @override
  BuildsInUsePlatform active7d(int active7d) => call(active7d: active7d);

  @override
  BuildsInUsePlatform newestBuild24h(int? newestBuild24h) =>
      call(newestBuild24h: newestBuild24h);

  @override
  BuildsInUsePlatform newestBuild(int? newestBuild) =>
      call(newestBuild: newestBuild);

  @override
  BuildsInUsePlatform onNewest(int onNewest) => call(onNewest: onNewest);

  @override
  BuildsInUsePlatform belowMin(int belowMin) => call(belowMin: belowMin);

  @override
  BuildsInUsePlatform minBuild(int? minBuild) => call(minBuild: minBuild);

  @override
  BuildsInUsePlatform builds(List<BuildsInUseBuild> builds) =>
      call(builds: builds);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BuildsInUsePlatform(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BuildsInUsePlatform(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BuildsInUsePlatform call({
    Object? platform = const $CopyWithPlaceholder(),
    Object? distribution = const $CopyWithPlaceholder(),
    Object? active7d = const $CopyWithPlaceholder(),
    Object? newestBuild24h = const $CopyWithPlaceholder(),
    Object? newestBuild = const $CopyWithPlaceholder(),
    Object? onNewest = const $CopyWithPlaceholder(),
    Object? belowMin = const $CopyWithPlaceholder(),
    Object? minBuild = const $CopyWithPlaceholder(),
    Object? builds = const $CopyWithPlaceholder(),
  }) {
    return BuildsInUsePlatform(
      platform: platform == const $CopyWithPlaceholder() || platform == null
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as String,
      distribution: distribution == const $CopyWithPlaceholder()
          ? _value.distribution
          // ignore: cast_nullable_to_non_nullable
          : distribution as String?,
      active7d: active7d == const $CopyWithPlaceholder() || active7d == null
          ? _value.active7d
          // ignore: cast_nullable_to_non_nullable
          : active7d as int,
      newestBuild24h: newestBuild24h == const $CopyWithPlaceholder()
          ? _value.newestBuild24h
          // ignore: cast_nullable_to_non_nullable
          : newestBuild24h as int?,
      newestBuild: newestBuild == const $CopyWithPlaceholder()
          ? _value.newestBuild
          // ignore: cast_nullable_to_non_nullable
          : newestBuild as int?,
      onNewest: onNewest == const $CopyWithPlaceholder() || onNewest == null
          ? _value.onNewest
          // ignore: cast_nullable_to_non_nullable
          : onNewest as int,
      belowMin: belowMin == const $CopyWithPlaceholder() || belowMin == null
          ? _value.belowMin
          // ignore: cast_nullable_to_non_nullable
          : belowMin as int,
      minBuild: minBuild == const $CopyWithPlaceholder()
          ? _value.minBuild
          // ignore: cast_nullable_to_non_nullable
          : minBuild as int?,
      builds: builds == const $CopyWithPlaceholder() || builds == null
          ? _value.builds
          // ignore: cast_nullable_to_non_nullable
          : builds as List<BuildsInUseBuild>,
    );
  }
}

extension $BuildsInUsePlatformCopyWith on BuildsInUsePlatform {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBuildsInUsePlatform.copyWith(...)` or `instanceOfBuildsInUsePlatform.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BuildsInUsePlatformCWProxy get copyWith =>
      _$BuildsInUsePlatformCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BuildsInUsePlatform _$BuildsInUsePlatformFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'BuildsInUsePlatform',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'platform',
        'distribution',
        'active_7d',
        'newest_build_24h',
        'newest_build',
        'on_newest',
        'below_min',
        'min_build',
        'builds',
      ],
    );
    final val = BuildsInUsePlatform(
      platform: $checkedConvert('platform', (v) => v as String),
      distribution: $checkedConvert('distribution', (v) => v as String?),
      active7d: $checkedConvert('active_7d', (v) => (v as num).toInt()),
      newestBuild24h: $checkedConvert(
        'newest_build_24h',
        (v) => (v as num?)?.toInt(),
      ),
      newestBuild: $checkedConvert('newest_build', (v) => (v as num?)?.toInt()),
      onNewest: $checkedConvert('on_newest', (v) => (v as num).toInt()),
      belowMin: $checkedConvert('below_min', (v) => (v as num).toInt()),
      minBuild: $checkedConvert('min_build', (v) => (v as num?)?.toInt()),
      builds: $checkedConvert(
        'builds',
        (v) => (v as List<dynamic>)
            .map((e) => BuildsInUseBuild.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'active7d': 'active_7d',
    'newestBuild24h': 'newest_build_24h',
    'newestBuild': 'newest_build',
    'onNewest': 'on_newest',
    'belowMin': 'below_min',
    'minBuild': 'min_build',
  },
);

Map<String, dynamic> _$BuildsInUsePlatformToJson(
  BuildsInUsePlatform instance,
) => <String, dynamic>{
  'platform': instance.platform,
  'distribution': instance.distribution,
  'active_7d': instance.active7d,
  'newest_build_24h': instance.newestBuild24h,
  'newest_build': instance.newestBuild,
  'on_newest': instance.onNewest,
  'below_min': instance.belowMin,
  'min_build': instance.minBuild,
  'builds': instance.builds.map((e) => e.toJson()).toList(),
};
