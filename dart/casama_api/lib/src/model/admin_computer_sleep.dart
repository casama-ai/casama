//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_computer_sleep.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminComputerSleep {
  /// Returns a new [AdminComputerSleep] instance.
  AdminComputerSleep({

    required  this.config,

    required  this.builtIn,

    required  this.inUse,

    required  this.ranges,
  });

      /// Saved computer_sleep overrides (including optional platform/version overrides)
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


  final Map<String, Object?> builtIn;



      /// Effective base values in use now (before per-client overrides)
  @JsonKey(
    
    name: r'in_use',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object?> inUse;



      /// Allowed min/max range per numeric field
  @JsonKey(
    
    name: r'ranges',
    required: true,
    includeIfNull: false,
  )


  final Map<String, List<int>> ranges;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminComputerSleep &&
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

  factory AdminComputerSleep.fromJson(Map<String, dynamic> json) => _$AdminComputerSleepFromJson(json);

  Map<String, dynamic> toJson() => _$AdminComputerSleepToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

