//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'builds_in_use_build.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BuildsInUseBuild {
  /// Returns a new [BuildsInUseBuild] instance.
  BuildsInUseBuild({

    required  this.build,

    required  this.installs,
  });

  @JsonKey(
    
    name: r'build',
    required: true,
    includeIfNull: false,
  )


  final int build;



  @JsonKey(
    
    name: r'installs',
    required: true,
    includeIfNull: false,
  )


  final int installs;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BuildsInUseBuild &&
      other.build == build &&
      other.installs == installs;

    @override
    int get hashCode =>
        build.hashCode +
        installs.hashCode;

  factory BuildsInUseBuild.fromJson(Map<String, dynamic> json) => _$BuildsInUseBuildFromJson(json);

  Map<String, dynamic> toJson() => _$BuildsInUseBuildToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

