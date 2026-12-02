// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_app_trigger_config_fields_inner.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AvailableAppTriggerConfigFieldsInnerCWProxy {
  AvailableAppTriggerConfigFieldsInner name(String name);

  AvailableAppTriggerConfigFieldsInner label(String label);

  AvailableAppTriggerConfigFieldsInner required_(bool required_);

  AvailableAppTriggerConfigFieldsInner placeholder(String? placeholder);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerConfigFieldsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerConfigFieldsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  AvailableAppTriggerConfigFieldsInner call({
    String name,
    String label,
    bool required_,
    String? placeholder,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAvailableAppTriggerConfigFieldsInner.copyWith(...)` or call `instanceOfAvailableAppTriggerConfigFieldsInner.copyWith.fieldName(value)` for a single field.
class _$AvailableAppTriggerConfigFieldsInnerCWProxyImpl
    implements _$AvailableAppTriggerConfigFieldsInnerCWProxy {
  const _$AvailableAppTriggerConfigFieldsInnerCWProxyImpl(this._value);

  final AvailableAppTriggerConfigFieldsInner _value;

  @override
  AvailableAppTriggerConfigFieldsInner name(String name) => call(name: name);

  @override
  AvailableAppTriggerConfigFieldsInner label(String label) =>
      call(label: label);

  @override
  AvailableAppTriggerConfigFieldsInner required_(bool required_) =>
      call(required_: required_);

  @override
  AvailableAppTriggerConfigFieldsInner placeholder(String? placeholder) =>
      call(placeholder: placeholder);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AvailableAppTriggerConfigFieldsInner(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AvailableAppTriggerConfigFieldsInner(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AvailableAppTriggerConfigFieldsInner call({
    Object? name = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? required_ = const $CopyWithPlaceholder(),
    Object? placeholder = const $CopyWithPlaceholder(),
  }) {
    return AvailableAppTriggerConfigFieldsInner(
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      label: label == const $CopyWithPlaceholder() || label == null
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String,
      required_: required_ == const $CopyWithPlaceholder() || required_ == null
          ? _value.required_
          // ignore: cast_nullable_to_non_nullable
          : required_ as bool,
      placeholder: placeholder == const $CopyWithPlaceholder()
          ? _value.placeholder
          // ignore: cast_nullable_to_non_nullable
          : placeholder as String?,
    );
  }
}

extension $AvailableAppTriggerConfigFieldsInnerCopyWith
    on AvailableAppTriggerConfigFieldsInner {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAvailableAppTriggerConfigFieldsInner.copyWith(...)` or `instanceOfAvailableAppTriggerConfigFieldsInner.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AvailableAppTriggerConfigFieldsInnerCWProxy get copyWith =>
      _$AvailableAppTriggerConfigFieldsInnerCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailableAppTriggerConfigFieldsInner
_$AvailableAppTriggerConfigFieldsInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AvailableAppTriggerConfigFieldsInner', json, (
      $checkedConvert,
    ) {
      $checkKeys(json, requiredKeys: const ['name', 'label', 'required']);
      final val = AvailableAppTriggerConfigFieldsInner(
        name: $checkedConvert('name', (v) => v as String),
        label: $checkedConvert('label', (v) => v as String),
        required_: $checkedConvert('required', (v) => v as bool),
        placeholder: $checkedConvert('placeholder', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'required_': 'required'});

Map<String, dynamic> _$AvailableAppTriggerConfigFieldsInnerToJson(
  AvailableAppTriggerConfigFieldsInner instance,
) => <String, dynamic>{
  'name': instance.name,
  'label': instance.label,
  'required': instance.required_,
  'placeholder': ?instance.placeholder,
};
