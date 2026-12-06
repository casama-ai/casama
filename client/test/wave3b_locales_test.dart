import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;

import 'package:casama/core/app_language.dart';

/// Hindi, Russian, Polish, Thai and Dutch (wave 3b, docs/LOCALIZATION-PLAN.md): what the app's
/// own code has to get right before their ARB files exist. All five read left to right.
const _codes = ['hi', 'ru', 'pl', 'th', 'nl'];

/// Spaces in CLDR data are no-break or narrow no-break spaces; compare them as plain ones.
String ws(String s) => s.replaceAll(RegExp('[\u00a0\u202f]'), ' ');

void main() {
  final moment = DateTime(2026, 12, 6, 14, 44, 5); // a Sunday

  test('the Material, Cupertino and widgets delegates the app uses all support the five', () {
    for (final code in _codes) {
      final locale = Locale(code);
      expect(
        GlobalMaterialLocalizations.delegates.every(
          (d) => d.isSupported(locale),
        ),
        isTrue,
        reason: code,
      );
      expect(
        Bidi.isRtlLanguage(code),
        isFalse,
        reason: '$code reads left to right',
      );
    }
  });

  test('the picker names each language in itself', () {
    expect(AppLanguage.nameOf(const Locale('hi')), 'हिन्दी');
    expect(AppLanguage.nameOf(const Locale('ru')), 'Русский');
    expect(AppLanguage.nameOf(const Locale('pl')), 'Polski');
    expect(AppLanguage.nameOf(const Locale('th')), 'ไทย');
    expect(AppLanguage.nameOf(const Locale('nl')), 'Nederlands');
  });

  test('only the languages a build ships are offered', () {
    final generated = [
      for (final c in ['en', 'de', ..._codes]) Locale(c),
    ];
    // Their ARB files can sit on main while the build switch (enabled_locales.dart) is off.
    expect(
      AppLanguage.supportedFrom(generated: generated, enabled: ['en', 'de']),
      [const Locale('en'), const Locale('de')],
    );
    expect(
      AppLanguage.supportedFrom(
        generated: generated,
        enabled: ['en', 'de', 'ru', 'th'],
      ),
      [
        const Locale('en'),
        const Locale('de'),
        const Locale('ru'),
        const Locale('th'),
      ],
    );
  });

  test('dates and numbers read the way each language writes them', () async {
    for (final code in _codes) {
      await initializeDateFormatting(code);
    }
    // Thai: the Gregorian year (2026), never the Buddhist-era 2569, in every format the app uses.
    for (final f in [
      DateFormat.yMMMd,
      DateFormat.yMMMEd,
      DateFormat.yMMM,
      DateFormat.y,
    ]) {
      final text = f('th').format(moment);
      expect(text, contains('2026'));
      expect(text, isNot(contains('2569')));
    }
    expect(DateFormat.yMMMd('th').format(moment), '6 ธ.ค. 2026');
    expect(DateFormat.yMMMd('hi').format(moment), '6 दिस॰ 2026');
    expect(ws(DateFormat.yMMMd('ru').format(moment)), '6 дек. 2026 г.');
    expect(DateFormat.yMMMd('pl').format(moment), '6 gru 2026');
    expect(DateFormat.yMMMd('nl').format(moment), '6 dec 2026');
    expect(DateFormat.Hm('ru').format(moment), '14:44');
    // Narrow month labels under a chart: the language's own letter.
    expect(DateFormat('LLLLL', 'ru').format(moment), 'Д');
    // Digits stay 0-9 (no Devanagari or Thai digits in prices and counts).
    String n(String code) =>
        ws(NumberFormat.decimalPattern(code).format(1234567.5));
    expect(n('hi'), '12,34,567.5');
    expect(n('th'), '1,234,567.5');
    expect(n('nl'), '1.234.567,5');
    expect(n('pl'), '1 234 567,5');
    expect(n('ru'), '1 234 567,5');
  });
}
