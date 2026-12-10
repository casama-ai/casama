import 'package:casama/features/admin/card_gallery_tile.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'the admin Card Gallery row opens the gallery with sample cards',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: CardGalleryAdminTile()),
          ),
        ),
      );
      await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('adminCardGallery')));
      await tester.pumpAndSettle();
      expect(find.textContaining('A2UI Card Gallery'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
