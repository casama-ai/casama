//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'abuse_override.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AbuseOverride {
  /// Returns a new [AbuseOverride] instance.
  AbuseOverride({

    required  this.id,

    required  this.kind,

    required  this.target,

    required  this.cap,

    required  this.note,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final AbuseOverrideKindEnum kind;



  @JsonKey(
    
    name: r'target',
    required: true,
    includeIfNull: false,
  )


  final String target;



  @JsonKey(
    
    name: r'cap',
    required: true,
    includeIfNull: true,
  )


  final int? cap;



  @JsonKey(
    
    name: r'note',
    required: true,
    includeIfNull: true,
  )


  final String? note;



  @JsonKey(
    
    name: r'created_at',
    required: true,
    includeIfNull: false,
  )


  final String createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AbuseOverride &&
      other.id == id &&
      other.kind == kind &&
      other.target == target &&
      other.cap == cap &&
      other.note == note &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        kind.hashCode +
        target.hashCode +
        (cap == null ? 0 : cap.hashCode) +
        (note == null ? 0 : note.hashCode) +
        createdAt.hashCode;

  factory AbuseOverride.fromJson(Map<String, dynamic> json) => _$AbuseOverrideFromJson(json);

  Map<String, dynamic> toJson() => _$AbuseOverrideToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AbuseOverrideKindEnum {
@JsonValue(r'allow_domain')
allowDomain(r'allow_domain'),
@JsonValue(r'allow_user')
allowUser(r'allow_user'),
@JsonValue(r'block_domain')
blockDomain(r'block_domain'),
@JsonValue(r'hold_user_free')
holdUserFree(r'hold_user_free');

const AbuseOverrideKindEnum(this.value);

final String value;

@override
String toString() => value;
}


