// A tab left open across a web deploy reloads once for the new build, never in a loop
// (ERROR-CLEANUP-PLAN 4.7).
import 'package:casama/core/web_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  String? flag;
  var reloads = 0;

  setUp(() {
    flag = null;
    reloads = 0;
    readStaleFlag = () => flag;
    writeStaleFlag = (v) => flag = v;
    reloadFresh = () => reloads++;
  });

  const stale =
      'TypeError: Failed to fetch dynamically imported module: https://app.casama.ai/canvaskit/skwasm.js';

  test('only stale-build errors count', () {
    expect(isStaleBuildError(StateError(stale)), isTrue);
    expect(
      isStaleBuildError(StateError('Null check operator used on a null value')),
      isFalse,
    );
    expect(reloadIfStale(StateError('something else')), isFalse);
    expect(reloads, 0);
  });

  test(
    'reloads once, and a second failure right after does not reload again',
    () {
      expect(reloadIfStale(StateError(stale)), isTrue);
      expect(flag, 'reloading');
      expect(reloads, 1);
      // Still the same page (the reload is on its way): nothing more.
      expect(reloadIfStale(StateError(stale)), isFalse);
      expect(reloads, 1);
    },
  );

  test('after the reload started the app, the same failure is not reloaded again soon', () {
    final t0 = DateTime(2026, 12, 9, 10);
    expect(reloadIfStale(StateError(stale), now: t0), isTrue);
    reportStaleReload(now: t0);
    expect(flag, startsWith('done:'));
    expect(
      reloadIfStale(StateError(stale), now: t0.add(const Duration(minutes: 1))),
      isFalse,
    );
    expect(reloads, 1);
    expect(flag, 'failed-reported');
  });

  test('a newer deploy much later may reload the tab again', () {
    final t0 = DateTime(2026, 12, 9, 10);
    expect(reloadIfStale(StateError(stale), now: t0), isTrue);
    reportStaleReload(now: t0);
    expect(
      reloadIfStale(StateError(stale), now: t0.add(const Duration(hours: 1))),
      isTrue,
    );
    expect(reloads, 2);
  });
}
