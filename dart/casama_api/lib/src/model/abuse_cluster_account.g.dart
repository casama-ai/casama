// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_cluster_account.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseClusterAccountCWProxy {
  AbuseClusterAccount userId(String userId);

  AbuseClusterAccount email(String? email);

  AbuseClusterAccount displayName(String? displayName);

  AbuseClusterAccount provider(String? provider);

  AbuseClusterAccount plan(String? plan);

  AbuseClusterAccount suspended(bool suspended);

  AbuseClusterAccount freeSpendUsd(num freeSpendUsd);

  AbuseClusterAccount grantedUsd(num grantedUsd);

  AbuseClusterAccount withheldCount(int withheldCount);

  AbuseClusterAccount createdAt(String createdAt);

  AbuseClusterAccount lastSeenAt(String lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseClusterAccount call({
    String userId,
    String? email,
    String? displayName,
    String? provider,
    String? plan,
    bool suspended,
    num freeSpendUsd,
    num grantedUsd,
    int withheldCount,
    String createdAt,
    String lastSeenAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseClusterAccount.copyWith(...)` or call `instanceOfAbuseClusterAccount.copyWith.fieldName(value)` for a single field.
class _$AbuseClusterAccountCWProxyImpl implements _$AbuseClusterAccountCWProxy {
  const _$AbuseClusterAccountCWProxyImpl(this._value);

  final AbuseClusterAccount _value;

  @override
  AbuseClusterAccount userId(String userId) => call(userId: userId);

  @override
  AbuseClusterAccount email(String? email) => call(email: email);

  @override
  AbuseClusterAccount displayName(String? displayName) =>
      call(displayName: displayName);

  @override
  AbuseClusterAccount provider(String? provider) => call(provider: provider);

  @override
  AbuseClusterAccount plan(String? plan) => call(plan: plan);

  @override
  AbuseClusterAccount suspended(bool suspended) => call(suspended: suspended);

  @override
  AbuseClusterAccount freeSpendUsd(num freeSpendUsd) =>
      call(freeSpendUsd: freeSpendUsd);

  @override
  AbuseClusterAccount grantedUsd(num grantedUsd) =>
      call(grantedUsd: grantedUsd);

  @override
  AbuseClusterAccount withheldCount(int withheldCount) =>
      call(withheldCount: withheldCount);

  @override
  AbuseClusterAccount createdAt(String createdAt) => call(createdAt: createdAt);

  @override
  AbuseClusterAccount lastSeenAt(String lastSeenAt) =>
      call(lastSeenAt: lastSeenAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseClusterAccount call({
    Object? userId = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? displayName = const $CopyWithPlaceholder(),
    Object? provider = const $CopyWithPlaceholder(),
    Object? plan = const $CopyWithPlaceholder(),
    Object? suspended = const $CopyWithPlaceholder(),
    Object? freeSpendUsd = const $CopyWithPlaceholder(),
    Object? grantedUsd = const $CopyWithPlaceholder(),
    Object? withheldCount = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? lastSeenAt = const $CopyWithPlaceholder(),
  }) {
    return AbuseClusterAccount(
      userId: userId == const $CopyWithPlaceholder() || userId == null
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String?,
      provider: provider == const $CopyWithPlaceholder()
          ? _value.provider
          // ignore: cast_nullable_to_non_nullable
          : provider as String?,
      plan: plan == const $CopyWithPlaceholder()
          ? _value.plan
          // ignore: cast_nullable_to_non_nullable
          : plan as String?,
      suspended: suspended == const $CopyWithPlaceholder() || suspended == null
          ? _value.suspended
          // ignore: cast_nullable_to_non_nullable
          : suspended as bool,
      freeSpendUsd:
          freeSpendUsd == const $CopyWithPlaceholder() || freeSpendUsd == null
          ? _value.freeSpendUsd
          // ignore: cast_nullable_to_non_nullable
          : freeSpendUsd as num,
      grantedUsd:
          grantedUsd == const $CopyWithPlaceholder() || grantedUsd == null
          ? _value.grantedUsd
          // ignore: cast_nullable_to_non_nullable
          : grantedUsd as num,
      withheldCount:
          withheldCount == const $CopyWithPlaceholder() || withheldCount == null
          ? _value.withheldCount
          // ignore: cast_nullable_to_non_nullable
          : withheldCount as int,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String,
      lastSeenAt:
          lastSeenAt == const $CopyWithPlaceholder() || lastSeenAt == null
          ? _value.lastSeenAt
          // ignore: cast_nullable_to_non_nullable
          : lastSeenAt as String,
    );
  }
}

extension $AbuseClusterAccountCopyWith on AbuseClusterAccount {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseClusterAccount.copyWith(...)` or `instanceOfAbuseClusterAccount.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseClusterAccountCWProxy get copyWith =>
      _$AbuseClusterAccountCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseClusterAccount _$AbuseClusterAccountFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AbuseClusterAccount',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'user_id',
            'email',
            'display_name',
            'provider',
            'plan',
            'suspended',
            'free_spend_usd',
            'granted_usd',
            'withheld_count',
            'created_at',
            'last_seen_at',
          ],
        );
        final val = AbuseClusterAccount(
          userId: $checkedConvert('user_id', (v) => v as String),
          email: $checkedConvert('email', (v) => v as String?),
          displayName: $checkedConvert('display_name', (v) => v as String?),
          provider: $checkedConvert('provider', (v) => v as String?),
          plan: $checkedConvert('plan', (v) => v as String?),
          suspended: $checkedConvert('suspended', (v) => v as bool),
          freeSpendUsd: $checkedConvert('free_spend_usd', (v) => v as num),
          grantedUsd: $checkedConvert('granted_usd', (v) => v as num),
          withheldCount: $checkedConvert(
            'withheld_count',
            (v) => (v as num).toInt(),
          ),
          createdAt: $checkedConvert('created_at', (v) => v as String),
          lastSeenAt: $checkedConvert('last_seen_at', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'userId': 'user_id',
        'displayName': 'display_name',
        'freeSpendUsd': 'free_spend_usd',
        'grantedUsd': 'granted_usd',
        'withheldCount': 'withheld_count',
        'createdAt': 'created_at',
        'lastSeenAt': 'last_seen_at',
      },
    );

Map<String, dynamic> _$AbuseClusterAccountToJson(
  AbuseClusterAccount instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'email': instance.email,
  'display_name': instance.displayName,
  'provider': instance.provider,
  'plan': instance.plan,
  'suspended': instance.suspended,
  'free_spend_usd': instance.freeSpendUsd,
  'granted_usd': instance.grantedUsd,
  'withheld_count': instance.withheldCount,
  'created_at': instance.createdAt,
  'last_seen_at': instance.lastSeenAt,
};
