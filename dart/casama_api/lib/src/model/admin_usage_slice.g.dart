// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_usage_slice.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUsageSliceCWProxy {
  AdminUsageSlice key(String key);

  AdminUsageSlice costUsd(num costUsd);

  AdminUsageSlice calls(int calls);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUsageSlice(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUsageSlice(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUsageSlice call({String key, num costUsd, int calls});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUsageSlice.copyWith(...)` or call `instanceOfAdminUsageSlice.copyWith.fieldName(value)` for a single field.
class _$AdminUsageSliceCWProxyImpl implements _$AdminUsageSliceCWProxy {
  const _$AdminUsageSliceCWProxyImpl(this._value);

  final AdminUsageSlice _value;

  @override
  AdminUsageSlice key(String key) => call(key: key);

  @override
  AdminUsageSlice costUsd(num costUsd) => call(costUsd: costUsd);

  @override
  AdminUsageSlice calls(int calls) => call(calls: calls);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUsageSlice(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUsageSlice(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUsageSlice call({
    Object? key = const $CopyWithPlaceholder(),
    Object? costUsd = const $CopyWithPlaceholder(),
    Object? calls = const $CopyWithPlaceholder(),
  }) {
    return AdminUsageSlice(
      key: key == const $CopyWithPlaceholder() || key == null
          ? _value.key
          // ignore: cast_nullable_to_non_nullable
          : key as String,
      costUsd: costUsd == const $CopyWithPlaceholder() || costUsd == null
          ? _value.costUsd
          // ignore: cast_nullable_to_non_nullable
          : costUsd as num,
      calls: calls == const $CopyWithPlaceholder() || calls == null
          ? _value.calls
          // ignore: cast_nullable_to_non_nullable
          : calls as int,
    );
  }
}

extension $AdminUsageSliceCopyWith on AdminUsageSlice {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUsageSlice.copyWith(...)` or `instanceOfAdminUsageSlice.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUsageSliceCWProxy get copyWith => _$AdminUsageSliceCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUsageSlice _$AdminUsageSliceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUsageSlice', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['key', 'cost_usd', 'calls']);
      final val = AdminUsageSlice(
        key: $checkedConvert('key', (v) => v as String),
        costUsd: $checkedConvert('cost_usd', (v) => v as num),
        calls: $checkedConvert('calls', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'costUsd': 'cost_usd'});

Map<String, dynamic> _$AdminUsageSliceToJson(AdminUsageSlice instance) =>
    <String, dynamic>{
      'key': instance.key,
      'cost_usd': instance.costUsd,
      'calls': instance.calls,
    };
