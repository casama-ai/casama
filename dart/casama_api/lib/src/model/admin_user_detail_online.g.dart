// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_detail_online.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserDetailOnlineCWProxy {
  AdminUserDetailOnline active(bool active);

  AdminUserDetailOnline inChat(bool inChat);

  AdminUserDetailOnline platform(String? platform);

  AdminUserDetailOnline lastSeenAt(DateTime? lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDetailOnline(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDetailOnline(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserDetailOnline call({
    bool active,
    bool inChat,
    String? platform,
    DateTime? lastSeenAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserDetailOnline.copyWith(...)` or call `instanceOfAdminUserDetailOnline.copyWith.fieldName(value)` for a single field.
class _$AdminUserDetailOnlineCWProxyImpl
    implements _$AdminUserDetailOnlineCWProxy {
  const _$AdminUserDetailOnlineCWProxyImpl(this._value);

  final AdminUserDetailOnline _value;

  @override
  AdminUserDetailOnline active(bool active) => call(active: active);

  @override
  AdminUserDetailOnline inChat(bool inChat) => call(inChat: inChat);

  @override
  AdminUserDetailOnline platform(String? platform) => call(platform: platform);

  @override
  AdminUserDetailOnline lastSeenAt(DateTime? lastSeenAt) =>
      call(lastSeenAt: lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDetailOnline(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDetailOnline(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserDetailOnline call({
    Object? active = const $CopyWithPlaceholder(),
    Object? inChat = const $CopyWithPlaceholder(),
    Object? platform = const $CopyWithPlaceholder(),
    Object? lastSeenAt = const $CopyWithPlaceholder(),
  }) {
    return AdminUserDetailOnline(
      active: active == const $CopyWithPlaceholder() || active == null
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as bool,
      inChat: inChat == const $CopyWithPlaceholder() || inChat == null
          ? _value.inChat
          // ignore: cast_nullable_to_non_nullable
          : inChat as bool,
      platform: platform == const $CopyWithPlaceholder()
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as String?,
      lastSeenAt: lastSeenAt == const $CopyWithPlaceholder()
          ? _value.lastSeenAt
          // ignore: cast_nullable_to_non_nullable
          : lastSeenAt as DateTime?,
    );
  }
}

extension $AdminUserDetailOnlineCopyWith on AdminUserDetailOnline {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserDetailOnline.copyWith(...)` or `instanceOfAdminUserDetailOnline.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserDetailOnlineCWProxy get copyWith =>
      _$AdminUserDetailOnlineCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDetailOnline _$AdminUserDetailOnlineFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserDetailOnline', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['active', 'in_chat', 'platform', 'last_seen_at'],
  );
  final val = AdminUserDetailOnline(
    active: $checkedConvert('active', (v) => v as bool),
    inChat: $checkedConvert('in_chat', (v) => v as bool),
    platform: $checkedConvert('platform', (v) => v as String?),
    lastSeenAt: $checkedConvert(
      'last_seen_at',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
}, fieldKeyMap: const {'inChat': 'in_chat', 'lastSeenAt': 'last_seen_at'});

Map<String, dynamic> _$AdminUserDetailOnlineToJson(
  AdminUserDetailOnline instance,
) => <String, dynamic>{
  'active': instance.active,
  'in_chat': instance.inChat,
  'platform': instance.platform,
  'last_seen_at': instance.lastSeenAt?.toIso8601String(),
};
