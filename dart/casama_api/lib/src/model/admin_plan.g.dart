// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_plan.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminPlanCWProxy {
  AdminPlan code(String code);

  AdminPlan name(String name);

  AdminPlan interval(AdminPlanIntervalEnum interval);

  AdminPlan active(bool active);

  AdminPlan sort(int sort);

  AdminPlan priceLabel(String? priceLabel);

  AdminPlan limits(Map<String, num> limits);

  AdminPlan creditGate(bool creditGate);

  AdminPlan storeProductIds(Map<String, String> storeProductIds);

  AdminPlan dodoProductId(String? dodoProductId);

  AdminPlan paywallDefault(bool paywallDefault);

  AdminPlan paywallPopular(bool paywallPopular);

  AdminPlan workspaces(int workspaces);

  AdminPlan paying(int? paying);

  AdminPlan trialing(int? trialing);

  AdminPlan comped(int? comped);

  AdminPlan test(int? test);

  AdminPlan mrrUsd(num? mrrUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminPlan(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminPlan(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminPlan call({
    String code,
    String name,
    AdminPlanIntervalEnum interval,
    bool active,
    int sort,
    String? priceLabel,
    Map<String, num> limits,
    bool creditGate,
    Map<String, String> storeProductIds,
    String? dodoProductId,
    bool paywallDefault,
    bool paywallPopular,
    int workspaces,
    int? paying,
    int? trialing,
    int? comped,
    int? test,
    num? mrrUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminPlan.copyWith(...)` or call `instanceOfAdminPlan.copyWith.fieldName(value)` for a single field.
class _$AdminPlanCWProxyImpl implements _$AdminPlanCWProxy {
  const _$AdminPlanCWProxyImpl(this._value);

  final AdminPlan _value;

  @override
  AdminPlan code(String code) => call(code: code);

  @override
  AdminPlan name(String name) => call(name: name);

  @override
  AdminPlan interval(AdminPlanIntervalEnum interval) =>
      call(interval: interval);

  @override
  AdminPlan active(bool active) => call(active: active);

  @override
  AdminPlan sort(int sort) => call(sort: sort);

  @override
  AdminPlan priceLabel(String? priceLabel) => call(priceLabel: priceLabel);

  @override
  AdminPlan limits(Map<String, num> limits) => call(limits: limits);

  @override
  AdminPlan creditGate(bool creditGate) => call(creditGate: creditGate);

  @override
  AdminPlan storeProductIds(Map<String, String> storeProductIds) =>
      call(storeProductIds: storeProductIds);

  @override
  AdminPlan dodoProductId(String? dodoProductId) =>
      call(dodoProductId: dodoProductId);

  @override
  AdminPlan paywallDefault(bool paywallDefault) =>
      call(paywallDefault: paywallDefault);

  @override
  AdminPlan paywallPopular(bool paywallPopular) =>
      call(paywallPopular: paywallPopular);

  @override
  AdminPlan workspaces(int workspaces) => call(workspaces: workspaces);

  @override
  AdminPlan paying(int? paying) => call(paying: paying);

  @override
  AdminPlan trialing(int? trialing) => call(trialing: trialing);

  @override
  AdminPlan comped(int? comped) => call(comped: comped);

  @override
  AdminPlan test(int? test) => call(test: test);

  @override
  AdminPlan mrrUsd(num? mrrUsd) => call(mrrUsd: mrrUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminPlan(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminPlan(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminPlan call({
    Object? code = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? interval = const $CopyWithPlaceholder(),
    Object? active = const $CopyWithPlaceholder(),
    Object? sort = const $CopyWithPlaceholder(),
    Object? priceLabel = const $CopyWithPlaceholder(),
    Object? limits = const $CopyWithPlaceholder(),
    Object? creditGate = const $CopyWithPlaceholder(),
    Object? storeProductIds = const $CopyWithPlaceholder(),
    Object? dodoProductId = const $CopyWithPlaceholder(),
    Object? paywallDefault = const $CopyWithPlaceholder(),
    Object? paywallPopular = const $CopyWithPlaceholder(),
    Object? workspaces = const $CopyWithPlaceholder(),
    Object? paying = const $CopyWithPlaceholder(),
    Object? trialing = const $CopyWithPlaceholder(),
    Object? comped = const $CopyWithPlaceholder(),
    Object? test = const $CopyWithPlaceholder(),
    Object? mrrUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminPlan(
      code: code == const $CopyWithPlaceholder() || code == null
          ? _value.code
          // ignore: cast_nullable_to_non_nullable
          : code as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      interval: interval == const $CopyWithPlaceholder() || interval == null
          ? _value.interval
          // ignore: cast_nullable_to_non_nullable
          : interval as AdminPlanIntervalEnum,
      active: active == const $CopyWithPlaceholder() || active == null
          ? _value.active
          // ignore: cast_nullable_to_non_nullable
          : active as bool,
      sort: sort == const $CopyWithPlaceholder() || sort == null
          ? _value.sort
          // ignore: cast_nullable_to_non_nullable
          : sort as int,
      priceLabel: priceLabel == const $CopyWithPlaceholder()
          ? _value.priceLabel
          // ignore: cast_nullable_to_non_nullable
          : priceLabel as String?,
      limits: limits == const $CopyWithPlaceholder() || limits == null
          ? _value.limits
          // ignore: cast_nullable_to_non_nullable
          : limits as Map<String, num>,
      creditGate:
          creditGate == const $CopyWithPlaceholder() || creditGate == null
          ? _value.creditGate
          // ignore: cast_nullable_to_non_nullable
          : creditGate as bool,
      storeProductIds:
          storeProductIds == const $CopyWithPlaceholder() ||
              storeProductIds == null
          ? _value.storeProductIds
          // ignore: cast_nullable_to_non_nullable
          : storeProductIds as Map<String, String>,
      dodoProductId: dodoProductId == const $CopyWithPlaceholder()
          ? _value.dodoProductId
          // ignore: cast_nullable_to_non_nullable
          : dodoProductId as String?,
      paywallDefault:
          paywallDefault == const $CopyWithPlaceholder() ||
              paywallDefault == null
          ? _value.paywallDefault
          // ignore: cast_nullable_to_non_nullable
          : paywallDefault as bool,
      paywallPopular:
          paywallPopular == const $CopyWithPlaceholder() ||
              paywallPopular == null
          ? _value.paywallPopular
          // ignore: cast_nullable_to_non_nullable
          : paywallPopular as bool,
      workspaces:
          workspaces == const $CopyWithPlaceholder() || workspaces == null
          ? _value.workspaces
          // ignore: cast_nullable_to_non_nullable
          : workspaces as int,
      paying: paying == const $CopyWithPlaceholder()
          ? _value.paying
          // ignore: cast_nullable_to_non_nullable
          : paying as int?,
      trialing: trialing == const $CopyWithPlaceholder()
          ? _value.trialing
          // ignore: cast_nullable_to_non_nullable
          : trialing as int?,
      comped: comped == const $CopyWithPlaceholder()
          ? _value.comped
          // ignore: cast_nullable_to_non_nullable
          : comped as int?,
      test: test == const $CopyWithPlaceholder()
          ? _value.test
          // ignore: cast_nullable_to_non_nullable
          : test as int?,
      mrrUsd: mrrUsd == const $CopyWithPlaceholder()
          ? _value.mrrUsd
          // ignore: cast_nullable_to_non_nullable
          : mrrUsd as num?,
    );
  }
}

extension $AdminPlanCopyWith on AdminPlan {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminPlan.copyWith(...)` or `instanceOfAdminPlan.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminPlanCWProxy get copyWith => _$AdminPlanCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminPlan _$AdminPlanFromJson(Map<String, dynamic> json) => $checkedCreate(
  'AdminPlan',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'code',
        'name',
        'interval',
        'active',
        'sort',
        'price_label',
        'limits',
        'credit_gate',
        'store_product_ids',
        'dodo_product_id',
        'paywall_default',
        'paywall_popular',
        'workspaces',
      ],
    );
    final val = AdminPlan(
      code: $checkedConvert('code', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      interval: $checkedConvert(
        'interval',
        (v) => $enumDecode(_$AdminPlanIntervalEnumEnumMap, v),
      ),
      active: $checkedConvert('active', (v) => v as bool),
      sort: $checkedConvert('sort', (v) => (v as num).toInt()),
      priceLabel: $checkedConvert('price_label', (v) => v as String?),
      limits: $checkedConvert('limits', (v) => Map<String, num>.from(v as Map)),
      creditGate: $checkedConvert('credit_gate', (v) => v as bool),
      storeProductIds: $checkedConvert(
        'store_product_ids',
        (v) => Map<String, String>.from(v as Map),
      ),
      dodoProductId: $checkedConvert('dodo_product_id', (v) => v as String?),
      paywallDefault: $checkedConvert('paywall_default', (v) => v as bool),
      paywallPopular: $checkedConvert('paywall_popular', (v) => v as bool),
      workspaces: $checkedConvert('workspaces', (v) => (v as num).toInt()),
      paying: $checkedConvert('paying', (v) => (v as num?)?.toInt()),
      trialing: $checkedConvert('trialing', (v) => (v as num?)?.toInt()),
      comped: $checkedConvert('comped', (v) => (v as num?)?.toInt()),
      test: $checkedConvert('test', (v) => (v as num?)?.toInt()),
      mrrUsd: $checkedConvert('mrr_usd', (v) => v as num?),
    );
    return val;
  },
  fieldKeyMap: const {
    'priceLabel': 'price_label',
    'creditGate': 'credit_gate',
    'storeProductIds': 'store_product_ids',
    'dodoProductId': 'dodo_product_id',
    'paywallDefault': 'paywall_default',
    'paywallPopular': 'paywall_popular',
    'mrrUsd': 'mrr_usd',
  },
);

Map<String, dynamic> _$AdminPlanToJson(AdminPlan instance) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'interval': _$AdminPlanIntervalEnumEnumMap[instance.interval]!,
  'active': instance.active,
  'sort': instance.sort,
  'price_label': instance.priceLabel,
  'limits': instance.limits,
  'credit_gate': instance.creditGate,
  'store_product_ids': instance.storeProductIds,
  'dodo_product_id': instance.dodoProductId,
  'paywall_default': instance.paywallDefault,
  'paywall_popular': instance.paywallPopular,
  'workspaces': instance.workspaces,
  'paying': ?instance.paying,
  'trialing': ?instance.trialing,
  'comped': ?instance.comped,
  'test': ?instance.test,
  'mrr_usd': ?instance.mrrUsd,
};

const _$AdminPlanIntervalEnumEnumMap = {
  AdminPlanIntervalEnum.none: 'none',
  AdminPlanIntervalEnum.week: 'week',
  AdminPlanIntervalEnum.month: 'month',
  AdminPlanIntervalEnum.year: 'year',
};
