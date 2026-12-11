// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_revenue_country.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminRevenueCountryCWProxy {
  AdminRevenueCountry country(String country);

  AdminRevenueCountry payingUsers(int payingUsers);

  AdminRevenueCountry charges(int charges);

  AdminRevenueCountry grossUsd(num grossUsd);

  AdminRevenueCountry netUsd(num netUsd);

  AdminRevenueCountry previousGrossUsd(num previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueCountry(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueCountry(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminRevenueCountry call({
    String country,
    int payingUsers,
    int charges,
    num grossUsd,
    num netUsd,
    num previousGrossUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminRevenueCountry.copyWith(...)` or call `instanceOfAdminRevenueCountry.copyWith.fieldName(value)` for a single field.
class _$AdminRevenueCountryCWProxyImpl implements _$AdminRevenueCountryCWProxy {
  const _$AdminRevenueCountryCWProxyImpl(this._value);

  final AdminRevenueCountry _value;

  @override
  AdminRevenueCountry country(String country) => call(country: country);

  @override
  AdminRevenueCountry payingUsers(int payingUsers) =>
      call(payingUsers: payingUsers);

  @override
  AdminRevenueCountry charges(int charges) => call(charges: charges);

  @override
  AdminRevenueCountry grossUsd(num grossUsd) => call(grossUsd: grossUsd);

  @override
  AdminRevenueCountry netUsd(num netUsd) => call(netUsd: netUsd);

  @override
  AdminRevenueCountry previousGrossUsd(num previousGrossUsd) =>
      call(previousGrossUsd: previousGrossUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminRevenueCountry(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminRevenueCountry(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminRevenueCountry call({
    Object? country = const $CopyWithPlaceholder(),
    Object? payingUsers = const $CopyWithPlaceholder(),
    Object? charges = const $CopyWithPlaceholder(),
    Object? grossUsd = const $CopyWithPlaceholder(),
    Object? netUsd = const $CopyWithPlaceholder(),
    Object? previousGrossUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminRevenueCountry(
      country: country == const $CopyWithPlaceholder() || country == null
          ? _value.country
          // ignore: cast_nullable_to_non_nullable
          : country as String,
      payingUsers:
          payingUsers == const $CopyWithPlaceholder() || payingUsers == null
          ? _value.payingUsers
          // ignore: cast_nullable_to_non_nullable
          : payingUsers as int,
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

extension $AdminRevenueCountryCopyWith on AdminRevenueCountry {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminRevenueCountry.copyWith(...)` or `instanceOfAdminRevenueCountry.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminRevenueCountryCWProxy get copyWith =>
      _$AdminRevenueCountryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminRevenueCountry _$AdminRevenueCountryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminRevenueCountry',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'country',
        'paying_users',
        'charges',
        'gross_usd',
        'net_usd',
        'previous_gross_usd',
      ],
    );
    final val = AdminRevenueCountry(
      country: $checkedConvert('country', (v) => v as String),
      payingUsers: $checkedConvert('paying_users', (v) => (v as num).toInt()),
      charges: $checkedConvert('charges', (v) => (v as num).toInt()),
      grossUsd: $checkedConvert('gross_usd', (v) => v as num),
      netUsd: $checkedConvert('net_usd', (v) => v as num),
      previousGrossUsd: $checkedConvert('previous_gross_usd', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'payingUsers': 'paying_users',
    'grossUsd': 'gross_usd',
    'netUsd': 'net_usd',
    'previousGrossUsd': 'previous_gross_usd',
  },
);

Map<String, dynamic> _$AdminRevenueCountryToJson(
  AdminRevenueCountry instance,
) => <String, dynamic>{
  'country': instance.country,
  'paying_users': instance.payingUsers,
  'charges': instance.charges,
  'gross_usd': instance.grossUsd,
  'net_usd': instance.netUsd,
  'previous_gross_usd': instance.previousGrossUsd,
};
