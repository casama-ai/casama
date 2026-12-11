// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_list_totals.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgListTotalsCWProxy {
  AdminOrgListTotals cost30dUsd(num cost30dUsd);

  AdminOrgListTotals teamCost30dUsd(num teamCost30dUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgListTotals(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgListTotals(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgListTotals call({num cost30dUsd, num teamCost30dUsd});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgListTotals.copyWith(...)` or call `instanceOfAdminOrgListTotals.copyWith.fieldName(value)` for a single field.
class _$AdminOrgListTotalsCWProxyImpl implements _$AdminOrgListTotalsCWProxy {
  const _$AdminOrgListTotalsCWProxyImpl(this._value);

  final AdminOrgListTotals _value;

  @override
  AdminOrgListTotals cost30dUsd(num cost30dUsd) => call(cost30dUsd: cost30dUsd);

  @override
  AdminOrgListTotals teamCost30dUsd(num teamCost30dUsd) =>
      call(teamCost30dUsd: teamCost30dUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgListTotals(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgListTotals(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgListTotals call({
    Object? cost30dUsd = const $CopyWithPlaceholder(),
    Object? teamCost30dUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgListTotals(
      cost30dUsd:
          cost30dUsd == const $CopyWithPlaceholder() || cost30dUsd == null
          ? _value.cost30dUsd
          // ignore: cast_nullable_to_non_nullable
          : cost30dUsd as num,
      teamCost30dUsd:
          teamCost30dUsd == const $CopyWithPlaceholder() ||
              teamCost30dUsd == null
          ? _value.teamCost30dUsd
          // ignore: cast_nullable_to_non_nullable
          : teamCost30dUsd as num,
    );
  }
}

extension $AdminOrgListTotalsCopyWith on AdminOrgListTotals {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgListTotals.copyWith(...)` or `instanceOfAdminOrgListTotals.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgListTotalsCWProxy get copyWith =>
      _$AdminOrgListTotalsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgListTotals _$AdminOrgListTotalsFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminOrgListTotals',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['cost_30d_usd', 'team_cost_30d_usd'],
        );
        final val = AdminOrgListTotals(
          cost30dUsd: $checkedConvert('cost_30d_usd', (v) => v as num),
          teamCost30dUsd: $checkedConvert('team_cost_30d_usd', (v) => v as num),
        );
        return val;
      },
      fieldKeyMap: const {
        'cost30dUsd': 'cost_30d_usd',
        'teamCost30dUsd': 'team_cost_30d_usd',
      },
    );

Map<String, dynamic> _$AdminOrgListTotalsToJson(AdminOrgListTotals instance) =>
    <String, dynamic>{
      'cost_30d_usd': instance.cost30dUsd,
      'team_cost_30d_usd': instance.teamCost30dUsd,
    };
