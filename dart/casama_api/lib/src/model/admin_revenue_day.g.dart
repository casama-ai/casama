// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_day.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueDayCWProxy {
  AdminRevenueDay date(String date);

  AdminRevenueDay mrrUsd(num mrrUsd);

  AdminRevenueDay subscribers(int subscribers);

  AdminRevenueDay grossUsd(num grossUsd);

  AdminRevenueDay netUsd(num netUsd);

  AdminRevenueDay refundedUsd(num refundedUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueDay(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueDay call({
    String date,
    num mrrUsd,
    int subscribers,
    num grossUsd,
    num netUsd,
    num refundedUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueDay.copyWith(...)` or call `instanceOfAdminRevenueDay.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueDayCWProxyImpl implements _$AdminRevenueDayCWProxy {
  const _$AdminRevenueDayCWProxyImpl(this._value);

  final AdminRevenueDay _value;

  @override
  AdminRevenueDay date(String date) => call(date: date);

  @override
  AdminRevenueDay mrrUsd(num mrrUsd) => call(mrrUsd: mrrUsd);

  @override
  AdminRevenueDay subscribers(int subscribers) =>
      call(subscribers: subscribers);

  @override
  AdminRevenueDay grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenueDay netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenueDay refundedUsd(num refundedUsd) =>
      call(refundedUsd: refundedUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueDay(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueDay(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueDay call({
    Object? date = const $CopyWithPlaceholder(),
    Object? mrrUsd = const $CopyWithPlaceholder(),
    Object? subscribers = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? refundedUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueDay(
      date: date == const $CopyWithPlaceholder() || date == null
          ? _value.date
          // ignore: cast_nullable_to_non_nullable
          : date as String,
      mrrUsd: mrrUsd == const $CopyWithPlaceholder() || mrrUsd == null
          ? _value.mrrUsd
          // ignore: cast_nullable_to_non_nullable
          : mrrUsd as num,
      subscribers:
          subscribers == const $CopyWithPlaceholder() || subscribers == null
          ? _value.subscribers
          // ignore: cast_nullable_to_non_nullable
          : subscribers as int,
      grossUsd: grossUsd == const $CopyWithPlaceholder() || grossUsd == null
          ? _value.grossUsd
          // ignore: cast_nullable_to_non_nullable
          : grossUsd as num,
      netUsd: netUsd == const $CopyWithPlaceholder() || netUsd == null
          ? _value.netUsd
          // ignore: cast_nullable_to_non_nullable
          : netUsd as num,
      refundedUsd:
          refundedUsd == const $CopyWithPlaceholder() || refundedUsd == null
          ? _value.refundedUsd
          // ignore: cast_nullable_to_non_nullable
          : refundedUsd as num,
    );
  }
}

extension $AdminRevenueDayCopyWith on AdminRevenueDay {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueDay.copyWith(...)` or `instanceOfAdminRevenueDay.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueDayCWProxy get copyWith => _$AdminRevenueDayCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueDay _$AdminRevenueDayFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminRevenueDay',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'date',
            'mrr_usd',
            'subscribers',
            'gross_usd',
            'net_usd',
            'refunded_usd',
          ],
        );
        final val = AdminRevenueDay(
          date: $checkedConvert('date', (v) => v as String),
          mrrUsd: $checkedConvert('mrr_usd', (v) => v as num),
          subscribers: $checkedConvert(
            'subscribers',
            (v) => (v as num).toInt(),
          ),
          grossUsd: $checkedConvert('gross_usd', (v) => v as num),
          netUsd: $checkedConvert('net_usd', (v) => v as num),
          refundedUsd: $checkedConvert('refunded_usd', (v) => v as num),
        );
        return val;
      },
      fieldKeyMap: const {
        'mrrUsd': 'mrr_usd',
        'grossUsd': 'gross_usd',
        'netUsd': 'net_usd',
        'refundedUsd': 'refunded_usd',
      },
    );

Map<String, dynamic> _$AdminRevenueDayToJson(AdminRevenueDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'mrr_usd': instance.mrrUsd,
      'subscribers': instance.subscribers,
      'gross_usd': instance.grossUsd,
      'net_usd': instance.netUsd,
      'refunded_usd': instance.refundedUsd,
    };
