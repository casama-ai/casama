// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_computer_sleep_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SaveComputerSleepRequestCWProxy {
  SaveComputerSleepRequest config(SaveComputerSleepRequestConfig config);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveComputerSleepRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveComputerSleepRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SaveComputerSleepRequest call({SaveComputerSleepRequestConfig config});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSaveComputerSleepRequest.copyWith(...)` or call `instanceOfSaveComputerSleepRequest.copyWith.fieldName(value)` for a single field.
class _$SaveComputerSleepRequestCWProxyImpl
    implements _$SaveComputerSleepRequestCWProxy {
  const _$SaveComputerSleepRequestCWProxyImpl(this._value);

  final SaveComputerSleepRequest _value;

  @override
  SaveComputerSleepRequest config(SaveComputerSleepRequestConfig config) =>
      call(config: config);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveComputerSleepRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveComputerSleepRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SaveComputerSleepRequest call({
    Object? config = const $CopyWithPlaceholder(),
  }) {
    return SaveComputerSleepRequest(
      config: config == const $CopyWithPlaceholder() || config == null
          ? _value.config
          // ignore: cast_nullable_to_non_nullable
          : config as SaveComputerSleepRequestConfig,
    );
  }
}

extension $SaveComputerSleepRequestCopyWith on SaveComputerSleepRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSaveComputerSleepRequest.copyWith(...)` or `instanceOfSaveComputerSleepRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SaveComputerSleepRequestCWProxy get copyWith =>
      _$SaveComputerSleepRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveComputerSleepRequest _$SaveComputerSleepRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SaveComputerSleepRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['config']);
  final val = SaveComputerSleepRequest(
    config: $checkedConvert(
      'config',
      (v) => SaveComputerSleepRequestConfig.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$SaveComputerSleepRequestToJson(
  SaveComputerSleepRequest instance,
) => <String, dynamic>{'config': instance.config.toJson()};
