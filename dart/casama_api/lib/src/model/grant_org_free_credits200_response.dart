//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'grant_org_free_credits200_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GrantOrgFreeCredits200Response {
  /// Returns a new [GrantOrgFreeCredits200Response] instance.
  GrantOrgFreeCredits200Response({

    required  this.ok,

    required  this.grantedUsd,
  });

  @JsonKey(
    
    name: r'ok',
    required: true,
    includeIfNull: false,
  )


  final bool ok;



  @JsonKey(
    
    name: r'granted_usd',
    required: true,
    includeIfNull: false,
  )


  final num grantedUsd;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GrantOrgFreeCredits200Response &&
      other.ok == ok &&
      other.grantedUsd == grantedUsd;

    @override
    int get hashCode =>
        ok.hashCode +
        grantedUsd.hashCode;

  factory GrantOrgFreeCredits200Response.fromJson(Map<String, dynamic> json) => _$GrantOrgFreeCredits200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GrantOrgFreeCredits200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

