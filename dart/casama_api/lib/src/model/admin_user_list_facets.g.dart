// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_list_facets.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserListFacetsCWProxy {
  AdminUserListFacets platforms(
    List<AdminUserListFacetsPlatformsInner> platforms,
  );

  AdminUserListFacets sources(List<AdminUserListFacetsPlatformsInner> sources);

  AdminUserListFacets countries(
    List<AdminUserListFacetsPlatformsInner> countries,
  );

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserListFacets(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserListFacets(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserListFacets call({
    List<AdminUserListFacetsPlatformsInner> platforms,
    List<AdminUserListFacetsPlatformsInner> sources,
    List<AdminUserListFacetsPlatformsInner> countries,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserListFacets.copyWith(...)` or call `instanceOfAdminUserListFacets.copyWith.fieldName(value)` for a single field.
class _$AdminUserListFacetsCWProxyImpl implements _$AdminUserListFacetsCWProxy {
  const _$AdminUserListFacetsCWProxyImpl(this._value);

  final AdminUserListFacets _value;

  @override
  AdminUserListFacets platforms(
    List<AdminUserListFacetsPlatformsInner> platforms,
  ) => call(platforms: platforms);

  @override
  AdminUserListFacets sources(
    List<AdminUserListFacetsPlatformsInner> sources,
  ) => call(sources: sources);

  @override
  AdminUserListFacets countries(
    List<AdminUserListFacetsPlatformsInner> countries,
  ) => call(countries: countries);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserListFacets(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserListFacets(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserListFacets call({
    Object? platforms = const $CopyWithPlaceholder(),
    Object? sources = const $CopyWithPlaceholder(),
    Object? countries = const $CopyWithPlaceholder(),
  }) {
    return AdminUserListFacets(
      platforms: platforms == const $CopyWithPlaceholder() || platforms == null
          ? _value.platforms
          // ignore: cast_nullable_to_non_nullable
          : platforms as List<AdminUserListFacetsPlatformsInner>,
      sources: sources == const $CopyWithPlaceholder() || sources == null
          ? _value.sources
          // ignore: cast_nullable_to_non_nullable
          : sources as List<AdminUserListFacetsPlatformsInner>,
      countries: countries == const $CopyWithPlaceholder() || countries == null
          ? _value.countries
          // ignore: cast_nullable_to_non_nullable
          : countries as List<AdminUserListFacetsPlatformsInner>,
    );
  }
}

extension $AdminUserListFacetsCopyWith on AdminUserListFacets {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserListFacets.copyWith(...)` or `instanceOfAdminUserListFacets.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserListFacetsCWProxy get copyWith =>
      _$AdminUserListFacetsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserListFacets _$AdminUserListFacetsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminUserListFacets', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['platforms', 'sources', 'countries'],
      );
      final val = AdminUserListFacets(
        platforms: $checkedConvert(
          'platforms',
          (v) => (v as List<dynamic>)
              .map(
                (e) => AdminUserListFacetsPlatformsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        sources: $checkedConvert(
          'sources',
          (v) => (v as List<dynamic>)
              .map(
                (e) => AdminUserListFacetsPlatformsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        countries: $checkedConvert(
          'countries',
          (v) => (v as List<dynamic>)
              .map(
                (e) => AdminUserListFacetsPlatformsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminUserListFacetsToJson(
  AdminUserListFacets instance,
) => <String, dynamic>{
  'platforms': instance.platforms.map((e) => e.toJson()).toList(),
  'sources': instance.sources.map((e) => e.toJson()).toList(),
  'countries': instance.countries.map((e) => e.toJson()).toList(),
};
