/// The browser page around the web app: whether it looks online, and the one reload a stale tab
/// gets after a web deploy (ERROR-CLEANUP-PLAN 4.7). Everything here does nothing off the web.
library;

import 'package:flutter/foundation.dart';

import 'analytics.dart';
import 'web_page_stub.dart'
    if (dart.library.js_interop) 'web_page_web.dart'
    as page;

/// Whether the browser says it's online, or null when the app can't tell cheaply (every
/// platform but the web).
bool? browserOnline() => page.browserOnline();

/// Whether [error] says this tab runs an older build than the server now has: a part of the app
/// (a deferred library, the renderer) is gone since a deploy.
bool isStaleBuildError(Object error) {
  final text = error.toString();
  return error.runtimeType.toString() == 'DeferredLoadException' ||
      text.contains('Failed to fetch dynamically imported module') ||
      text.contains('error loading dynamically imported module') ||
      text.contains('Importing a module script failed');
}

/// How long after a stale-build reload the tab may reload again for a newer deploy.
const staleReloadAgainAfter = Duration(minutes: 10);

/// The tab's stale-build reload, kept in session storage under the key web/boot.js uses too:
/// `reloading` while it reloads, `failed` when boot.js saw the reloaded page fail the same way,
/// `done:<ms>` once the app reported it (and when).
@visibleForTesting
String? Function() readStaleFlag = page.readStaleFlag;
@visibleForTesting
void Function(String value) writeStaleFlag = page.writeStaleFlag;
@visibleForTesting
void Function() reloadFresh = page.reloadFresh;

/// Reloads the page past the browser's cache, keeping the address (the update reload,
/// docs/UPDATE-PROMPTS-PLAN.md D4). Does nothing off the web.
void reloadPageFresh() => reloadFresh();

/// Whether this tab is reloading for a stale build right now.
bool staleReloadUnderway() => readStaleFlag() == 'reloading';

/// Reloads the page once, past the browser's cache, when [error] is a stale-build error.
/// Returns whether a reload started. Never twice in a row: a stale error again right after a
/// reload is reported as `failed` instead.
bool reloadIfStale(Object error, {DateTime? now}) {
  if (!kIsWeb && readStaleFlag == page.readStaleFlag) return false;
  if (!isStaleBuildError(error)) return false;
  final flag = readStaleFlag();
  final at = flag != null && flag.startsWith('done:')
      ? int.tryParse(flag.substring(5))
      : null;
  final clock = now ?? DateTime.now();
  if (flag != null) {
    final recent =
        at == null ||
        clock.difference(DateTime.fromMillisecondsSinceEpoch(at)) <
            staleReloadAgainAfter;
    if (recent) {
      if (at != null) {
        // Already reloaded and started, and the new build failed the same way.
        Analytics.log('web_stale_reload', {'outcome': 'failed'});
        writeStaleFlag('failed-reported');
      }
      return false;
    }
  }
  writeStaleFlag('reloading');
  reloadFresh();
  return true;
}

/// Reports what a stale-build reload in this tab came to, once the app has started again:
/// `reloading` for the reload itself, then `failed` if boot.js saw the same failure after it.
void reportStaleReload({DateTime? now}) {
  final flag = readStaleFlag();
  if (flag != 'reloading' && flag != 'failed') return;
  Analytics.log('web_stale_reload', {'outcome': 'reloading'});
  if (flag == 'failed') {
    Analytics.log('web_stale_reload', {'outcome': 'failed'});
  }
  writeStaleFlag('done:${(now ?? DateTime.now()).millisecondsSinceEpoch}');
}
