//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/builds_in_use_build.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'builds_in_use_platform.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BuildsInUsePlatform {
  /// Returns a new [BuildsInUsePlatform] instance.
  BuildsInUsePlatform({

    required  this.platform,

    required  this.distribution,

    required  this.active7d,

    required  this.newestBuild24h,

    required  this.newestBuild,

    required  this.onNewest,

    required  this.belowMin,

    required  this.minBuild,

    required  this.builds,
  });

  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: false,
  )


  final String platform;



      /// How the app was installed (play, app_store, download…), when the app says
  @JsonKey(
    
    name: r'distribution',
    required: true,
    includeIfNull: true,
  )


  final String? distribution;



      /// Installs seen in the last 7 days
  @JsonKey(
    
    name: r'active_7d',
    required: true,
    includeIfNull: false,
  )


  final int active7d;



      /// The newest build seen in the last 24 hours; warn when min_build is above it
  @JsonKey(
    
    name: r'newest_build_24h',
    required: true,
    includeIfNull: true,
  )


  final int? newestBuild24h;



  @JsonKey(
    
    name: r'newest_build',
    required: true,
    includeIfNull: true,
  )


  final int? newestBuild;



      /// Installs on newest_build
  @JsonKey(
    
    name: r'on_newest',
    required: true,
    includeIfNull: false,
  )


  final int onNewest;



      /// Installs below min_build
  @JsonKey(
    
    name: r'below_min',
    required: true,
    includeIfNull: false,
  )


  final int belowMin;



      /// The platform's min_builds setting, if any
  @JsonKey(
    
    name: r'min_build',
    required: true,
    includeIfNull: true,
  )


  final int? minBuild;



      /// Installs per build, newest first, at most 10
  @JsonKey(
    
    name: r'builds',
    required: true,
    includeIfNull: false,
  )


  final List<BuildsInUseBuild> builds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BuildsInUsePlatform &&
      other.platform == platform &&
      other.distribution == distribution &&
      other.active7d == active7d &&
      other.newestBuild24h == newestBuild24h &&
      other.newestBuild == newestBuild &&
      other.onNewest == onNewest &&
      other.belowMin == belowMin &&
      other.minBuild == minBuild &&
      other.builds == builds;

    @override
    int get hashCode =>
        platform.hashCode +
        (distribution == null ? 0 : distribution.hashCode) +
        active7d.hashCode +
        (newestBuild24h == null ? 0 : newestBuild24h.hashCode) +
        (newestBuild == null ? 0 : newestBuild.hashCode) +
        onNewest.hashCode +
        belowMin.hashCode +
        (minBuild == null ? 0 : minBuild.hashCode) +
        builds.hashCode;

  factory BuildsInUsePlatform.fromJson(Map<String, dynamic> json) => _$BuildsInUsePlatformFromJson(json);

  Map<String, dynamic> toJson() => _$BuildsInUsePlatformToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

