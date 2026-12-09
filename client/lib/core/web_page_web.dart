/// The web side of web_page.dart.
library;

import 'package:web/web.dart' as web;

/// The same keys as web/boot.js.
const _staleKey = 'casama-stale-reload';

/// boot.js reads this once and loads the app's large files past the HTTP cache.
const _bustKey = 'casama-boot-nocache';

bool? browserOnline() {
  try {
    return web.window.navigator.onLine;
  } catch (_) {
    return null;
  }
}

String? readStaleFlag() {
  try {
    return web.window.sessionStorage.getItem(_staleKey);
  } catch (_) {
    // No session storage (a private window may block it): read as "already reloaded", so a
    // tab that can't remember never reloads in a loop.
    return 'failed-reported';
  }
}

void writeStaleFlag(String value) {
  try {
    web.window.sessionStorage.setItem(_staleKey, value);
  } catch (_) {}
}

void reloadFresh() {
  try {
    web.window.sessionStorage.setItem(_bustKey, '1');
  } catch (_) {}
  final url = Uri.parse(web.window.location.href);
  // A new query makes the browser fetch the page itself again; boot.js takes it out of the
  // address before the app reads it.
  final fresh = url.replace(
    queryParameters: {
      ...url.queryParameters,
      'casama_reload': '${DateTime.now().millisecondsSinceEpoch}',
    },
  );
  web.window.location.replace(fresh.toString());
}
