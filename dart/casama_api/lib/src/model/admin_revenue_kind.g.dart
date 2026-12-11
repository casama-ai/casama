// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_kind.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueKindCWProxy {
  AdminRevenueKind kind(String kind);

  AdminRevenueKind charges(int charges);

  AdminRevenueKind grossUsd(num grossUsd);

  AdminRevenueKind netUsd(num netUsd);

  AdminRevenueKind previousGrossUsd(num previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueKind(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueKind(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueKind call({
    String kind,
    int charges,
    num grossUsd,
    num netUsd,
    num previousGrossUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueKind.copyWith(...)` or call `instanceOfAdminRevenueKind.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueKindCWProxyImpl implements _$AdminRevenueKindCWProxy {
  const _$AdminRevenueKindCWProxyImpl(this._value);

  final AdminRevenueKind _value;

  @override
  AdminRevenueKind kind(String kind) => call(kind: kind);

  @override
  AdminRevenueKind charges(int charges) => call(charges: charges);

  @override
  AdminRevenueKind grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenueKind netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenueKind previousGrossUsd(num previousGrossUsd) =>
      call(previousGrossUsd: previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueKind(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueKind(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueKind call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? charges = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? previousGrossUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueKind(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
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

extension $AdminRevenueKindCopyWith on AdminRevenueKind {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueKind.copyWith(...)` or `instanceOfAdminRevenueKind.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueKindCWProxy get copyWith => _$AdminRevenueKindCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueKind _$AdminRevenueKindFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminRevenueKind',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'kind',
            'charges',
            'gross_usd',
            'net_usd',
            'previous_gross_usd',
          ],
        );
        final val = AdminRevenueKind(
          kind: $checkedConvert('kind', (v) => v as String),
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
        'grossUsd': 'gross_usd',
        'netUsd': 'net_usd',
        'previousGrossUsd': 'previous_gross_usd',
      },
    );

Map<String, dynamic> _$AdminRevenueKindToJson(AdminRevenueKind instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'charges': instance.charges,
      'gross_usd': instance.grossUsd,
      'net_usd': instance.netUsd,
      'previous_gross_usd': instance.previousGrossUsd,
    };
