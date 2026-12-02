//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/routine_delivery.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'routine_delivery_list.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class RoutineDeliveryList {
  /// Returns a new [RoutineDeliveryList] instance.
  RoutineDeliveryList({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<RoutineDelivery> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is RoutineDeliveryList &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory RoutineDeliveryList.fromJson(Map<String, dynamic> json) => _$RoutineDeliveryListFromJson(json);

  Map<String, dynamic> toJson() => _$RoutineDeliveryListToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

