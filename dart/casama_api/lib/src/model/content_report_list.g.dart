// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_report_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ContentReportListCWProxy {
  ContentReportList items(List<ContentReport> items);

  ContentReportList total(int? total);

  ContentReportList hasMore(bool? hasMore);

  ContentReportList counts(ContentReportListCounts? counts);

  ContentReportList countsByKind(Map<String, int>? countsByKind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ContentReportList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ContentReportList(...).copyWith(id: 12, name: "My name")
  /// ```
  ContentReportList call({
    List<ContentReport> items,
    int? total,
    bool? hasMore,
    ContentReportListCounts? counts,
    Map<String, int>? countsByKind,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfContentReportList.copyWith(...)` or call `instanceOfContentReportList.copyWith.fieldName(value)` for a single field.
class _$ContentReportListCWProxyImpl implements _$ContentReportListCWProxy {
  const _$ContentReportListCWProxyImpl(this._value);

  final ContentReportList _value;

  @override
  ContentReportList items(List<ContentReport> items) => call(items: items);

  @override
  ContentReportList total(int? total) => call(total: total);

  @override
  ContentReportList hasMore(bool? hasMore) => call(hasMore: hasMore);

  @override
  ContentReportList counts(ContentReportListCounts? counts) =>
      call(counts: counts);

  @override
  ContentReportList countsByKind(Map<String, int>? countsByKind) =>
      call(countsByKind: countsByKind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ContentReportList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ContentReportList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ContentReportList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? counts = const $CopyWithPlaceholder(),
    Object? countsByKind = const $CopyWithPlaceholder(),
  }) {
    return ContentReportList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<ContentReport>,
      total: total == const $CopyWithPlaceholder()
          ? _value.total
          // ignore: cast_nullable_to_non_nullable
          : total as int?,
      hasMore: hasMore == const $CopyWithPlaceholder()
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool?,
      counts: counts == const $CopyWithPlaceholder()
          ? _value.counts
          // ignore: cast_nullable_to_non_nullable
          : counts as ContentReportListCounts?,
      countsByKind: countsByKind == const $CopyWithPlaceholder()
          ? _value.countsByKind
          // ignore: cast_nullable_to_non_nullable
          : countsByKind as Map<String, int>?,
    );
  }
}

extension $ContentReportListCopyWith on ContentReportList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfContentReportList.copyWith(...)` or `instanceOfContentReportList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ContentReportListCWProxy get copyWith =>
      _$ContentReportListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentReportList _$ContentReportListFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ContentReportList',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['items']);
        final val = ContentReportList(
          items: $checkedConvert(
            'items',
            (v) => (v as List<dynamic>)
                .map((e) => ContentReport.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
          hasMore: $checkedConvert('has_more', (v) => v as bool?),
          counts: $checkedConvert(
            'counts',
            (v) => v == null
                ? null
                : ContentReportListCounts.fromJson(v as Map<String, dynamic>),
          ),
          countsByKind: $checkedConvert(
            'counts_by_kind',
            (v) => (v as Map<String, dynamic>?)?.map(
              (k, e) => MapEntry(k, (e as num).toInt()),
            ),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'hasMore': 'has_more',
        'countsByKind': 'counts_by_kind',
      },
    );

Map<String, dynamic> _$ContentReportListToJson(ContentReportList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': ?instance.total,
      'has_more': ?instance.hasMore,
      'counts': ?instance.counts?.toJson(),
      'counts_by_kind': ?instance.countsByKind,
    };
