// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_detail.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgDetailCWProxy {
  AdminOrgDetail org(AdminOrg org);

  AdminOrgDetail planStatus(String? planStatus);

  AdminOrgDetail creditBalanceUsd(num creditBalanceUsd);

  AdminOrgDetail freeCreditsWithheld(bool freeCreditsWithheld);

  AdminOrgDetail usage(AdminOrgDetailUsage usage);

  AdminOrgDetail createdAt(DateTime? createdAt);

  AdminOrgDetail members(List<AdminOrgMemberSummary> members);

  AdminOrgDetail bots(List<AdminOrgBotSummary> bots);

  AdminOrgDetail domains(List<AdminOrgDomainSummary> domains);

  AdminOrgDetail mailAddresses(List<AdminOrgMailSummary> mailAddresses);

  AdminOrgDetail comps(List<AdminUserCompSummary> comps);

  AdminOrgDetail abuseEvents(List<AdminUserAbuseSummary> abuseEvents);

  AdminOrgDetail channels(List<AdminOrgChannelSummary>? channels);

  AdminOrgDetail computers(List<AdminOrgComputerSummary>? computers);

  AdminOrgDetail totals(AdminOrgDetailTotals? totals);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgDetail call({
    AdminOrg org,
    String? planStatus,
    num creditBalanceUsd,
    bool freeCreditsWithheld,
    AdminOrgDetailUsage usage,
    DateTime? createdAt,
    List<AdminOrgMemberSummary> members,
    List<AdminOrgBotSummary> bots,
    List<AdminOrgDomainSummary> domains,
    List<AdminOrgMailSummary> mailAddresses,
    List<AdminUserCompSummary> comps,
    List<AdminUserAbuseSummary> abuseEvents,
    List<AdminOrgChannelSummary>? channels,
    List<AdminOrgComputerSummary>? computers,
    AdminOrgDetailTotals? totals,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgDetail.copyWith(...)` or call `instanceOfAdminOrgDetail.copyWith.fieldName(value)` for a single field.
class _$AdminOrgDetailCWProxyImpl implements _$AdminOrgDetailCWProxy {
  const _$AdminOrgDetailCWProxyImpl(this._value);

  final AdminOrgDetail _value;

  @override
  AdminOrgDetail org(AdminOrg org) => call(org: org);

  @override
  AdminOrgDetail planStatus(String? planStatus) => call(planStatus: planStatus);

  @override
  AdminOrgDetail creditBalanceUsd(num creditBalanceUsd) =>
      call(creditBalanceUsd: creditBalanceUsd);

  @override
  AdminOrgDetail freeCreditsWithheld(bool freeCreditsWithheld) =>
      call(freeCreditsWithheld: freeCreditsWithheld);

  @override
  AdminOrgDetail usage(AdminOrgDetailUsage usage) => call(usage: usage);

  @override
  AdminOrgDetail createdAt(DateTime? createdAt) => call(createdAt: createdAt);

  @override
  AdminOrgDetail members(List<AdminOrgMemberSummary> members) =>
      call(members: members);

  @override
  AdminOrgDetail bots(List<AdminOrgBotSummary> bots) => call(bots: bots);

  @override
  AdminOrgDetail domains(List<AdminOrgDomainSummary> domains) =>
      call(domains: domains);

  @override
  AdminOrgDetail mailAddresses(List<AdminOrgMailSummary> mailAddresses) =>
      call(mailAddresses: mailAddresses);

  @override
  AdminOrgDetail comps(List<AdminUserCompSummary> comps) => call(comps: comps);

  @override
  AdminOrgDetail abuseEvents(List<AdminUserAbuseSummary> abuseEvents) =>
      call(abuseEvents: abuseEvents);

  @override
  AdminOrgDetail channels(List<AdminOrgChannelSummary>? channels) =>
      call(channels: channels);

  @override
  AdminOrgDetail computers(List<AdminOrgComputerSummary>? computers) =>
      call(computers: computers);

  @override
  AdminOrgDetail totals(AdminOrgDetailTotals? totals) => call(totals: totals);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgDetail call({
    Object? org = const $CopyWithPlaceholder(),
    Object? planStatus = const $CopyWithPlaceholder(),
    Object? creditBalanceUsd = const $CopyWithPlaceholder(),
    Object? freeCreditsWithheld = const $CopyWithPlaceholder(),
    Object? usage = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? members = const $CopyWithPlaceholder(),
    Object? bots = const $CopyWithPlaceholder(),
    Object? domains = const $CopyWithPlaceholder(),
    Object? mailAddresses = const $CopyWithPlaceholder(),
    Object? comps = const $CopyWithPlaceholder(),
    Object? abuseEvents = const $CopyWithPlaceholder(),
    Object? channels = const $CopyWithPlaceholder(),
    Object? computers = const $CopyWithPlaceholder(),
    Object? totals = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgDetail(
      org: org == const $CopyWithPlaceholder() || org == null
          ? _value.org
          // ignore: cast_nullable_to_non_nullable
          : org as AdminOrg,
      planStatus: planStatus == const $CopyWithPlaceholder()
          ? _value.planStatus
          // ignore: cast_nullable_to_non_nullable
          : planStatus as String?,
      creditBalanceUsd:
          creditBalanceUsd == const $CopyWithPlaceholder() ||
              creditBalanceUsd == null
          ? _value.creditBalanceUsd
          // ignore: cast_nullable_to_non_nullable
          : creditBalanceUsd as num,
      freeCreditsWithheld:
          freeCreditsWithheld == const $CopyWithPlaceholder() ||
              freeCreditsWithheld == null
          ? _value.freeCreditsWithheld
          // ignore: cast_nullable_to_non_nullable
          : freeCreditsWithheld as bool,
      usage: usage == const $CopyWithPlaceholder() || usage == null
          ? _value.usage
          // ignore: cast_nullable_to_non_nullable
          : usage as AdminOrgDetailUsage,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime?,
      members: members == const $CopyWithPlaceholder() || members == null
          ? _value.members
          // ignore: cast_nullable_to_non_nullable
          : members as List<AdminOrgMemberSummary>,
      bots: bots == const $CopyWithPlaceholder() || bots == null
          ? _value.bots
          // ignore: cast_nullable_to_non_nullable
          : bots as List<AdminOrgBotSummary>,
      domains: domains == const $CopyWithPlaceholder() || domains == null
          ? _value.domains
          // ignore: cast_nullable_to_non_nullable
          : domains as List<AdminOrgDomainSummary>,
      mailAddresses:
          mailAddresses == const $CopyWithPlaceholder() || mailAddresses == null
          ? _value.mailAddresses
          // ignore: cast_nullable_to_non_nullable
          : mailAddresses as List<AdminOrgMailSummary>,
      comps: comps == const $CopyWithPlaceholder() || comps == null
          ? _value.comps
          // ignore: cast_nullable_to_non_nullable
          : comps as List<AdminUserCompSummary>,
      abuseEvents:
          abuseEvents == const $CopyWithPlaceholder() || abuseEvents == null
          ? _value.abuseEvents
          // ignore: cast_nullable_to_non_nullable
          : abuseEvents as List<AdminUserAbuseSummary>,
      channels: channels == const $CopyWithPlaceholder()
          ? _value.channels
          // ignore: cast_nullable_to_non_nullable
          : channels as List<AdminOrgChannelSummary>?,
      computers: computers == const $CopyWithPlaceholder()
          ? _value.computers
          // ignore: cast_nullable_to_non_nullable
          : computers as List<AdminOrgComputerSummary>?,
      totals: totals == const $CopyWithPlaceholder()
          ? _value.totals
          // ignore: cast_nullable_to_non_nullable
          : totals as AdminOrgDetailTotals?,
    );
  }
}

extension $AdminOrgDetailCopyWith on AdminOrgDetail {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgDetail.copyWith(...)` or `instanceOfAdminOrgDetail.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgDetailCWProxy get copyWith => _$AdminOrgDetailCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgDetail _$AdminOrgDetailFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOrgDetail',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'org',
        'plan_status',
        'credit_balance_usd',
        'free_credits_withheld',
        'usage',
        'members',
        'bots',
        'domains',
        'mail_addresses',
        'comps',
        'abuse_events',
      ],
    );
    final val = AdminOrgDetail(
      org: $checkedConvert(
        'org',
        (v) => AdminOrg.fromJson(v as Map<String, dynamic>),
      ),
      planStatus: $checkedConvert('plan_status', (v) => v as String?),
      creditBalanceUsd: $checkedConvert('credit_balance_usd', (v) => v as num),
      freeCreditsWithheld: $checkedConvert(
        'free_credits_withheld',
        (v) => v as bool,
      ),
      usage: $checkedConvert(
        'usage',
        (v) => AdminOrgDetailUsage.fromJson(v as Map<String, dynamic>),
      ),
      createdAt: $checkedConvert(
        'created_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      members: $checkedConvert(
        'members',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminOrgMemberSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      bots: $checkedConvert(
        'bots',
        (v) => (v as List<dynamic>)
            .map((e) => AdminOrgBotSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      domains: $checkedConvert(
        'domains',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminOrgDomainSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      mailAddresses: $checkedConvert(
        'mail_addresses',
        (v) => (v as List<dynamic>)
            .map((e) => AdminOrgMailSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      comps: $checkedConvert(
        'comps',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminUserCompSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      abuseEvents: $checkedConvert(
        'abuse_events',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminUserAbuseSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      channels: $checkedConvert(
        'channels',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => AdminOrgChannelSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      computers: $checkedConvert(
        'computers',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  AdminOrgComputerSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      totals: $checkedConvert(
        'totals',
        (v) => v == null
            ? null
            : AdminOrgDetailTotals.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'planStatus': 'plan_status',
    'creditBalanceUsd': 'credit_balance_usd',
    'freeCreditsWithheld': 'free_credits_withheld',
    'createdAt': 'created_at',
    'mailAddresses': 'mail_addresses',
    'abuseEvents': 'abuse_events',
  },
);

Map<String, dynamic> _$AdminOrgDetailToJson(AdminOrgDetail instance) =>
    <String, dynamic>{
      'org': instance.org.toJson(),
      'plan_status': instance.planStatus,
      'credit_balance_usd': instance.creditBalanceUsd,
      'free_credits_withheld': instance.freeCreditsWithheld,
      'usage': instance.usage.toJson(),
      'created_at': ?instance.createdAt?.toIso8601String(),
      'members': instance.members.map((e) => e.toJson()).toList(),
      'bots': instance.bots.map((e) => e.toJson()).toList(),
      'domains': instance.domains.map((e) => e.toJson()).toList(),
      'mail_addresses': instance.mailAddresses.map((e) => e.toJson()).toList(),
      'comps': instance.comps.map((e) => e.toJson()).toList(),
      'abuse_events': instance.abuseEvents.map((e) => e.toJson()).toList(),
      'channels': ?instance.channels?.map((e) => e.toJson()).toList(),
      'computers': ?instance.computers?.map((e) => e.toJson()).toList(),
      'totals': ?instance.totals?.toJson(),
    };
