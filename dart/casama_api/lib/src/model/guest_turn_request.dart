//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/guest_history_item.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'guest_turn_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GuestTurnRequest {
  /// Returns a new [GuestTurnRequest] instance.
  GuestTurnRequest({

    required  this.text,

     this.kind,

    required  this.deviceClaimId,

     this.appCheckToken,

     this.history,
  });

  @JsonKey(
    
    name: r'text',
    required: true,
    includeIfNull: false,
  )


  final String text;



  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  )


  final GuestTurnRequestKindEnum? kind;



  @JsonKey(
    
    name: r'device_claim_id',
    required: true,
    includeIfNull: false,
  )


  final String deviceClaimId;



  @JsonKey(
    
    name: r'app_check_token',
    required: false,
    includeIfNull: false,
  )


  final String? appCheckToken;



  @JsonKey(
    
    name: r'history',
    required: false,
    includeIfNull: false,
  )


  final List<GuestHistoryItem>? history;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GuestTurnRequest &&
      other.text == text &&
      other.kind == kind &&
      other.deviceClaimId == deviceClaimId &&
      other.appCheckToken == appCheckToken &&
      other.history == history;

    @override
    int get hashCode =>
        text.hashCode +
        kind.hashCode +
        deviceClaimId.hashCode +
        appCheckToken.hashCode +
        history.hashCode;

  factory GuestTurnRequest.fromJson(Map<String, dynamic> json) => _$GuestTurnRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GuestTurnRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum GuestTurnRequestKindEnum {
@JsonValue(r'quick_ask')
quickAsk(r'quick_ask'),
@JsonValue(r'studio_image')
studioImage(r'studio_image'),
@JsonValue(r'studio_doc')
studioDoc(r'studio_doc'),
@JsonValue(r'other')
other(r'other');

const GuestTurnRequestKindEnum(this.value);

final String value;

@override
String toString() => value;
}


