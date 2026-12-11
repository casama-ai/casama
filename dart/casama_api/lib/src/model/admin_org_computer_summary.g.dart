// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_computer_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgComputerSummaryCWProxy {
  AdminOrgComputerSummary id(String id);

  AdminOrgComputerSummary name(String name);

  AdminOrgComputerSummary kind(String kind);

  AdminOrgComputerSummary state(String state);

  AdminOrgComputerSummary lastActiveAt(DateTime? lastActiveAt);

  AdminOrgComputerSummary hours30d(num hours30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgComputerSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgComputerSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgComputerSummary call({
    String id,
    String name,
    String kind,
    String state,
    DateTime? lastActiveAt,
    num hours30d,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgComputerSummary.copyWith(...)` or call `instanceOfAdminOrgComputerSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgComputerSummaryCWProxyImpl
    implements _$AdminOrgComputerSummaryCWProxy {
  const _$AdminOrgComputerSummaryCWProxyImpl(this._value);

  final AdminOrgComputerSummary _value;

  @override
  AdminOrgComputerSummary id(String id) => call(id: id);

  @override
  AdminOrgComputerSummary name(String name) => call(name: name);

  @override
  AdminOrgComputerSummary kind(String kind) => call(kind: kind);

  @override
  AdminOrgComputerSummary state(String state) => call(state: state);

  @override
  AdminOrgComputerSummary lastActiveAt(DateTime? lastActiveAt) =>
      call(lastActiveAt: lastActiveAt);

  @override
  AdminOrgComputerSummary hours30d(num hours30d) => call(hours30d: hours30d);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgComputerSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgComputerSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgComputerSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? state = const $CopyWithPlaceholder(),
    Object? lastActiveAt = const $CopyWithPlaceholder(),
    Object? hours30d = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgComputerSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as String,
      state: state == const $CopyWithPlaceholder() || state == null
          ? _value.state
          // ignore: cast_nullable_to_non_nullable
          : state as String,
      lastActiveAt: lastActiveAt == const $CopyWithPlaceholder()
          ? _value.lastActiveAt
          // ignore: cast_nullable_to_non_nullable
          : lastActiveAt as DateTime?,
      hours30d: hours30d == const $CopyWithPlaceholder() || hours30d == null
          ? _value.hours30d
          // ignore: cast_nullable_to_non_nullable
          : hours30d as num,
    );
  }
}

extension $AdminOrgComputerSummaryCopyWith on AdminOrgComputerSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgComputerSummary.copyWith(...)` or `instanceOfAdminOrgComputerSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgComputerSummaryCWProxy get copyWith =>
      _$AdminOrgComputerSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgComputerSummary _$AdminOrgComputerSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AdminOrgComputerSummary',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'name',
        'kind',
        'state',
        'last_active_at',
        'hours_30d',
      ],
    );
    final val = AdminOrgComputerSummary(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert('name', (v) => v as String),
      kind: $checkedConvert('kind', (v) => v as String),
      state: $checkedConvert('state', (v) => v as String),
      lastActiveAt: $checkedConvert(
        'last_active_at',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      hours30d: $checkedConvert('hours_30d', (v) => v as num),
    );
    return val;
  },
  fieldKeyMap: const {
    'lastActiveAt': 'last_active_at',
    'hours30d': 'hours_30d',
  },
);

Map<String, dynamic> _$AdminOrgComputerSummaryToJson(
  AdminOrgComputerSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kind': instance.kind,
  'state': instance.state,
  'last_active_at': instance.lastActiveAt?.toIso8601String(),
  'hours_30d': instance.hours30d,
};
