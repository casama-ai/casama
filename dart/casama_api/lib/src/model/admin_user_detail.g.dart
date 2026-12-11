// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_detail.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserDetailCWProxy {
  AdminUserDetail user(AdminUser user);

  AdminUserDetail displayName(String? displayName);

  AdminUserDetail online(AdminUserDetailOnline? online);

  AdminUserDetail usage(AdminUserDetailUsage usage);

  AdminUserDetail workspaces(List<AdminUserWorkspaceSummary> workspaces);

  AdminUserDetail comps(List<AdminUserCompSummary> comps);

  AdminUserDetail recentResets(List<AdminUserResetSummary> recentResets);

  AdminUserDetail devices(List<AdminUserDeviceSummary> devices);

  AdminUserDetail journey(AdminUserJourneySummary? journey);

  AdminUserDetail tickets(List<AdminUserTicketSummary> tickets);

  AdminUserDetail abuseEvents(List<AdminUserAbuseSummary> abuseEvents);

  AdminUserDetail payments(List<AdminUserPayment>? payments);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserDetail call({
    AdminUser user,
    String? displayName,
    AdminUserDetailOnline? online,
    AdminUserDetailUsage usage,
    List<AdminUserWorkspaceSummary> workspaces,
    List<AdminUserCompSummary> comps,
    List<AdminUserResetSummary> recentResets,
    List<AdminUserDeviceSummary> devices,
    AdminUserJourneySummary? journey,
    List<AdminUserTicketSummary> tickets,
    List<AdminUserAbuseSummary> abuseEvents,
    List<AdminUserPayment>? payments,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserDetail.copyWith(...)` or call `instanceOfAdminUserDetail.copyWith.fieldName(value)` for a single field.
class _$AdminUserDetailCWProxyImpl implements _$AdminUserDetailCWProxy {
  const _$AdminUserDetailCWProxyImpl(this._value);

  final AdminUserDetail _value;

  @override
  AdminUserDetail user(AdminUser user) => call(user: user);

  @override
  AdminUserDetail displayName(String? displayName) =>
      call(displayName: displayName);

  @override
  AdminUserDetail online(AdminUserDetailOnline? online) => call(online: online);

  @override
  AdminUserDetail usage(AdminUserDetailUsage usage) => call(usage: usage);

  @override
  AdminUserDetail workspaces(List<AdminUserWorkspaceSummary> workspaces) =>
      call(workspaces: workspaces);

  @override
  AdminUserDetail comps(List<AdminUserCompSummary> comps) => call(comps: comps);

  @override
  AdminUserDetail recentResets(List<AdminUserResetSummary> recentResets) =>
      call(recentResets: recentResets);

  @override
  AdminUserDetail devices(List<AdminUserDeviceSummary> devices) =>
      call(devices: devices);

  @override
  AdminUserDetail journey(AdminUserJourneySummary? journey) =>
      call(journey: journey);

  @override
  AdminUserDetail tickets(List<AdminUserTicketSummary> tickets) =>
      call(tickets: tickets);

  @override
  AdminUserDetail abuseEvents(List<AdminUserAbuseSummary> abuseEvents) =>
      call(abuseEvents: abuseEvents);

  @override
  AdminUserDetail payments(List<AdminUserPayment>? payments) =>
      call(payments: payments);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserDetail(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserDetail(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserDetail call({
    Object? user = const $CopyWithPlaceholder(),
    Object? displayName = const $CopyWithPlaceholder(),
    Object? online = const $CopyWithPlaceholder(),
    Object? usage = const $CopyWithPlaceholder(),
    Object? workspaces = const $CopyWithPlaceholder(),
    Object? comps = const $CopyWithPlaceholder(),
    Object? recentResets = const $CopyWithPlaceholder(),
    Object? devices = const $CopyWithPlaceholder(),
    Object? journey = const $CopyWithPlaceholder(),
    Object? tickets = const $CopyWithPlaceholder(),
    Object? abuseEvents = const $CopyWithPlaceholder(),
    Object? payments = const $CopyWithPlaceholder(),
  }) {
    return AdminUserDetail(
      user: user == const $CopyWithPlaceholder() || user == null
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as AdminUser,
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String?,
      online: online == const $CopyWithPlaceholder()
          ? _value.online
          // ignore: cast_nullable_to_non_nullable
          : online as AdminUserDetailOnline?,
      usage: usage == const $CopyWithPlaceholder() || usage == null
          ? _value.usage
          // ignore: cast_nullable_to_non_nullable
          : usage as AdminUserDetailUsage,
      workspaces:
          workspaces == const $CopyWithPlaceholder() || workspaces == null
          ? _value.workspaces
          // ignore: cast_nullable_to_non_nullable
          : workspaces as List<AdminUserWorkspaceSummary>,
      comps: comps == const $CopyWithPlaceholder() || comps == null
          ? _value.comps
          // ignore: cast_nullable_to_non_nullable
          : comps as List<AdminUserCompSummary>,
      recentResets:
          recentResets == const $CopyWithPlaceholder() || recentResets == null
          ? _value.recentResets
          // ignore: cast_nullable_to_non_nullable
          : recentResets as List<AdminUserResetSummary>,
      devices: devices == const $CopyWithPlaceholder() || devices == null
          ? _value.devices
          // ignore: cast_nullable_to_non_nullable
          : devices as List<AdminUserDeviceSummary>,
      journey: journey == const $CopyWithPlaceholder()
          ? _value.journey
          // ignore: cast_nullable_to_non_nullable
          : journey as AdminUserJourneySummary?,
      tickets: tickets == const $CopyWithPlaceholder() || tickets == null
          ? _value.tickets
          // ignore: cast_nullable_to_non_nullable
          : tickets as List<AdminUserTicketSummary>,
      abuseEvents:
          abuseEvents == const $CopyWithPlaceholder() || abuseEvents == null
          ? _value.abuseEvents
          // ignore: cast_nullable_to_non_nullable
          : abuseEvents as List<AdminUserAbuseSummary>,
      payments: payments == const $CopyWithPlaceholder()
          ? _value.payments
          // ignore: cast_nullable_to_non_nullable
          : payments as List<AdminUserPayment>?,
    );
  }
}

extension $AdminUserDetailCopyWith on AdminUserDetail {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserDetail.copyWith(...)` or `instanceOfAdminUserDetail.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserDetailCWProxy get copyWith => _$AdminUserDetailCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserDetail _$AdminUserDetailFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminUserDetail',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'user',
        'display_name',
        'online',
        'usage',
        'workspaces',
        'comps',
        'recent_resets',
        'devices',
        'journey',
        'tickets',
        'abuse_events',
      ],
    );
    final val = AdminUserDetail(
      user: $checkedConvert(
        'user',
        (v) => AdminUser.fromJson(v as Map<String, dynamic>),
      ),
      displayName: $checkedConvert('display_name', (v) => v as String?),
      online: $checkedConvert(
        'online',
        (v) => v == null
            ? null
            : AdminUserDetailOnline.fromJson(v as Map<String, dynamic>),
      ),
      usage: $checkedConvert(
        'usage',
        (v) => AdminUserDetailUsage.fromJson(v as Map<String, dynamic>),
      ),
      workspaces: $checkedConvert(
        'workspaces',
        (v) => (v as List<dynamic>)
            .map(
              (e) =>
                  AdminUserWorkspaceSummary.fromJson(e as Map<String, dynamic>),
            )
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
      recentResets: $checkedConvert(
        'recent_resets',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminUserResetSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      devices: $checkedConvert(
        'devices',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminUserDeviceSummary.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      journey: $checkedConvert(
        'journey',
        (v) => v == null
            ? null
            : AdminUserJourneySummary.fromJson(v as Map<String, dynamic>),
      ),
      tickets: $checkedConvert(
        'tickets',
        (v) => (v as List<dynamic>)
            .map(
              (e) => AdminUserTicketSummary.fromJson(e as Map<String, dynamic>),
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
      payments: $checkedConvert(
        'payments',
        (v) => (v as List<dynamic>?)
            ?.map((e) => AdminUserPayment.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'displayName': 'display_name',
    'recentResets': 'recent_resets',
    'abuseEvents': 'abuse_events',
  },
);

Map<String, dynamic> _$AdminUserDetailToJson(AdminUserDetail instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'display_name': instance.displayName,
      'online': instance.online?.toJson(),
      'usage': instance.usage.toJson(),
      'workspaces': instance.workspaces.map((e) => e.toJson()).toList(),
      'comps': instance.comps.map((e) => e.toJson()).toList(),
      'recent_resets': instance.recentResets.map((e) => e.toJson()).toList(),
      'devices': instance.devices.map((e) => e.toJson()).toList(),
      'journey': instance.journey?.toJson(),
      'tickets': instance.tickets.map((e) => e.toJson()).toList(),
      'abuse_events': instance.abuseEvents.map((e) => e.toJson()).toList(),
      'payments': ?instance.payments?.map((e) => e.toJson()).toList(),
    };
