// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_account.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProviderAccountCWProxy {
  ProviderAccount app(String app);

  ProviderAccount status(ProviderAccountStatusEnum status);

  ProviderAccount reconnectRecommended(bool? reconnectRecommended);

  ProviderAccount id(String? id);

  ProviderAccount providerAccountId(String? providerAccountId);

  ProviderAccount label(String? label);

  ProviderAccount accountIdentifier(String? accountIdentifier);

  ProviderAccount accountKey(String? accountKey);

  ProviderAccount isDefault(bool? isDefault);

  ProviderAccount authMode(ProviderAccountAuthModeEnum? authMode);

  ProviderAccount botIds(List<String>? botIds);

  ProviderAccount createdAt(String? createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  ProviderAccount call({
    String app,
    ProviderAccountStatusEnum status,
    bool? reconnectRecommended,
    String? id,
    String? providerAccountId,
    String? label,
    String? accountIdentifier,
    String? accountKey,
    bool? isDefault,
    ProviderAccountAuthModeEnum? authMode,
    List<String>? botIds,
    String? createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfProviderAccount.copyWith(...)` or call `instanceOfProviderAccount.copyWith.fieldName(value)` for a single field.
class _$ProviderAccountCWProxyImpl implements _$ProviderAccountCWProxy {
  const _$ProviderAccountCWProxyImpl(this._value);

  final ProviderAccount _value;

  @override
  ProviderAccount app(String app) => call(app: app);

  @override
  ProviderAccount status(ProviderAccountStatusEnum status) =>
      call(status: status);

  @override
  ProviderAccount reconnectRecommended(bool? reconnectRecommended) =>
      call(reconnectRecommended: reconnectRecommended);

  @override
  ProviderAccount id(String? id) => call(id: id);

  @override
  ProviderAccount providerAccountId(String? providerAccountId) =>
      call(providerAccountId: providerAccountId);

  @override
  ProviderAccount label(String? label) => call(label: label);

  @override
  ProviderAccount accountIdentifier(String? accountIdentifier) =>
      call(accountIdentifier: accountIdentifier);

  @override
  ProviderAccount accountKey(String? accountKey) =>
      call(accountKey: accountKey);

  @override
  ProviderAccount isDefault(bool? isDefault) => call(isDefault: isDefault);

  @override
  ProviderAccount authMode(ProviderAccountAuthModeEnum? authMode) =>
      call(authMode: authMode);

  @override
  ProviderAccount botIds(List<String>? botIds) => call(botIds: botIds);

  @override
  ProviderAccount createdAt(String? createdAt) => call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ProviderAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ProviderAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ProviderAccount call({
    Object? app = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? reconnectRecommended = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? providerAccountId = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? accountIdentifier = const $CopyWithPlaceholder(),
    Object? accountKey = const $CopyWithPlaceholder(),
    Object? isDefault = const $CopyWithPlaceholder(),
    Object? authMode = const $CopyWithPlaceholder(),
    Object? botIds = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return ProviderAccount(
      app: app == const $CopyWithPlaceholder() || app == null
          ? _value.app
          // ignore: cast_nullable_to_non_nullable
          : app as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as ProviderAccountStatusEnum,
      reconnectRecommended: reconnectRecommended == const $CopyWithPlaceholder()
          ? _value.reconnectRecommended
          // ignore: cast_nullable_to_non_nullable
          : reconnectRecommended as bool?,
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String?,
      providerAccountId: providerAccountId == const $CopyWithPlaceholder()
          ? _value.providerAccountId
          // ignore: cast_nullable_to_non_nullable
          : providerAccountId as String?,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String?,
      accountIdentifier: accountIdentifier == const $CopyWithPlaceholder()
          ? _value.accountIdentifier
          // ignore: cast_nullable_to_non_nullable
          : accountIdentifier as String?,
      accountKey: accountKey == const $CopyWithPlaceholder()
          ? _value.accountKey
          // ignore: cast_nullable_to_non_nullable
          : accountKey as String?,
      isDefault: isDefault == const $CopyWithPlaceholder()
          ? _value.isDefault
          // ignore: cast_nullable_to_non_nullable
          : isDefault as bool?,
      authMode: authMode == const $CopyWithPlaceholder()
          ? _value.authMode
          // ignore: cast_nullable_to_non_nullable
          : authMode as ProviderAccountAuthModeEnum?,
      botIds: botIds == const $CopyWithPlaceholder()
          ? _value.botIds
          // ignore: cast_nullable_to_non_nullable
          : botIds as List<String>?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as String?,
    );
  }
}

extension $ProviderAccountCopyWith on ProviderAccount {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfProviderAccount.copyWith(...)` or `instanceOfProviderAccount.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProviderAccountCWProxy get copyWith => _$ProviderAccountCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderAccount _$ProviderAccountFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ProviderAccount',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['app', 'status']);
        final val = ProviderAccount(
          app: $checkedConvert('app', (v) => v as String),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(_$ProviderAccountStatusEnumEnumMap, v),
          ),
          reconnectRecommended: $checkedConvert(
            'reconnect_recommended',
            (v) => v as bool?,
          ),
          id: $checkedConvert('id', (v) => v as String?),
          providerAccountId: $checkedConvert(
            'provider_account_id',
            (v) => v as String?,
          ),
          label: $checkedConvert('label', (v) => v as String?),
          accountIdentifier: $checkedConvert(
            'account_identifier',
            (v) => v as String?,
          ),
          accountKey: $checkedConvert('account_key', (v) => v as String?),
          isDefault: $checkedConvert('is_default', (v) => v as bool?),
          authMode: $checkedConvert(
            'auth_mode',
            (v) => $enumDecodeNullable(_$ProviderAccountAuthModeEnumEnumMap, v),
          ),
          botIds: $checkedConvert(
            'bot_ids',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          createdAt: $checkedConvert('created_at', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'reconnectRecommended': 'reconnect_recommended',
        'providerAccountId': 'provider_account_id',
        'accountIdentifier': 'account_identifier',
        'accountKey': 'account_key',
        'isDefault': 'is_default',
        'authMode': 'auth_mode',
        'botIds': 'bot_ids',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$ProviderAccountToJson(ProviderAccount instance) =>
    <String, dynamic>{
      'app': instance.app,
      'status': _$ProviderAccountStatusEnumEnumMap[instance.status]!,
      'reconnect_recommended': ?instance.reconnectRecommended,
      'id': ?instance.id,
      'provider_account_id': ?instance.providerAccountId,
      'label': ?instance.label,
      'account_identifier': ?instance.accountIdentifier,
      'account_key': ?instance.accountKey,
      'is_default': ?instance.isDefault,
      'auth_mode': ?_$ProviderAccountAuthModeEnumEnumMap[instance.authMode],
      'bot_ids': ?instance.botIds,
      'created_at': ?instance.createdAt,
    };

const _$ProviderAccountStatusEnumEnumMap = {
  ProviderAccountStatusEnum.connected: 'connected',
  ProviderAccountStatusEnum.pending: 'pending',
  ProviderAccountStatusEnum.error: 'error',
};

const _$ProviderAccountAuthModeEnumEnumMap = {
  ProviderAccountAuthModeEnum.managed: 'managed',
  ProviderAccountAuthModeEnum.custom: 'custom',
};
