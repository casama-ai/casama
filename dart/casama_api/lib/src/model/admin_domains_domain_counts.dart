//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'admin_domains_domain_counts.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AdminDomainsDomainCounts {
  /// Returns a new [AdminDomainsDomainCounts] instance.
  AdminDomainsDomainCounts({

    required  this.all,

    required  this.live,

    required  this.suspended,

    required  this.expiring,
  });

  @JsonKey(
    
    name: r'all',
    required: true,
    includeIfNull: false,
  )


  final int all;



  @JsonKey(
    
    name: r'live',
    required: true,
    includeIfNull: false,
  )


  final int live;



  @JsonKey(
    
    name: r'suspended',
    required: true,
    includeIfNull: false,
  )


  final int suspended;



  @JsonKey(
    
    name: r'expiring',
    required: true,
    includeIfNull: false,
  )


  final int expiring;





    @override
    bool operator ==(Object other) => identical(this, other) || other is AdminDomainsDomainCounts &&
      other.all == all &&
      other.live == live &&
      other.suspended == suspended &&
      other.expiring == expiring;

    @override
    int get hashCode =>
        all.hashCode +
        live.hashCode +
        suspended.hashCode +
        expiring.hashCode;

  factory AdminDomainsDomainCounts.fromJson(Map<String, dynamic> json) => _$AdminDomainsDomainCountsFromJson(json);

  Map<String, dynamic> toJson() => _$AdminDomainsDomainCountsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

