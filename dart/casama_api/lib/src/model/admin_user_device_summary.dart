//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_device_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDeviceSummary {
  /// Returns a new [AdminUserDeviceSummary] instance.
  AdminUserDeviceSummary({

    required  this.id,

    required  this.platform,

    required  this.appVersion,

    required  this.lastSeenAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: false,
  )


  final String platform;



  @JsonKey(
    
    name: r'app_version',
    required: true,
    includeIfNull: true,
  )


  final String? appVersion;



  @JsonKey(
    
    name: r'last_seen_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastSeenAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDeviceSummary &&
      other.id == id &&
      other.platform == platform &&
      other.appVersion == appVersion &&
      other.lastSeenAt == lastSeenAt;

    @override
    int get hashCode =>
        id.hashCode +
        platform.hashCode +
        (appVersion == null ? 0 : appVersion.hashCode) +
        (lastSeenAt == null ? 0 : lastSeenAt.hashCode);

  factory AdminUserDeviceSummary.fromJson(Map<String, dynamic> json) => _$AdminUserDeviceSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDeviceSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

