// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_search_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminSearchResponseCWProxy {
  AdminSearchResponse items(List<AdminSearchHit> items);

  AdminSearchResponse more(Map<String, bool>? more);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminSearchResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminSearchResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminSearchResponse call({
    List<AdminSearchHit> items,
    Map<String, bool>? more,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminSearchResponse.copyWith(...)` or call `instanceOfAdminSearchResponse.copyWith.fieldName(value)` for a single field.
class _$AdminSearchResponseCWProxyImpl implements _$AdminSearchResponseCWProxy {
  const _$AdminSearchResponseCWProxyImpl(this._value);

  final AdminSearchResponse _value;

  @override
  AdminSearchResponse items(List<AdminSearchHit> items) => call(items: items);

  @override
  AdminSearchResponse more(Map<String, bool>? more) => call(more: more);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminSearchResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminSearchResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminSearchResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? more = const $CopyWithPlaceholder(),
  }) {
    return AdminSearchResponse(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminSearchHit>,
      more: more == const $CopyWithPlaceholder()
          ? _value.more
          // ignore: cast_nullable_to_non_nullable
          : more as Map<String, bool>?,
    );
  }
}

extension $AdminSearchResponseCopyWith on AdminSearchResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminSearchResponse.copyWith(...)` or `instanceOfAdminSearchResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminSearchResponseCWProxy get copyWith =>
      _$AdminSearchResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminSearchResponse _$AdminSearchResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AdminSearchResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = AdminSearchResponse(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => AdminSearchHit.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        more: $checkedConvert(
          'more',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as bool),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminSearchResponseToJson(
  AdminSearchResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'more': ?instance.more,
};
