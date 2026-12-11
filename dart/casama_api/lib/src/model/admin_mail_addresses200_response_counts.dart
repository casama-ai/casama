//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_mail_addresses200_response_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminMailAddresses200ResponseCounts {
  /// Returns a new [AdminMailAddresses200ResponseCounts] instance.
  AdminMailAddresses200ResponseCounts({

    required  this.all,

    required  this.active,

    required  this.paused,

    required  this.retired,

    required  this.autoPaused,

    required  this.workspacePaused,
  });

  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final int active;



  @JsonKey(
    
    name: r'paused',
    required: true,
    includeIfNull: false,
  )


  final int paused;



  @JsonKey(
    
    name: r'retired',
    required: true,
    includeIfNull: false,
  )


  final int retired;



  @JsonKey(
    
    name: r'auto_paused',
    required: true,
    includeIfNull: false,
  )


  final int autoPaused;



  @JsonKey(
    
    name: r'workspace_paused',
    required: true,
    includeIfNull: false,
  )


  final int workspacePaused;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminMailAddresses200ResponseCounts &&
      other.all == all &&
      other.active == active &&
      other.paused == paused &&
      other.retired == retired &&
      other.autoPaused == autoPaused &&
      other.workspacePaused == workspacePaused;

    @override
    int get hashCode =>
        all.hashCode +
        active.hashCode +
        paused.hashCode +
        retired.hashCode +
        autoPaused.hashCode +
        workspacePaused.hashCode;

  factory AdminMailAddresses200ResponseCounts.fromJson(Map<String, dynamic> json) => _$AdminMailAddresses200ResponseCountsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminMailAddresses200ResponseCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

