// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_org_mail_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminOrgMailSummaryCWProxy {
  AdminOrgMailSummary id(String id);

  AdminOrgMailSummary address(String address);

  AdminOrgMailSummary status(String status);

  AdminOrgMailSummary autoPaused(bool autoPaused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgMailSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgMailSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminOrgMailSummary call({
    String id,
    String address,
    String status,
    bool autoPaused,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminOrgMailSummary.copyWith(...)` or call `instanceOfAdminOrgMailSummary.copyWith.fieldName(value)` for a single field.
class _$AdminOrgMailSummaryCWProxyImpl implements _$AdminOrgMailSummaryCWProxy {
  const _$AdminOrgMailSummaryCWProxyImpl(this._value);

  final AdminOrgMailSummary _value;

  @override
  AdminOrgMailSummary id(String id) => call(id: id);

  @override
  AdminOrgMailSummary address(String address) => call(address: address);

  @override
  AdminOrgMailSummary status(String status) => call(status: status);

  @override
  AdminOrgMailSummary autoPaused(bool autoPaused) =>
      call(autoPaused: autoPaused);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminOrgMailSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminOrgMailSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminOrgMailSummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? autoPaused = const $CopyWithPlaceholder(),
  }) {
    return AdminOrgMailSummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      address: address == const $CopyWithPlaceholder() || address == null
          ? _value.address
          // ignore: cast_nullable_to_non_nullable
          : address as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String,
      autoPaused:
          autoPaused == const $CopyWithPlaceholder() || autoPaused == null
          ? _value.autoPaused
          // ignore: cast_nullable_to_non_nullable
          : autoPaused as bool,
    );
  }
}

extension $AdminOrgMailSummaryCopyWith on AdminOrgMailSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminOrgMailSummary.copyWith(...)` or `instanceOfAdminOrgMailSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminOrgMailSummaryCWProxy get copyWith =>
      _$AdminOrgMailSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminOrgMailSummary _$AdminOrgMailSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminOrgMailSummary', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'address', 'status', 'auto_paused'],
      );
      final val = AdminOrgMailSummary(
        id: $checkedConvert('id', (v) => v as String),
        address: $checkedConvert('address', (v) => v as String),
        status: $checkedConvert('status', (v) => v as String),
        autoPaused: $checkedConvert('auto_paused', (v) => v as bool),
      );
      return val;
    }, fieldKeyMap: const {'autoPaused': 'auto_paused'});

Map<String, dynamic> _$AdminOrgMailSummaryToJson(
  AdminOrgMailSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'address': instance.address,
  'status': instance.status,
  'auto_paused': instance.autoPaused,
};
