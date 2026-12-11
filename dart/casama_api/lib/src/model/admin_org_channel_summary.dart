//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_org_channel_summary.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminOrgChannelSummary {
  /// Returns a new [AdminOrgChannelSummary] instance.
  AdminOrgChannelSummary({

    required  this.id,

    required  this.botId,

    required  this.kind,

    required  this.name,

    required  this.enabled,

    required  this.lastInboundAt,

    required  this.hasError,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'bot_id',
    required: true,
    includeIfNull: false,
  )


  final String botId;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;



  @JsonKey(
    
    name: r'last_inbound_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastInboundAt;



  @JsonKey(
    
    name: r'has_error',
    required: true,
    includeIfNull: false,
  )


  final bool hasError;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminOrgChannelSummary &&
      other.id == id &&
      other.botId == botId &&
      other.kind == kind &&
      other.name == name &&
      other.enabled == enabled &&
      other.lastInboundAt == lastInboundAt &&
      other.hasError == hasError;

    @override
    int get hashCode =>
        id.hashCode +
        botId.hashCode +
        kind.hashCode +
        name.hashCode +
        enabled.hashCode +
        (lastInboundAt == null ? 0 : lastInboundAt.hashCode) +
        hasError.hashCode;

  factory AdminOrgChannelSummary.fromJson(Map<String, dynamic> json) => _$AdminOrgChannelSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$AdminOrgChannelSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

