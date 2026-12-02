// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_client_tuning.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminClientTuningCWProxy {
  AdminClientTuning config(Map<String, Object?> config);

  AdminClientTuning builtIn(Map<String, int> builtIn);

  AdminClientTuning inUse(Map<String, int> inUse);

  AdminClientTuning ranges(Map<String, List<int>> ranges);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminClientTuning(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminClientTuning(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminClientTuning call({
    Map<String, Object?> config,
    Map<String, int> builtIn,
    Map<String, int> inUse,
    Map<String, List<int>> ranges,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminClientTuning.copyWith(...)` or call `instanceOfAdminClientTuning.copyWith.fieldName(value)` for a single field.
class _$AdminClientTuningCWProxyImpl implements _$AdminClientTuningCWProxy {
  const _$AdminClientTuningCWProxyImpl(this._value);

  final AdminClientTuning _value;

  @override
  AdminClientTuning config(Map<String, Object?> config) => call(config: config);

  @override
  AdminClientTuning builtIn(Map<String, int> builtIn) => call(builtIn: builtIn);

  @override
  AdminClientTuning inUse(Map<String, int> inUse) => call(inUse: inUse);

  @override
  AdminClientTuning ranges(Map<String, List<int>> ranges) =>
      call(ranges: ranges);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminClientTuning(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminClientTuning(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminClientTuning call({
    Object? config = const $CopyWithPlaceholder(),
    Object? builtIn = const $CopyWithPlaceholder(),
    Object? inUse = const $CopyWithPlaceholder(),
    Object? ranges = const $CopyWithPlaceholder(),
  }) {
    return AdminClientTuning(
      config: config == const $CopyWithPlaceholder() || config == null
          ? _value.config
          // ignore: cast_nullable_to_non_nullable
          : config as Map<String, Object?>,
      builtIn: builtIn == const $CopyWithPlaceholder() || builtIn == null
          ? _value.builtIn
          // ignore: cast_nullable_to_non_nullable
          : builtIn as Map<String, int>,
      inUse: inUse == const $CopyWithPlaceholder() || inUse == null
          ? _value.inUse
          // ignore: cast_nullable_to_non_nullable
          : inUse as Map<String, int>,
      ranges: ranges == const $CopyWithPlaceholder() || ranges == null
          ? _value.ranges
          // ignore: cast_nullable_to_non_nullable
          : ranges as Map<String, List<int>>,
    );
  }
}

extension $AdminClientTuningCopyWith on AdminClientTuning {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminClientTuning.copyWith(...)` or `instanceOfAdminClientTuning.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminClientTuningCWProxy get copyWith =>
      _$AdminClientTuningCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminClientTuning _$AdminClientTuningFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminClientTuning', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['config', 'built_in', 'in_use', 'ranges'],
      );
      final val = AdminClientTuning(
        config: $checkedConvert('config', (v) => v as Map<String, dynamic>),
        builtIn: $checkedConvert(
          'built_in',
          (v) => Map<String, int>.from(v as Map),
        ),
        inUse: $checkedConvert(
          'in_use',
          (v) => Map<String, int>.from(v as Map),
        ),
        ranges: $checkedConvert(
          'ranges',
          (v) => (v as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              k,
              (e as List<dynamic>).map((e) => (e as num).toInt()).toList(),
            ),
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'builtIn': 'built_in', 'inUse': 'in_use'});

Map<String, dynamic> _$AdminClientTuningToJson(AdminClientTuning instance) =>
    <String, dynamic>{
      'config': instance.config,
      'built_in': instance.builtIn,
      'in_use': instance.inUse,
      'ranges': instance.ranges,
    };
