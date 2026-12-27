//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/guest_history_item.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'link_guest_claim_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LinkGuestClaimRequest {
  /// Returns a new [LinkGuestClaimRequest] instance.
  LinkGuestClaimRequest({

    required  this.orgId,

    required  this.deviceClaimId,

     this.previewMessages,
  });

  @JsonKey(
    
    name: r'org_id',
    required: true,
    includeIfNull: false,
  )


  final String orgId;



  @JsonKey(
    
    name: r'device_claim_id',
    required: true,
    includeIfNull: false,
  )


  final String deviceClaimId;



  @JsonKey(
    
    name: r'preview_messages',
    required: false,
    includeIfNull: false,
  )


  final List<GuestHistoryItem>? previewMessages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LinkGuestClaimRequest &&
      other.orgId == orgId &&
      other.deviceClaimId == deviceClaimId &&
      other.previewMessages == previewMessages;

    @override
    int get hashCode =>
        orgId.hashCode +
        deviceClaimId.hashCode +
        previewMessages.hashCode;

  factory LinkGuestClaimRequest.fromJson(Map<String, dynamic> json) => _$LinkGuestClaimRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LinkGuestClaimRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

