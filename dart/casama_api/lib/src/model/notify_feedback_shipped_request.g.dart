// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notify_feedback_shipped_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$NotifyFeedbackShippedRequestCWProxy {
  NotifyFeedbackShippedRequest message(String message);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `NotifyFeedbackShippedRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// NotifyFeedbackShippedRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  NotifyFeedbackShippedRequest call({String message});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfNotifyFeedbackShippedRequest.copyWith(...)` or call `instanceOfNotifyFeedbackShippedRequest.copyWith.fieldName(value)` for a single field.
class _$NotifyFeedbackShippedRequestCWProxyImpl
    implements _$NotifyFeedbackShippedRequestCWProxy {
  const _$NotifyFeedbackShippedRequestCWProxyImpl(this._value);

  final NotifyFeedbackShippedRequest _value;

  @override
  NotifyFeedbackShippedRequest message(String message) =>
      call(message: message);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `NotifyFeedbackShippedRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// NotifyFeedbackShippedRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  NotifyFeedbackShippedRequest call({
    Object? message = const $CopyWithPlaceholder(),
  }) {
    return NotifyFeedbackShippedRequest(
      message: message == const $CopyWithPlaceholder() || message == null
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String,
    );
  }
}

extension $NotifyFeedbackShippedRequestCopyWith
    on NotifyFeedbackShippedRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfNotifyFeedbackShippedRequest.copyWith(...)` or `instanceOfNotifyFeedbackShippedRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$NotifyFeedbackShippedRequestCWProxy get copyWith =>
      _$NotifyFeedbackShippedRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotifyFeedbackShippedRequest _$NotifyFeedbackShippedRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('NotifyFeedbackShippedRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['message']);
  final val = NotifyFeedbackShippedRequest(
    message: $checkedConvert('message', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$NotifyFeedbackShippedRequestToJson(
  NotifyFeedbackShippedRequest instance,
) => <String, dynamic>{'message': instance.message};
