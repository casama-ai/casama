// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_daily_runs.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgDailyRunsCWProxy {
  AdminOrgDailyRuns date(String date);

  AdminOrgDailyRuns runs(int runs);

  AdminOrgDailyRuns failed(int failed);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDailyRuns(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDailyRuns(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgDailyRuns call({String date, int runs, int failed});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgDailyRuns.copyWith(...)` or call `instanceOfAdminOrgDailyRuns.copyWith.fieldName(value)` for a single field.
class _$AdminOrgDailyRunsCWProxyImpl implements _$AdminOrgDailyRunsCWProxy {
  const _$AdminOrgDailyRunsCWProxyImpl(this._value);

  final AdminOrgDailyRuns _value;

  @override
  AdminOrgDailyRuns date(String date) => call(date: date);

  @override
  AdminOrgDailyRuns runs(int runs) => call(runs: runs);

  @override
  AdminOrgDailyRuns failed(int failed) => call(failed: failed);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDailyRuns(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDailyRuns(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgDailyRuns call({
    Object? date = const $CopyWithPlaceholder(),
    Object? runs = const $CopyWithPlaceholder(),
    Object? failed = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgDailyRuns(
      date: date == const $CopyWithPlaceholder() || date == null
          ? _value.date
          // ignore: cast_nullable_to_non_nullable
          : date as String,
      runs: runs == const $CopyWithPlaceholder() || runs == null
          ? _value.runs
          // ignore: cast_nullable_to_non_nullable
          : runs as int,
      failed: failed == const $CopyWithPlaceholder() || failed == null
          ? _value.failed
          // ignore: cast_nullable_to_non_nullable
          : failed as int,
    );
  }
}

extension $AdminOrgDailyRunsCopyWith on AdminOrgDailyRuns {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgDailyRuns.copyWith(...)` or `instanceOfAdminOrgDailyRuns.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgDailyRunsCWProxy get copyWith =>
      _$AdminOrgDailyRunsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgDailyRuns _$AdminOrgDailyRunsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminOrgDailyRuns', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['date', 'runs', 'failed']);
      final val = AdminOrgDailyRuns(
        date: $checkedConvert('date', (v) => v as String),
        runs: $checkedConvert('runs', (v) => (v as num).toInt()),
        failed: $checkedConvert('failed', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminOrgDailyRunsToJson(AdminOrgDailyRuns instance) =>
    <String, dynamic>{
      'date': instance.date,
      'runs': instance.runs,
      'failed': instance.failed,
    };
