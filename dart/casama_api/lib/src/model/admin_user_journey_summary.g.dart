// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_journey_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUserJourneySummaryCWProxy {
  AdminUserJourneySummary id(String id);

  AdminUserJourneySummary source_(String? source_);

  AdminUserJourneySummary medium(String? medium);

  AdminUserJourneySummary campaign(String? campaign);

  AdminUserJourneySummary country(String? country);

  AdminUserJourneySummary platform(String? platform);

  AdminUserJourneySummary distribution(String? distribution);

  AdminUserJourneySummary appVersion(String? appVersion);

  AdminUserJourneySummary steps(AdminUserJourneySummarySteps steps);

  AdminUserJourneySummary events(List<AdminUserJourneyEvent> events);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneySummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneySummary(...).copyWith(id: 12, name: "My name")
  /// ```
  AdminUserJourneySummary call({
    String id,
    String? source_,
    String? medium,
    String? campaign,
    String? country,
    String? platform,
    String? distribution,
    String? appVersion,
    AdminUserJourneySummarySteps steps,
    List<AdminUserJourneyEvent> events,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAdminUserJourneySummary.copyWith(...)` or call `instanceOfAdminUserJourneySummary.copyWith.fieldName(value)` for a single field.
class _$AdminUserJourneySummaryCWProxyImpl
    implements _$AdminUserJourneySummaryCWProxy {
  const _$AdminUserJourneySummaryCWProxyImpl(this._value);

  final AdminUserJourneySummary _value;

  @override
  AdminUserJourneySummary id(String id) => call(id: id);

  @override
  AdminUserJourneySummary source_(String? source_) => call(source_: source_);

  @override
  AdminUserJourneySummary medium(String? medium) => call(medium: medium);

  @override
  AdminUserJourneySummary campaign(String? campaign) =>
      call(campaign: campaign);

  @override
  AdminUserJourneySummary country(String? country) => call(country: country);

  @override
  AdminUserJourneySummary platform(String? platform) =>
      call(platform: platform);

  @override
  AdminUserJourneySummary distribution(String? distribution) =>
      call(distribution: distribution);

  @override
  AdminUserJourneySummary appVersion(String? appVersion) =>
      call(appVersion: appVersion);

  @override
  AdminUserJourneySummary steps(AdminUserJourneySummarySteps steps) =>
      call(steps: steps);

  @override
  AdminUserJourneySummary events(List<AdminUserJourneyEvent> events) =>
      call(events: events);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AdminUserJourneySummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AdminUserJourneySummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AdminUserJourneySummary call({
    Object? id = const $CopyWithPlaceholder(),
    Object? source_ = const $CopyWithPlaceholder(),
    Object? medium = const $CopyWithPlaceholder(),
    Object? campaign = const $CopyWithPlaceholder(),
    Object? country = const $CopyWithPlaceholder(),
    Object? platform = const $CopyWithPlaceholder(),
    Object? distribution = const $CopyWithPlaceholder(),
    Object? appVersion = const $CopyWithPlaceholder(),
    Object? steps = const $CopyWithPlaceholder(),
    Object? events = const $CopyWithPlaceholder(),
  }) {
    return AdminUserJourneySummary(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      source_: source_ == const $CopyWithPlaceholder()
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as String?,
      medium: medium == const $CopyWithPlaceholder()
          ? _value.medium
          // ignore: cast_nullable_to_non_nullable
          : medium as String?,
      campaign: campaign == const $CopyWithPlaceholder()
          ? _value.campaign
          // ignore: cast_nullable_to_non_nullable
          : campaign as String?,
      country: country == const $CopyWithPlaceholder()
          ? _value.country
          // ignore: cast_nullable_to_non_nullable
          : country as String?,
      platform: platform == const $CopyWithPlaceholder()
          ? _value.platform
          // ignore: cast_nullable_to_non_nullable
          : platform as String?,
      distribution: distribution == const $CopyWithPlaceholder()
          ? _value.distribution
          // ignore: cast_nullable_to_non_nullable
          : distribution as String?,
      appVersion: appVersion == const $CopyWithPlaceholder()
          ? _value.appVersion
          // ignore: cast_nullable_to_non_nullable
          : appVersion as String?,
      steps: steps == const $CopyWithPlaceholder() || steps == null
          ? _value.steps
          // ignore: cast_nullable_to_non_nullable
          : steps as AdminUserJourneySummarySteps,
      events: events == const $CopyWithPlaceholder() || events == null
          ? _value.events
          // ignore: cast_nullable_to_non_nullable
          : events as List<AdminUserJourneyEvent>,
    );
  }
}

extension $AdminUserJourneySummaryCopyWith on AdminUserJourneySummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAdminUserJourneySummary.copyWith(...)` or `instanceOfAdminUserJourneySummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUserJourneySummaryCWProxy get copyWith =>
      _$AdminUserJourneySummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUserJourneySummary _$AdminUserJourneySummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminUserJourneySummary', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'source',
      'medium',
      'campaign',
      'country',
      'platform',
      'distribution',
      'app_version',
      'steps',
      'events',
    ],
  );
  final val = AdminUserJourneySummary(
    id: $checkedConvert('id', (v) => v as String),
    source_: $checkedConvert('source', (v) => v as String?),
    medium: $checkedConvert('medium', (v) => v as String?),
    campaign: $checkedConvert('campaign', (v) => v as String?),
    country: $checkedConvert('country', (v) => v as String?),
    platform: $checkedConvert('platform', (v) => v as String?),
    distribution: $checkedConvert('distribution', (v) => v as String?),
    appVersion: $checkedConvert('app_version', (v) => v as String?),
    steps: $checkedConvert(
      'steps',
      (v) => AdminUserJourneySummarySteps.fromJson(v as Map<String, dynamic>),
    ),
    events: $checkedConvert(
      'events',
      (v) => (v as List<dynamic>)
          .map((e) => AdminUserJourneyEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'source_': 'source', 'appVersion': 'app_version'});

Map<String, dynamic> _$AdminUserJourneySummaryToJson(
  AdminUserJourneySummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source_,
  'medium': instance.medium,
  'campaign': instance.campaign,
  'country': instance.country,
  'platform': instance.platform,
  'distribution': instance.distribution,
  'app_version': instance.appVersion,
  'steps': instance.steps.toJson(),
  'events': instance.events.map((e) => e.toJson()).toList(),
};
