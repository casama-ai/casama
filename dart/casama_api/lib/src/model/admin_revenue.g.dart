// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueCWProxy {
  AdminRevenue from(String from);

  AdminRevenue to(String to);

  AdminRevenue days(int days);

  AdminRevenue mrrUsd(num mrrUsd);

  AdminRevenue arrUsd(num arrUsd);

  AdminRevenue payingSubscribers(int payingSubscribers);

  AdminRevenue trialing(int trialing);

  AdminRevenue compActive(int compActive);

  AdminRevenue testActive(int testActive);

  AdminRevenue current(AdminRevenuePeriod current);

  AdminRevenue previous(AdminRevenuePeriod previous);

  AdminRevenue byDay(List<AdminRevenueDay> byDay);

  AdminRevenue byPlan(List<AdminRevenuePlan> byPlan);

  AdminRevenue bySource(List<AdminRevenueSource> bySource);

  AdminRevenue byKind(List<AdminRevenueKind> byKind);

  AdminRevenue byCountry(List<AdminRevenueCountry> byCountry);

  AdminRevenue promotions(AdminRevenuePromotions promotions);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenue(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenue(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenue call({
    String from,
    String to,
    int days,
    num mrrUsd,
    num arrUsd,
    int payingSubscribers,
    int trialing,
    int compActive,
    int testActive,
    AdminRevenuePeriod current,
    AdminRevenuePeriod previous,
    List<AdminRevenueDay> byDay,
    List<AdminRevenuePlan> byPlan,
    List<AdminRevenueSource> bySource,
    List<AdminRevenueKind> byKind,
    List<AdminRevenueCountry> byCountry,
    AdminRevenuePromotions promotions,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenue.copyWith(...)` or call `instanceOfAdminRevenue.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueCWProxyImpl implements _$AdminRevenueCWProxy {
  const _$AdminRevenueCWProxyImpl(this._value);

  final AdminRevenue _value;

  @override
  AdminRevenue from(String from) => call(from: from);

  @override
  AdminRevenue to(String to) => call(to: to);

  @override
  AdminRevenue days(int days) => call(days: days);

  @override
  AdminRevenue mrrUsd(num mrrUsd) => call(mrrUsd: mrrUsd);

  @override
  AdminRevenue arrUsd(num arrUsd) => call(arrUsd: arrUsd);

  @override
  AdminRevenue payingSubscribers(int payingSubscribers) =>
      call(payingSubscribers: payingSubscribers);

  @override
  AdminRevenue trialing(int trialing) => call(trialing: trialing);

  @override
  AdminRevenue compActive(int compActive) => call(compActive: compActive);

  @override
  AdminRevenue testActive(int testActive) => call(testActive: testActive);

  @override
  AdminRevenue current(AdminRevenuePeriod current) => call(current: current);

  @override
  AdminRevenue previous(AdminRevenuePeriod previous) =>
      call(previous: previous);

  @override
  AdminRevenue byDay(List<AdminRevenueDay> byDay) => call(byDay: byDay);

  @override
  AdminRevenue byPlan(List<AdminRevenuePlan> byPlan) => call(byPlan: byPlan);

  @override
  AdminRevenue bySource(List<AdminRevenueSource> bySource) =>
      call(bySource: bySource);

  @override
  AdminRevenue byKind(List<AdminRevenueKind> byKind) => call(byKind: byKind);

  @override
  AdminRevenue byCountry(List<AdminRevenueCountry> byCountry) =>
      call(byCountry: byCountry);

  @override
  AdminRevenue promotions(AdminRevenuePromotions promotions) =>
      call(promotions: promotions);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenue(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenue(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenue call({
    Object? from = const $CopyWithPlaceholder(),
    Object? to = const $CopyWithPlaceholder(),
    Object? days = const $CopyWithPlaceholder(),
    Object? mrrUsd = const $CopyWithPlaceholder(),
    Object? arrUsd = const $CopyWithPlaceholder(),
    Object? payingSubscribers = const $CopyWithPlaceholder(),
    Object? trialing = const $CopyWithPlaceholder(),
    Object? compActive = const $CopyWithPlaceholder(),
    Object? testActive = const $CopyWithPlaceholder(),
    Object? current = const $CopyWithPlaceholder(),
    Object? previous = const $CopyWithPlaceholder(),
    Object? byDay = const $CopyWithPlaceholder(),
    Object? byPlan = const $CopyWithPlaceholder(),
    Object? bySource = const $CopyWithPlaceholder(),
    Object? byKind = const $CopyWithPlaceholder(),
    Object? byCountry = const $CopyWithPlaceholder(),
    Object? promotions = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenue(
      from: from == const $CopyWithPlaceholder() || from == null
          ? _value.from
          // ignore: cast_nullable_to_non_nullable
          : from as String,
      to: to == const $CopyWithPlaceholder() || to == null
          ? _value.to
          // ignore: cast_nullable_to_non_nullable
          : to as String,
      days: days == const $CopyWithPlaceholder() || days == null
          ? _value.days
          // ignore: cast_nullable_to_non_nullable
          : days as int,
      mrrUsd: mrrUsd == const $CopyWithPlaceholder() || mrrUsd == null
          ? _value.mrrUsd
          // ignore: cast_nullable_to_non_nullable
          : mrrUsd as num,
      arrUsd: arrUsd == const $CopyWithPlaceholder() || arrUsd == null
          ? _value.arrUsd
          // ignore: cast_nullable_to_non_nullable
          : arrUsd as num,
      payingSubscribers:
          payingSubscribers == const $CopyWithPlaceholder() ||
              payingSubscribers == null
          ? _value.payingSubscribers
          // ignore: cast_nullable_to_non_nullable
          : payingSubscribers as int,
      trialing: trialing == const $CopyWithPlaceholder() || trialing == null
          ? _value.trialing
          // ignore: cast_nullable_to_non_nullable
          : trialing as int,
      compActive:
          compActive == const $CopyWithPlaceholder() || compActive == null
          ? _value.compActive
          // ignore: cast_nullable_to_non_nullable
          : compActive as int,
      testActive:
          testActive == const $CopyWithPlaceholder() || testActive == null
          ? _value.testActive
          // ignore: cast_nullable_to_non_nullable
          : testActive as int,
      current: current == const $CopyWithPlaceholder() || current == null
          ? _value.current
          // ignore: cast_nullable_to_non_nullable
          : current as AdminRevenuePeriod,
      previous: previous == const $CopyWithPlaceholder() || previous == null
          ? _value.previous
          // ignore: cast_nullable_to_non_nullable
          : previous as AdminRevenuePeriod,
      byDay: byDay == const $CopyWithPlaceholder() || byDay == null
          ? _value.byDay
          // ignore: cast_nullable_to_non_nullable
          : byDay as List<AdminRevenueDay>,
      byPlan: byPlan == const $CopyWithPlaceholder() || byPlan == null
          ? _value.byPlan
          // ignore: cast_nullable_to_non_nullable
          : byPlan as List<AdminRevenuePlan>,
      bySource: bySource == const $CopyWithPlaceholder() || bySource == null
          ? _value.bySource
          // ignore: cast_nullable_to_non_nullable
          : bySource as List<AdminRevenueSource>,
      byKind: byKind == const $CopyWithPlaceholder() || byKind == null
          ? _value.byKind
          // ignore: cast_nullable_to_non_nullable
          : byKind as List<AdminRevenueKind>,
      byCountry: byCountry == const $CopyWithPlaceholder() || byCountry == null
          ? _value.byCountry
          // ignore: cast_nullable_to_non_nullable
          : byCountry as List<AdminRevenueCountry>,
      promotions:
          promotions == const $CopyWithPlaceholder() || promotions == null
          ? _value.promotions
          // ignore: cast_nullable_to_non_nullable
          : promotions as AdminRevenuePromotions,
    );
  }
}

extension $AdminRevenueCopyWith on AdminRevenue {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenue.copyWith(...)` or `instanceOfAdminRevenue.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueCWProxy get copyWith => _$AdminRevenueCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenue _$AdminRevenueFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminRevenue',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'from',
        'to',
        'days',
        'mrr_usd',
        'arr_usd',
        'paying_subscribers',
        'trialing',
        'comp_active',
        'test_active',
        'current',
        'previous',
        'by_day',
        'by_plan',
        'by_source',
        'by_kind',
        'by_country',
        'promotions',
      ],
    );
    final val = AdminRevenue(
      from: $checkedConvert('from', (v) => v as String),
      to: $checkedConvert('to', (v) => v as String),
      days: $checkedConvert('days', (v) => (v as num).toInt()),
      mrrUsd: $checkedConvert('mrr_usd', (v) => v as num),
      arrUsd: $checkedConvert('arr_usd', (v) => v as num),
      payingSubscribers: $checkedConvert(
        'paying_subscribers',
        (v) => (v as num).toInt(),
      ),
      trialing: $checkedConvert('trialing', (v) => (v as num).toInt()),
      compActive: $checkedConvert('comp_active', (v) => (v as num).toInt()),
      testActive: $checkedConvert('test_active', (v) => (v as num).toInt()),
      current: $checkedConvert(
        'current',
        (v) => AdminRevenuePeriod.fromJson(v as Map<String, dynamic>),
      ),
      previous: $checkedConvert(
        'previous',
        (v) => AdminRevenuePeriod.fromJson(v as Map<String, dynamic>),
      ),
      byDay: $checkedConvert(
        'by_day',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueDay.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      byPlan: $checkedConvert(
        'by_plan',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenuePlan.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      bySource: $checkedConvert(
        'by_source',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueSource.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      byKind: $checkedConvert(
        'by_kind',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueKind.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      byCountry: $checkedConvert(
        'by_country',
        (v) => (v as List<dynamic>)
            .map((e) => AdminRevenueCountry.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      promotions: $checkedConvert(
        'promotions',
        (v) => AdminRevenuePromotions.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'mrrUsd': 'mrr_usd',
    'arrUsd': 'arr_usd',
    'payingSubscribers': 'paying_subscribers',
    'compActive': 'comp_active',
    'testActive': 'test_active',
    'byDay': 'by_day',
    'byPlan': 'by_plan',
    'bySource': 'by_source',
    'byKind': 'by_kind',
    'byCountry': 'by_country',
  },
);

Map<String, dynamic> _$AdminRevenueToJson(AdminRevenue instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'days': instance.days,
      'mrr_usd': instance.mrrUsd,
      'arr_usd': instance.arrUsd,
      'paying_subscribers': instance.payingSubscribers,
      'trialing': instance.trialing,
      'comp_active': instance.compActive,
      'test_active': instance.testActive,
      'current': instance.current.toJson(),
      'previous': instance.previous.toJson(),
      'by_day': instance.byDay.map((e) => e.toJson()).toList(),
      'by_plan': instance.byPlan.map((e) => e.toJson()).toList(),
      'by_source': instance.bySource.map((e) => e.toJson()).toList(),
      'by_kind': instance.byKind.map((e) => e.toJson()).toList(),
      'by_country': instance.byCountry.map((e) => e.toJson()).toList(),
      'promotions': instance.promotions.toJson(),
    };
