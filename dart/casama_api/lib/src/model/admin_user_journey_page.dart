//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:casama_api/src/model/admin_user_journey_event.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_journey_page.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserJourneyPage {
  /// Returns a new [AdminUserJourneyPage] instance.
  AdminUserJourneyPage({

    required  this.items,

    required  this.total,

    required  this.hasMore,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<AdminUserJourneyEvent> items;



  @JsonKey(
    
    name: r'total',
    required: true,
    includeIfNull: false,
  )


  final int total;



  @JsonKey(
    
    name: r'has_more',
    required: true,
    includeIfNull: false,
  )


  final bool hasMore;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserJourneyPage &&
      other.items == items &&
      other.total == total &&
      other.hasMore == hasMore;

    @override
    int get hashCode =>
        items.hashCode +
        total.hashCode +
        hasMore.hashCode;

  factory AdminUserJourneyPage.fromJson(Map<String, dynamic> json) => _$AdminUserJourneyPageFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserJourneyPageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

