// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_connect_status.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AccountConnectStatusCWProxy {
  AccountConnectStatus status(AccountConnectStatusStatusEnum status);

  AccountConnectStatus account(IntegrationAccount? account);

  AccountConnectStatus existingAccount(IntegrationAccount? existingAccount);

  AccountConnectStatus message(String? message);

  AccountConnectStatus error(String? error);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AccountConnectStatus(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AccountConnectStatus(...).copyWith(id: 12, name: "My name")
  /// ```
  AccountConnectStatus call({
    AccountConnectStatusStatusEnum status,
    IntegrationAccount? account,
    IntegrationAccount? existingAccount,
    String? message,
    String? error,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAccountConnectStatus.copyWith(...)` or call `instanceOfAccountConnectStatus.copyWith.fieldName(value)` for a single field.
class _$AccountConnectStatusCWProxyImpl
    implements _$AccountConnectStatusCWProxy {
  const _$AccountConnectStatusCWProxyImpl(this._value);

  final AccountConnectStatus _value;

  @override
  AccountConnectStatus status(AccountConnectStatusStatusEnum status) =>
      call(status: status);

  @override
  AccountConnectStatus account(IntegrationAccount? account) =>
      call(account: account);

  @override
  AccountConnectStatus existingAccount(IntegrationAccount? existingAccount) =>
      call(existingAccount: existingAccount);

  @override
  AccountConnectStatus message(String? message) => call(message: message);

  @override
  AccountConnectStatus error(String? error) => call(error: error);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AccountConnectStatus(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AccountConnectStatus(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AccountConnectStatus call({
    Object? status = const $CopyWithPlaceholder(),
    Object? account = const $CopyWithPlaceholder(),
    Object? existingAccount = const $CopyWithPlaceholder(),
    Object? message = const $CopyWithPlaceholder(),
    Object? error = const $CopyWithPlaceholder(),
  }) {
    return AccountConnectStatus(
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AccountConnectStatusStatusEnum,
      account: account == const $CopyWithPlaceholder()
          ? _value.account
          // ignore: cast_nullable_to_non_nullable
          : account as IntegrationAccount?,
      existingAccount: existingAccount == const $CopyWithPlaceholder()
          ? _value.existingAccount
          // ignore: cast_nullable_to_non_nullable
          : existingAccount as IntegrationAccount?,
      message: message == const $CopyWithPlaceholder()
          ? _value.message
          // ignore: cast_nullable_to_non_nullable
          : message as String?,
      error: error == const $CopyWithPlaceholder()
          ? _value.error
          // ignore: cast_nullable_to_non_nullable
          : error as String?,
    );
  }
}

extension $AccountConnectStatusCopyWith on AccountConnectStatus {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAccountConnectStatus.copyWith(...)` or `instanceOfAccountConnectStatus.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AccountConnectStatusCWProxy get copyWith =>
      _$AccountConnectStatusCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountConnectStatus _$AccountConnectStatusFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AccountConnectStatus', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['status']);
  final val = AccountConnectStatus(
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$AccountConnectStatusStatusEnumEnumMap, v),
    ),
    account: $checkedConvert(
      'account',
      (v) => v == null
          ? null
          : IntegrationAccount.fromJson(v as Map<String, dynamic>),
    ),
    existingAccount: $checkedConvert(
      'existing_account',
      (v) => v == null
          ? null
          : IntegrationAccount.fromJson(v as Map<String, dynamic>),
    ),
    message: $checkedConvert('message', (v) => v as String?),
    error: $checkedConvert('error', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'existingAccount': 'existing_account'});

Map<String, dynamic> _$AccountConnectStatusToJson(
  AccountConnectStatus instance,
) => <String, dynamic>{
  'status': _$AccountConnectStatusStatusEnumEnumMap[instance.status]!,
  'account': ?instance.account?.toJson(),
  'existing_account': ?instance.existingAccount?.toJson(),
  'message': ?instance.message,
  'error': ?instance.error,
};

const _$AccountConnectStatusStatusEnumEnumMap = {
  AccountConnectStatusStatusEnum.pending: 'pending',
  AccountConnectStatusStatusEnum.connected: 'connected',
  AccountConnectStatusStatusEnum.error: 'error',
  AccountConnectStatusStatusEnum.duplicate: 'duplicate',
};
