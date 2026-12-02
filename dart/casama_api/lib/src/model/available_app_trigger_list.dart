//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/available_app_trigger.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'available_app_trigger_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AvailableAppTriggerList {
  /// Returns a new [AvailableAppTriggerList] instance.
  AvailableAppTriggerList({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AvailableAppTrigger> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AvailableAppTriggerList &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory AvailableAppTriggerList.fromJson(Map<String, dynamic> json) => _$AvailableAppTriggerListFromJson(json);

  Map<String, dynamic> toJson() => _$AvailableAppTriggerListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

