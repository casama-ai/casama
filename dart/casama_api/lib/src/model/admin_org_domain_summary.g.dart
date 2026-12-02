// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_domain_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgDomainSummaryCWProxy {
  AdminOrgDomainSummary id(String id);

  AdminOrgDomainSummary name(String name);

  AdminOrgDomainSummary status(String status);

  AdminOrgDomainSummary suspended(bool suspended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDomainSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDomainSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgDomainSummary call({
    String id,
    String name,
    String status,
    bool suspended,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgDomainSummary.copyWith(...)` or call `instanceOfAdminOrgDomainSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgDomainSummaryCWProxyImpl
    implements _$AdminOrgDomainSummaryCWProxy {
  const _$AdminOrgDomainSummaryCWProxyImpl(this._value);

  final AdminOrgDomainSummary _value;

  @override
  AdminOrgDomainSummary id(String id) => call(id: id);

  @override
  AdminOrgDomainSummary name(String name) => call(name: name);

  @override
  AdminOrgDomainSummary status(String status) => call(status: status);

  @override
  AdminOrgDomainSummary suspended(bool suspended) => call(suspended: suspended);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgDomainSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgDomainSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgDomainSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? suspended = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgDomainSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String,
      suspended: suspended == const $CopyWithPlaceholder() || suspended == null
          ? _value.suspended
          // ignore: cast_nullable_to_non_nullable
          : suspended as bool,
    );
  }
}

extension $AdminOrgDomainSummaryCopyWith on AdminOrgDomainSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgDomainSummary.copyWith(...)` or `instanceOfAdminOrgDomainSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgDomainSummaryCWProxy get copyWith =>
      _$AdminOrgDomainSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgDomainSummary _$AdminOrgDomainSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminOrgDomainSummary', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'name', 'status', 'suspended']);
  final val = AdminOrgDomainSummary(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    status: $checkedConvert('status', (v) => v as String),
    suspended: $checkedConvert('suspended', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$AdminOrgDomainSummaryToJson(
  AdminOrgDomainSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': instance.status,
  'suspended': instance.suspended,
};
