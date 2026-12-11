//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'per_platform_build.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PerPlatformBuild {
  /// Returns a new [PerPlatformBuild] instance.
  PerPlatformBuild({

     this.ios,

     this.android,

     this.macos,

     this.windows,

     this.linux,

     this.web,

     this.chrome,
  });

          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'ios',
    required: false,
    includeIfNull: false,
  )


  final int? ios;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'android',
    required: false,
    includeIfNull: false,
  )


  final int? android;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'macos',
    required: false,
    includeIfNull: false,
  )


  final int? macos;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'windows',
    required: false,
    includeIfNull: false,
  )


  final int? windows;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'linux',
    required: false,
    includeIfNull: false,
  )


  final int? linux;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'web',
    required: false,
    includeIfNull: false,
  )


  final int? web;



          // minimum: 1
          // maximum: 10000000
  @JsonKey(
    
    name: r'chrome',
    required: false,
    includeIfNull: false,
  )


  final int? chrome;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PerPlatformBuild &&
      other.ios == ios &&
      other.android == android &&
      other.macos == macos &&
      other.windows == windows &&
      other.linux == linux &&
      other.web == web &&
      other.chrome == chrome;

    @override
    int get hashCode =>
        ios.hashCode +
        android.hashCode +
        macos.hashCode +
        windows.hashCode +
        linux.hashCode +
        web.hashCode +
        chrome.hashCode;

  factory PerPlatformBuild.fromJson(Map<String, dynamic> json) => _$PerPlatformBuildFromJson(json);

  Map<String, dynamic> toJson() => _$PerPlatformBuildToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

