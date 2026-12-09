//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'draft_bot_request.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DraftBotRequest {
  /// Returns a new [DraftBotRequest] instance.
  DraftBotRequest({

    required  this.orgId,

    required  this.description,

     this.locale,
  });

  @JsonKey(
    
    name: r'org_id',
    required: true,
    includeIfNull: false,
  )


  final String orgId;



      /// What the person wants the bot to do, in their own words
  @JsonKey(
    
    name: r'description',
    required: true,
    includeIfNull: false,
  )


  final String description;



      /// The app's language, e.g. `es`
  @JsonKey(
    
    name: r'locale',
    required: false,
    includeIfNull: false,
  )


  final String? locale;





    @override
    bool operator ==(Object other) => identical(this, other) || other is DraftBotRequest &&
      other.orgId == orgId &&
      other.description == description &&
      other.locale == locale;

    @override
    int get hashCode =>
        orgId.hashCode +
        description.hashCode +
        locale.hashCode;

  factory DraftBotRequest.fromJson(Map<String, dynamic> json) => _$DraftBotRequestFromJson(json);

  Map<String, dynamic> toJson() => _$DraftBotRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

