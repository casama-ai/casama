// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_failed_run.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminFailedRunCWProxy {
  AdminFailedRun id(String id);

  AdminFailedRun createdAt(DateTime createdAt);

  AdminFailedRun orgId(String orgId);

  AdminFailedRun orgName(String? orgName);

  AdminFailedRun userId(String? userId);

  AdminFailedRun userEmail(String? userEmail);

  AdminFailedRun botId(String? botId);

  AdminFailedRun botName(String? botName);

  AdminFailedRun trigger(String? trigger);

  AdminFailedRun model(String? model);

  AdminFailedRun errorCode(String? errorCode);

  AdminFailedRun errorMessage(String? errorMessage);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRun(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRun(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminFailedRun call({
    String id,
    DateTime createdAt,
    String orgId,
    String? orgName,
    String? userId,
    String? userEmail,
    String? botId,
    String? botName,
    String? trigger,
    String? model,
    String? errorCode,
    String? errorMessage,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminFailedRun.copyWith(...)` or call `instanceOfAdminFailedRun.copyWith.fieldName(value)` for a single field.
class _$AdminFailedRunCWProxyImpl implements _$AdminFailedRunCWProxy {
  const _$AdminFailedRunCWProxyImpl(this._value);

  final AdminFailedRun _value;

  @override
  AdminFailedRun id(String id) => call(id: id);

  @override
  AdminFailedRun createdAt(DateTime createdAt) => call(createdAt: createdAt);

  @override
  AdminFailedRun orgId(String orgId) => call(orgId: orgId);

  @override
  AdminFailedRun orgName(String? orgName) => call(orgName: orgName);

  @override
  AdminFailedRun userId(String? userId) => call(userId: userId);

  @override
  AdminFailedRun userEmail(String? userEmail) => call(userEmail: userEmail);

  @override
  AdminFailedRun botId(String? botId) => call(botId: botId);

  @override
  AdminFailedRun botName(String? botName) => call(botName: botName);

  @override
  AdminFailedRun trigger(String? trigger) => call(trigger: trigger);

  @override
  AdminFailedRun model(String? model) => call(model: model);

  @override
  AdminFailedRun errorCode(String? errorCode) => call(errorCode: errorCode);

  @override
  AdminFailedRun errorMessage(String? errorMessage) =>
      call(errorMessage: errorMessage);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminFailedRun(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminFailedRun(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminFailedRun call({
    Object? id = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? orgId = const $CopyWithPlaceholder(),
    Object? orgName = const $CopyWithPlaceholder(),
    Object? userId = const $CopyWithPlaceholder(),
    Object? userEmail = const $CopyWithPlaceholder(),
    Object? botId = const $CopyWithPlaceholder(),
    Object? botName = const $CopyWithPlaceholder(),
    Object? trigger = const $CopyWithPlaceholder(),
    Object? model = const $CopyWithPlaceholder(),
    Object? errorCode = const $CopyWithPlaceholder(),
    Object? errorMessage = const $CopyWithPlaceholder(),
  }) {
    return AdminFailedRun(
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
      orgName: orgName == const $CopyWithPlaceholder()
          ? _value.orgName
          // ignore: cast_nullable_to_non_nullable
          : orgName as String?,
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String?,
      userEmail: userEmail == const $CopyWithPlaceholder()
          ? _value.userEmail
          // ignore: cast_nullable_to_non_nullable
          : userEmail as String?,
      botId: botId == const $CopyWithPlaceholder()
          ? _value.botId
          // ignore: cast_nullable_to_non_nullable
          : botId as String?,
      botName: botName == const $CopyWithPlaceholder()
          ? _value.botName
          // ignore: cast_nullable_to_non_nullable
          : botName as String?,
      trigger: trigger == const $CopyWithPlaceholder()
          ? _value.trigger
          // ignore: cast_nullable_to_non_nullable
          : trigger as String?,
      model: model == const $CopyWithPlaceholder()
          ? _value.model
          // ignore: cast_nullable_to_non_nullable
          : model as String?,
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

extension $AdminFailedRunCopyWith on AdminFailedRun {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminFailedRun.copyWith(...)` or `instanceOfAdminFailedRun.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminFailedRunCWProxy get copyWith => _$AdminFailedRunCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminFailedRun _$AdminFailedRunFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AdminFailedRun',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'id',
            'created_at',
            'org_id',
            'org_name',
            'user_id',
            'user_email',
            'bot_id',
            'bot_name',
            'trigger',
            'model',
            'error_code',
            'error_message',
          ],
        );
        final val = AdminFailedRun(
          id: $checkedConvert('id', (v) => v as String),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
          orgId: $checkedConvert('org_id', (v) => v as String),
          orgName: $checkedConvert('org_name', (v) => v as String?),
          userId: $checkedConvert('user_id', (v) => v as String?),
          userEmail: $checkedConvert('user_email', (v) => v as String?),
          botId: $checkedConvert('bot_id', (v) => v as String?),
          botName: $checkedConvert('bot_name', (v) => v as String?),
          trigger: $checkedConvert('trigger', (v) => v as String?),
          model: $checkedConvert('model', (v) => v as String?),
          errorCode: $checkedConvert('error_code', (v) => v as String?),
          errorMessage: $checkedConvert('error_message', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'createdAt': 'created_at',
        'orgId': 'org_id',
        'orgName': 'org_name',
        'userId': 'user_id',
        'userEmail': 'user_email',
        'botId': 'bot_id',
        'botName': 'bot_name',
        'errorCode': 'error_code',
        'errorMessage': 'error_message',
      },
    );

Map<String, dynamic> _$AdminFailedRunToJson(AdminFailedRun instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt.toIso8601String(),
      'org_id': instance.orgId,
      'org_name': instance.orgName,
      'user_id': instance.userId,
      'user_email': instance.userEmail,
      'bot_id': instance.botId,
      'bot_name': instance.botName,
      'trigger': instance.trigger,
      'model': instance.model,
      'error_code': instance.errorCode,
      'error_message': instance.errorMessage,
    };
