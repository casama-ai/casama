// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'test_routine_trigger_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TestRoutineTriggerRequestCWProxy {
  TestRoutineTriggerRequest dryRun(bool? dryRun);

  TestRoutineTriggerRequest eventName(String? eventName);

  TestRoutineTriggerRequest payload(Map<String, Object?>? payload);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestRoutineTriggerRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestRoutineTriggerRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  TestRoutineTriggerRequest call({
    bool? dryRun,
    String? eventName,
    Map<String, Object?>? payload,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTestRoutineTriggerRequest.copyWith(...)` or call `instanceOfTestRoutineTriggerRequest.copyWith.fieldName(value)` for a single field.
class _$TestRoutineTriggerRequestCWProxyImpl
    implements _$TestRoutineTriggerRequestCWProxy {
  const _$TestRoutineTriggerRequestCWProxyImpl(this._value);

  final TestRoutineTriggerRequest _value;

  @override
  TestRoutineTriggerRequest dryRun(bool? dryRun) => call(dryRun: dryRun);

  @override
  TestRoutineTriggerRequest eventName(String? eventName) =>
      call(eventName: eventName);

  @override
  TestRoutineTriggerRequest payload(Map<String, Object?>? payload) =>
      call(payload: payload);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TestRoutineTriggerRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TestRoutineTriggerRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TestRoutineTriggerRequest call({
    Object? dryRun = const $CopyWithPlaceholder(),
    Object? eventName = const $CopyWithPlaceholder(),
    Object? payload = const $CopyWithPlaceholder(),
  }) {
    return TestRoutineTriggerRequest(
      dryRun: dryRun == const $CopyWithPlaceholder()
          ? _value.dryRun
          // ignore: cast_nullable_to_non_nullable
          : dryRun as bool?,
      eventName: eventName == const $CopyWithPlaceholder()
          ? _value.eventName
          // ignore: cast_nullable_to_non_nullable
          : eventName as String?,
      payload: payload == const $CopyWithPlaceholder()
          ? _value.payload
          // ignore: cast_nullable_to_non_nullable
          : payload as Map<String, Object?>?,
    );
  }
}

extension $TestRoutineTriggerRequestCopyWith on TestRoutineTriggerRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTestRoutineTriggerRequest.copyWith(...)` or `instanceOfTestRoutineTriggerRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TestRoutineTriggerRequestCWProxy get copyWith =>
      _$TestRoutineTriggerRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TestRoutineTriggerRequest _$TestRoutineTriggerRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('TestRoutineTriggerRequest', json, ($checkedConvert) {
  final val = TestRoutineTriggerRequest(
    dryRun: $checkedConvert('dry_run', (v) => v as bool?),
    eventName: $checkedConvert('event_name', (v) => v as String?),
    payload: $checkedConvert('payload', (v) => v as Map<String, dynamic>?),
  );
  return val;
}, fieldKeyMap: const {'dryRun': 'dry_run', 'eventName': 'event_name'});

Map<String, dynamic> _$TestRoutineTriggerRequestToJson(
  TestRoutineTriggerRequest instance,
) => <String, dynamic>{
  'dry_run': ?instance.dryRun,
  'event_name': ?instance.eventName,
  'payload': ?instance.payload,
};
