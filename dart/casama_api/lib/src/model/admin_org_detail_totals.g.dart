// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_detail_totals.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgDetailTotalsCWProxy {
  AdminOrgDetailTotals members(int members);

  AdminOrgDetailTotals bots(int bots);

  AdminOrgDetailTotals domains(int domains);

  AdminOrgDetailTotals mailAddresses(int mailAddresses);

  AdminOrgDetailTotals comps(int comps);

  AdminOrgDetailTotals abuseEvents(int abuseEvents);

  AdminOrgDetailTotals channels(int channels);

  AdminOrgDetailTotals computers(int computers);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDetailTotals(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDetailTotals(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgDetailTotals call({
    int members,
    int bots,
    int domains,
    int mailAddresses,
    int comps,
    int abuseEvents,
    int channels,
    int computers,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgDetailTotals.copyWith(...)` or call `instanceOfAdminOrgDetailTotals.copyWith.fieldName(value)` for a single field.
class _$AdminOrgDetailTotalsCWProxyImpl
    implements _$AdminOrgDetailTotalsCWProxy {
  const _$AdminOrgDetailTotalsCWProxyImpl(this._value);

  final AdminOrgDetailTotals _value;

  @override
  AdminOrgDetailTotals members(int members) => call(members: members);

  @override
  AdminOrgDetailTotals bots(int bots) => call(bots: bots);

  @override
  AdminOrgDetailTotals domains(int domains) => call(domains: domains);

  @override
  AdminOrgDetailTotals mailAddresses(int mailAddresses) =>
      call(mailAddresses: mailAddresses);

  @override
  AdminOrgDetailTotals comps(int comps) => call(comps: comps);

  @override
  AdminOrgDetailTotals abuseEvents(int abuseEvents) =>
      call(abuseEvents: abuseEvents);

  @override
  AdminOrgDetailTotals channels(int channels) => call(channels: channels);

  @override
  AdminOrgDetailTotals computers(int computers) => call(computers: computers);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDetailTotals(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDetailTotals(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgDetailTotals call({
    Object? members = const $CopyWithPlaceholder(),
    Object? bots = const $CopyWithPlaceholder(),
    Object? domains = const $CopyWithPlaceholder(),
    Object? mailAddresses = const $CopyWithPlaceholder(),
    Object? comps = const $CopyWithPlaceholder(),
    Object? abuseEvents = const $CopyWithPlaceholder(),
    Object? channels = const $CopyWithPlaceholder(),
    Object? computers = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgDetailTotals(
      members: members == const $CopyWithPlaceholder() || members == null
          ? _value.members
          // ignore: cast_nullable_to_non_nullable
          : members as int,
      bots: bots == const $CopyWithPlaceholder() || bots == null
          ? _value.bots
          // ignore: cast_nullable_to_non_nullable
          : bots as int,
      domains: domains == const $CopyWithPlaceholder() || domains == null
          ? _value.domains
          // ignore: cast_nullable_to_non_nullable
          : domains as int,
      mailAddresses:
          mailAddresses == const $CopyWithPlaceholder() || mailAddresses == null
          ? _value.mailAddresses
          // ignore: cast_nullable_to_non_nullable
          : mailAddresses as int,
      comps: comps == const $CopyWithPlaceholder() || comps == null
          ? _value.comps
          // ignore: cast_nullable_to_non_nullable
          : comps as int,
      abuseEvents:
          abuseEvents == const $CopyWithPlaceholder() || abuseEvents == null
          ? _value.abuseEvents
          // ignore: cast_nullable_to_non_nullable
          : abuseEvents as int,
      channels: channels == const $CopyWithPlaceholder() || channels == null
          ? _value.channels
          // ignore: cast_nullable_to_non_nullable
          : channels as int,
      computers: computers == const $CopyWithPlaceholder() || computers == null
          ? _value.computers
          // ignore: cast_nullable_to_non_nullable
          : computers as int,
    );
  }
}

extension $AdminOrgDetailTotalsCopyWith on AdminOrgDetailTotals {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgDetailTotals.copyWith(...)` or `instanceOfAdminOrgDetailTotals.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgDetailTotalsCWProxy get copyWith =>
      _$AdminOrgDetailTotalsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgDetailTotals _$AdminOrgDetailTotalsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOrgDetailTotals',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'members',
        'bots',
        'domains',
        'mail_addresses',
        'comps',
        'abuse_events',
        'channels',
        'computers',
      ],
    );
    final val = AdminOrgDetailTotals(
      members: $checkedConvert('members', (v) => (v as num).toInt()),
      bots: $checkedConvert('bots', (v) => (v as num).toInt()),
      domains: $checkedConvert('domains', (v) => (v as num).toInt()),
      mailAddresses: $checkedConvert(
        'mail_addresses',
        (v) => (v as num).toInt(),
      ),
      comps: $checkedConvert('comps', (v) => (v as num).toInt()),
      abuseEvents: $checkedConvert('abuse_events', (v) => (v as num).toInt()),
      channels: $checkedConvert('channels', (v) => (v as num).toInt()),
      computers: $checkedConvert('computers', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'mailAddresses': 'mail_addresses',
    'abuseEvents': 'abuse_events',
  },
);

Map<String, dynamic> _$AdminOrgDetailTotalsToJson(
  AdminOrgDetailTotals instance,
) => <String, dynamic>{
  'members': instance.members,
  'bots': instance.bots,
  'domains': instance.domains,
  'mail_addresses': instance.mailAddresses,
  'comps': instance.comps,
  'abuse_events': instance.abuseEvents,
  'channels': instance.channels,
  'computers': instance.computers,
};
