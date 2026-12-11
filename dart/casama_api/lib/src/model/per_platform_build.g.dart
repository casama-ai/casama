// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'per_platform_build.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PerPlatformBuildCWProxy {
  PerPlatformBuild ios(int? ios);

  PerPlatformBuild android(int? android);

  PerPlatformBuild macos(int? macos);

  PerPlatformBuild windows(int? windows);

  PerPlatformBuild linux(int? linux);

  PerPlatformBuild web(int? web);

  PerPlatformBuild chrome(int? chrome);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PerPlatformBuild(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PerPlatformBuild(...).copyWith(id: 12, name: "My name")
  /// ```
  PerPlatformBuild call({
    int? ios,
    int? android,
    int? macos,
    int? windows,
    int? linux,
    int? web,
    int? chrome,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPerPlatformBuild.copyWith(...)` or call `instanceOfPerPlatformBuild.copyWith.fieldName(value)` for a single field.
class _$PerPlatformBuildCWProxyImpl implements _$PerPlatformBuildCWProxy {
  const _$PerPlatformBuildCWProxyImpl(this._value);

  final PerPlatformBuild _value;

  @override
  PerPlatformBuild ios(int? ios) => call(ios: ios);

  @override
  PerPlatformBuild android(int? android) => call(android: android);

  @override
  PerPlatformBuild macos(int? macos) => call(macos: macos);

  @override
  PerPlatformBuild windows(int? windows) => call(windows: windows);

  @override
  PerPlatformBuild linux(int? linux) => call(linux: linux);

  @override
  PerPlatformBuild web(int? web) => call(web: web);

  @override
  PerPlatformBuild chrome(int? chrome) => call(chrome: chrome);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PerPlatformBuild(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PerPlatformBuild(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PerPlatformBuild call({
    Object? ios = const $CopyWithPlaceholder(),
    Object? android = const $CopyWithPlaceholder(),
    Object? macos = const $CopyWithPlaceholder(),
    Object? windows = const $CopyWithPlaceholder(),
    Object? linux = const $CopyWithPlaceholder(),
    Object? web = const $CopyWithPlaceholder(),
    Object? chrome = const $CopyWithPlaceholder(),
  }) {
    return PerPlatformBuild(
      ios: ios == const $CopyWithPlaceholder()
          ? _value.ios
          // ignore: cast_nullable_to_non_nullable
          : ios as int?,
      android: android == const $CopyWithPlaceholder()
          ? _value.android
          // ignore: cast_nullable_to_non_nullable
          : android as int?,
      macos: macos == const $CopyWithPlaceholder()
          ? _value.macos
          // ignore: cast_nullable_to_non_nullable
          : macos as int?,
      windows: windows == const $CopyWithPlaceholder()
          ? _value.windows
          // ignore: cast_nullable_to_non_nullable
          : windows as int?,
      linux: linux == const $CopyWithPlaceholder()
          ? _value.linux
          // ignore: cast_nullable_to_non_nullable
          : linux as int?,
      web: web == const $CopyWithPlaceholder()
          ? _value.web
          // ignore: cast_nullable_to_non_nullable
          : web as int?,
      chrome: chrome == const $CopyWithPlaceholder()
          ? _value.chrome
          // ignore: cast_nullable_to_non_nullable
          : chrome as int?,
    );
  }
}

extension $PerPlatformBuildCopyWith on PerPlatformBuild {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPerPlatformBuild.copyWith(...)` or `instanceOfPerPlatformBuild.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PerPlatformBuildCWProxy get copyWith => _$PerPlatformBuildCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerPlatformBuild _$PerPlatformBuildFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PerPlatformBuild', json, ($checkedConvert) {
      final val = PerPlatformBuild(
        ios: $checkedConvert('ios', (v) => (v as num?)?.toInt()),
        android: $checkedConvert('android', (v) => (v as num?)?.toInt()),
        macos: $checkedConvert('macos', (v) => (v as num?)?.toInt()),
        windows: $checkedConvert('windows', (v) => (v as num?)?.toInt()),
        linux: $checkedConvert('linux', (v) => (v as num?)?.toInt()),
        web: $checkedConvert('web', (v) => (v as num?)?.toInt()),
        chrome: $checkedConvert('chrome', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PerPlatformBuildToJson(PerPlatformBuild instance) =>
    <String, dynamic>{
      'ios': ?instance.ios,
      'android': ?instance.android,
      'macos': ?instance.macos,
      'windows': ?instance.windows,
      'linux': ?instance.linux,
      'web': ?instance.web,
      'chrome': ?instance.chrome,
    };
