// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_cost_insights.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminCostInsightsCWProxy {
  AdminCostInsights activeUsers(int activeUsers);

  AdminCostInsights costPerActiveUserUsd(num? costPerActiveUserUsd);

  AdminCostInsights plans(List<AdminCostPlanMargin> plans);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCostInsights(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCostInsights(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminCostInsights call({
    int activeUsers,
    num? costPerActiveUserUsd,
    List<AdminCostPlanMargin> plans,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminCostInsights.copyWith(...)` or call `instanceOfAdminCostInsights.copyWith.fieldName(value)` for a single field.
class _$AdminCostInsightsCWProxyImpl implements _$AdminCostInsightsCWProxy {
  const _$AdminCostInsightsCWProxyImpl(this._value);

  final AdminCostInsights _value;

  @override
  AdminCostInsights activeUsers(int activeUsers) =>
      call(activeUsers: activeUsers);

  @override
  AdminCostInsights costPerActiveUserUsd(num? costPerActiveUserUsd) =>
      call(costPerActiveUserUsd: costPerActiveUserUsd);

  @override
  AdminCostInsights plans(List<AdminCostPlanMargin> plans) =>
      call(plans: plans);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminCostInsights(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminCostInsights(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminCostInsights call({
    Object? activeUsers = const $CopyWithPlaceholder(),
    Object? costPerActiveUserUsd = const $CopyWithPlaceholder(),
    Object? plans = const $CopyWithPlaceholder(),
  }) {
    return AdminCostInsights(
      activeUsers:
          activeUsers == const $CopyWithPlaceholder() || activeUsers == null
          ? _value.activeUsers
          // ignore: cast_nullable_to_non_nullable
          : activeUsers as int,
      costPerActiveUserUsd: costPerActiveUserUsd == const $CopyWithPlaceholder()
          ? _value.costPerActiveUserUsd
          // ignore: cast_nullable_to_non_nullable
          : costPerActiveUserUsd as num?,
      plans: plans == const $CopyWithPlaceholder() || plans == null
          ? _value.plans
          // ignore: cast_nullable_to_non_nullable
          : plans as List<AdminCostPlanMargin>,
    );
  }
}

extension $AdminCostInsightsCopyWith on AdminCostInsights {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminCostInsights.copyWith(...)` or `instanceOfAdminCostInsights.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminCostInsightsCWProxy get copyWith =>
      _$AdminCostInsightsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminCostInsights _$AdminCostInsightsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminCostInsights',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['active_users', 'cost_per_active_user_usd', 'plans'],
    );
    final val = AdminCostInsights(
      activeUsers: $checkedConvert('active_users', (v) => (v as num).toInt()),
      costPerActiveUserUsd: $checkedConvert(
        'cost_per_active_user_usd',
        (v) => v as num?,
      ),
      plans: $checkedConvert(
        'plans',
        (v) => (v as List<dynamic>)
            .map((e) => AdminCostPlanMargin.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'activeUsers': 'active_users',
    'costPerActiveUserUsd': 'cost_per_active_user_usd',
  },
);

Map<String, dynamic> _$AdminCostInsightsToJson(AdminCostInsights instance) =>
    <String, dynamic>{
      'active_users': instance.activeUsers,
      'cost_per_active_user_usd': instance.costPerActiveUserUsd,
      'plans': instance.plans.map((e) => e.toJson()).toList(),
    };
