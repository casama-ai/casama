// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_device_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserDeviceSummaryCWProxy {
  AdminUserDeviceSummary id(String id);

  AdminUserDeviceSummary platform(String platform);

  AdminUserDeviceSummary appVersion(String? appVersion);

  AdminUserDeviceSummary lastSeenAt(DateTime? lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDeviceSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDeviceSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserDeviceSummary call({
    String id,
    String platform,
    String? appVersion,
    DateTime? lastSeenAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserDeviceSummary.copyWith(...)` or call `instanceOfAdminUserDeviceSummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserDeviceSummaryCWProxyImpl
    implements _$AdminUserDeviceSummaryCWProxy {
  const _$AdminUserDeviceSummaryCWProxyImpl(this._value);

  final AdminUserDeviceSummary _value;

  @override
  AdminUserDeviceSummary id(String id) => call(id: id);

  @override
  AdminUserDeviceSummary platform(String platform) => call(platform: platform);

  @override
  AdminUserDeviceSummary appVersion(String? appVersion) =>
      call(appVersion: appVersion);

  @override
  AdminUserDeviceSummary lastSeenAt(DateTime? lastSeenAt) =>
      call(lastSeenAt: lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDeviceSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDeviceSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserDeviceSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? platform = const $CopyWithPlaceholder(),
    Object? appVersion = const $CopyWithPlaceholder(),
    Object? lastSeenAt = const $CopyWithPlaceholder(),
  }) {
    return AdminUserDeviceSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      platform: platform == const $CopyWithPlaceholder() || platform == null
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as String,
      appVersion: appVersion == const $CopyWithPlaceholder()
          ? _value.appVersion
          // ignore: cast_nullable_to_non_nullable
          : appVersion as String?,
      lastSeenAt: lastSeenAt == const $CopyWithPlaceholder()
          ? _value.lastSeenAt
          // ignore: cast_nullable_to_non_nullable
          : lastSeenAt as DateTime?,
    );
  }
}

extension $AdminUserDeviceSummaryCopyWith on AdminUserDeviceSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserDeviceSummary.copyWith(...)` or `instanceOfAdminUserDeviceSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserDeviceSummaryCWProxy get copyWith =>
      _$AdminUserDeviceSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDeviceSummary _$AdminUserDeviceSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminUserDeviceSummary',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['id', 'platform', 'app_version', 'last_seen_at'],
    );
    final val = AdminUserDeviceSummary(
      id: $checkedConvert('id', (v) => v as String),
      platform: $checkedConvert('platform', (v) => v as String),
      appVersion: $checkedConvert('app_version', (v) => v as String?),
      lastSeenAt: $checkedConvert(
        'last_seen_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'appVersion': 'app_version',
    'lastSeenAt': 'last_seen_at',
  },
);

Map<String, dynamic> _$AdminUserDeviceSummaryToJson(
  AdminUserDeviceSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'platform': instance.platform,
  'app_version': instance.appVersion,
  'last_seen_at': instance.lastSeenAt?.toIso8601String(),
};
