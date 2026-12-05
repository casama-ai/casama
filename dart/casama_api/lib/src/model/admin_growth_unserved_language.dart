//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_unserved_language.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthUnservedLanguage {
  /// Returns a new [AdminGrowthUnservedLanguage] instance.
  AdminGrowthUnservedLanguage({

    required  this.language,

    required  this.name,

    required  this.people,
  });

  @JsonKey(
    
    name: r'language',
    required: true,
    includeIfNull: false,
  )


  final String language;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'people',
    required: true,
    includeIfNull: false,
  )


  final int people;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthUnservedLanguage &&
      other.language == language &&
      other.name == name &&
      other.people == people;

    @override
    int get hashCode =>
        language.hashCode +
        name.hashCode +
        people.hashCode;

  factory AdminGrowthUnservedLanguage.fromJson(Map<String, dynamic> json) => _$AdminGrowthUnservedLanguageFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthUnservedLanguageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

