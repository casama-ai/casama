// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selfhost_license_list.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SelfhostLicenseListCWProxy {
  SelfhostLicenseList items(List<SelfhostLicenseRow> items);

  SelfhostLicenseList total(int? total);

  SelfhostLicenseList hasMore(bool? hasMore);

  SelfhostLicenseList counts(SelfhostLicenseListCounts? counts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfhostLicenseList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfhostLicenseList(...).copyWith(id: 12, name: "My name")
  /// ```
  SelfhostLicenseList call({
    List<SelfhostLicenseRow> items,
    int? total,
    bool? hasMore,
    SelfhostLicenseListCounts? counts,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSelfhostLicenseList.copyWith(...)` or call `instanceOfSelfhostLicenseList.copyWith.fieldName(value)` for a single field.
class _$SelfhostLicenseListCWProxyImpl implements _$SelfhostLicenseListCWProxy {
  const _$SelfhostLicenseListCWProxyImpl(this._value);

  final SelfhostLicenseList _value;

  @override
  SelfhostLicenseList items(List<SelfhostLicenseRow> items) =>
      call(items: items);

  @override
  SelfhostLicenseList total(int? total) => call(total: total);

  @override
  SelfhostLicenseList hasMore(bool? hasMore) => call(hasMore: hasMore);

  @override
  SelfhostLicenseList counts(SelfhostLicenseListCounts? counts) =>
      call(counts: counts);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfhostLicenseList(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfhostLicenseList(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SelfhostLicenseList call({
    Object? items = const $CopyWithPlaceholder(),
    Object? total = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
    Object? counts = const $CopyWithPlaceholder(),
  }) {
    return SelfhostLicenseList(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<SelfhostLicenseRow>,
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
          : counts as SelfhostLicenseListCounts?,
    );
  }
}

extension $SelfhostLicenseListCopyWith on SelfhostLicenseList {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSelfhostLicenseList.copyWith(...)` or `instanceOfSelfhostLicenseList.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SelfhostLicenseListCWProxy get copyWith =>
      _$SelfhostLicenseListCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelfhostLicenseList _$SelfhostLicenseListFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SelfhostLicenseList', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = SelfhostLicenseList(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => SelfhostLicenseRow.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        hasMore: $checkedConvert('has_more', (v) => v as bool?),
        counts: $checkedConvert(
          'counts',
          (v) => v == null
              ? null
              : SelfhostLicenseListCounts.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'hasMore': 'has_more'});

Map<String, dynamic> _$SelfhostLicenseListToJson(
  SelfhostLicenseList instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'total': ?instance.total,
  'has_more': ?instance.hasMore,
  'counts': ?instance.counts?.toJson(),
};
