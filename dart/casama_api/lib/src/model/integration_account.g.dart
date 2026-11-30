// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'integration_account.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$IntegrationAccountCWProxy {
  IntegrationAccount id(String id);

  IntegrationAccount integrationId(String integrationId);

  IntegrationAccount providerAccountId(String providerAccountId);

  IntegrationAccount toolkit(String toolkit);

  IntegrationAccount appId(String? appId);

  IntegrationAccount label(String? label);

  IntegrationAccount accountIdentifier(String? accountIdentifier);

  IntegrationAccount accountKey(String accountKey);

  IntegrationAccount status(IntegrationAccountStatusEnum status);

  IntegrationAccount isDefault(bool isDefault);

  IntegrationAccount authMode(IntegrationAccountAuthModeEnum? authMode);

  IntegrationAccount reconnectRecommended(bool? reconnectRecommended);

  IntegrationAccount botIds(List<String>? botIds);

  IntegrationAccount createdAt(DateTime? createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `IntegrationAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// IntegrationAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  IntegrationAccount call({
    String id,
    String integrationId,
    String providerAccountId,
    String toolkit,
    String? appId,
    String? label,
    String? accountIdentifier,
    String accountKey,
    IntegrationAccountStatusEnum status,
    bool isDefault,
    IntegrationAccountAuthModeEnum? authMode,
    bool? reconnectRecommended,
    List<String>? botIds,
    DateTime? createdAt,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfIntegrationAccount.copyWith(...)` or call `instanceOfIntegrationAccount.copyWith.fieldName(value)` for a single field.
class _$IntegrationAccountCWProxyImpl implements _$IntegrationAccountCWProxy {
  const _$IntegrationAccountCWProxyImpl(this._value);

  final IntegrationAccount _value;

  @override
  IntegrationAccount id(String id) => call(id: id);

  @override
  IntegrationAccount integrationId(String integrationId) =>
      call(integrationId: integrationId);

  @override
  IntegrationAccount providerAccountId(String providerAccountId) =>
      call(providerAccountId: providerAccountId);

  @override
  IntegrationAccount toolkit(String toolkit) => call(toolkit: toolkit);

  @override
  IntegrationAccount appId(String? appId) => call(appId: appId);

  @override
  IntegrationAccount label(String? label) => call(label: label);

  @override
  IntegrationAccount accountIdentifier(String? accountIdentifier) =>
      call(accountIdentifier: accountIdentifier);

  @override
  IntegrationAccount accountKey(String accountKey) =>
      call(accountKey: accountKey);

  @override
  IntegrationAccount status(IntegrationAccountStatusEnum status) =>
      call(status: status);

  @override
  IntegrationAccount isDefault(bool isDefault) => call(isDefault: isDefault);

  @override
  IntegrationAccount authMode(IntegrationAccountAuthModeEnum? authMode) =>
      call(authMode: authMode);

  @override
  IntegrationAccount reconnectRecommended(bool? reconnectRecommended) =>
      call(reconnectRecommended: reconnectRecommended);

  @override
  IntegrationAccount botIds(List<String>? botIds) => call(botIds: botIds);

  @override
  IntegrationAccount createdAt(DateTime? createdAt) =>
      call(createdAt: createdAt);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `IntegrationAccount(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// IntegrationAccount(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  IntegrationAccount call({
    Object? id = const $CopyWithPlaceholder(),
    Object? integrationId = const $CopyWithPlaceholder(),
    Object? providerAccountId = const $CopyWithPlaceholder(),
    Object? toolkit = const $CopyWithPlaceholder(),
    Object? appId = const $CopyWithPlaceholder(),
    Object? label = const $CopyWithPlaceholder(),
    Object? accountIdentifier = const $CopyWithPlaceholder(),
    Object? accountKey = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? isDefault = const $CopyWithPlaceholder(),
    Object? authMode = const $CopyWithPlaceholder(),
    Object? reconnectRecommended = const $CopyWithPlaceholder(),
    Object? botIds = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return IntegrationAccount(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      integrationId:
          integrationId == const $CopyWithPlaceholder() || integrationId == null
          ? _value.integrationId
          // ignore: cast_nullable_to_non_nullable
          : integrationId as String,
      providerAccountId:
          providerAccountId == const $CopyWithPlaceholder() ||
              providerAccountId == null
          ? _value.providerAccountId
          // ignore: cast_nullable_to_non_nullable
          : providerAccountId as String,
      toolkit: toolkit == const $CopyWithPlaceholder() || toolkit == null
          ? _value.toolkit
          // ignore: cast_nullable_to_non_nullable
          : toolkit as String,
      appId: appId == const $CopyWithPlaceholder()
          ? _value.appId
          // ignore: cast_nullable_to_non_nullable
          : appId as String?,
      label: label == const $CopyWithPlaceholder()
          ? _value.label
          // ignore: cast_nullable_to_non_nullable
          : label as String?,
      accountIdentifier: accountIdentifier == const $CopyWithPlaceholder()
          ? _value.accountIdentifier
          // ignore: cast_nullable_to_non_nullable
          : accountIdentifier as String?,
      accountKey:
          accountKey == const $CopyWithPlaceholder() || accountKey == null
          ? _value.accountKey
          // ignore: cast_nullable_to_non_nullable
          : accountKey as String,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as IntegrationAccountStatusEnum,
      isDefault: isDefault == const $CopyWithPlaceholder() || isDefault == null
          ? _value.isDefault
          // ignore: cast_nullable_to_non_nullable
          : isDefault as bool,
      authMode: authMode == const $CopyWithPlaceholder()
          ? _value.authMode
          // ignore: cast_nullable_to_non_nullable
          : authMode as IntegrationAccountAuthModeEnum?,
      reconnectRecommended: reconnectRecommended == const $CopyWithPlaceholder()
          ? _value.reconnectRecommended
          // ignore: cast_nullable_to_non_nullable
          : reconnectRecommended as bool?,
      botIds: botIds == const $CopyWithPlaceholder()
          ? _value.botIds
          // ignore: cast_nullable_to_non_nullable
          : botIds as List<String>?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime?,
    );
  }
}

extension $IntegrationAccountCopyWith on IntegrationAccount {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfIntegrationAccount.copyWith(...)` or `instanceOfIntegrationAccount.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$IntegrationAccountCWProxy get copyWith =>
      _$IntegrationAccountCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IntegrationAccount _$IntegrationAccountFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'IntegrationAccount',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'integration_id',
            'provider_account_id',
            'toolkit',
            'account_key',
            'status',
            'is_default',
          ],
        );
        final val = IntegrationAccount(
          id: $checkedConvert('id', (v) => v as String),
          integrationId: $checkedConvert('integration_id', (v) => v as String),
          providerAccountId: $checkedConvert(
            'provider_account_id',
            (v) => v as String,
          ),
          toolkit: $checkedConvert('toolkit', (v) => v as String),
          appId: $checkedConvert('app_id', (v) => v as String?),
          label: $checkedConvert('label', (v) => v as String?),
          accountIdentifier: $checkedConvert(
            'account_identifier',
            (v) => v as String?,
          ),
          accountKey: $checkedConvert('account_key', (v) => v as String),
          status: $checkedConvert(
            'status',
            (v) => $enumDecode(_$IntegrationAccountStatusEnumEnumMap, v),
          ),
          isDefault: $checkedConvert('is_default', (v) => v as bool),
          authMode: $checkedConvert(
            'auth_mode',
            (v) =>
                $enumDecodeNullable(_$IntegrationAccountAuthModeEnumEnumMap, v),
          ),
          reconnectRecommended: $checkedConvert(
            'reconnect_recommended',
            (v) => v as bool?,
          ),
          botIds: $checkedConvert(
            'bot_ids',
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          createdAt: $checkedConvert(
            'created_at',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'integrationId': 'integration_id',
        'providerAccountId': 'provider_account_id',
        'appId': 'app_id',
        'accountIdentifier': 'account_identifier',
        'accountKey': 'account_key',
        'isDefault': 'is_default',
        'authMode': 'auth_mode',
        'reconnectRecommended': 'reconnect_recommended',
        'botIds': 'bot_ids',
        'createdAt': 'created_at',
      },
    );

Map<String, dynamic> _$IntegrationAccountToJson(IntegrationAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'integration_id': instance.integrationId,
      'provider_account_id': instance.providerAccountId,
      'toolkit': instance.toolkit,
      'app_id': ?instance.appId,
      'label': ?instance.label,
      'account_identifier': ?instance.accountIdentifier,
      'account_key': instance.accountKey,
      'status': _$IntegrationAccountStatusEnumEnumMap[instance.status]!,
      'is_default': instance.isDefault,
      'auth_mode': ?_$IntegrationAccountAuthModeEnumEnumMap[instance.authMode],
      'reconnect_recommended': ?instance.reconnectRecommended,
      'bot_ids': ?instance.botIds,
      'created_at': ?instance.createdAt?.toIso8601String(),
    };

const _$IntegrationAccountStatusEnumEnumMap = {
  IntegrationAccountStatusEnum.pending: 'pending',
  IntegrationAccountStatusEnum.connected: 'connected',
  IntegrationAccountStatusEnum.error: 'error',
};

const _$IntegrationAccountAuthModeEnumEnumMap = {
  IntegrationAccountAuthModeEnum.managed: 'managed',
  IntegrationAccountAuthModeEnum.custom: 'custom',
};
