// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_cost_plan_margin.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminCostPlanMarginCWProxy {
  AdminCostPlanMargin planCode(String planCode);

  AdminCostPlanMargin workspaces(int workspaces);

  AdminCostPlanMargin costUsd(num costUsd);

  AdminCostPlanMargin revenueUsd(num revenueUsd);

  AdminCostPlanMargin netRevenueUsd(num netRevenueUsd);

  AdminCostPlanMargin marginUsd(num marginUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCostPlanMargin(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCostPlanMargin(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminCostPlanMargin call({
    String planCode,
    int workspaces,
    num costUsd,
    num revenueUsd,
    num netRevenueUsd,
    num marginUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminCostPlanMargin.copyWith(...)` or call `instanceOfAdminCostPlanMargin.copyWith.fieldName(value)` for a single field.
class _$AdminCostPlanMarginCWProxyImpl implements _$AdminCostPlanMarginCWProxy {
  const _$AdminCostPlanMarginCWProxyImpl(this._value);

  final AdminCostPlanMargin _value;

  @override
  AdminCostPlanMargin planCode(String planCode) => call(planCode: planCode);

  @override
  AdminCostPlanMargin workspaces(int workspaces) =>
      call(workspaces: workspaces);

  @override
  AdminCostPlanMargin costUsd(num costUsd) => call(costUsd: costUsd);

  @override
  AdminCostPlanMargin revenueUsd(num revenueUsd) =>
      call(revenueUsd: revenueUsd);

  @override
  AdminCostPlanMargin netRevenueUsd(num netRevenueUsd) =>
      call(netRevenueUsd: netRevenueUsd);

  @override
  AdminCostPlanMargin marginUsd(num marginUsd) => call(marginUsd: marginUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCostPlanMargin(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCostPlanMargin(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminCostPlanMargin call({
    Object? planCode = const $CopyWithPlaceholder(),
    Object? workspaces = const $CopyWithPlaceholder(),
    Object? costUsd = const $CopyWithPlaceholder(),
    Object? revenueUsd = const $CopyWithPlaceholder(),
    Object? netRevenueUsd = const $CopyWithPlaceholder(),
    Object? marginUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminCostPlanMargin(
      planCode: planCode == const $CopyWithPlaceholder() || planCode == null
          ? _value.planCode
          // ignore: cast_nullable_to_non_nullable
          : planCode as String,
      workspaces:
          workspaces == const $CopyWithPlaceholder() || workspaces == null
          ? _value.workspaces
          // ignore: cast_nullable_to_non_nullable
          : workspaces as int,
      costUsd: costUsd == const $CopyWithPlaceholder() || costUsd == null
          ? _value.costUsd
          // ignore: cast_nullable_to_non_nullable
          : costUsd as num,
      revenueUsd:
          revenueUsd == const $CopyWithPlaceholder() || revenueUsd == null
          ? _value.revenueUsd
          // ignore: cast_nullable_to_non_nullable
          : revenueUsd as num,
      netRevenueUsd:
          netRevenueUsd == const $CopyWithPlaceholder() || netRevenueUsd == null
          ? _value.netRevenueUsd
          // ignore: cast_nullable_to_non_nullable
          : netRevenueUsd as num,
      marginUsd: marginUsd == const $CopyWithPlaceholder() || marginUsd == null
          ? _value.marginUsd
          // ignore: cast_nullable_to_non_nullable
          : marginUsd as num,
    );
  }
}

extension $AdminCostPlanMarginCopyWith on AdminCostPlanMargin {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminCostPlanMargin.copyWith(...)` or `instanceOfAdminCostPlanMargin.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminCostPlanMarginCWProxy get copyWith =>
      _$AdminCostPlanMarginCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminCostPlanMargin _$AdminCostPlanMarginFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminCostPlanMargin',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'plan_code',
            'workspaces',
            'cost_usd',
            'revenue_usd',
            'net_revenue_usd',
            'margin_usd',
          ],
        );
        final val = AdminCostPlanMargin(
          planCode: $checkedConvert('plan_code', (v) => v as String),
          workspaces: $checkedConvert('workspaces', (v) => (v as num).toInt()),
          costUsd: $checkedConvert('cost_usd', (v) => v as num),
          revenueUsd: $checkedConvert('revenue_usd', (v) => v as num),
          netRevenueUsd: $checkedConvert('net_revenue_usd', (v) => v as num),
          marginUsd: $checkedConvert('margin_usd', (v) => v as num),
        );
        return val;
      },
      fieldKeyMap: const {
        'planCode': 'plan_code',
        'costUsd': 'cost_usd',
        'revenueUsd': 'revenue_usd',
        'netRevenueUsd': 'net_revenue_usd',
        'marginUsd': 'margin_usd',
      },
    );

Map<String, dynamic> _$AdminCostPlanMarginToJson(
  AdminCostPlanMargin instance,
) => <String, dynamic>{
  'plan_code': instance.planCode,
  'workspaces': instance.workspaces,
  'cost_usd': instance.costUsd,
  'revenue_usd': instance.revenueUsd,
  'net_revenue_usd': instance.netRevenueUsd,
  'margin_usd': instance.marginUsd,
};
