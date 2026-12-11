// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_plan.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenuePlanCWProxy {
  AdminRevenuePlan planCode(String planCode);

  AdminRevenuePlan name(String name);

  AdminRevenuePlan subscribers(int subscribers);

  AdminRevenuePlan mrrUsd(num mrrUsd);

  AdminRevenuePlan charges(int charges);

  AdminRevenuePlan grossUsd(num grossUsd);

  AdminRevenuePlan netUsd(num netUsd);

  AdminRevenuePlan previousGrossUsd(num previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenuePlan(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenuePlan(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenuePlan call({
    String planCode,
    String name,
    int subscribers,
    num mrrUsd,
    int charges,
    num grossUsd,
    num netUsd,
    num previousGrossUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenuePlan.copyWith(...)` or call `instanceOfAdminRevenuePlan.copyWith.fieldName(value)` for a single field.
class _$AdminRevenuePlanCWProxyImpl implements _$AdminRevenuePlanCWProxy {
  const _$AdminRevenuePlanCWProxyImpl(this._value);

  final AdminRevenuePlan _value;

  @override
  AdminRevenuePlan planCode(String planCode) => call(planCode: planCode);

  @override
  AdminRevenuePlan name(String name) => call(name: name);

  @override
  AdminRevenuePlan subscribers(int subscribers) =>
      call(subscribers: subscribers);

  @override
  AdminRevenuePlan mrrUsd(num mrrUsd) => call(mrrUsd: mrrUsd);

  @override
  AdminRevenuePlan charges(int charges) => call(charges: charges);

  @override
  AdminRevenuePlan grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenuePlan netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenuePlan previousGrossUsd(num previousGrossUsd) =>
      call(previousGrossUsd: previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenuePlan(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenuePlan(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenuePlan call({
    Object? planCode = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? subscribers = const $CopyWithPlaceholder(),
    Object? mrrUsd = const $CopyWithPlaceholder(),
    Object? charges = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? previousGrossUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenuePlan(
      planCode: planCode == const $CopyWithPlaceholder() || planCode == null
          ? _value.planCode
          // ignore: cast_nullable_to_non_nullable
          : planCode as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      subscribers:
          subscribers == const $CopyWithPlaceholder() || subscribers == null
          ? _value.subscribers
          // ignore: cast_nullable_to_non_nullable
          : subscribers as int,
      mrrUsd: mrrUsd == const $CopyWithPlaceholder() || mrrUsd == null
          ? _value.mrrUsd
          // ignore: cast_nullable_to_non_nullable
          : mrrUsd as num,
      charges: charges == const $CopyWithPlaceholder() || charges == null
          ? _value.charges
          // ignore: cast_nullable_to_non_nullable
          : charges as int,
      grossUsd: grossUsd == const $CopyWithPlaceholder() || grossUsd == null
          ? _value.grossUsd
          // ignore: cast_nullable_to_non_nullable
          : grossUsd as num,
      netUsd: netUsd == const $CopyWithPlaceholder() || netUsd == null
          ? _value.netUsd
          // ignore: cast_nullable_to_non_nullable
          : netUsd as num,
      previousGrossUsd:
          previousGrossUsd == const $CopyWithPlaceholder() ||
              previousGrossUsd == null
          ? _value.previousGrossUsd
          // ignore: cast_nullable_to_non_nullable
          : previousGrossUsd as num,
    );
  }
}

extension $AdminRevenuePlanCopyWith on AdminRevenuePlan {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenuePlan.copyWith(...)` or `instanceOfAdminRevenuePlan.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenuePlanCWProxy get copyWith => _$AdminRevenuePlanCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenuePlan _$AdminRevenuePlanFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminRevenuePlan',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'plan_code',
        'name',
        'subscribers',
        'mrr_usd',
        'charges',
        'gross_usd',
        'net_usd',
        'previous_gross_usd',
      ],
    );
    final val = AdminRevenuePlan(
      planCode: $checkedConvert('plan_code', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      subscribers: $checkedConvert('subscribers', (v) => (v as num).toInt()),
      mrrUsd: $checkedConvert('mrr_usd', (v) => v as num),
      charges: $checkedConvert('charges', (v) => (v as num).toInt()),
      grossUsd: $checkedConvert('gross_usd', (v) => v as num),
      netUsd: $checkedConvert('net_usd', (v) => v as num),
      previousGrossUsd: $checkedConvert('previous_gross_usd', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'planCode': 'plan_code',
    'mrrUsd': 'mrr_usd',
    'grossUsd': 'gross_usd',
    'netUsd': 'net_usd',
    'previousGrossUsd': 'previous_gross_usd',
  },
);

Map<String, dynamic> _$AdminRevenuePlanToJson(AdminRevenuePlan instance) =>
    <String, dynamic>{
      'plan_code': instance.planCode,
      'name': instance.name,
      'subscribers': instance.subscribers,
      'mrr_usd': instance.mrrUsd,
      'charges': instance.charges,
      'gross_usd': instance.grossUsd,
      'net_usd': instance.netUsd,
      'previous_gross_usd': instance.previousGrossUsd,
    };
