// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_bot_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgBotSummaryCWProxy {
  AdminOrgBotSummary id(String id);

  AdminOrgBotSummary name(String name);

  AdminOrgBotSummary createdAt(DateTime createdAt);

  AdminOrgBotSummary runs30d(int? runs30d);

  AdminOrgBotSummary failedRuns30d(int? failedRuns30d);

  AdminOrgBotSummary messages30d(int? messages30d);

  AdminOrgBotSummary lastRunAt(DateTime? lastRunAt);

  AdminOrgBotSummary model(String? model);

  AdminOrgBotSummary channels(List<String>? channels);

  AdminOrgBotSummary archived(bool? archived);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgBotSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgBotSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgBotSummary call({
    String id,
    String name,
    DateTime createdAt,
    int? runs30d,
    int? failedRuns30d,
    int? messages30d,
    DateTime? lastRunAt,
    String? model,
    List<String>? channels,
    bool? archived,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgBotSummary.copyWith(...)` or call `instanceOfAdminOrgBotSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgBotSummaryCWProxyImpl implements _$AdminOrgBotSummaryCWProxy {
  const _$AdminOrgBotSummaryCWProxyImpl(this._value);

  final AdminOrgBotSummary _value;

  @override
  AdminOrgBotSummary id(String id) => call(id: id);

  @override
  AdminOrgBotSummary name(String name) => call(name: name);

  @override
  AdminOrgBotSummary createdAt(DateTime createdAt) =>
      call(createdAt: createdAt);

  @override
  AdminOrgBotSummary runs30d(int? runs30d) => call(runs30d: runs30d);

  @override
  AdminOrgBotSummary failedRuns30d(int? failedRuns30d) =>
      call(failedRuns30d: failedRuns30d);

  @override
  AdminOrgBotSummary messages30d(int? messages30d) =>
      call(messages30d: messages30d);

  @override
  AdminOrgBotSummary lastRunAt(DateTime? lastRunAt) =>
      call(lastRunAt: lastRunAt);

  @override
  AdminOrgBotSummary model(String? model) => call(model: model);

  @override
  AdminOrgBotSummary channels(List<String>? channels) =>
      call(channels: channels);

  @override
  AdminOrgBotSummary archived(bool? archived) => call(archived: archived);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgBotSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgBotSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgBotSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? runs30d = const $CopyWithPlaceholder(),
    Object? failedRuns30d = const $CopyWithPlaceholder(),
    Object? messages30d = const $CopyWithPlaceholder(),
    Object? lastRunAt = const $CopyWithPlaceholder(),
    Object? model = const $CopyWithPlaceholder(),
    Object? channels = const $CopyWithPlaceholder(),
    Object? archived = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgBotSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      runs30d: runs30d == const $CopyWithPlaceholder()
          ? _value.runs30d
          // ignore: cast_nullable_to_non_nullable
          : runs30d as int?,
      failedRuns30d: failedRuns30d == const $CopyWithPlaceholder()
          ? _value.failedRuns30d
          // ignore: cast_nullable_to_non_nullable
          : failedRuns30d as int?,
      messages30d: messages30d == const $CopyWithPlaceholder()
          ? _value.messages30d
          // ignore: cast_nullable_to_non_nullable
          : messages30d as int?,
      lastRunAt: lastRunAt == const $CopyWithPlaceholder()
          ? _value.lastRunAt
          // ignore: cast_nullable_to_non_nullable
          : lastRunAt as DateTime?,
      model: model == const $CopyWithPlaceholder()
          ? _value.model
          // ignore: cast_nullable_to_non_nullable
          : model as String?,
      channels: channels == const $CopyWithPlaceholder()
          ? _value.channels
          // ignore: cast_nullable_to_non_nullable
          : channels as List<String>?,
      archived: archived == const $CopyWithPlaceholder()
          ? _value.archived
          // ignore: cast_nullable_to_non_nullable
          : archived as bool?,
    );
  }
}

extension $AdminOrgBotSummaryCopyWith on AdminOrgBotSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgBotSummary.copyWith(...)` or `instanceOfAdminOrgBotSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgBotSummaryCWProxy get copyWith =>
      _$AdminOrgBotSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgBotSummary _$AdminOrgBotSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminOrgBotSummary',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['id', 'name', 'created_at']);
        final val = AdminOrgBotSummary(
          id: $checkedConvert('id', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
          runs30d: $checkedConvert('runs_30d', (v) => (v as num?)?.toInt()),
          failedRuns30d: $checkedConvert(
            'failed_runs_30d',
            (v) => (v as num?)?.toInt(),
          ),
          messages30d: $checkedConvert(
            'messages_30d',
            (v) => (v as num?)?.toInt(),
          ),
          lastRunAt: $checkedConvert(
            'last_run_at',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          model: $checkedConvert('model', (v) => v as String?),
          channels: $checkedConvert(
            'channels',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          archived: $checkedConvert('archived', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'createdAt': 'created_at',
        'runs30d': 'runs_30d',
        'failedRuns30d': 'failed_runs_30d',
        'messages30d': 'messages_30d',
        'lastRunAt': 'last_run_at',
      },
    );

Map<String, dynamic> _$AdminOrgBotSummaryToJson(AdminOrgBotSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
      'runs_30d': ?instance.runs30d,
      'failed_runs_30d': ?instance.failedRuns30d,
      'messages_30d': ?instance.messages30d,
      'last_run_at': ?instance.lastRunAt?.toIso8601String(),
      'model': ?instance.model,
      'channels': ?instance.channels,
      'archived': ?instance.archived,
    };
