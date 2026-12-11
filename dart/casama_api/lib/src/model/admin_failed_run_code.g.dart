// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_failed_run_code.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminFailedRunCodeCWProxy {
  AdminFailedRunCode code(String code);

  AdminFailedRunCode runs(int runs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRunCode(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRunCode(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminFailedRunCode call({String code, int runs});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminFailedRunCode.copyWith(...)` or call `instanceOfAdminFailedRunCode.copyWith.fieldName(value)` for a single field.
class _$AdminFailedRunCodeCWProxyImpl implements _$AdminFailedRunCodeCWProxy {
  const _$AdminFailedRunCodeCWProxyImpl(this._value);

  final AdminFailedRunCode _value;

  @override
  AdminFailedRunCode code(String code) => call(code: code);

  @override
  AdminFailedRunCode runs(int runs) => call(runs: runs);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRunCode(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRunCode(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminFailedRunCode call({
    Object? code = const $CopyWithPlaceholder(),
    Object? runs = const $CopyWithPlaceholder(),
  }) {
    return AdminFailedRunCode(
      code: code == const $CopyWithPlaceholder() || code == null
          ? _value.code
          // ignore: cast_nullable_to_non_nullable
          : code as String,
      runs: runs == const $CopyWithPlaceholder() || runs == null
          ? _value.runs
          // ignore: cast_nullable_to_non_nullable
          : runs as int,
    );
  }
}

extension $AdminFailedRunCodeCopyWith on AdminFailedRunCode {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminFailedRunCode.copyWith(...)` or `instanceOfAdminFailedRunCode.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminFailedRunCodeCWProxy get copyWith =>
      _$AdminFailedRunCodeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminFailedRunCode _$AdminFailedRunCodeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminFailedRunCode', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['code', 'runs']);
      final val = AdminFailedRunCode(
        code: $checkedConvert('code', (v) => v as String),
        runs: $checkedConvert('runs', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$AdminFailedRunCodeToJson(AdminFailedRunCode instance) =>
    <String, dynamic>{'code': instance.code, 'runs': instance.runs};
