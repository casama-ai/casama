// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_journey_page.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserJourneyPageCWProxy {
  AdminUserJourneyPage items(List<AdminUserJourneyEvent> items);

  AdminUserJourneyPage total(int total);

  AdminUserJourneyPage hasMore(bool hasMore);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneyPage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneyPage(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserJourneyPage call({
    List<AdminUserJourneyEvent> items,
    int total,
    bool hasMore,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserJourneyPage.copyWith(...)` or call `instanceOfAdminUserJourneyPage.copyWith.fieldName(value)` for a single field.
class _$AdminUserJourneyPageCWProxyImpl
    implements _$AdminUserJourneyPageCWProxy {
  const _$AdminUserJourneyPageCWProxyImpl(this._value);

  final AdminUserJourneyPage _value;

  @override
  AdminUserJourneyPage items(List<AdminUserJourneyEvent> items) =>
      call(items: items);

  @override
  AdminUserJourneyPage total(int total) => call(total: total);

  @override
  AdminUserJourneyPage hasMore(bool hasMore) => call(hasMore: hasMore);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneyPage(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneyPage(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserJourneyPage call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
  }) {
    return AdminUserJourneyPage(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AdminUserJourneyEvent>,
      total: total == const $CopyWithPlaceholder() || total == null
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int,
      hasMore: hasMore == const $CopyWithPlaceholder() || hasMore == null
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool,
    );
  }
}

extension $AdminUserJourneyPageCopyWith on AdminUserJourneyPage {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserJourneyPage.copyWith(...)` or `instanceOfAdminUserJourneyPage.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserJourneyPageCWProxy get copyWith =>
      _$AdminUserJourneyPageCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserJourneyPage _$AdminUserJourneyPageFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserJourneyPage', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items', 'total', 'has_more']);
  final val = AdminUserJourneyPage(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => AdminUserJourneyEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    total: $checkedConvert('total', (v) => (v as num).toInt()),
    hasMore: $checkedConvert('has_more', (v) => v as bool),
  );
  return val;
}, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$AdminUserJourneyPageToJson(
  AdminUserJourneyPage instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'total': instance.total,
  'has_more': instance.hasMore,
};
