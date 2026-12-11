//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_revenue_reset.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminRevenueReset {
  /// Returns a new [AdminRevenueReset] instance.
  AdminRevenueReset({

    required  this.campaignId,

    required  this.name,

    required  this.used,

    required  this.upgraded,
  });

  @JsonKey(
    
    name: r'campaign_id',
    required: true,
    includeIfNull: false,
  )


  final String campaignId;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'used',
    required: true,
    includeIfNull: false,
  )


  final int used;



      /// Started a plan within 14 days of using the reset
  @JsonKey(
    
    name: r'upgraded',
    required: true,
    includeIfNull: false,
  )


  final int upgraded;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminRevenueReset &&
      other.campaignId == campaignId &&
      other.name == name &&
      other.used == used &&
      other.upgraded == upgraded;

    @override
    int get hashCode =>
        campaignId.hashCode +
        name.hashCode +
        used.hashCode +
        upgraded.hashCode;

  factory AdminRevenueReset.fromJson(Map<String, dynamic> json) => _$AdminRevenueResetFromJson(json);

  Map<String, dynamic> toJson() => _$AdminRevenueResetToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

