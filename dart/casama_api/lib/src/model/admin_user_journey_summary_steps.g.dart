// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_journey_summary_steps.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserJourneySummaryStepsCWProxy {
  AdminUserJourneySummarySteps click(bool click);

  AdminUserJourneySummarySteps open(bool open);

  AdminUserJourneySummarySteps signup(bool signup);

  AdminUserJourneySummarySteps chat(bool chat);

  AdminUserJourneySummarySteps paying(bool paying);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneySummarySteps(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneySummarySteps(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserJourneySummarySteps call({
    bool click,
    bool open,
    bool signup,
    bool chat,
    bool paying,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserJourneySummarySteps.copyWith(...)` or call `instanceOfAdminUserJourneySummarySteps.copyWith.fieldName(value)` for a single field.
class _$AdminUserJourneySummaryStepsCWProxyImpl
    implements _$AdminUserJourneySummaryStepsCWProxy {
  const _$AdminUserJourneySummaryStepsCWProxyImpl(this._value);

  final AdminUserJourneySummarySteps _value;

  @override
  AdminUserJourneySummarySteps click(bool click) => call(click: click);

  @override
  AdminUserJourneySummarySteps open(bool open) => call(open: open);

  @override
  AdminUserJourneySummarySteps signup(bool signup) => call(signup: signup);

  @override
  AdminUserJourneySummarySteps chat(bool chat) => call(chat: chat);

  @override
  AdminUserJourneySummarySteps paying(bool paying) => call(paying: paying);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneySummarySteps(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneySummarySteps(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserJourneySummarySteps call({
    Object? click = const $CopyWithPlaceholder(),
    Object? open = const $CopyWithPlaceholder(),
    Object? signup = const $CopyWithPlaceholder(),
    Object? chat = const $CopyWithPlaceholder(),
    Object? paying = const $CopyWithPlaceholder(),
  }) {
    return AdminUserJourneySummarySteps(
      click: click == const $CopyWithPlaceholder() || click == null
          ? _value.click
          // ignore: cast_nullable_to_non_nullable
          : click as bool,
      open: open == const $CopyWithPlaceholder() || open == null
          ? _value.open
          // ignore: cast_nullable_to_non_nullable
          : open as bool,
      signup: signup == const $CopyWithPlaceholder() || signup == null
          ? _value.signup
          // ignore: cast_nullable_to_non_nullable
          : signup as bool,
      chat: chat == const $CopyWithPlaceholder() || chat == null
          ? _value.chat
          // ignore: cast_nullable_to_non_nullable
          : chat as bool,
      paying: paying == const $CopyWithPlaceholder() || paying == null
          ? _value.paying
          // ignore: cast_nullable_to_non_nullable
          : paying as bool,
    );
  }
}

extension $AdminUserJourneySummaryStepsCopyWith
    on AdminUserJourneySummarySteps {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserJourneySummarySteps.copyWith(...)` or `instanceOfAdminUserJourneySummarySteps.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserJourneySummaryStepsCWProxy get copyWith =>
      _$AdminUserJourneySummaryStepsCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserJourneySummarySteps _$AdminUserJourneySummaryStepsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserJourneySummarySteps', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['click', 'open', 'signup', 'chat', 'paying'],
  );
  final val = AdminUserJourneySummarySteps(
    click: $checkedConvert('click', (v) => v as bool),
    open: $checkedConvert('open', (v) => v as bool),
    signup: $checkedConvert('signup', (v) => v as bool),
    chat: $checkedConvert('chat', (v) => v as bool),
    paying: $checkedConvert('paying', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$AdminUserJourneySummaryStepsToJson(
  AdminUserJourneySummarySteps instance,
) => <String, dynamic>{
  'click': instance.click,
  'open': instance.open,
  'signup': instance.signup,
  'chat': instance.chat,
  'paying': instance.paying,
};
