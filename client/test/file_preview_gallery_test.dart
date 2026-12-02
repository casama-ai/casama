import 'dart:convert';

import 'package:casama/features/files/file_preview.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _pixelPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('FilePreview gallery supports Next/Prev buttons, counter, and arrow keys', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1200, 800);
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final items = [
      for (var i = 1; i <= 5; i++)
        PreviewFileItem(
          computerId: '',
          path: 'media:img-$i',
          name: 'photo-$i.png',
        ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          for (final item in items)
            computerFileProvider((item.computerId, item.path)).overrideWith(
              (ref) async => Uint8List.fromList(_pixelPng),
            ),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [AppColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: FilePreview(
              computerId: '',
              path: items.first.path,
              name: items.first.name,
              items: items,
              initialIndex: 0,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // First image: counter 1 / 5, Next visible, Prev hidden.
    expect(find.text('photo-1.png'), findsOneWidget);
    expect(find.text('1 / 5'), findsOneWidget);
    expect(find.byKey(const Key('filePreviewPrev')), findsNothing);
    expect(find.byKey(const Key('filePreviewNext')), findsOneWidget);

    // Click Next -> image 2 / 5, both Prev and Next visible.
    await tester.tap(find.byKey(const Key('filePreviewNext')));
    await tester.pumpAndSettle();
    expect(find.text('photo-2.png'), findsOneWidget);
    expect(find.text('2 / 5'), findsOneWidget);
    expect(find.byKey(const Key('filePreviewPrev')), findsOneWidget);
    expect(find.byKey(const Key('filePreviewNext')), findsOneWidget);

    // ArrowRight advances to image 3 / 5; ArrowLeft goes back to 2 / 5.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(find.text('photo-3.png'), findsOneWidget);
    expect(find.text('3 / 5'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(find.text('photo-2.png'), findsOneWidget);
    expect(find.text('2 / 5'), findsOneWidget);

    // Advance to the 5th image (previously unreachable behind +more): Next hidden.
    for (var step = 0; step < 3; step++) {
      await tester.tap(find.byKey(const Key('filePreviewNext')));
      await tester.pumpAndSettle();
    }
    expect(find.text('photo-5.png'), findsOneWidget);
    expect(find.text('5 / 5'), findsOneWidget);
    expect(find.byKey(const Key('filePreviewPrev')), findsOneWidget);
    expect(find.byKey(const Key('filePreviewNext')), findsNothing);
  });

  testWidgets('single-file FilePreview hides gallery controls', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          computerFileProvider(('', 'media:only')).overrideWith(
            (ref) async => Uint8List.fromList(_pixelPng),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: [AppColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: FilePreview(
              computerId: '',
              path: 'media:only',
              name: 'solo.png',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('solo.png'), findsOneWidget);
    expect(find.byKey(const Key('filePreviewPrev')), findsNothing);
    expect(find.byKey(const Key('filePreviewNext')), findsNothing);
    expect(find.byKey(const Key('filePreviewCounter')), findsNothing);
  });
}
