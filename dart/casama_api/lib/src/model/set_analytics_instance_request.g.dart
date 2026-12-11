// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_analytics_instance_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SetAnalyticsInstanceRequestCWProxy {
  SetAnalyticsInstanceRequest platform(
    SetAnalyticsInstanceRequestPlatformEnum platform,
  );

  SetAnalyticsInstanceRequest appInstanceId(String appInstanceId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetAnalyticsInstanceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetAnalyticsInstanceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SetAnalyticsInstanceRequest call({
    SetAnalyticsInstanceRequestPlatformEnum platform,
    String appInstanceId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSetAnalyticsInstanceRequest.copyWith(...)` or call `instanceOfSetAnalyticsInstanceRequest.copyWith.fieldName(value)` for a single field.
class _$SetAnalyticsInstanceRequestCWProxyImpl
    implements _$SetAnalyticsInstanceRequestCWProxy {
  const _$SetAnalyticsInstanceRequestCWProxyImpl(this._value);

  final SetAnalyticsInstanceRequest _value;

  @override
  SetAnalyticsInstanceRequest platform(
    SetAnalyticsInstanceRequestPlatformEnum platform,
  ) => call(platform: platform);

  @override
  SetAnalyticsInstanceRequest appInstanceId(String appInstanceId) =>
      call(appInstanceId: appInstanceId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SetAnalyticsInstanceRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SetAnalyticsInstanceRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SetAnalyticsInstanceRequest call({
    Object? platform = const $CopyWithPlaceholder(),
    Object? appInstanceId = const $CopyWithPlaceholder(),
  }) {
    return SetAnalyticsInstanceRequest(
      platform: platform == const $CopyWithPlaceholder() || platform == null
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as SetAnalyticsInstanceRequestPlatformEnum,
      appInstanceId:
          appInstanceId == const $CopyWithPlaceholder() || appInstanceId == null
          ? _value.appInstanceId
          // ignore: cast_nullable_to_non_nullable
          : appInstanceId as String,
    );
  }
}

extension $SetAnalyticsInstanceRequestCopyWith on SetAnalyticsInstanceRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSetAnalyticsInstanceRequest.copyWith(...)` or `instanceOfSetAnalyticsInstanceRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SetAnalyticsInstanceRequestCWProxy get copyWith =>
      _$SetAnalyticsInstanceRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetAnalyticsInstanceRequest _$SetAnalyticsInstanceRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SetAnalyticsInstanceRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['platform', 'app_instance_id']);
  final val = SetAnalyticsInstanceRequest(
    platform: $checkedConvert(
      'platform',
      (v) => $enumDecode(_$SetAnalyticsInstanceRequestPlatformEnumEnumMap, v),
    ),
    appInstanceId: $checkedConvert('app_instance_id', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'appInstanceId': 'app_instance_id'});

Map<String, dynamic> _$SetAnalyticsInstanceRequestToJson(
  SetAnalyticsInstanceRequest instance,
) => <String, dynamic>{
  'platform':
      _$SetAnalyticsInstanceRequestPlatformEnumEnumMap[instance.platform]!,
  'app_instance_id': instance.appInstanceId,
};

const _$SetAnalyticsInstanceRequestPlatformEnumEnumMap = {
  SetAnalyticsInstanceRequestPlatformEnum.android: 'android',
  SetAnalyticsInstanceRequestPlatformEnum.ios: 'ios',
  SetAnalyticsInstanceRequestPlatformEnum.macos: 'macos',
};
