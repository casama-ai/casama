// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'abuse_cluster_action_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AbuseClusterActionRequestCWProxy {
  AbuseClusterActionRequest action(AbuseClusterActionRequestActionEnum action);

  AbuseClusterActionRequest note(String? note);

  AbuseClusterActionRequest notify(bool? notify);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterActionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterActionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  AbuseClusterActionRequest call({
    AbuseClusterActionRequestActionEnum action,
    String? note,
    bool? notify,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAbuseClusterActionRequest.copyWith(...)` or call `instanceOfAbuseClusterActionRequest.copyWith.fieldName(value)` for a single field.
class _$AbuseClusterActionRequestCWProxyImpl
    implements _$AbuseClusterActionRequestCWProxy {
  const _$AbuseClusterActionRequestCWProxyImpl(this._value);

  final AbuseClusterActionRequest _value;

  @override
  AbuseClusterActionRequest action(
    AbuseClusterActionRequestActionEnum action,
  ) => call(action: action);

  @override
  AbuseClusterActionRequest note(String? note) => call(note: note);

  @override
  AbuseClusterActionRequest notify(bool? notify) => call(notify: notify);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AbuseClusterActionRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AbuseClusterActionRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AbuseClusterActionRequest call({
    Object? action = const $CopyWithPlaceholder(),
    Object? note = const $CopyWithPlaceholder(),
    Object? notify = const $CopyWithPlaceholder(),
  }) {
    return AbuseClusterActionRequest(
      action: action == const $CopyWithPlaceholder() || action == null
          ? _value.action
          // ignore: cast_nullable_to_non_nullable
          : action as AbuseClusterActionRequestActionEnum,
      note: note == const $CopyWithPlaceholder()
          ? _value.note
          // ignore: cast_nullable_to_non_nullable
          : note as String?,
      notify: notify == const $CopyWithPlaceholder()
          ? _value.notify
          // ignore: cast_nullable_to_non_nullable
          : notify as bool?,
    );
  }
}

extension $AbuseClusterActionRequestCopyWith on AbuseClusterActionRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAbuseClusterActionRequest.copyWith(...)` or `instanceOfAbuseClusterActionRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AbuseClusterActionRequestCWProxy get copyWith =>
      _$AbuseClusterActionRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AbuseClusterActionRequest _$AbuseClusterActionRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AbuseClusterActionRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['action']);
  final val = AbuseClusterActionRequest(
    action: $checkedConvert(
      'action',
      (v) => $enumDecode(_$AbuseClusterActionRequestActionEnumEnumMap, v),
    ),
    note: $checkedConvert('note', (v) => v as String?),
    notify: $checkedConvert('notify', (v) => v as bool?),
  );
  return val;
});

Map<String, dynamic> _$AbuseClusterActionRequestToJson(
  AbuseClusterActionRequest instance,
) => <String, dynamic>{
  'action': _$AbuseClusterActionRequestActionEnumEnumMap[instance.action]!,
  'note': ?instance.note,
  'notify': ?instance.notify,
};

const _$AbuseClusterActionRequestActionEnumEnumMap = {
  AbuseClusterActionRequestActionEnum.allow: 'allow',
  AbuseClusterActionRequestActionEnum.holdFree: 'hold_free',
  AbuseClusterActionRequestActionEnum.suspend: 'suspend',
};
