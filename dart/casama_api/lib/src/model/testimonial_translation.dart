//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'testimonial_translation.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TestimonialTranslation {
  /// Returns a new [TestimonialTranslation] instance.
  TestimonialTranslation({

    required  this.quote,

     this.roleShown,

     this.incentiveNote,
  });

  @JsonKey(
    
    name: r'quote',
    required: true,
    includeIfNull: false,
  )


  final String quote;



  @JsonKey(
    
    name: r'role_shown',
    required: false,
    includeIfNull: false,
  )


  final String? roleShown;



  @JsonKey(
    
    name: r'incentive_note',
    required: false,
    includeIfNull: false,
  )


  final String? incentiveNote;





    @override
    bool operator ==(Object other) => identical(this, other) || other is TestimonialTranslation &&
      other.quote == quote &&
      other.roleShown == roleShown &&
      other.incentiveNote == incentiveNote;

    @override
    int get hashCode =>
        quote.hashCode +
        roleShown.hashCode +
        incentiveNote.hashCode;

  factory TestimonialTranslation.fromJson(Map<String, dynamic> json) => _$TestimonialTranslationFromJson(json);

  Map<String, dynamic> toJson() => _$TestimonialTranslationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

