// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selfhost_license_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SelfhostLicenseListCountsCWProxy {
  SelfhostLicenseListCounts all(int all);

  SelfhostLicenseListCounts personal(int personal);

  SelfhostLicenseListCounts trial(int trial);

  SelfhostLicenseListCounts business(int business);

  SelfhostLicenseListCounts revoked(int revoked);

  SelfhostLicenseListCounts renewalsDue30d(int renewalsDue30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfhostLicenseListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfhostLicenseListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  SelfhostLicenseListCounts call({
    int all,
    int personal,
    int trial,
    int business,
    int revoked,
    int renewalsDue30d,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSelfhostLicenseListCounts.copyWith(...)` or call `instanceOfSelfhostLicenseListCounts.copyWith.fieldName(value)` for a single field.
class _$SelfhostLicenseListCountsCWProxyImpl
    implements _$SelfhostLicenseListCountsCWProxy {
  const _$SelfhostLicenseListCountsCWProxyImpl(this._value);

  final SelfhostLicenseListCounts _value;

  @override
  SelfhostLicenseListCounts all(int all) => call(all: all);

  @override
  SelfhostLicenseListCounts personal(int personal) => call(personal: personal);

  @override
  SelfhostLicenseListCounts trial(int trial) => call(trial: trial);

  @override
  SelfhostLicenseListCounts business(int business) => call(business: business);

  @override
  SelfhostLicenseListCounts revoked(int revoked) => call(revoked: revoked);

  @override
  SelfhostLicenseListCounts renewalsDue30d(int renewalsDue30d) =>
      call(renewalsDue30d: renewalsDue30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfhostLicenseListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfhostLicenseListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SelfhostLicenseListCounts call({
    Object? all = const $CopyWithPlaceholder(),
    Object? personal = const $CopyWithPlaceholder(),
    Object? trial = const $CopyWithPlaceholder(),
    Object? business = const $CopyWithPlaceholder(),
    Object? revoked = const $CopyWithPlaceholder(),
    Object? renewalsDue30d = const $CopyWithPlaceholder(),
  }) {
    return SelfhostLicenseListCounts(
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
      personal: personal == const $CopyWithPlaceholder() || personal == null
          ? _value.personal
          // ignore: cast_nullable_to_non_nullable
          : personal as int,
      trial: trial == const $CopyWithPlaceholder() || trial == null
          ? _value.trial
          // ignore: cast_nullable_to_non_nullable
          : trial as int,
      business: business == const $CopyWithPlaceholder() || business == null
          ? _value.business
          // ignore: cast_nullable_to_non_nullable
          : business as int,
      revoked: revoked == const $CopyWithPlaceholder() || revoked == null
          ? _value.revoked
          // ignore: cast_nullable_to_non_nullable
          : revoked as int,
      renewalsDue30d:
          renewalsDue30d == const $CopyWithPlaceholder() ||
              renewalsDue30d == null
          ? _value.renewalsDue30d
          // ignore: cast_nullable_to_non_nullable
          : renewalsDue30d as int,
    );
  }
}

extension $SelfhostLicenseListCountsCopyWith on SelfhostLicenseListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSelfhostLicenseListCounts.copyWith(...)` or `instanceOfSelfhostLicenseListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SelfhostLicenseListCountsCWProxy get copyWith =>
      _$SelfhostLicenseListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelfhostLicenseListCounts _$SelfhostLicenseListCountsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SelfhostLicenseListCounts', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'all',
      'personal',
      'trial',
      'business',
      'revoked',
      'renewals_due_30d',
    ],
  );
  final val = SelfhostLicenseListCounts(
    all: $checkedConvert('all', (v) => (v as num).toInt()),
    personal: $checkedConvert('personal', (v) => (v as num).toInt()),
    trial: $checkedConvert('trial', (v) => (v as num).toInt()),
    business: $checkedConvert('business', (v) => (v as num).toInt()),
    revoked: $checkedConvert('revoked', (v) => (v as num).toInt()),
    renewalsDue30d: $checkedConvert(
      'renewals_due_30d',
      (v) => (v as num).toInt(),
    ),
  );
  return val;
}, fieldKeyMap: const {'renewalsDue30d': 'renewals_due_30d'});

Map<String, dynamic> _$SelfhostLicenseListCountsToJson(
  SelfhostLicenseListCounts instance,
) => <String, dynamic>{
  'all': instance.all,
  'personal': instance.personal,
  'trial': instance.trial,
  'business': instance.business,
  'revoked': instance.revoked,
  'renewals_due_30d': instance.renewalsDue30d,
};
