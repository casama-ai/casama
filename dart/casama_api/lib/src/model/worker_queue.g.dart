// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_queue.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WorkerQueueCWProxy {
  WorkerQueue queue(String queue);

  WorkerQueue enqueued(int enqueued);

  WorkerQueue running(int running);

  WorkerQueue oldestWaitS(int? oldestWaitS);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WorkerQueue(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WorkerQueue(...).copyWith(id: 12, name: "My name")
  /// ```
  WorkerQueue call({String queue, int enqueued, int running, int? oldestWaitS});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWorkerQueue.copyWith(...)` or call `instanceOfWorkerQueue.copyWith.fieldName(value)` for a single field.
class _$WorkerQueueCWProxyImpl implements _$WorkerQueueCWProxy {
  const _$WorkerQueueCWProxyImpl(this._value);

  final WorkerQueue _value;

  @override
  WorkerQueue queue(String queue) => call(queue: queue);

  @override
  WorkerQueue enqueued(int enqueued) => call(enqueued: enqueued);

  @override
  WorkerQueue running(int running) => call(running: running);

  @override
  WorkerQueue oldestWaitS(int? oldestWaitS) => call(oldestWaitS: oldestWaitS);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WorkerQueue(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WorkerQueue(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WorkerQueue call({
    Object? queue = const $CopyWithPlaceholder(),
    Object? enqueued = const $CopyWithPlaceholder(),
    Object? running = const $CopyWithPlaceholder(),
    Object? oldestWaitS = const $CopyWithPlaceholder(),
  }) {
    return WorkerQueue(
      queue: queue == const $CopyWithPlaceholder() || queue == null
          ? _value.queue
          // ignore: cast_nullable_to_non_nullable
          : queue as String,
      enqueued: enqueued == const $CopyWithPlaceholder() || enqueued == null
          ? _value.enqueued
          // ignore: cast_nullable_to_non_nullable
          : enqueued as int,
      running: running == const $CopyWithPlaceholder() || running == null
          ? _value.running
          // ignore: cast_nullable_to_non_nullable
          : running as int,
      oldestWaitS: oldestWaitS == const $CopyWithPlaceholder()
          ? _value.oldestWaitS
          // ignore: cast_nullable_to_non_nullable
          : oldestWaitS as int?,
    );
  }
}

extension $WorkerQueueCopyWith on WorkerQueue {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWorkerQueue.copyWith(...)` or `instanceOfWorkerQueue.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WorkerQueueCWProxy get copyWith => _$WorkerQueueCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkerQueue _$WorkerQueueFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WorkerQueue', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['queue', 'enqueued', 'running', 'oldest_wait_s'],
      );
      final val = WorkerQueue(
        queue: $checkedConvert('queue', (v) => v as String),
        enqueued: $checkedConvert('enqueued', (v) => (v as num).toInt()),
        running: $checkedConvert('running', (v) => (v as num).toInt()),
        oldestWaitS: $checkedConvert(
          'oldest_wait_s',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'oldestWaitS': 'oldest_wait_s'});

Map<String, dynamic> _$WorkerQueueToJson(WorkerQueue instance) =>
    <String, dynamic>{
      'queue': instance.queue,
      'enqueued': instance.enqueued,
      'running': instance.running,
      'oldest_wait_s': instance.oldestWaitS,
    };
