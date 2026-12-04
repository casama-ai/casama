// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_cluster.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseClusterCWProxy {
  AbuseCluster id(String id);

  AbuseCluster signalKind(String signalKind);

  AbuseCluster label(String? label);

  AbuseCluster accountCount(int accountCount);

  AbuseCluster freeSpendUsd(num freeSpendUsd);

  AbuseCluster referralUsd(num referralUsd);

  AbuseCluster status(AbuseClusterStatusEnum status);

  AbuseCluster autoHeld(bool? autoHeld);

  AbuseCluster createdAt(String createdAt);

  AbuseCluster updatedAt(String updatedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseCluster(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseCluster(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseCluster call({
    String id,
    String signalKind,
    String? label,
    int accountCount,
    num freeSpendUsd,
    num referralUsd,
    AbuseClusterStatusEnum status,
    bool? autoHeld,
    String createdAt,
    String updatedAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseCluster.copyWith(...)` or call `instanceOfAbuseCluster.copyWith.fieldName(value)` for a single field.
class _$AbuseClusterCWProxyImpl implements _$AbuseClusterCWProxy {
  const _$AbuseClusterCWProxyImpl(this._value);

  final AbuseCluster _value;

  @override
  AbuseCluster id(String id) => call(id: id);

  @override
  AbuseCluster signalKind(String signalKind) => call(signalKind: signalKind);

  @override
  AbuseCluster label(String? label) => call(label: label);

  @override
  AbuseCluster accountCount(int accountCount) =>
      call(accountCount: accountCount);

  @override
  AbuseCluster freeSpendUsd(num freeSpendUsd) =>
      call(freeSpendUsd: freeSpendUsd);

  @override
  AbuseCluster referralUsd(num referralUsd) => call(referralUsd: referralUsd);

  @override
  AbuseCluster status(AbuseClusterStatusEnum status) => call(status: status);

  @override
  AbuseCluster autoHeld(bool? autoHeld) => call(autoHeld: autoHeld);

  @override
  AbuseCluster createdAt(String createdAt) => call(createdAt: createdAt);

  @override
  AbuseCluster updatedAt(String updatedAt) => call(updatedAt: updatedAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseCluster(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseCluster(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseCluster call({
    Object? id = const $CopyWithPlaceholder(),
    Object? signalKind = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? accountCount = const $CopyWithPlaceholder(),
    Object? freeSpendUsd = const $CopyWithPlaceholder(),
    Object? referralUsd = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? autoHeld = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? updatedAt = const $CopyWithPlaceholder(),
  }) {
    return AbuseCluster(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      signalKind:
          signalKind == const $CopyWithPlaceholder() || signalKind == null
          ? _value.signalKind
          // ignore: cast_nullable_to_non_nullable
          : signalKind as String,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String?,
      accountCount:
          accountCount == const $CopyWithPlaceholder() || accountCount == null
          ? _value.accountCount
          // ignore: cast_nullable_to_non_nullable
          : accountCount as int,
      freeSpendUsd:
          freeSpendUsd == const $CopyWithPlaceholder() || freeSpendUsd == null
          ? _value.freeSpendUsd
          // ignore: cast_nullable_to_non_nullable
          : freeSpendUsd as num,
      referralUsd:
          referralUsd == const $CopyWithPlaceholder() || referralUsd == null
          ? _value.referralUsd
          // ignore: cast_nullable_to_non_nullable
          : referralUsd as num,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AbuseClusterStatusEnum,
      autoHeld: autoHeld == const $CopyWithPlaceholder()
          ? _value.autoHeld
          // ignore: cast_nullable_to_non_nullable
          : autoHeld as bool?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String,
      updatedAt: updatedAt == const $CopyWithPlaceholder() || updatedAt == null
          ? _value.updatedAt
          // ignore: cast_nullable_to_non_nullable
          : updatedAt as String,
    );
  }
}

extension $AbuseClusterCopyWith on AbuseCluster {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseCluster.copyWith(...)` or `instanceOfAbuseCluster.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseClusterCWProxy get copyWith => _$AbuseClusterCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseCluster _$AbuseClusterFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AbuseCluster',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'signal_kind',
            'label',
            'account_count',
            'free_spend_usd',
            'referral_usd',
            'status',
            'created_at',
            'updated_at',
          ],
        );
        final val = AbuseCluster(
          id: $checkedConvert('id', (v) => v as String),
          signalKind: $checkedConvert('signal_kind', (v) => v as String),
          label: $checkedConvert('label', (v) => v as String?),
          accountCount: $checkedConvert(
            'account_count',
            (v) => (v as num).toInt(),
          ),
          freeSpendUsd: $checkedConvert('free_spend_usd', (v) => v as num),
          referralUsd: $checkedConvert('referral_usd', (v) => v as num),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(_$AbuseClusterStatusEnumEnumMap, v),
          ),
          autoHeld: $checkedConvert('auto_held', (v) => v as bool?),
          createdAt: $checkedConvert('created_at', (v) => v as String),
          updatedAt: $checkedConvert('updated_at', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'signalKind': 'signal_kind',
        'accountCount': 'account_count',
        'freeSpendUsd': 'free_spend_usd',
        'referralUsd': 'referral_usd',
        'autoHeld': 'auto_held',
        'createdAt': 'created_at',
        'updatedAt': 'updated_at',
      },
    );

Map<String, dynamic> _$AbuseClusterToJson(AbuseCluster instance) =>
    <String, dynamic>{
      'id': instance.id,
      'signal_kind': instance.signalKind,
      'label': instance.label,
      'account_count': instance.accountCount,
      'free_spend_usd': instance.freeSpendUsd,
      'referral_usd': instance.referralUsd,
      'status': _$AbuseClusterStatusEnumEnumMap[instance.status]!,
      'auto_held': ?instance.autoHeld,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

const _$AbuseClusterStatusEnumEnumMap = {
  AbuseClusterStatusEnum.open: 'open',
  AbuseClusterStatusEnum.allowed: 'allowed',
  AbuseClusterStatusEnum.held: 'held',
  AbuseClusterStatusEnum.suspended: 'suspended',
};
