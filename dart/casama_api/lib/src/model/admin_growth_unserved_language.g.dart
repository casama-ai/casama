// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_growth_unserved_language.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminGrowthUnservedLanguageCWProxy {
  AdminGrowthUnservedLanguage language(String language);

  AdminGrowthUnservedLanguage name(String name);

  AdminGrowthUnservedLanguage people(int people);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthUnservedLanguage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthUnservedLanguage(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminGrowthUnservedLanguage call({String language, String name, int people});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminGrowthUnservedLanguage.copyWith(...)` or call `instanceOfAdminGrowthUnservedLanguage.copyWith.fieldName(value)` for a single field.
class _$AdminGrowthUnservedLanguageCWProxyImpl
    implements _$AdminGrowthUnservedLanguageCWProxy {
  const _$AdminGrowthUnservedLanguageCWProxyImpl(this._value);

  final AdminGrowthUnservedLanguage _value;

  @override
  AdminGrowthUnservedLanguage language(String language) =>
      call(language: language);

  @override
  AdminGrowthUnservedLanguage name(String name) => call(name: name);

  @override
  AdminGrowthUnservedLanguage people(int people) => call(people: people);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthUnservedLanguage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthUnservedLanguage(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminGrowthUnservedLanguage call({
    Object? language = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? people = const $CopyWithPlaceholder(),
  }) {
    return AdminGrowthUnservedLanguage(
      language: language == const $CopyWithPlaceholder() || language == null
          ? _value.language
          // ignore: cast_nullable_to_non_nullable
          : language as String,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      people: people == const $CopyWithPlaceholder() || people == null
          ? _value.people
          // ignore: cast_nullable_to_non_nullable
          : people as int,
    );
  }
}

extension $AdminGrowthUnservedLanguageCopyWith on AdminGrowthUnservedLanguage {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminGrowthUnservedLanguage.copyWith(...)` or `instanceOfAdminGrowthUnservedLanguage.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminGrowthUnservedLanguageCWProxy get copyWith =>
      _$AdminGrowthUnservedLanguageCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminGrowthUnservedLanguage _$AdminGrowthUnservedLanguageFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminGrowthUnservedLanguage', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['language', 'name', 'people']);
  final val = AdminGrowthUnservedLanguage(
    language: $checkedConvert('language', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
    people: $checkedConvert('people', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$AdminGrowthUnservedLanguageToJson(
  AdminGrowthUnservedLanguage instance,
) => <String, dynamic>{
  'language': instance.language,
  'name': instance.name,
  'people': instance.people,
};
