// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'draft_bot_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DraftBotResponseCWProxy {
  DraftBotResponse name(String? name);

  DraftBotResponse personaMd(String personaMd);

  DraftBotResponse summary(String? summary);

  DraftBotResponse mascot(BotMascot? mascot);

  DraftBotResponse starters(List<String> starters);

  DraftBotResponse source_(DraftBotResponseSource_Enum source_);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DraftBotResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DraftBotResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  DraftBotResponse call({
    String? name,
    String personaMd,
    String? summary,
    BotMascot? mascot,
    List<String> starters,
    DraftBotResponseSource_Enum source_,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfDraftBotResponse.copyWith(...)` or call `instanceOfDraftBotResponse.copyWith.fieldName(value)` for a single field.
class _$DraftBotResponseCWProxyImpl implements _$DraftBotResponseCWProxy {
  const _$DraftBotResponseCWProxyImpl(this._value);

  final DraftBotResponse _value;

  @override
  DraftBotResponse name(String? name) => call(name: name);

  @override
  DraftBotResponse personaMd(String personaMd) => call(personaMd: personaMd);

  @override
  DraftBotResponse summary(String? summary) => call(summary: summary);

  @override
  DraftBotResponse mascot(BotMascot? mascot) => call(mascot: mascot);

  @override
  DraftBotResponse starters(List<String> starters) => call(starters: starters);

  @override
  DraftBotResponse source_(DraftBotResponseSource_Enum source_) =>
      call(source_: source_);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `DraftBotResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// DraftBotResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  DraftBotResponse call({
    Object? name = const $CopyWithPlaceholder(),
    Object? personaMd = const $CopyWithPlaceholder(),
    Object? summary = const $CopyWithPlaceholder(),
    Object? mascot = const $CopyWithPlaceholder(),
    Object? starters = const $CopyWithPlaceholder(),
    Object? source_ = const $CopyWithPlaceholder(),
  }) {
    return DraftBotResponse(
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      personaMd: personaMd == const $CopyWithPlaceholder() || personaMd == null
          ? _value.personaMd
          // ignore: cast_nullable_to_non_nullable
          : personaMd as String,
      summary: summary == const $CopyWithPlaceholder()
          ? _value.summary
          // ignore: cast_nullable_to_non_nullable
          : summary as String?,
      mascot: mascot == const $CopyWithPlaceholder()
          ? _value.mascot
          // ignore: cast_nullable_to_non_nullable
          : mascot as BotMascot?,
      starters: starters == const $CopyWithPlaceholder() || starters == null
          ? _value.starters
          // ignore: cast_nullable_to_non_nullable
          : starters as List<String>,
      source_: source_ == const $CopyWithPlaceholder() || source_ == null
          ? _value.source_
          // ignore: cast_nullable_to_non_nullable
          : source_ as DraftBotResponseSource_Enum,
    );
  }
}

extension $DraftBotResponseCopyWith on DraftBotResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfDraftBotResponse.copyWith(...)` or `instanceOfDraftBotResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DraftBotResponseCWProxy get copyWith => _$DraftBotResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DraftBotResponse _$DraftBotResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('DraftBotResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'name',
          'persona_md',
          'summary',
          'mascot',
          'starters',
          'source',
        ],
      );
      final val = DraftBotResponse(
        name: $checkedConvert('name', (v) => v as String?),
        personaMd: $checkedConvert('persona_md', (v) => v as String),
        summary: $checkedConvert('summary', (v) => v as String?),
        mascot: $checkedConvert(
          'mascot',
          (v) => $enumDecodeNullable(_$BotMascotEnumMap, v),
        ),
        starters: $checkedConvert(
          'starters',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        source_: $checkedConvert(
          'source',
          (v) => $enumDecode(_$DraftBotResponseSource_EnumEnumMap, v),
        ),
      );
      return val;
    }, fieldKeyMap: const {'personaMd': 'persona_md', 'source_': 'source'});

Map<String, dynamic> _$DraftBotResponseToJson(DraftBotResponse instance) =>
    <String, dynamic>{
      'name': instance.name,
      'persona_md': instance.personaMd,
      'summary': instance.summary,
      'mascot': _$BotMascotEnumMap[instance.mascot],
      'starters': instance.starters,
      'source': _$DraftBotResponseSource_EnumEnumMap[instance.source_]!,
    };

const _$BotMascotEnumMap = {
  BotMascot.winky: 'winky',
  BotMascot.sleepy: 'sleepy',
  BotMascot.starry: 'starry',
  BotMascot.lovey: 'lovey',
  BotMascot.cool: 'cool',
  BotMascot.thinker: 'thinker',
  BotMascot.giggly: 'giggly',
  BotMascot.shy: 'shy',
  BotMascot.focused: 'focused',
  BotMascot.wow: 'wow',
};

const _$DraftBotResponseSource_EnumEnumMap = {
  DraftBotResponseSource_Enum.ai: 'ai',
  DraftBotResponseSource_Enum.rules: 'rules',
};
