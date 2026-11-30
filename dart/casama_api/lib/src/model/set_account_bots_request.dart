//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'set_account_bots_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SetAccountBotsRequest {
  /// Returns a new [SetAccountBotsRequest] instance.
  SetAccountBotsRequest({

     this.botIds,

     this.botId,

     this.enabled,
  });

  @JsonKey(
    
    name: r'bot_ids',
    required: false,
    includeIfNull: false,
  )


  final List<String>? botIds;



  @JsonKey(
    
    name: r'bot_id',
    required: false,
    includeIfNull: false,
  )


  final String? botId;



  @JsonKey(
    
    name: r'enabled',
    required: false,
    includeIfNull: false,
  )


  final bool? enabled;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SetAccountBotsRequest &&
      other.botIds == botIds &&
      other.botId == botId &&
      other.enabled == enabled;

    @override
    int get hashCode =>
        botIds.hashCode +
        botId.hashCode +
        enabled.hashCode;

  factory SetAccountBotsRequest.fromJson(Map<String, dynamic> json) => _$SetAccountBotsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetAccountBotsRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

