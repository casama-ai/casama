// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_event_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseEventListCWProxy {
  AbuseEventList items(List<AbuseEvent> items);

  AbuseEventList total(int? total);

  AbuseEventList hasMore(bool? hasMore);

  AbuseEventList countsByKind(Map<String, int>? countsByKind);

  AbuseEventList days(List<AbuseEventListDaysInner>? days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseEventList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseEventList(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseEventList call({
    List<AbuseEvent> items,
    int? total,
    bool? hasMore,
    Map<String, int>? countsByKind,
    List<AbuseEventListDaysInner>? days,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseEventList.copyWith(...)` or call `instanceOfAbuseEventList.copyWith.fieldName(value)` for a single field.
class _$AbuseEventListCWProxyImpl implements _$AbuseEventListCWProxy {
  const _$AbuseEventListCWProxyImpl(this._value);

  final AbuseEventList _value;

  @override
  AbuseEventList items(List<AbuseEvent> items) => call(items: items);

  @override
  AbuseEventList total(int? total) => call(total: total);

  @override
  AbuseEventList hasMore(bool? hasMore) => call(hasMore: hasMore);

  @override
  AbuseEventList countsByKind(Map<String, int>? countsByKind) =>
      call(countsByKind: countsByKind);

  @override
  AbuseEventList days(List<AbuseEventListDaysInner>? days) => call(days: days);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseEventList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseEventList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseEventList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? countsByKind = const $CopyWithPlaceholder(),
    Object? days = const $CopyWithPlaceholder(),
  }) {
    return AbuseEventList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<AbuseEvent>,
      total: total == const $CopyWithPlaceholder()
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int?,
      hasMore: hasMore == const $CopyWithPlaceholder()
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool?,
      countsByKind: countsByKind == const $CopyWithPlaceholder()
          ? _value.countsByKind
          // ignore: cast_nullable_to_non_nullable
          : countsByKind as Map<String, int>?,
      days: days == const $CopyWithPlaceholder()
          ? _value.days
          // ignore: cast_nullable_to_non_nullable
          : days as List<AbuseEventListDaysInner>?,
    );
  }
}

extension $AbuseEventListCopyWith on AbuseEventList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseEventList.copyWith(...)` or `instanceOfAbuseEventList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseEventListCWProxy get copyWith => _$AbuseEventListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseEventList _$AbuseEventListFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'AbuseEventList',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['items']);
    final val = AbuseEventList(
      items: $checkedConvert(
        'items',
        (v) => (v as List<dynamic>)
            .map((e) => AbuseEvent.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
      hasMore: $checkedConvert('has_more', (v) => v as bool?),
      countsByKind: $checkedConvert(
        'counts_by_kind',
        (v) => (v as Map<String, dynamic>?)?.map(
          (k, e) => MapEntry(k, (e as num).toInt()),
        ),
      ),
      days: $checkedConvert(
        'days',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) =>
                  AbuseEventListDaysInner.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {'hasMore': 'has_more', 'countsByKind': 'counts_by_kind'},
);

Map<String, dynamic> _$AbuseEventListToJson(AbuseEventList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': ?instance.total,
      'has_more': ?instance.hasMore,
      'counts_by_kind': ?instance.countsByKind,
      'days': ?instance.days?.map((e) => e.toJson()).toList(),
    };
