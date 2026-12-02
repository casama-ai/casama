//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_client_tuning.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminClientTuning {
  /// Returns a new [AdminClientTuning] instance.
  AdminClientTuning({

    required  this.config,

    required  this.builtIn,

    required  this.inUse,

    required  this.ranges,
  });

      /// Saved client_tuning overrides (including optional platform/version overrides)
  @JsonKey(
    
    name: r'config',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object?> config;



      /// Defaults in code
  @JsonKey(
    
    name: r'built_in',
    required: true,
    includeIfNull: false,
  )


  final Map<String, int> builtIn;



      /// Effective base values in use now (before per-client overrides)
  @JsonKey(
    
    name: r'in_use',
    required: true,
    includeIfNull: false,
  )


  final Map<String, int> inUse;



      /// Allowed min/max range per setting
  @JsonKey(
    
    name: r'ranges',
    required: true,
    includeIfNull: false,
  )


  final Map<String, List<int>> ranges;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminClientTuning &&
      other.config == config &&
      other.builtIn == builtIn &&
      other.inUse == inUse &&
      other.ranges == ranges;

    @override
    int get hashCode =>
        config.hashCode +
        builtIn.hashCode +
        inUse.hashCode +
        ranges.hashCode;

  factory AdminClientTuning.fromJson(Map<String, dynamic> json) => _$AdminClientTuningFromJson(json);

  Map<String, dynamic> toJson() => _$AdminClientTuningToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

