// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_report_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ContentReportListCountsCWProxy {
  ContentReportListCounts open(int open);

  ContentReportListCounts actioned(int actioned);

  ContentReportListCounts dismissed(int dismissed);

  ContentReportListCounts done(int done);

  ContentReportListCounts all(int all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ContentReportListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ContentReportListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  ContentReportListCounts call({
    int open,
    int actioned,
    int dismissed,
    int done,
    int all,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfContentReportListCounts.copyWith(...)` or call `instanceOfContentReportListCounts.copyWith.fieldName(value)` for a single field.
class _$ContentReportListCountsCWProxyImpl
    implements _$ContentReportListCountsCWProxy {
  const _$ContentReportListCountsCWProxyImpl(this._value);

  final ContentReportListCounts _value;

  @override
  ContentReportListCounts open(int open) => call(open: open);

  @override
  ContentReportListCounts actioned(int actioned) => call(actioned: actioned);

  @override
  ContentReportListCounts dismissed(int dismissed) =>
      call(dismissed: dismissed);

  @override
  ContentReportListCounts done(int done) => call(done: done);

  @override
  ContentReportListCounts all(int all) => call(all: all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ContentReportListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ContentReportListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ContentReportListCounts call({
    Object? open = const $CopyWithPlaceholder(),
    Object? actioned = const $CopyWithPlaceholder(),
    Object? dismissed = const $CopyWithPlaceholder(),
    Object? done = const $CopyWithPlaceholder(),
    Object? all = const $CopyWithPlaceholder(),
  }) {
    return ContentReportListCounts(
      open: open == const $CopyWithPlaceholder() || open == null
          ? _value.open
          // ignore: cast_nullable_to_non_nullable
          : open as int,
      actioned: actioned == const $CopyWithPlaceholder() || actioned == null
          ? _value.actioned
          // ignore: cast_nullable_to_non_nullable
          : actioned as int,
      dismissed: dismissed == const $CopyWithPlaceholder() || dismissed == null
          ? _value.dismissed
          // ignore: cast_nullable_to_non_nullable
          : dismissed as int,
      done: done == const $CopyWithPlaceholder() || done == null
          ? _value.done
          // ignore: cast_nullable_to_non_nullable
          : done as int,
      all: all == const $CopyWithPlaceholder() || all == null
          ? _value.all
          // ignore: cast_nullable_to_non_nullable
          : all as int,
    );
  }
}

extension $ContentReportListCountsCopyWith on ContentReportListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfContentReportListCounts.copyWith(...)` or `instanceOfContentReportListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ContentReportListCountsCWProxy get copyWith =>
      _$ContentReportListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentReportListCounts _$ContentReportListCountsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ContentReportListCounts', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['open', 'actioned', 'dismissed', 'done', 'all'],
  );
  final val = ContentReportListCounts(
    open: $checkedConvert('open', (v) => (v as num).toInt()),
    actioned: $checkedConvert('actioned', (v) => (v as num).toInt()),
    dismissed: $checkedConvert('dismissed', (v) => (v as num).toInt()),
    done: $checkedConvert('done', (v) => (v as num).toInt()),
    all: $checkedConvert('all', (v) => (v as num).toInt()),
  );
  return val;
});

Map<String, dynamic> _$ContentReportListCountsToJson(
  ContentReportListCounts instance,
) => <String, dynamic>{
  'open': instance.open,
  'actioned': instance.actioned,
  'dismissed': instance.dismissed,
  'done': instance.done,
  'all': instance.all,
};
