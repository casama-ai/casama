//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'save_client_tuning_request_config_all_of_overrides_inner.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SaveClientTuningRequestConfigAllOfOverridesInner {
  /// Returns a new [SaveClientTuningRequestConfigAllOfOverridesInner] instance.
  SaveClientTuningRequestConfigAllOfOverridesInner({

     this.platforms,

     this.minVersion,

     this.maxVersion,

     this.minBuild,

     this.maxBuild,

    required  this.values,
  });

  @JsonKey(
    
    name: r'platforms',
    required: false,
    includeIfNull: false,
  )


  final List<String>? platforms;



  @JsonKey(
    
    name: r'min_version',
    required: false,
    includeIfNull: false,
  )


  final String? minVersion;



  @JsonKey(
    
    name: r'max_version',
    required: false,
    includeIfNull: false,
  )


  final String? maxVersion;



  @JsonKey(
    
    name: r'min_build',
    required: false,
    includeIfNull: false,
  )


  final int? minBuild;



  @JsonKey(
    
    name: r'max_build',
    required: false,
    includeIfNull: false,
  )


  final int? maxBuild;



  @JsonKey(
    
    name: r'values',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object?> values;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SaveClientTuningRequestConfigAllOfOverridesInner &&
      other.platforms == platforms &&
      other.minVersion == minVersion &&
      other.maxVersion == maxVersion &&
      other.minBuild == minBuild &&
      other.maxBuild == maxBuild &&
      other.values == values;

    @override
    int get hashCode =>
        platforms.hashCode +
        minVersion.hashCode +
        maxVersion.hashCode +
        minBuild.hashCode +
        maxBuild.hashCode +
        values.hashCode;

  factory SaveClientTuningRequestConfigAllOfOverridesInner.fromJson(Map<String, dynamic> json) => _$SaveClientTuningRequestConfigAllOfOverridesInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SaveClientTuningRequestConfigAllOfOverridesInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

