// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_ticket_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SupportTicketListCWProxy {
  SupportTicketList items(List<SupportTicketRow> items);

  SupportTicketList total(int? total);

  SupportTicketList hasMore(bool? hasMore);

  SupportTicketList counts(SupportTicketListCounts? counts);

  SupportTicketList stats(SupportTicketStats? stats);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketList(...).copyWith(id: 12, name: "My name")
  /// ```
  SupportTicketList call({
    List<SupportTicketRow> items,
    int? total,
    bool? hasMore,
    SupportTicketListCounts? counts,
    SupportTicketStats? stats,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSupportTicketList.copyWith(...)` or call `instanceOfSupportTicketList.copyWith.fieldName(value)` for a single field.
class _$SupportTicketListCWProxyImpl implements _$SupportTicketListCWProxy {
  const _$SupportTicketListCWProxyImpl(this._value);

  final SupportTicketList _value;

  @override
  SupportTicketList items(List<SupportTicketRow> items) => call(items: items);

  @override
  SupportTicketList total(int? total) => call(total: total);

  @override
  SupportTicketList hasMore(bool? hasMore) => call(hasMore: hasMore);

  @override
  SupportTicketList counts(SupportTicketListCounts? counts) =>
      call(counts: counts);

  @override
  SupportTicketList stats(SupportTicketStats? stats) => call(stats: stats);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SupportTicketList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SupportTicketList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SupportTicketList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? counts = const $CopyWithPlaceholder(),
    Object? stats = const $CopyWithPlaceholder(),
  }) {
    return SupportTicketList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<SupportTicketRow>,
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
          : counts as SupportTicketListCounts?,
      stats: stats == const $CopyWithPlaceholder()
          ? _value.stats
          // ignore: cast_nullable_to_non_nullable
          : stats as SupportTicketStats?,
    );
  }
}

extension $SupportTicketListCopyWith on SupportTicketList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSupportTicketList.copyWith(...)` or `instanceOfSupportTicketList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SupportTicketListCWProxy get copyWith =>
      _$SupportTicketListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportTicketList _$SupportTicketListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SupportTicketList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = SupportTicketList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => SupportTicketRow.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        hasMore: $checkedConvert('has_more', (v) => v as bool?),
        counts: $checkedConvert(
          'counts',
          (v) => v == null
              ? null
              : SupportTicketListCounts.fromJson(v as Map<String, dynamic>),
        ),
        stats: $checkedConvert(
          'stats',
          (v) => v == null
              ? null
              : SupportTicketStats.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$SupportTicketListToJson(SupportTicketList instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': ?instance.total,
      'has_more': ?instance.hasMore,
      'counts': ?instance.counts?.toJson(),
      'stats': ?instance.stats?.toJson(),
    };
