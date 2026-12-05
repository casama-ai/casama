//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_growth_language.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminGrowthLanguage {
  /// Returns a new [AdminGrowthLanguage] instance.
  AdminGrowthLanguage({

    required  this.language,

    required  this.name,

    required  this.people,

    required  this.picked,

    required  this.newPeople,

    required  this.returnedDay2,

    required  this.active7d,

    required  this.paying,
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



  @JsonKey(
    
    name: r'picked',
    required: true,
    includeIfNull: false,
  )


  final int picked;



  @JsonKey(
    
    name: r'new_people',
    required: true,
    includeIfNull: false,
  )


  final int newPeople;



  @JsonKey(
    
    name: r'returned_day2',
    required: true,
    includeIfNull: false,
  )


  final int returnedDay2;



  @JsonKey(
    
    name: r'active_7d',
    required: true,
    includeIfNull: false,
  )


  final int active7d;



  @JsonKey(
    
    name: r'paying',
    required: true,
    includeIfNull: false,
  )


  final int paying;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminGrowthLanguage &&
      other.language == language &&
      other.name == name &&
      other.people == people &&
      other.picked == picked &&
      other.newPeople == newPeople &&
      other.returnedDay2 == returnedDay2 &&
      other.active7d == active7d &&
      other.paying == paying;

    @override
    int get hashCode =>
        language.hashCode +
        name.hashCode +
        people.hashCode +
        picked.hashCode +
        newPeople.hashCode +
        returnedDay2.hashCode +
        active7d.hashCode +
        paying.hashCode;

  factory AdminGrowthLanguage.fromJson(Map<String, dynamic> json) => _$AdminGrowthLanguageFromJson(json);

  Map<String, dynamic> toJson() => _$AdminGrowthLanguageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

