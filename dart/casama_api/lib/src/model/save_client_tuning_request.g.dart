// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_client_tuning_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SaveClientTuningRequestCWProxy {
  SaveClientTuningRequest config(SaveClientTuningRequestConfig config);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  SaveClientTuningRequest call({SaveClientTuningRequestConfig config});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSaveClientTuningRequest.copyWith(...)` or call `instanceOfSaveClientTuningRequest.copyWith.fieldName(value)` for a single field.
class _$SaveClientTuningRequestCWProxyImpl
    implements _$SaveClientTuningRequestCWProxy {
  const _$SaveClientTuningRequestCWProxyImpl(this._value);

  final SaveClientTuningRequest _value;

  @override
  SaveClientTuningRequest config(SaveClientTuningRequestConfig config) =>
      call(config: config);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SaveClientTuningRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SaveClientTuningRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SaveClientTuningRequest call({
    Object? config = const $CopyWithPlaceholder(),
  }) {
    return SaveClientTuningRequest(
      config: config == const $CopyWithPlaceholder() || config == null
          ? _value.config
          // ignore: cast_nullable_to_non_nullable
          : config as SaveClientTuningRequestConfig,
    );
  }
}

extension $SaveClientTuningRequestCopyWith on SaveClientTuningRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSaveClientTuningRequest.copyWith(...)` or `instanceOfSaveClientTuningRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SaveClientTuningRequestCWProxy get copyWith =>
      _$SaveClientTuningRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveClientTuningRequest _$SaveClientTuningRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('SaveClientTuningRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['config']);
  final val = SaveClientTuningRequest(
    config: $checkedConvert(
      'config',
      (v) => SaveClientTuningRequestConfig.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$SaveClientTuningRequestToJson(
  SaveClientTuningRequest instance,
) => <String, dynamic>{'config': instance.config.toJson()};
