//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_search_hit.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminSearchHit {
  /// Returns a new [AdminSearchHit] instance.
  AdminSearchHit({

    required  this.kind,

    required  this.id,

    required  this.title,

    required  this.subtitle,

    required  this.meta,
  });

  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final AdminSearchHitKindEnum kind;



  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'subtitle',
    required: true,
    includeIfNull: true,
  )


  final String? subtitle;



  @JsonKey(
    
    name: r'meta',
    required: true,
    includeIfNull: true,
  )


  final String? meta;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminSearchHit &&
      other.kind == kind &&
      other.id == id &&
      other.title == title &&
      other.subtitle == subtitle &&
      other.meta == meta;

    @override
    int get hashCode =>
        kind.hashCode +
        id.hashCode +
        title.hashCode +
        (subtitle == null ? 0 : subtitle.hashCode) +
        (meta == null ? 0 : meta.hashCode);

  factory AdminSearchHit.fromJson(Map<String, dynamic> json) => _$AdminSearchHitFromJson(json);

  Map<String, dynamic> toJson() => _$AdminSearchHitToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum AdminSearchHitKindEnum {
@JsonValue(r'user')
user(r'user'),
@JsonValue(r'workspace')
workspace(r'workspace'),
@JsonValue(r'domain')
domain(r'domain'),
@JsonValue(r'ticket')
ticket(r'ticket'),
@JsonValue(r'discount')
discount(r'discount'),
@JsonValue(r'license')
license(r'license'),
@JsonValue(r'waitlist')
waitlist(r'waitlist'),
@JsonValue(r'feedback')
feedback(r'feedback');

const AdminSearchHitKindEnum(this.value);

final String value;

@override
String toString() => value;
}


