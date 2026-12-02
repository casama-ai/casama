//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'public_config_client_tuning.g.dart';


@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PublicConfigClientTuning {
  /// Returns a new [PublicConfigClientTuning] instance.
  PublicConfigClientTuning({

    required  this.maxFileBytes,

    required  this.packMaxBytes,

    required  this.maxGroupBots,

    required  this.glanceGapSeconds,

    required  this.cloudModelsRefreshSeconds,

    required  this.reviewMinDays,

    required  this.reviewGapDays,

    required  this.payFeedbackMinDays,

    required  this.inviteMinReplies,

    required  this.inviteGapDays,

    required  this.starMinDays,

    required  this.starMinReplies,

    required  this.starGapDays,

    required  this.testimonialMinDays,

    required  this.testimonialMinReplies,

    required  this.testimonialGapDays,
  });

  @JsonKey(
    
    name: r'max_file_bytes',
    required: true,
    includeIfNull: false,
  )


  final int maxFileBytes;



  @JsonKey(
    
    name: r'pack_max_bytes',
    required: true,
    includeIfNull: false,
  )


  final int packMaxBytes;



  @JsonKey(
    
    name: r'max_group_bots',
    required: true,
    includeIfNull: false,
  )


  final int maxGroupBots;



  @JsonKey(
    
    name: r'glance_gap_seconds',
    required: true,
    includeIfNull: false,
  )


  final int glanceGapSeconds;



  @JsonKey(
    
    name: r'cloud_models_refresh_seconds',
    required: true,
    includeIfNull: false,
  )


  final int cloudModelsRefreshSeconds;



  @JsonKey(
    
    name: r'review_min_days',
    required: true,
    includeIfNull: false,
  )


  final int reviewMinDays;



  @JsonKey(
    
    name: r'review_gap_days',
    required: true,
    includeIfNull: false,
  )


  final int reviewGapDays;



  @JsonKey(
    
    name: r'pay_feedback_min_days',
    required: true,
    includeIfNull: false,
  )


  final int payFeedbackMinDays;



  @JsonKey(
    
    name: r'invite_min_replies',
    required: true,
    includeIfNull: false,
  )


  final int inviteMinReplies;



  @JsonKey(
    
    name: r'invite_gap_days',
    required: true,
    includeIfNull: false,
  )


  final int inviteGapDays;



  @JsonKey(
    
    name: r'star_min_days',
    required: true,
    includeIfNull: false,
  )


  final int starMinDays;



  @JsonKey(
    
    name: r'star_min_replies',
    required: true,
    includeIfNull: false,
  )


  final int starMinReplies;



  @JsonKey(
    
    name: r'star_gap_days',
    required: true,
    includeIfNull: false,
  )


  final int starGapDays;



  @JsonKey(
    
    name: r'testimonial_min_days',
    required: true,
    includeIfNull: false,
  )


  final int testimonialMinDays;



  @JsonKey(
    
    name: r'testimonial_min_replies',
    required: true,
    includeIfNull: false,
  )


  final int testimonialMinReplies;



  @JsonKey(
    
    name: r'testimonial_gap_days',
    required: true,
    includeIfNull: false,
  )


  final int testimonialGapDays;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PublicConfigClientTuning &&
      other.maxFileBytes == maxFileBytes &&
      other.packMaxBytes == packMaxBytes &&
      other.maxGroupBots == maxGroupBots &&
      other.glanceGapSeconds == glanceGapSeconds &&
      other.cloudModelsRefreshSeconds == cloudModelsRefreshSeconds &&
      other.reviewMinDays == reviewMinDays &&
      other.reviewGapDays == reviewGapDays &&
      other.payFeedbackMinDays == payFeedbackMinDays &&
      other.inviteMinReplies == inviteMinReplies &&
      other.inviteGapDays == inviteGapDays &&
      other.starMinDays == starMinDays &&
      other.starMinReplies == starMinReplies &&
      other.starGapDays == starGapDays &&
      other.testimonialMinDays == testimonialMinDays &&
      other.testimonialMinReplies == testimonialMinReplies &&
      other.testimonialGapDays == testimonialGapDays;

    @override
    int get hashCode =>
        maxFileBytes.hashCode +
        packMaxBytes.hashCode +
        maxGroupBots.hashCode +
        glanceGapSeconds.hashCode +
        cloudModelsRefreshSeconds.hashCode +
        reviewMinDays.hashCode +
        reviewGapDays.hashCode +
        payFeedbackMinDays.hashCode +
        inviteMinReplies.hashCode +
        inviteGapDays.hashCode +
        starMinDays.hashCode +
        starMinReplies.hashCode +
        starGapDays.hashCode +
        testimonialMinDays.hashCode +
        testimonialMinReplies.hashCode +
        testimonialGapDays.hashCode;

  factory PublicConfigClientTuning.fromJson(Map<String, dynamic> json) => _$PublicConfigClientTuningFromJson(json);

  Map<String, dynamic> toJson() => _$PublicConfigClientTuningToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

