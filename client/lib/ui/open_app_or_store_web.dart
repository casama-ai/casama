import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// Goes to [appUrl] in this same tab (a `casama://` link or an Android `intent:` link), then to
/// [storeUrl] when the page is still showing after [wait]: the app didn't open, so it isn't on
/// this phone. A new tab (url_launcher's `window.open`) can't open an app link: the browser opens
/// a blank tab, fails, and closes it again, which looked like the button bounced back.
bool openAppOrStore({
  required String appUrl,
  required String storeUrl,
  Duration wait = const Duration(milliseconds: 2500),
}) {
  Timer? timer;
  late final JSFunction onHide;
  void stop() {
    timer?.cancel();
    web.document.removeEventListener('visibilitychange', onHide);
    web.window.removeEventListener('pagehide', onHide);
  }

  onHide = ((web.Event _) {
    if (web.document.visibilityState == 'hidden') stop();
  }).toJS;
  web.document.addEventListener('visibilitychange', onHide);
  web.window.addEventListener('pagehide', onHide);
  timer = Timer(wait, () {
    stop();
    if (web.document.visibilityState != 'hidden') {
      web.window.location.href = storeUrl;
    }
  });
  web.window.location.href = appUrl;
  return true;
}
