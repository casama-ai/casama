// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_computer_sleep.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminComputerSleepCWProxy {
  AdminComputerSleep config(Map<String, Object?> config);

  AdminComputerSleep builtIn(Map<String, Object?> builtIn);

  AdminComputerSleep inUse(Map<String, Object?> inUse);

  AdminComputerSleep ranges(Map<String, List<int>> ranges);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminComputerSleep(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminComputerSleep(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminComputerSleep call({
    Map<String, Object?> config,
    Map<String, Object?> builtIn,
    Map<String, Object?> inUse,
    Map<String, List<int>> ranges,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminComputerSleep.copyWith(...)` or call `instanceOfAdminComputerSleep.copyWith.fieldName(value)` for a single field.
class _$AdminComputerSleepCWProxyImpl implements _$AdminComputerSleepCWProxy {
  const _$AdminComputerSleepCWProxyImpl(this._value);

  final AdminComputerSleep _value;

  @override
  AdminComputerSleep config(Map<String, Object?> config) =>
      call(config: config);

  @override
  AdminComputerSleep builtIn(Map<String, Object?> builtIn) =>
      call(builtIn: builtIn);

  @override
  AdminComputerSleep inUse(Map<String, Object?> inUse) => call(inUse: inUse);

  @override
  AdminComputerSleep ranges(Map<String, List<int>> ranges) =>
      call(ranges: ranges);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminComputerSleep(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminComputerSleep(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminComputerSleep call({
    Object? config = const $CopyWithPlaceholder(),
    Object? builtIn = const $CopyWithPlaceholder(),
    Object? inUse = const $CopyWithPlaceholder(),
    Object? ranges = const $CopyWithPlaceholder(),
  }) {
    return AdminComputerSleep(
      config: config == const $CopyWithPlaceholder() || config == null
          ? _value.config
          // ignore: cast_nullable_to_non_nullable
          : config as Map<String, Object?>,
      builtIn: builtIn == const $CopyWithPlaceholder() || builtIn == null
          ? _value.builtIn
          // ignore: cast_nullable_to_non_nullable
          : builtIn as Map<String, Object?>,
      inUse: inUse == const $CopyWithPlaceholder() || inUse == null
          ? _value.inUse
          // ignore: cast_nullable_to_non_nullable
          : inUse as Map<String, Object?>,
      ranges: ranges == const $CopyWithPlaceholder() || ranges == null
          ? _value.ranges
          // ignore: cast_nullable_to_non_nullable
          : ranges as Map<String, List<int>>,
    );
  }
}

extension $AdminComputerSleepCopyWith on AdminComputerSleep {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminComputerSleep.copyWith(...)` or `instanceOfAdminComputerSleep.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminComputerSleepCWProxy get copyWith =>
      _$AdminComputerSleepCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminComputerSleep _$AdminComputerSleepFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminComputerSleep', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['config', 'built_in', 'in_use', 'ranges'],
      );
      final val = AdminComputerSleep(
        config: $checkedConvert('config', (v) => v as Map<String, dynamic>),
        builtIn: $checkedConvert('built_in', (v) => v as Map<String, dynamic>),
        inUse: $checkedConvert('in_use', (v) => v as Map<String, dynamic>),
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

Map<String, dynamic> _$AdminComputerSleepToJson(AdminComputerSleep instance) =>
    <String, dynamic>{
      'config': instance.config,
      'built_in': instance.builtIn,
      'in_use': instance.inUse,
      'ranges': instance.ranges,
    };
