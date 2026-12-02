//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_journey_event.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserJourneyEvent {
  /// Returns a new [AdminUserJourneyEvent] instance.
  AdminUserJourneyEvent({

    required  this.id,

    required  this.kind,

    required  this.title,

    required  this.body,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final int id;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final String body;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserJourneyEvent &&
      other.id == id &&
      other.kind == kind &&
      other.title == title &&
      other.body == body &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        title.hashCode +
        body.hashCode +
        createdAt.hashCode;

  factory AdminUserJourneyEvent.fromJson(Map<String, dynamic> json) => _$AdminUserJourneyEventFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserJourneyEventToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

