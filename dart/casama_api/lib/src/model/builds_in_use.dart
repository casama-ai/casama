//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/builds_in_use_platform.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'builds_in_use.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class BuildsInUse {
  /// Returns a new [BuildsInUse] instance.
  BuildsInUse({

    required  this.platforms,
  });

  @JsonKey(
    
    name: r'platforms',
    required: true,
    includeIfNull: false,
  )


  final List<BuildsInUsePlatform> platforms;





    @override
    bool operator ==(Object other) => identical(this, other) || other is BuildsInUse &&
      other.platforms == platforms;

    @override
    int get hashCode =>
        platforms.hashCode;

  factory BuildsInUse.fromJson(Map<String, dynamic> json) => _$BuildsInUseFromJson(json);

  Map<String, dynamic> toJson() => _$BuildsInUseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

