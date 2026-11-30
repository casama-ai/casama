//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_connect_response.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ProviderConnectResponse {
  /// Returns a new [ProviderConnectResponse] instance.
  ProviderConnectResponse({

    required  this.redirectUrl,

     this.accountId,
  });

  @JsonKey(
    
    name: r'redirect_url',
    required: true,
    includeIfNull: false,
  )


  final String redirectUrl;



  @JsonKey(
    
    name: r'account_id',
    required: false,
    includeIfNull: false,
  )


  final String? accountId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ProviderConnectResponse &&
      other.redirectUrl == redirectUrl &&
      other.accountId == accountId;

    @override
    int get hashCode =>
        redirectUrl.hashCode +
        accountId.hashCode;

  factory ProviderConnectResponse.fromJson(Map<String, dynamic> json) => _$ProviderConnectResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderConnectResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

