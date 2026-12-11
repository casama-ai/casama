// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserCWProxy {
  AdminUser id(String id);

  AdminUser email(String? email);

  AdminUser createdAt(DateTime createdAt);

  AdminUser lastSignInAt(DateTime? lastSignInAt);

  AdminUser orgs(int orgs);

  AdminUser lastActiveAt(DateTime? lastActiveAt);

  AdminUser inactivityState(AdminUserInactivityStateEnum? inactivityState);

  AdminUser keep(bool? keep);

  AdminUser team(bool? team);

  AdminUser owner(bool? owner);

  AdminUser planCode(String? planCode);

  AdminUser planStatus(String? planStatus);

  AdminUser paid(bool? paid);

  AdminUser trial(bool? trial);

  AdminUser country(String? country);

  AdminUser platform(String? platform);

  AdminUser source_(String? source_);

  AdminUser appVersion(String? appVersion);

  AdminUser cost30dUsd(num? cost30dUsd);

  AdminUser messages30d(int? messages30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUser(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUser(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUser call({
    String id,
    String? email,
    DateTime createdAt,
    DateTime? lastSignInAt,
    int orgs,
    DateTime? lastActiveAt,
    AdminUserInactivityStateEnum? inactivityState,
    bool? keep,
    bool? team,
    bool? owner,
    String? planCode,
    String? planStatus,
    bool? paid,
    bool? trial,
    String? country,
    String? platform,
    String? source_,
    String? appVersion,
    num? cost30dUsd,
    int? messages30d,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUser.copyWith(...)` or call `instanceOfAdminUser.copyWith.fieldName(value)` for a single field.
class _$AdminUserCWProxyImpl implements _$AdminUserCWProxy {
  const _$AdminUserCWProxyImpl(this._value);

  final AdminUser _value;

  @override
  AdminUser id(String id) => call(id: id);

  @override
  AdminUser email(String? email) => call(email: email);

  @override
  AdminUser createdAt(DateTime createdAt) => call(createdAt: createdAt);

  @override
  AdminUser lastSignInAt(DateTime? lastSignInAt) =>
      call(lastSignInAt: lastSignInAt);

  @override
  AdminUser orgs(int orgs) => call(orgs: orgs);

  @override
  AdminUser lastActiveAt(DateTime? lastActiveAt) =>
      call(lastActiveAt: lastActiveAt);

  @override
  AdminUser inactivityState(AdminUserInactivityStateEnum? inactivityState) =>
      call(inactivityState: inactivityState);

  @override
  AdminUser keep(bool? keep) => call(keep: keep);

  @override
  AdminUser team(bool? team) => call(team: team);

  @override
  AdminUser owner(bool? owner) => call(owner: owner);

  @override
  AdminUser planCode(String? planCode) => call(planCode: planCode);

  @override
  AdminUser planStatus(String? planStatus) => call(planStatus: planStatus);

  @override
  AdminUser paid(bool? paid) => call(paid: paid);

  @override
  AdminUser trial(bool? trial) => call(trial: trial);

  @override
  AdminUser country(String? country) => call(country: country);

  @override
  AdminUser platform(String? platform) => call(platform: platform);

  @override
  AdminUser source_(String? source_) => call(source_: source_);

  @override
  AdminUser appVersion(String? appVersion) => call(appVersion: appVersion);

  @override
  AdminUser cost30dUsd(num? cost30dUsd) => call(cost30dUsd: cost30dUsd);

  @override
  AdminUser messages30d(int? messages30d) => call(messages30d: messages30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUser(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUser(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUser call({
    Object? id = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? lastSignInAt = const $CopyWithPlaceholder(),
    Object? orgs = const $CopyWithPlaceholder(),
    Object? lastActiveAt = const $CopyWithPlaceholder(),
    Object? inactivityState = const $CopyWithPlaceholder(),
    Object? keep = const $CopyWithPlaceholder(),
    Object? team = const $CopyWithPlaceholder(),
    Object? owner = const $CopyWithPlaceholder(),
    Object? planCode = const $CopyWithPlaceholder(),
    Object? planStatus = const $CopyWithPlaceholder(),
    Object? paid = const $CopyWithPlaceholder(),
    Object? trial = const $CopyWithPlaceholder(),
    Object? country = const $CopyWithPlaceholder(),
    Object? platform = const $CopyWithPlaceholder(),
    Object? source_ = const $CopyWithPlaceholder(),
    Object? appVersion = const $CopyWithPlaceholder(),
    Object? cost30dUsd = const $CopyWithPlaceholder(),
    Object? messages30d = const $CopyWithPlaceholder(),
  }) {
    return AdminUser(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      lastSignInAt: lastSignInAt == const $CopyWithPlaceholder()
          ? _value.lastSignInAt
          // ignore: cast_nullable_to_non_nullable
          : lastSignInAt as DateTime?,
      orgs: orgs == const $CopyWithPlaceholder() || orgs == null
          ? _value.orgs
          // ignore: cast_nullable_to_non_nullable
          : orgs as int,
      lastActiveAt: lastActiveAt == const $CopyWithPlaceholder()
          ? _value.lastActiveAt
          // ignore: cast_nullable_to_non_nullable
          : lastActiveAt as DateTime?,
      inactivityState: inactivityState == const $CopyWithPlaceholder()
          ? _value.inactivityState
          // ignore: cast_nullable_to_non_nullable
          : inactivityState as AdminUserInactivityStateEnum?,
      keep: keep == const $CopyWithPlaceholder()
          ? _value.keep
          // ignore: cast_nullable_to_non_nullable
          : keep as bool?,
      team: team == const $CopyWithPlaceholder()
          ? _value.team
          // ignore: cast_nullable_to_non_nullable
          : team as bool?,
      owner: owner == const $CopyWithPlaceholder()
          ? _value.owner
          // ignore: cast_nullable_to_non_nullable
          : owner as bool?,
      planCode: planCode == const $CopyWithPlaceholder()
          ? _value.planCode
          // ignore: cast_nullable_to_non_nullable
          : planCode as String?,
      planStatus: planStatus == const $CopyWithPlaceholder()
          ? _value.planStatus
          // ignore: cast_nullable_to_non_nullable
          : planStatus as String?,
      paid: paid == const $CopyWithPlaceholder()
          ? _value.paid
          // ignore: cast_nullable_to_non_nullable
          : paid as bool?,
      trial: trial == const $CopyWithPlaceholder()
          ? _value.trial
          // ignore: cast_nullable_to_non_nullable
          : trial as bool?,
      country: country == const $CopyWithPlaceholder()
          ? _value.country
          // ignore: cast_nullable_to_non_nullable
          : country as String?,
      platform: platform == const $CopyWithPlaceholder()
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as String?,
      source_: source_ == const $CopyWithPlaceholder()
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as String?,
      appVersion: appVersion == const $CopyWithPlaceholder()
          ? _value.appVersion
          // ignore: cast_nullable_to_non_nullable
          : appVersion as String?,
      cost30dUsd: cost30dUsd == const $CopyWithPlaceholder()
          ? _value.cost30dUsd
          // ignore: cast_nullable_to_non_nullable
          : cost30dUsd as num?,
      messages30d: messages30d == const $CopyWithPlaceholder()
          ? _value.messages30d
          // ignore: cast_nullable_to_non_nullable
          : messages30d as int?,
    );
  }
}

extension $AdminUserCopyWith on AdminUser {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUser.copyWith(...)` or `instanceOfAdminUser.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserCWProxy get copyWith => _$AdminUserCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUser _$AdminUserFromJson(Map<String, dynamic> json) => $checkedCreate(
  'AdminUser',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'email',
        'created_at',
        'last_sign_in_at',
        'orgs',
      ],
    );
    final val = AdminUser(
      id: $checkedConvert('id', (v) => v as String),
      email: $checkedConvert('email', (v) => v as String?),
      createdAt: $checkedConvert(
        'created_at',
        (v) => DateTime.parse(v as String),
      ),
      lastSignInAt: $checkedConvert(
        'last_sign_in_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      orgs: $checkedConvert('orgs', (v) => (v as num).toInt()),
      lastActiveAt: $checkedConvert(
        'last_active_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      inactivityState: $checkedConvert(
        'inactivity_state',
        (v) => $enumDecodeNullable(_$AdminUserInactivityStateEnumEnumMap, v),
      ),
      keep: $checkedConvert('keep', (v) => v as bool?),
      team: $checkedConvert('team', (v) => v as bool?),
      owner: $checkedConvert('owner', (v) => v as bool?),
      planCode: $checkedConvert('plan_code', (v) => v as String?),
      planStatus: $checkedConvert('plan_status', (v) => v as String?),
      paid: $checkedConvert('paid', (v) => v as bool?),
      trial: $checkedConvert('trial', (v) => v as bool?),
      country: $checkedConvert('country', (v) => v as String?),
      platform: $checkedConvert('platform', (v) => v as String?),
      source_: $checkedConvert('source', (v) => v as String?),
      appVersion: $checkedConvert('app_version', (v) => v as String?),
      cost30dUsd: $checkedConvert('cost_30d_usd', (v) => v as num?),
      messages30d: $checkedConvert('messages_30d', (v) => (v as num?)?.toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'createdAt': 'created_at',
    'lastSignInAt': 'last_sign_in_at',
    'lastActiveAt': 'last_active_at',
    'inactivityState': 'inactivity_state',
    'planCode': 'plan_code',
    'planStatus': 'plan_status',
    'source_': 'source',
    'appVersion': 'app_version',
    'cost30dUsd': 'cost_30d_usd',
    'messages30d': 'messages_30d',
  },
);

Map<String, dynamic> _$AdminUserToJson(AdminUser instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'created_at': instance.createdAt.toIso8601String(),
  'last_sign_in_at': instance.lastSignInAt?.toIso8601String(),
  'orgs': instance.orgs,
  'last_active_at': ?instance.lastActiveAt?.toIso8601String(),
  'inactivity_state':
      ?_$AdminUserInactivityStateEnumEnumMap[instance.inactivityState],
  'keep': ?instance.keep,
  'team': ?instance.team,
  'owner': ?instance.owner,
  'plan_code': ?instance.planCode,
  'plan_status': ?instance.planStatus,
  'paid': ?instance.paid,
  'trial': ?instance.trial,
  'country': ?instance.country,
  'platform': ?instance.platform,
  'source': ?instance.source_,
  'app_version': ?instance.appVersion,
  'cost_30d_usd': ?instance.cost30dUsd,
  'messages_30d': ?instance.messages30d,
};

const _$AdminUserInactivityStateEnumEnumMap = {
  AdminUserInactivityStateEnum.active: 'active',
  AdminUserInactivityStateEnum.resting: 'resting',
  AdminUserInactivityStateEnum.filesSoon: 'files_soon',
  AdminUserInactivityStateEnum.removalSoon: 'removal_soon',
  AdminUserInactivityStateEnum.removing: 'removing',
};
