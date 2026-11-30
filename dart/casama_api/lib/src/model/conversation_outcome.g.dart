// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_outcome.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ConversationOutcomeCWProxy {
  ConversationOutcome text(String text);

  ConversationOutcome kind(OutcomeKind kind);

  ConversationOutcome at(DateTime at);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ConversationOutcome(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ConversationOutcome(...).copyWith(id: 12, name: "My name")
  /// ```
  ConversationOutcome call({String text, OutcomeKind kind, DateTime at});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfConversationOutcome.copyWith(...)` or call `instanceOfConversationOutcome.copyWith.fieldName(value)` for a single field.
class _$ConversationOutcomeCWProxyImpl implements _$ConversationOutcomeCWProxy {
  const _$ConversationOutcomeCWProxyImpl(this._value);

  final ConversationOutcome _value;

  @override
  ConversationOutcome text(String text) => call(text: text);

  @override
  ConversationOutcome kind(OutcomeKind kind) => call(kind: kind);

  @override
  ConversationOutcome at(DateTime at) => call(at: at);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ConversationOutcome(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ConversationOutcome(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ConversationOutcome call({
    Object? text = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? at = const $CopyWithPlaceholder(),
  }) {
    return ConversationOutcome(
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

extension $ConversationOutcomeCopyWith on ConversationOutcome {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfConversationOutcome.copyWith(...)` or `instanceOfConversationOutcome.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ConversationOutcomeCWProxy get copyWith =>
      _$ConversationOutcomeCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationOutcome _$ConversationOutcomeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ConversationOutcome', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['text', 'kind', 'at']);
      final val = ConversationOutcome(
        text: $checkedConvert('text', (v) => v as String),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(_$OutcomeKindEnumMap, v),
        ),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
      );
      return val;
    });

Map<String, dynamic> _$ConversationOutcomeToJson(
  ConversationOutcome instance,
) => <String, dynamic>{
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
