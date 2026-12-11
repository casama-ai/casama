//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'worker_queue.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class WorkerQueue {
  /// Returns a new [WorkerQueue] instance.
  WorkerQueue({

    required  this.queue,

    required  this.enqueued,

    required  this.running,

    required  this.oldestWaitS,
  });

      /// Worker queue name (runs, …); none = not queued
  @JsonKey(
    
    name: r'queue',
    required: true,
    includeIfNull: false,
  )


  final String queue;



      /// Waiting for a worker
  @JsonKey(
    
    name: r'enqueued',
    required: true,
    includeIfNull: false,
  )


  final int enqueued;



      /// Started and not finished
  @JsonKey(
    
    name: r'running',
    required: true,
    includeIfNull: false,
  )


  final int running;



      /// How long the oldest waiting job has waited, in seconds
  @JsonKey(
    
    name: r'oldest_wait_s',
    required: true,
    includeIfNull: true,
  )


  final int? oldestWaitS;





    @override
    bool operator ==(Object other) => identical(this, other) || other is WorkerQueue &&
      other.queue == queue &&
      other.enqueued == enqueued &&
      other.running == running &&
      other.oldestWaitS == oldestWaitS;

    @override
    int get hashCode =>
        queue.hashCode +
        enqueued.hashCode +
        running.hashCode +
        (oldestWaitS == null ? 0 : oldestWaitS.hashCode);

  factory WorkerQueue.fromJson(Map<String, dynamic> json) => _$WorkerQueueFromJson(json);

  Map<String, dynamic> toJson() => _$WorkerQueueToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

