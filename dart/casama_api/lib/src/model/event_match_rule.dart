//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'event_match_rule.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EventMatchRule {
  /// Returns a new [EventMatchRule] instance.
  EventMatchRule({

    required  this.path,

    required  this.op,

     this.value,
  });

      /// Dot-path into the event payload (e.g. action, repository.full_name)
  @JsonKey(
    
    name: r'path',
    required: true,
    includeIfNull: false,
  )


  final String path;



  @JsonKey(
    
    name: r'op',
    required: true,
    includeIfNull: false,
  )


  final EventMatchRuleOpEnum op;



  @JsonKey(
    
    name: r'value',
    required: false,
    includeIfNull: false,
  )


  final Object? value;





    @override
    bool operator ==(Object other) => identical(this, other) || other is EventMatchRule &&
      other.path == path &&
      other.op == op &&
      other.value == value;

    @override
    int get hashCode =>
        path.hashCode +
        op.hashCode +
        (value == null ? 0 : value.hashCode);

  factory EventMatchRule.fromJson(Map<String, dynamic> json) => _$EventMatchRuleFromJson(json);

  Map<String, dynamic> toJson() => _$EventMatchRuleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum EventMatchRuleOpEnum {
@JsonValue(r'eq')
eq(r'eq'),
@JsonValue(r'neq')
neq(r'neq'),
@JsonValue(r'contains')
contains(r'contains'),
@JsonValue(r'not_contains')
notContains(r'not_contains'),
@JsonValue(r'in')
in_(r'in'),
@JsonValue(r'exists')
exists(r'exists'),
@JsonValue(r'gt')
gt(r'gt'),
@JsonValue(r'lt')
lt(r'lt');

const EventMatchRuleOpEnum(this.value);

final String value;

@override
String toString() => value;
}


