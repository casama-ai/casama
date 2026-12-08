//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_creation_preview_link.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminCreationPreviewLink {
  /// Returns a new [AdminCreationPreviewLink] instance.
  AdminCreationPreviewLink({

    required  this.url,

    required  this.expiresAt,
  });

  @JsonKey(
    
    name: r'url',
    required: true,
    includeIfNull: false,
  )


  final String url;



  @JsonKey(
    
    name: r'expires_at',
    required: true,
    includeIfNull: false,
  )


  final DateTime expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminCreationPreviewLink &&
      other.url == url &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        url.hashCode +
        expiresAt.hashCode;

  factory AdminCreationPreviewLink.fromJson(Map<String, dynamic> json) => _$AdminCreationPreviewLinkFromJson(json);

  Map<String, dynamic> toJson() => _$AdminCreationPreviewLinkToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

