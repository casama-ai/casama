// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_code.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueCodeCWProxy {
  AdminRevenueCode code(String code);

  AdminRevenueCode charges(int charges);

  AdminRevenueCode redeemers(int redeemers);

  AdminRevenueCode grossUsd(num grossUsd);

  AdminRevenueCode netUsd(num netUsd);

  AdminRevenueCode discountUsd(num? discountUsd);

  AdminRevenueCode retained(int retained);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueCode(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueCode(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueCode call({
    String code,
    int charges,
    int redeemers,
    num grossUsd,
    num netUsd,
    num? discountUsd,
    int retained,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueCode.copyWith(...)` or call `instanceOfAdminRevenueCode.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueCodeCWProxyImpl implements _$AdminRevenueCodeCWProxy {
  const _$AdminRevenueCodeCWProxyImpl(this._value);

  final AdminRevenueCode _value;

  @override
  AdminRevenueCode code(String code) => call(code: code);

  @override
  AdminRevenueCode charges(int charges) => call(charges: charges);

  @override
  AdminRevenueCode redeemers(int redeemers) => call(redeemers: redeemers);

  @override
  AdminRevenueCode grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenueCode netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenueCode discountUsd(num? discountUsd) =>
      call(discountUsd: discountUsd);

  @override
  AdminRevenueCode retained(int retained) => call(retained: retained);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueCode(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueCode(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueCode call({
    Object? code = const $CopyWithPlaceholder(),
    Object? charges = const $CopyWithPlaceholder(),
    Object? redeemers = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? discountUsd = const $CopyWithPlaceholder(),
    Object? retained = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueCode(
      code: code == const $CopyWithPlaceholder() || code == null
          ? _value.code
          // ignore: cast_nullable_to_non_nullable
          : code as String,
      charges: charges == const $CopyWithPlaceholder() || charges == null
          ? _value.charges
          // ignore: cast_nullable_to_non_nullable
          : charges as int,
      redeemers: redeemers == const $CopyWithPlaceholder() || redeemers == null
          ? _value.redeemers
          // ignore: cast_nullable_to_non_nullable
          : redeemers as int,
      grossUsd: grossUsd == const $CopyWithPlaceholder() || grossUsd == null
          ? _value.grossUsd
          // ignore: cast_nullable_to_non_nullable
          : grossUsd as num,
      netUsd: netUsd == const $CopyWithPlaceholder() || netUsd == null
          ? _value.netUsd
          // ignore: cast_nullable_to_non_nullable
          : netUsd as num,
      discountUsd: discountUsd == const $CopyWithPlaceholder()
          ? _value.discountUsd
          // ignore: cast_nullable_to_non_nullable
          : discountUsd as num?,
      retained: retained == const $CopyWithPlaceholder() || retained == null
          ? _value.retained
          // ignore: cast_nullable_to_non_nullable
          : retained as int,
    );
  }
}

extension $AdminRevenueCodeCopyWith on AdminRevenueCode {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueCode.copyWith(...)` or `instanceOfAdminRevenueCode.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueCodeCWProxy get copyWith => _$AdminRevenueCodeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueCode _$AdminRevenueCodeFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminRevenueCode',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'code',
            'charges',
            'redeemers',
            'gross_usd',
            'net_usd',
            'discount_usd',
            'retained',
          ],
        );
        final val = AdminRevenueCode(
          code: $checkedConvert('code', (v) => v as String),
          charges: $checkedConvert('charges', (v) => (v as num).toInt()),
          redeemers: $checkedConvert('redeemers', (v) => (v as num).toInt()),
          grossUsd: $checkedConvert('gross_usd', (v) => v as num),
          netUsd: $checkedConvert('net_usd', (v) => v as num),
          discountUsd: $checkedConvert('discount_usd', (v) => v as num?),
          retained: $checkedConvert('retained', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'grossUsd': 'gross_usd',
        'netUsd': 'net_usd',
        'discountUsd': 'discount_usd',
      },
    );

Map<String, dynamic> _$AdminRevenueCodeToJson(AdminRevenueCode instance) =>
    <String, dynamic>{
      'code': instance.code,
      'charges': instance.charges,
      'redeemers': instance.redeemers,
      'gross_usd': instance.grossUsd,
      'net_usd': instance.netUsd,
      'discount_usd': instance.discountUsd,
      'retained': instance.retained,
    };
