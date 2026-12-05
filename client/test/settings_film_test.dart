// The film in Settings (docs/SHARE-GROWTH-PLAN.md §2.8): a row beside Help, found by search.
import 'package:casama/features/settings/settings_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

void main() {
  testWidgets('Watch the Casama Film sits in Settings and search finds it', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await setSize(tester, const Size(430, 2400));
    await tester.pumpWidget(harness(FakeBackend(), const SettingsScreen()));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settingsFilm')), findsOneWidget);
    expect(find.text('Watch the Casama Film'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('settingsSearch')), 'trailer');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settingsFilm')), findsOneWidget);
    expect(find.byKey(const Key('settingsAppearance')), findsNothing);
  });
}
