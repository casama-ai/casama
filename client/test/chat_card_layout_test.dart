import 'package:casama/features/app_browser/app_browser_ask.dart';
import 'package:casama/features/app_browser/app_browser_controller.dart';
import 'package:casama/features/chat/widgets/chat_look.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';
import 'package:casama/ui/action_buttons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_test.dart' show setSize;

Widget _wrap(Widget child) => ProviderScope(
  child: MaterialApp(
    theme: AppTheme.dark(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    ),
  ),
);

void main() {
  testWidgets('AppBrowserAskCard caps at compactCardMaxWidth on desktop and puts Never/Always/Once on one row', (tester) async {
    await setSize(tester, const Size(1280, 800));
    const ask = AppBrowserAsk.site(
      botName: 'Test Bot',
      host: 'ph.jobstreet.com',
    );
    await tester.pumpWidget(_wrap(const AppBrowserAskCard(ask: ask)));
    await tester.pumpAndSettle();

    final cardRect = tester.getRect(find.byKey(const Key('appBrowserAsk')));
    expect(cardRect.width, lessThanOrEqualTo(ChatLook.compactCardMaxWidth));
    expect(cardRect.width, greaterThanOrEqualTo(360));

    final neverRect = tester.getRect(find.byKey(const Key('appBrowserNever')));
    final alwaysRect = tester.getRect(find.byKey(const Key('appBrowserAlways')));
    final onceRect = tester.getRect(find.byKey(const Key('appBrowserOnce')));

    // All three buttons sit on one clean horizontal row: Never left, Always + Once right.
    expect((neverRect.center.dy - onceRect.center.dy).abs(), lessThan(4));
    expect((alwaysRect.center.dy - onceRect.center.dy).abs(), lessThan(4));
    expect(neverRect.right, lessThan(alwaysRect.left));
    expect(alwaysRect.right, lessThan(onceRect.left));
    expect(tester.takeException(), isNull);
  });

  testWidgets('ActionButtons uses full-width mobile row and centered extra on narrow phone screens', (tester) async {
    await setSize(tester, const Size(360, 760));
    await tester.pumpWidget(
      _wrap(
        ActionButtons(
          actions: [
            OutlinedButton(key: const Key('btnNever'), onPressed: () {}, child: const Text('Never')),
            FilledButton(key: const Key('btnOnce'), onPressed: () {}, child: const Text('Once')),
          ],
          extra: [
            TextButton(key: const Key('btnAlways'), onPressed: () {}, child: const Text('Always')),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final neverRect = tester.getRect(find.byKey(const Key('btnNever')));
    final onceRect = tester.getRect(find.byKey(const Key('btnOnce')));
    final alwaysRect = tester.getRect(find.byKey(const Key('btnAlways')));

    // Equal widths on the first row, extra on the row underneath.
    expect((neverRect.width - onceRect.width).abs(), lessThan(2));
    expect(alwaysRect.top, greaterThan(neverRect.bottom - 2));
    expect(tester.takeException(), isNull);
  });
}
