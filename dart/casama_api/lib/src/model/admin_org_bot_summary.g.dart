// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_bot_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgBotSummaryCWProxy {
  AdminOrgBotSummary id(String id);

  AdminOrgBotSummary name(String name);

  AdminOrgBotSummary createdAt(DateTime createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgBotSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgBotSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgBotSummary call({String id, String name, DateTime createdAt});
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
    $checkedCreate('AdminOrgBotSummary', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'name', 'created_at']);
      final val = AdminOrgBotSummary(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert('name', (v) => v as String),
        createdAt: $checkedConvert(
          'created_at',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'createdAt': 'created_at'});

Map<String, dynamic> _$AdminOrgBotSummaryToJson(AdminOrgBotSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
    };
