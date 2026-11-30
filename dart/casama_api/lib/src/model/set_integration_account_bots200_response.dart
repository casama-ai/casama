//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'set_integration_account_bots200_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SetIntegrationAccountBots200Response {
  /// Returns a new [SetIntegrationAccountBots200Response] instance.
  SetIntegrationAccountBots200Response({

    required  this.ok,

    required  this.botIds,
  });

  @JsonKey(
    
    name: r'ok',
    required: true,
    includeIfNull: false,
  )


  final bool ok;



  @JsonKey(
    
    name: r'bot_ids',
    required: true,
    includeIfNull: false,
  )


  final List<String> botIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SetIntegrationAccountBots200Response &&
      other.ok == ok &&
      other.botIds == botIds;

    @override
    int get hashCode =>
        ok.hashCode +
        botIds.hashCode;

  factory SetIntegrationAccountBots200Response.fromJson(Map<String, dynamic> json) => _$SetIntegrationAccountBots200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SetIntegrationAccountBots200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

