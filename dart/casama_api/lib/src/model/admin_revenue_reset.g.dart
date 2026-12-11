// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_reset.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueResetCWProxy {
  AdminRevenueReset campaignId(String campaignId);

  AdminRevenueReset name(String name);

  AdminRevenueReset used(int used);

  AdminRevenueReset upgraded(int upgraded);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueReset(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueReset(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueReset call({
    String campaignId,
    String name,
    int used,
    int upgraded,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueReset.copyWith(...)` or call `instanceOfAdminRevenueReset.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueResetCWProxyImpl implements _$AdminRevenueResetCWProxy {
  const _$AdminRevenueResetCWProxyImpl(this._value);

  final AdminRevenueReset _value;

  @override
  AdminRevenueReset campaignId(String campaignId) =>
      call(campaignId: campaignId);

  @override
  AdminRevenueReset name(String name) => call(name: name);

  @override
  AdminRevenueReset used(int used) => call(used: used);

  @override
  AdminRevenueReset upgraded(int upgraded) => call(upgraded: upgraded);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueReset(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueReset(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueReset call({
    Object? campaignId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? used = const $CopyWithPlaceholder(),
    Object? upgraded = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueReset(
      campaignId:
          campaignId == const $CopyWithPlaceholder() || campaignId == null
          ? _value.campaignId
          // ignore: cast_nullable_to_non_nullable
          : campaignId as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      used: used == const $CopyWithPlaceholder() || used == null
          ? _value.used
          // ignore: cast_nullable_to_non_nullable
          : used as int,
      upgraded: upgraded == const $CopyWithPlaceholder() || upgraded == null
          ? _value.upgraded
          // ignore: cast_nullable_to_non_nullable
          : upgraded as int,
    );
  }
}

extension $AdminRevenueResetCopyWith on AdminRevenueReset {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueReset.copyWith(...)` or `instanceOfAdminRevenueReset.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueResetCWProxy get copyWith =>
      _$AdminRevenueResetCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueReset _$AdminRevenueResetFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminRevenueReset', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['campaign_id', 'name', 'used', 'upgraded'],
      );
      final val = AdminRevenueReset(
        campaignId: $checkedConvert('campaign_id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        used: $checkedConvert('used', (v) => (v as num).toInt()),
        upgraded: $checkedConvert('upgraded', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'campaignId': 'campaign_id'});

Map<String, dynamic> _$AdminRevenueResetToJson(AdminRevenueReset instance) =>
    <String, dynamic>{
      'campaign_id': instance.campaignId,
      'name': instance.name,
      'used': instance.used,
      'upgraded': instance.upgraded,
    };
