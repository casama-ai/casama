// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wipe_user_result.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$WipeUserResultCWProxy {
  WipeUserResult email(String? email);

  WipeUserResult orgsDeleted(int orgsDeleted);

  WipeUserResult botsDeleted(int botsDeleted);

  WipeUserResult computersDeleted(int computersDeleted);

  WipeUserResult resetEligibility(bool resetEligibility);

  WipeUserResult storePlans(List<WipeUserResultStorePlansInner> storePlans);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserResult(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserResult(...).copyWith(id: 12, name: "My name")
  /// ```
  WipeUserResult call({
    String? email,
    int orgsDeleted,
    int botsDeleted,
    int computersDeleted,
    bool resetEligibility,
    List<WipeUserResultStorePlansInner> storePlans,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfWipeUserResult.copyWith(...)` or call `instanceOfWipeUserResult.copyWith.fieldName(value)` for a single field.
class _$WipeUserResultCWProxyImpl implements _$WipeUserResultCWProxy {
  const _$WipeUserResultCWProxyImpl(this._value);

  final WipeUserResult _value;

  @override
  WipeUserResult email(String? email) => call(email: email);

  @override
  WipeUserResult orgsDeleted(int orgsDeleted) => call(orgsDeleted: orgsDeleted);

  @override
  WipeUserResult botsDeleted(int botsDeleted) => call(botsDeleted: botsDeleted);

  @override
  WipeUserResult computersDeleted(int computersDeleted) =>
      call(computersDeleted: computersDeleted);

  @override
  WipeUserResult resetEligibility(bool resetEligibility) =>
      call(resetEligibility: resetEligibility);

  @override
  WipeUserResult storePlans(List<WipeUserResultStorePlansInner> storePlans) =>
      call(storePlans: storePlans);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `WipeUserResult(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// WipeUserResult(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  WipeUserResult call({
    Object? email = const $CopyWithPlaceholder(),
    Object? orgsDeleted = const $CopyWithPlaceholder(),
    Object? botsDeleted = const $CopyWithPlaceholder(),
    Object? computersDeleted = const $CopyWithPlaceholder(),
    Object? resetEligibility = const $CopyWithPlaceholder(),
    Object? storePlans = const $CopyWithPlaceholder(),
  }) {
    return WipeUserResult(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String?,
      orgsDeleted:
          orgsDeleted == const $CopyWithPlaceholder() || orgsDeleted == null
          ? _value.orgsDeleted
          // ignore: cast_nullable_to_non_nullable
          : orgsDeleted as int,
      botsDeleted:
          botsDeleted == const $CopyWithPlaceholder() || botsDeleted == null
          ? _value.botsDeleted
          // ignore: cast_nullable_to_non_nullable
          : botsDeleted as int,
      computersDeleted:
          computersDeleted == const $CopyWithPlaceholder() ||
              computersDeleted == null
          ? _value.computersDeleted
          // ignore: cast_nullable_to_non_nullable
          : computersDeleted as int,
      resetEligibility:
          resetEligibility == const $CopyWithPlaceholder() ||
              resetEligibility == null
          ? _value.resetEligibility
          // ignore: cast_nullable_to_non_nullable
          : resetEligibility as bool,
      storePlans:
          storePlans == const $CopyWithPlaceholder() || storePlans == null
          ? _value.storePlans
          // ignore: cast_nullable_to_non_nullable
          : storePlans as List<WipeUserResultStorePlansInner>,
    );
  }
}

extension $WipeUserResultCopyWith on WipeUserResult {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfWipeUserResult.copyWith(...)` or `instanceOfWipeUserResult.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$WipeUserResultCWProxy get copyWith => _$WipeUserResultCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WipeUserResult _$WipeUserResultFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'WipeUserResult',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'email',
        'orgs_deleted',
        'bots_deleted',
        'computers_deleted',
        'reset_eligibility',
        'store_plans',
      ],
    );
    final val = WipeUserResult(
      email: $checkedConvert('email', (v) => v as String?),
      orgsDeleted: $checkedConvert('orgs_deleted', (v) => (v as num).toInt()),
      botsDeleted: $checkedConvert('bots_deleted', (v) => (v as num).toInt()),
      computersDeleted: $checkedConvert(
        'computers_deleted',
        (v) => (v as num).toInt(),
      ),
      resetEligibility: $checkedConvert('reset_eligibility', (v) => v as bool),
      storePlans: $checkedConvert(
        'store_plans',
        (v) => (v as List<dynamic>)
            .map(
              (e) => WipeUserResultStorePlansInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'orgsDeleted': 'orgs_deleted',
    'botsDeleted': 'bots_deleted',
    'computersDeleted': 'computers_deleted',
    'resetEligibility': 'reset_eligibility',
    'storePlans': 'store_plans',
  },
);

Map<String, dynamic> _$WipeUserResultToJson(WipeUserResult instance) =>
    <String, dynamic>{
      'email': instance.email,
      'orgs_deleted': instance.orgsDeleted,
      'bots_deleted': instance.botsDeleted,
      'computers_deleted': instance.computersDeleted,
      'reset_eligibility': instance.resetEligibility,
      'store_plans': instance.storePlans.map((e) => e.toJson()).toList(),
    };
