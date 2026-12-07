// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wipe_user_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WipeUserRequestCWProxy {
  WipeUserRequest confirmEmail(String confirmEmail);

  WipeUserRequest resetEligibility(bool? resetEligibility);

  WipeUserRequest allowPaid(bool? allowPaid);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  WipeUserRequest call({
    String confirmEmail,
    bool? resetEligibility,
    bool? allowPaid,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWipeUserRequest.copyWith(...)` or call `instanceOfWipeUserRequest.copyWith.fieldName(value)` for a single field.
class _$WipeUserRequestCWProxyImpl implements _$WipeUserRequestCWProxy {
  const _$WipeUserRequestCWProxyImpl(this._value);

  final WipeUserRequest _value;

  @override
  WipeUserRequest confirmEmail(String confirmEmail) =>
      call(confirmEmail: confirmEmail);

  @override
  WipeUserRequest resetEligibility(bool? resetEligibility) =>
      call(resetEligibility: resetEligibility);

  @override
  WipeUserRequest allowPaid(bool? allowPaid) => call(allowPaid: allowPaid);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WipeUserRequest call({
    Object? confirmEmail = const $CopyWithPlaceholder(),
    Object? resetEligibility = const $CopyWithPlaceholder(),
    Object? allowPaid = const $CopyWithPlaceholder(),
  }) {
    return WipeUserRequest(
      confirmEmail:
          confirmEmail == const $CopyWithPlaceholder() || confirmEmail == null
          ? _value.confirmEmail
          // ignore: cast_nullable_to_non_nullable
          : confirmEmail as String,
      resetEligibility: resetEligibility == const $CopyWithPlaceholder()
          ? _value.resetEligibility
          // ignore: cast_nullable_to_non_nullable
          : resetEligibility as bool?,
      allowPaid: allowPaid == const $CopyWithPlaceholder()
          ? _value.allowPaid
          // ignore: cast_nullable_to_non_nullable
          : allowPaid as bool?,
    );
  }
}

extension $WipeUserRequestCopyWith on WipeUserRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWipeUserRequest.copyWith(...)` or `instanceOfWipeUserRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WipeUserRequestCWProxy get copyWith => _$WipeUserRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WipeUserRequest _$WipeUserRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'WipeUserRequest',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['confirm_email']);
        final val = WipeUserRequest(
          confirmEmail: $checkedConvert('confirm_email', (v) => v as String),
          resetEligibility: $checkedConvert(
            'reset_eligibility',
            (v) => v as bool?,
          ),
          allowPaid: $checkedConvert('allow_paid', (v) => v as bool?),
        );
        return val;
      },
      fieldKeyMap: const {
        'confirmEmail': 'confirm_email',
        'resetEligibility': 'reset_eligibility',
        'allowPaid': 'allow_paid',
      },
    );

Map<String, dynamic> _$WipeUserRequestToJson(WipeUserRequest instance) =>
    <String, dynamic>{
      'confirm_email': instance.confirmEmail,
      'reset_eligibility': ?instance.resetEligibility,
      'allow_paid': ?instance.allowPaid,
    };
