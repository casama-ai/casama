// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_growth_language.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminGrowthLanguageCWProxy {
  AdminGrowthLanguage language(String language);

  AdminGrowthLanguage name(String name);

  AdminGrowthLanguage people(int people);

  AdminGrowthLanguage picked(int picked);

  AdminGrowthLanguage newPeople(int newPeople);

  AdminGrowthLanguage returnedDay2(int returnedDay2);

  AdminGrowthLanguage active7d(int active7d);

  AdminGrowthLanguage paying(int paying);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthLanguage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthLanguage(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminGrowthLanguage call({
    String language,
    String name,
    int people,
    int picked,
    int newPeople,
    int returnedDay2,
    int active7d,
    int paying,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminGrowthLanguage.copyWith(...)` or call `instanceOfAdminGrowthLanguage.copyWith.fieldName(value)` for a single field.
class _$AdminGrowthLanguageCWProxyImpl implements _$AdminGrowthLanguageCWProxy {
  const _$AdminGrowthLanguageCWProxyImpl(this._value);

  final AdminGrowthLanguage _value;

  @override
  AdminGrowthLanguage language(String language) => call(language: language);

  @override
  AdminGrowthLanguage name(String name) => call(name: name);

  @override
  AdminGrowthLanguage people(int people) => call(people: people);

  @override
  AdminGrowthLanguage picked(int picked) => call(picked: picked);

  @override
  AdminGrowthLanguage newPeople(int newPeople) => call(newPeople: newPeople);

  @override
  AdminGrowthLanguage returnedDay2(int returnedDay2) =>
      call(returnedDay2: returnedDay2);

  @override
  AdminGrowthLanguage active7d(int active7d) => call(active7d: active7d);

  @override
  AdminGrowthLanguage paying(int paying) => call(paying: paying);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminGrowthLanguage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminGrowthLanguage(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminGrowthLanguage call({
    Object? language = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? people = const $CopyWithPlaceholder(),
    Object? picked = const $CopyWithPlaceholder(),
    Object? newPeople = const $CopyWithPlaceholder(),
    Object? returnedDay2 = const $CopyWithPlaceholder(),
    Object? active7d = const $CopyWithPlaceholder(),
    Object? paying = const $CopyWithPlaceholder(),
  }) {
    return AdminGrowthLanguage(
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
      picked: picked == const $CopyWithPlaceholder() || picked == null
          ? _value.picked
          // ignore: cast_nullable_to_non_nullable
          : picked as int,
      newPeople: newPeople == const $CopyWithPlaceholder() || newPeople == null
          ? _value.newPeople
          // ignore: cast_nullable_to_non_nullable
          : newPeople as int,
      returnedDay2:
          returnedDay2 == const $CopyWithPlaceholder() || returnedDay2 == null
          ? _value.returnedDay2
          // ignore: cast_nullable_to_non_nullable
          : returnedDay2 as int,
      active7d: active7d == const $CopyWithPlaceholder() || active7d == null
          ? _value.active7d
          // ignore: cast_nullable_to_non_nullable
          : active7d as int,
      paying: paying == const $CopyWithPlaceholder() || paying == null
          ? _value.paying
          // ignore: cast_nullable_to_non_nullable
          : paying as int,
    );
  }
}

extension $AdminGrowthLanguageCopyWith on AdminGrowthLanguage {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminGrowthLanguage.copyWith(...)` or `instanceOfAdminGrowthLanguage.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminGrowthLanguageCWProxy get copyWith =>
      _$AdminGrowthLanguageCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminGrowthLanguage _$AdminGrowthLanguageFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminGrowthLanguage',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'language',
            'name',
            'people',
            'picked',
            'new_people',
            'returned_day2',
            'active_7d',
            'paying',
          ],
        );
        final val = AdminGrowthLanguage(
          language: $checkedConvert('language', (v) => v as String),
          name: $checkedConvert('name', (v) => v as String),
          people: $checkedConvert('people', (v) => (v as num).toInt()),
          picked: $checkedConvert('picked', (v) => (v as num).toInt()),
          newPeople: $checkedConvert('new_people', (v) => (v as num).toInt()),
          returnedDay2: $checkedConvert(
            'returned_day2',
            (v) => (v as num).toInt(),
          ),
          active7d: $checkedConvert('active_7d', (v) => (v as num).toInt()),
          paying: $checkedConvert('paying', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'newPeople': 'new_people',
        'returnedDay2': 'returned_day2',
        'active7d': 'active_7d',
      },
    );

Map<String, dynamic> _$AdminGrowthLanguageToJson(
  AdminGrowthLanguage instance,
) => <String, dynamic>{
  'language': instance.language,
  'name': instance.name,
  'people': instance.people,
  'picked': instance.picked,
  'new_people': instance.newPeople,
  'returned_day2': instance.returnedDay2,
  'active_7d': instance.active7d,
  'paying': instance.paying,
};
