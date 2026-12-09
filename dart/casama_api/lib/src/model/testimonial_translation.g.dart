// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'testimonial_translation.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TestimonialTranslationCWProxy {
  TestimonialTranslation quote(String quote);

  TestimonialTranslation roleShown(String? roleShown);

  TestimonialTranslation incentiveNote(String? incentiveNote);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestimonialTranslation(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestimonialTranslation(...).copyWith(id: 12, name: "My name")
  /// ```
  TestimonialTranslation call({
    String quote,
    String? roleShown,
    String? incentiveNote,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTestimonialTranslation.copyWith(...)` or call `instanceOfTestimonialTranslation.copyWith.fieldName(value)` for a single field.
class _$TestimonialTranslationCWProxyImpl
    implements _$TestimonialTranslationCWProxy {
  const _$TestimonialTranslationCWProxyImpl(this._value);

  final TestimonialTranslation _value;

  @override
  TestimonialTranslation quote(String quote) => call(quote: quote);

  @override
  TestimonialTranslation roleShown(String? roleShown) =>
      call(roleShown: roleShown);

  @override
  TestimonialTranslation incentiveNote(String? incentiveNote) =>
      call(incentiveNote: incentiveNote);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestimonialTranslation(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestimonialTranslation(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TestimonialTranslation call({
    Object? quote = const $CopyWithPlaceholder(),
    Object? roleShown = const $CopyWithPlaceholder(),
    Object? incentiveNote = const $CopyWithPlaceholder(),
  }) {
    return TestimonialTranslation(
      quote: quote == const $CopyWithPlaceholder() || quote == null
          ? _value.quote
          // ignore: cast_nullable_to_non_nullable
          : quote as String,
      roleShown: roleShown == const $CopyWithPlaceholder()
          ? _value.roleShown
          // ignore: cast_nullable_to_non_nullable
          : roleShown as String?,
      incentiveNote: incentiveNote == const $CopyWithPlaceholder()
          ? _value.incentiveNote
          // ignore: cast_nullable_to_non_nullable
          : incentiveNote as String?,
    );
  }
}

extension $TestimonialTranslationCopyWith on TestimonialTranslation {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTestimonialTranslation.copyWith(...)` or `instanceOfTestimonialTranslation.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TestimonialTranslationCWProxy get copyWith =>
      _$TestimonialTranslationCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestimonialTranslation _$TestimonialTranslationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'TestimonialTranslation',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['quote']);
    final val = TestimonialTranslation(
      quote: $checkedConvert('quote', (v) => v as String),
      roleShown: $checkedConvert('role_shown', (v) => v as String?),
      incentiveNote: $checkedConvert('incentive_note', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'roleShown': 'role_shown',
    'incentiveNote': 'incentive_note',
  },
);

Map<String, dynamic> _$TestimonialTranslationToJson(
  TestimonialTranslation instance,
) => <String, dynamic>{
  'quote': instance.quote,
  'role_shown': ?instance.roleShown,
  'incentive_note': ?instance.incentiveNote,
};
