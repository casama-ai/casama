//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_paywall_other.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthPaywallOther {
  /// Returns a new [AdminGrowthPaywallOther] instance.
  AdminGrowthPaywallOther({

    required  this.views,

    required  this.checkouts,
  });

  @JsonKey(
    
    name: r'views',
    required: true,
    includeIfNull: false,
  )


  final int views;



  @JsonKey(
    
    name: r'checkouts',
    required: true,
    includeIfNull: false,
  )


  final int checkouts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthPaywallOther &&
      other.views == views &&
      other.checkouts == checkouts;

    @override
    int get hashCode =>
        views.hashCode +
        checkouts.hashCode;

  factory AdminGrowthPaywallOther.fromJson(Map<String, dynamic> json) => _$AdminGrowthPaywallOtherFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthPaywallOtherToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

