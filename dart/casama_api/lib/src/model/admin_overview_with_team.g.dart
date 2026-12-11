// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_overview_with_team.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOverviewWithTeamCWProxy {
  AdminOverviewWithTeam users(int users);

  AdminOverviewWithTeam orgs(int orgs);

  AdminOverviewWithTeam bots(int bots);

  AdminOverviewWithTeam runs24h(int runs24h);

  AdminOverviewWithTeam failedRuns24h(int failedRuns24h);

  AdminOverviewWithTeam cost24hUsd(num cost24hUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOverviewWithTeam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOverviewWithTeam(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOverviewWithTeam call({
    int users,
    int orgs,
    int bots,
    int runs24h,
    int failedRuns24h,
    num cost24hUsd,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOverviewWithTeam.copyWith(...)` or call `instanceOfAdminOverviewWithTeam.copyWith.fieldName(value)` for a single field.
class _$AdminOverviewWithTeamCWProxyImpl
    implements _$AdminOverviewWithTeamCWProxy {
  const _$AdminOverviewWithTeamCWProxyImpl(this._value);

  final AdminOverviewWithTeam _value;

  @override
  AdminOverviewWithTeam users(int users) => call(users: users);

  @override
  AdminOverviewWithTeam orgs(int orgs) => call(orgs: orgs);

  @override
  AdminOverviewWithTeam bots(int bots) => call(bots: bots);

  @override
  AdminOverviewWithTeam runs24h(int runs24h) => call(runs24h: runs24h);

  @override
  AdminOverviewWithTeam failedRuns24h(int failedRuns24h) =>
      call(failedRuns24h: failedRuns24h);

  @override
  AdminOverviewWithTeam cost24hUsd(num cost24hUsd) =>
      call(cost24hUsd: cost24hUsd);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOverviewWithTeam(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOverviewWithTeam(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOverviewWithTeam call({
    Object? users = const $CopyWithPlaceholder(),
    Object? orgs = const $CopyWithPlaceholder(),
    Object? bots = const $CopyWithPlaceholder(),
    Object? runs24h = const $CopyWithPlaceholder(),
    Object? failedRuns24h = const $CopyWithPlaceholder(),
    Object? cost24hUsd = const $CopyWithPlaceholder(),
  }) {
    return AdminOverviewWithTeam(
      users: users == const $CopyWithPlaceholder() || users == null
          ? _value.users
          // ignore: cast_nullable_to_non_nullable
          : users as int,
      orgs: orgs == const $CopyWithPlaceholder() || orgs == null
          ? _value.orgs
          // ignore: cast_nullable_to_non_nullable
          : orgs as int,
      bots: bots == const $CopyWithPlaceholder() || bots == null
          ? _value.bots
          // ignore: cast_nullable_to_non_nullable
          : bots as int,
      runs24h: runs24h == const $CopyWithPlaceholder() || runs24h == null
          ? _value.runs24h
          // ignore: cast_nullable_to_non_nullable
          : runs24h as int,
      failedRuns24h:
          failedRuns24h == const $CopyWithPlaceholder() || failedRuns24h == null
          ? _value.failedRuns24h
          // ignore: cast_nullable_to_non_nullable
          : failedRuns24h as int,
      cost24hUsd:
          cost24hUsd == const $CopyWithPlaceholder() || cost24hUsd == null
          ? _value.cost24hUsd
          // ignore: cast_nullable_to_non_nullable
          : cost24hUsd as num,
    );
  }
}

extension $AdminOverviewWithTeamCopyWith on AdminOverviewWithTeam {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOverviewWithTeam.copyWith(...)` or `instanceOfAdminOverviewWithTeam.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOverviewWithTeamCWProxy get copyWith =>
      _$AdminOverviewWithTeamCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOverviewWithTeam _$AdminOverviewWithTeamFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOverviewWithTeam',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'users',
        'orgs',
        'bots',
        'runs_24h',
        'failed_runs_24h',
        'cost_24h_usd',
      ],
    );
    final val = AdminOverviewWithTeam(
      users: $checkedConvert('users', (v) => (v as num).toInt()),
      orgs: $checkedConvert('orgs', (v) => (v as num).toInt()),
      bots: $checkedConvert('bots', (v) => (v as num).toInt()),
      runs24h: $checkedConvert('runs_24h', (v) => (v as num).toInt()),
      failedRuns24h: $checkedConvert(
        'failed_runs_24h',
        (v) => (v as num).toInt(),
      ),
      cost24hUsd: $checkedConvert('cost_24h_usd', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'runs24h': 'runs_24h',
    'failedRuns24h': 'failed_runs_24h',
    'cost24hUsd': 'cost_24h_usd',
  },
);

Map<String, dynamic> _$AdminOverviewWithTeamToJson(
  AdminOverviewWithTeam instance,
) => <String, dynamic>{
  'users': instance.users,
  'orgs': instance.orgs,
  'bots': instance.bots,
  'runs_24h': instance.runs24h,
  'failed_runs_24h': instance.failedRuns24h,
  'cost_24h_usd': instance.cost24hUsd,
};
