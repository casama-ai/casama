//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'guest_history_item.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GuestHistoryItem {
  /// Returns a new [GuestHistoryItem] instance.
  GuestHistoryItem({

    required  this.role,

    required  this.text,
  });

  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final GuestHistoryItemRoleEnum role;



  @JsonKey(
    
    name: r'text',
    required: true,
    includeIfNull: false,
  )


  final String text;





    @override
    bool operator ==(Object other) => identical(this, other) || other is GuestHistoryItem &&
      other.role == role &&
      other.text == text;

    @override
    int get hashCode =>
        role.hashCode +
        text.hashCode;

  factory GuestHistoryItem.fromJson(Map<String, dynamic> json) => _$GuestHistoryItemFromJson(json);

  Map<String, dynamic> toJson() => _$GuestHistoryItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum GuestHistoryItemRoleEnum {
@JsonValue(r'user')
user(r'user'),
@JsonValue(r'assistant')
assistant(r'assistant');

const GuestHistoryItemRoleEnum(this.value);

final String value;

@override
String toString() => value;
}


