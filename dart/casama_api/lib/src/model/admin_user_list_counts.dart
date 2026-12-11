//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_list_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserListCounts {
  /// Returns a new [AdminUserListCounts] instance.
  AdminUserListCounts({

    required  this.all,

    required  this.active,

    required  this.resting,

    required  this.removalSoon,

    required  this.kept,

    required  this.active7d,

     this.paid,

     this.free,

     this.trial,

     this.team,

     this.cameBack,

     this.joinedToday,

     this.joined7d,
  });

  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final int active;



  @JsonKey(
    
    name: r'resting',
    required: true,
    includeIfNull: false,
  )


  final int resting;



  @JsonKey(
    
    name: r'removal_soon',
    required: true,
    includeIfNull: false,
  )


  final int removalSoon;



  @JsonKey(
    
    name: r'kept',
    required: true,
    includeIfNull: false,
  )


  final int kept;



  @JsonKey(
    
    name: r'active_7d',
    required: true,
    includeIfNull: false,
  )


  final int active7d;



  @JsonKey(
    
    name: r'paid',
    required: false,
    includeIfNull: false,
  )


  final int? paid;



  @JsonKey(
    
    name: r'free',
    required: false,
    includeIfNull: false,
  )


  final int? free;



  @JsonKey(
    
    name: r'trial',
    required: false,
    includeIfNull: false,
  )


  final int? trial;



  @JsonKey(
    
    name: r'team',
    required: false,
    includeIfNull: false,
  )


  final int? team;



  @JsonKey(
    
    name: r'came_back',
    required: false,
    includeIfNull: false,
  )


  final int? cameBack;



  @JsonKey(
    
    name: r'joined_today',
    required: false,
    includeIfNull: false,
  )


  final int? joinedToday;



  @JsonKey(
    
    name: r'joined_7d',
    required: false,
    includeIfNull: false,
  )


  final int? joined7d;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserListCounts &&
      other.all == all &&
      other.active == active &&
      other.resting == resting &&
      other.removalSoon == removalSoon &&
      other.kept == kept &&
      other.active7d == active7d &&
      other.paid == paid &&
      other.free == free &&
      other.trial == trial &&
      other.team == team &&
      other.cameBack == cameBack &&
      other.joinedToday == joinedToday &&
      other.joined7d == joined7d;

    @override
    int get hashCode =>
        all.hashCode +
        active.hashCode +
        resting.hashCode +
        removalSoon.hashCode +
        kept.hashCode +
        active7d.hashCode +
        paid.hashCode +
        free.hashCode +
        trial.hashCode +
        team.hashCode +
        cameBack.hashCode +
        joinedToday.hashCode +
        joined7d.hashCode;

  factory AdminUserListCounts.fromJson(Map<String, dynamic> json) => _$AdminUserListCountsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserListCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

