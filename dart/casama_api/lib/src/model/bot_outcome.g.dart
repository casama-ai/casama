// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bot_outcome.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BotOutcomeCWProxy {
  BotOutcome text(String text);

  BotOutcome kind(OutcomeKind kind);

  BotOutcome at(DateTime at);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BotOutcome(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BotOutcome(...).copyWith(id: 12, name: "My name")
  /// ```
  BotOutcome call({String text, OutcomeKind kind, DateTime at});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfBotOutcome.copyWith(...)` or call `instanceOfBotOutcome.copyWith.fieldName(value)` for a single field.
class _$BotOutcomeCWProxyImpl implements _$BotOutcomeCWProxy {
  const _$BotOutcomeCWProxyImpl(this._value);

  final BotOutcome _value;

  @override
  BotOutcome text(String text) => call(text: text);

  @override
  BotOutcome kind(OutcomeKind kind) => call(kind: kind);

  @override
  BotOutcome at(DateTime at) => call(at: at);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `BotOutcome(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// BotOutcome(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  BotOutcome call({
    Object? text = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? at = const $CopyWithPlaceholder(),
  }) {
    return BotOutcome(
      text: text == const $CopyWithPlaceholder() || text == null
          ? _value.text
          // ignore: cast_nullable_to_non_nullable
          : text as String,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as OutcomeKind,
      at: at == const $CopyWithPlaceholder() || at == null
          ? _value.at
          // ignore: cast_nullable_to_non_nullable
          : at as DateTime,
    );
  }
}

extension $BotOutcomeCopyWith on BotOutcome {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfBotOutcome.copyWith(...)` or `instanceOfBotOutcome.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BotOutcomeCWProxy get copyWith => _$BotOutcomeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BotOutcome _$BotOutcomeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BotOutcome', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['text', 'kind', 'at']);
      final val = BotOutcome(
        text: $checkedConvert('text', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$OutcomeKindEnumMap, v),
        ),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
      );
      return val;
    });

Map<String, dynamic> _$BotOutcomeToJson(BotOutcome instance) =>
    <String, dynamic>{
      'text': instance.text,
      'kind': _$OutcomeKindEnumMap[instance.kind]!,
      'at': instance.at.toIso8601String(),
    };

const _$OutcomeKindEnumMap = {
  OutcomeKind.done: 'done',
  OutcomeKind.needsYou: 'needs_you',
  OutcomeKind.working: 'working',
  OutcomeKind.failed: 'failed',
};
