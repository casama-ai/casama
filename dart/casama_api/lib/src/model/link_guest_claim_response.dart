//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'link_guest_claim_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class LinkGuestClaimResponse {
  /// Returns a new [LinkGuestClaimResponse] instance.
  LinkGuestClaimResponse({

    required  this.linked,

    required  this.deductedUsd,

    required  this.importedMessages,
  });

  @JsonKey(
    
    name: r'linked',
    required: true,
    includeIfNull: false,
  )


  final bool linked;



  @JsonKey(
    
    name: r'deducted_usd',
    required: true,
    includeIfNull: false,
  )


  final num deductedUsd;



  @JsonKey(
    
    name: r'imported_messages',
    required: true,
    includeIfNull: false,
  )


  final int importedMessages;





    @override
    bool operator ==(Object other) => identical(this, other) || other is LinkGuestClaimResponse &&
      other.linked == linked &&
      other.deductedUsd == deductedUsd &&
      other.importedMessages == importedMessages;

    @override
    int get hashCode =>
        linked.hashCode +
        deductedUsd.hashCode +
        importedMessages.hashCode;

  factory LinkGuestClaimResponse.fromJson(Map<String, dynamic> json) => _$LinkGuestClaimResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LinkGuestClaimResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

