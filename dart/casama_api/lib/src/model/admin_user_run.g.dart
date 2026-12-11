// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_run.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserRunCWProxy {
  AdminUserRun id(String id);

  AdminUserRun createdAt(DateTime createdAt);

  AdminUserRun orgId(String orgId);

  AdminUserRun botId(String? botId);

  AdminUserRun botName(String? botName);

  AdminUserRun status(String status);

  AdminUserRun trigger(String? trigger);

  AdminUserRun costUsd(num costUsd);

  AdminUserRun errorCode(String? errorCode);

  AdminUserRun errorMessage(String? errorMessage);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserRun(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserRun(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserRun call({
    String id,
    DateTime createdAt,
    String orgId,
    String? botId,
    String? botName,
    String status,
    String? trigger,
    num costUsd,
    String? errorCode,
    String? errorMessage,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserRun.copyWith(...)` or call `instanceOfAdminUserRun.copyWith.fieldName(value)` for a single field.
class _$AdminUserRunCWProxyImpl implements _$AdminUserRunCWProxy {
  const _$AdminUserRunCWProxyImpl(this._value);

  final AdminUserRun _value;

  @override
  AdminUserRun id(String id) => call(id: id);

  @override
  AdminUserRun createdAt(DateTime createdAt) => call(createdAt: createdAt);

  @override
  AdminUserRun orgId(String orgId) => call(orgId: orgId);

  @override
  AdminUserRun botId(String? botId) => call(botId: botId);

  @override
  AdminUserRun botName(String? botName) => call(botName: botName);

  @override
  AdminUserRun status(String status) => call(status: status);

  @override
  AdminUserRun trigger(String? trigger) => call(trigger: trigger);

  @override
  AdminUserRun costUsd(num costUsd) => call(costUsd: costUsd);

  @override
  AdminUserRun errorCode(String? errorCode) => call(errorCode: errorCode);

  @override
  AdminUserRun errorMessage(String? errorMessage) =>
      call(errorMessage: errorMessage);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserRun(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserRun(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserRun call({
    Object? id = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? botName = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? trigger = const $CopyWithPlaceholder(),
    Object? costUsd = const $CopyWithPlaceholder(),
    Object? errorCode = const $CopyWithPlaceholder(),
    Object? errorMessage = const $CopyWithPlaceholder(),
  }) {
    return AdminUserRun(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      orgId: orgId == const $CopyWithPlaceholder() || orgId == null
          ? _value.orgId
          // ignore: cast_nullable_to_non_nullable
          : orgId as String,
      botId: botId == const $CopyWithPlaceholder()
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String?,
      botName: botName == const $CopyWithPlaceholder()
          ? _value.botName
          // ignore: cast_nullable_to_non_nullable
          : botName as String?,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String,
      trigger: trigger == const $CopyWithPlaceholder()
          ? _value.trigger
          // ignore: cast_nullable_to_non_nullable
          : trigger as String?,
      costUsd: costUsd == const $CopyWithPlaceholder() || costUsd == null
          ? _value.costUsd
          // ignore: cast_nullable_to_non_nullable
          : costUsd as num,
      errorCode: errorCode == const $CopyWithPlaceholder()
          ? _value.errorCode
          // ignore: cast_nullable_to_non_nullable
          : errorCode as String?,
      errorMessage: errorMessage == const $CopyWithPlaceholder()
          ? _value.errorMessage
          // ignore: cast_nullable_to_non_nullable
          : errorMessage as String?,
    );
  }
}

extension $AdminUserRunCopyWith on AdminUserRun {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserRun.copyWith(...)` or `instanceOfAdminUserRun.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserRunCWProxy get copyWith => _$AdminUserRunCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserRun _$AdminUserRunFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminUserRun',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'created_at',
            'org_id',
            'bot_id',
            'bot_name',
            'status',
            'trigger',
            'cost_usd',
            'error_code',
            'error_message',
          ],
        );
        final val = AdminUserRun(
          id: $checkedConvert('id', (v) => v as String),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
          orgId: $checkedConvert('org_id', (v) => v as String),
          botId: $checkedConvert('bot_id', (v) => v as String?),
          botName: $checkedConvert('bot_name', (v) => v as String?),
          status: $checkedConvert('status', (v) => v as String),
          trigger: $checkedConvert('trigger', (v) => v as String?),
          costUsd: $checkedConvert('cost_usd', (v) => v as num),
          errorCode: $checkedConvert('error_code', (v) => v as String?),
          errorMessage: $checkedConvert('error_message', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'createdAt': 'created_at',
        'orgId': 'org_id',
        'botId': 'bot_id',
        'botName': 'bot_name',
        'costUsd': 'cost_usd',
        'errorCode': 'error_code',
        'errorMessage': 'error_message',
      },
    );

Map<String, dynamic> _$AdminUserRunToJson(AdminUserRun instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'org_id': instance.orgId,
      'bot_id': instance.botId,
      'bot_name': instance.botName,
      'status': instance.status,
      'trigger': instance.trigger,
      'cost_usd': instance.costUsd,
      'error_code': instance.errorCode,
      'error_message': instance.errorMessage,
    };
