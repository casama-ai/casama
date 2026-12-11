//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'set_analytics_instance_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SetAnalyticsInstanceRequest {
  /// Returns a new [SetAnalyticsInstanceRequest] instance.
  SetAnalyticsInstanceRequest({

    required  this.platform,

    required  this.appInstanceId,
  });

  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: false,
  )


  final SetAnalyticsInstanceRequestPlatformEnum platform;



  @JsonKey(
    
    name: r'app_instance_id',
    required: true,
    includeIfNull: false,
  )


  final String appInstanceId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SetAnalyticsInstanceRequest &&
      other.platform == platform &&
      other.appInstanceId == appInstanceId;

    @override
    int get hashCode =>
        platform.hashCode +
        appInstanceId.hashCode;

  factory SetAnalyticsInstanceRequest.fromJson(Map<String, dynamic> json) => _$SetAnalyticsInstanceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetAnalyticsInstanceRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum SetAnalyticsInstanceRequestPlatformEnum {
@JsonValue(r'android')
android(r'android'),
@JsonValue(r'ios')
ios(r'ios'),
@JsonValue(r'macos')
macos(r'macos');

const SetAnalyticsInstanceRequestPlatformEnum(this.value);

final String value;

@override
String toString() => value;
}


