// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_list_counts.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$FeedbackListCountsCWProxy {
  FeedbackListCounts new_(int new_);

  FeedbackListCounts read(int read);

  FeedbackListCounts done(int done);

  FeedbackListCounts all(int all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FeedbackListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FeedbackListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  FeedbackListCounts call({int new_, int read, int done, int all});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfFeedbackListCounts.copyWith(...)` or call `instanceOfFeedbackListCounts.copyWith.fieldName(value)` for a single field.
class _$FeedbackListCountsCWProxyImpl implements _$FeedbackListCountsCWProxy {
  const _$FeedbackListCountsCWProxyImpl(this._value);

  final FeedbackListCounts _value;

  @override
  FeedbackListCounts new_(int new_) => call(new_: new_);

  @override
  FeedbackListCounts read(int read) => call(read: read);

  @override
  FeedbackListCounts done(int done) => call(done: done);

  @override
  FeedbackListCounts all(int all) => call(all: all);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FeedbackListCounts(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FeedbackListCounts(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  FeedbackListCounts call({
    Object? new_ = const $CopyWithPlaceholder(),
    Object? read = const $CopyWithPlaceholder(),
    Object? done = const $CopyWithPlaceholder(),
    Object? all = const $CopyWithPlaceholder(),
  }) {
    return FeedbackListCounts(
      new_: new_ == const $CopyWithPlaceholder() || new_ == null
          ? _value.new_
          // ignore: cast_nullable_to_non_nullable
          : new_ as int,
      read: read == const $CopyWithPlaceholder() || read == null
          ? _value.read
          // ignore: cast_nullable_to_non_nullable
          : read as int,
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

extension $FeedbackListCountsCopyWith on FeedbackListCounts {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfFeedbackListCounts.copyWith(...)` or `instanceOfFeedbackListCounts.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$FeedbackListCountsCWProxy get copyWith =>
      _$FeedbackListCountsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FeedbackListCounts _$FeedbackListCountsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FeedbackListCounts', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['new', 'read', 'done', 'all']);
      final val = FeedbackListCounts(
        new_: $checkedConvert('new', (v) => (v as num).toInt()),
        read: $checkedConvert('read', (v) => (v as num).toInt()),
        done: $checkedConvert('done', (v) => (v as num).toInt()),
        all: $checkedConvert('all', (v) => (v as num).toInt()),
      );
      return val;
    }, fieldKeyMap: const {'new_': 'new'});

Map<String, dynamic> _$FeedbackListCountsToJson(FeedbackListCounts instance) =>
    <String, dynamic>{
      'new': instance.new_,
      'read': instance.read,
      'done': instance.done,
      'all': instance.all,
    };
