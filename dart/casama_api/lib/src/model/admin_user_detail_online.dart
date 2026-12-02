//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_user_detail_online.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminUserDetailOnline {
  /// Returns a new [AdminUserDetailOnline] instance.
  AdminUserDetailOnline({

    required  this.active,

    required  this.inChat,

    required  this.platform,

    required  this.lastSeenAt,
  });

  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'in_chat',
    required: true,
    includeIfNull: false,
  )


  final bool inChat;



  @JsonKey(
    
    name: r'platform',
    required: true,
    includeIfNull: true,
  )


  final String? platform;



  @JsonKey(
    
    name: r'last_seen_at',
    required: true,
    includeIfNull: true,
  )


  final DateTime? lastSeenAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminUserDetailOnline &&
      other.active == active &&
      other.inChat == inChat &&
      other.platform == platform &&
      other.lastSeenAt == lastSeenAt;

    @override
    int get hashCode =>
        active.hashCode +
        inChat.hashCode +
        (platform == null ? 0 : platform.hashCode) +
        (lastSeenAt == null ? 0 : lastSeenAt.hashCode);

  factory AdminUserDetailOnline.fromJson(Map<String, dynamic> json) => _$AdminUserDetailOnlineFromJson(json);

  Map<String, dynamic> toJson() => _$AdminUserDetailOnlineToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

