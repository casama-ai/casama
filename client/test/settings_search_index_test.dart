// Settings search (NF12): every row and section title on a settings page is findable from the
// Settings list, under the row that opens that page.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:casama/core/text_fold.dart';
import 'package:casama/features/settings/settings_search_index.dart';
import 'package:casama/l10n/generated/app_localizations_en.dart';

final _patterns = [
  RegExp(r'title:\s*l10n\.([A-Za-z0-9]+)\s*[,)]'),
  // Choice rows written as (value, title, subtitle) records.
  RegExp(r"\(\s*'[a-z_]+',\s*l10n\.([A-Za-z0-9]+),"),
];

/// Titles the patterns catch that are not rows or sections: one-off dialogs a page opens.
const _notSettingsTitles = {
  'upgradePromptComputersTitle', // showUpgradePrompt when the plan's computer limit is reached
};

void main() {
  test('every title on an indexed settings page is in the search index', () {
    final arb = jsonDecode(
      File('lib/l10n/app_en.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final l10n = AppLocalizationsEn();
    final labels = settingsPageLabels(l10n);
    final missing = <String>[];
    settingsSearchPageSources.forEach((rowKey, files) {
      final rowTitle = arb[rowKey] as String;
      final indexed = foldForSearch((labels[rowTitle] ?? const []).join(' '));
      for (final entry in files) {
        final [path, ...from] = entry.split('#');
        var source = File(path).readAsStringSync();
        if (from.isNotEmpty) {
          source = source.substring(source.indexOf('class ${from.first}'));
        }
        for (final p in _patterns) {
          for (final m in p.allMatches(source)) {
            final key = m.group(1)!;
            if (key == rowKey || _notSettingsTitles.contains(key)) continue;
            final text = arb[key];
            if (text is! String || text.contains('{')) continue;
            if (!indexed.contains(foldForSearch(text))) {
              missing.add('$rowKey ← $key ($path)');
            }
          }
        }
      }
    });
    expect(
      missing,
      isEmpty,
      reason: 'Add these to settingsPageLabels in settings_search_index.dart',
    );
  });
}
