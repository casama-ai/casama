// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_source.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueSourceCWProxy {
  AdminRevenueSource source_(String source_);

  AdminRevenueSource refundedUsd(num refundedUsd);

  AdminRevenueSource charges(int charges);

  AdminRevenueSource grossUsd(num grossUsd);

  AdminRevenueSource netUsd(num netUsd);

  AdminRevenueSource previousGrossUsd(num previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueSource(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueSource(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueSource call({
    String source_,
    num refundedUsd,
    int charges,
    num grossUsd,
    num netUsd,
    num previousGrossUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueSource.copyWith(...)` or call `instanceOfAdminRevenueSource.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueSourceCWProxyImpl implements _$AdminRevenueSourceCWProxy {
  const _$AdminRevenueSourceCWProxyImpl(this._value);

  final AdminRevenueSource _value;

  @override
  AdminRevenueSource source_(String source_) => call(source_: source_);

  @override
  AdminRevenueSource refundedUsd(num refundedUsd) =>
      call(refundedUsd: refundedUsd);

  @override
  AdminRevenueSource charges(int charges) => call(charges: charges);

  @override
  AdminRevenueSource grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenueSource netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenueSource previousGrossUsd(num previousGrossUsd) =>
      call(previousGrossUsd: previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueSource(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueSource(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueSource call({
    Object? source_ = const $CopyWithPlaceholder(),
    Object? refundedUsd = const $CopyWithPlaceholder(),
    Object? charges = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? previousGrossUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueSource(
      source_: source_ == const $CopyWithPlaceholder() || source_ == null
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as String,
      refundedUsd:
          refundedUsd == const $CopyWithPlaceholder() || refundedUsd == null
          ? _value.refundedUsd
          // ignore: cast_nullable_to_non_nullable
          : refundedUsd as num,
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

extension $AdminRevenueSourceCopyWith on AdminRevenueSource {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueSource.copyWith(...)` or `instanceOfAdminRevenueSource.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueSourceCWProxy get copyWith =>
      _$AdminRevenueSourceCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueSource _$AdminRevenueSourceFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminRevenueSource',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'source',
            'refunded_usd',
            'charges',
            'gross_usd',
            'net_usd',
            'previous_gross_usd',
          ],
        );
        final val = AdminRevenueSource(
          source_: $checkedConvert('source', (v) => v as String),
          refundedUsd: $checkedConvert('refunded_usd', (v) => v as num),
          charges: $checkedConvert('charges', (v) => (v as num).toInt()),
          grossUsd: $checkedConvert('gross_usd', (v) => v as num),
          netUsd: $checkedConvert('net_usd', (v) => v as num),
          previousGrossUsd: $checkedConvert(
            'previous_gross_usd',
            (v) => v as num,
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'source_': 'source',
        'refundedUsd': 'refunded_usd',
        'grossUsd': 'gross_usd',
        'netUsd': 'net_usd',
        'previousGrossUsd': 'previous_gross_usd',
      },
    );

Map<String, dynamic> _$AdminRevenueSourceToJson(AdminRevenueSource instance) =>
    <String, dynamic>{
      'source': instance.source_,
      'refunded_usd': instance.refundedUsd,
      'charges': instance.charges,
      'gross_usd': instance.grossUsd,
      'net_usd': instance.netUsd,
      'previous_gross_usd': instance.previousGrossUsd,
    };
