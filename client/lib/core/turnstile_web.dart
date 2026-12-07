import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

const _scriptSrc = 'https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit';
const _containerId = 'casama-turnstile-host';

Completer<bool>? _scriptLoading;

Future<bool> _ensureScriptLoaded() async {
  if (web.window.hasProperty('turnstile'.toJS).toDart) return true;
  if (_scriptLoading != null) return _scriptLoading!.future;
  final c = Completer<bool>();
  _scriptLoading = c;
  try {
    final script = web.document.createElement('script') as web.HTMLScriptElement
      ..src = _scriptSrc
      ..async = true
      ..defer = true;
    script.onload = (JSAny? _) {
      if (!c.isCompleted) c.complete(web.window.hasProperty('turnstile'.toJS).toDart);
    }.toJS;
    script.onerror = (JSAny? _) {
      _scriptLoading = null;
      if (!c.isCompleted) c.complete(false);
    }.toJS;
    (web.document.head ?? web.document.body)?.append(script);
  } catch (_) {
    _scriptLoading = null;
    if (!c.isCompleted) c.complete(false);
  }
  return c.future.timeout(const Duration(seconds: 10), onTimeout: () => false);
}

/// Requests a one-shot Cloudflare Turnstile token on Flutter Web (SIGNUP-HARDENING-PLAN §3).
/// Returns `null` if the script is blocked or times out, allowing callers to fall back to PoW.
Future<String?> requestTurnstileToken(String siteKey) async {
  if (siteKey.trim().isEmpty) return null;
  if (!await _ensureScriptLoaded()) return null;
  final ts = web.window.getProperty<JSObject?>('turnstile'.toJS);
  if (ts == null) return null;

  var host = web.document.getElementById(_containerId);
  if (host == null) {
    host = web.document.createElement('div')
      ..id = _containerId
      ..setAttribute('style', 'position:fixed;left:-9999px;top:-9999px;');
    web.document.body?.append(host);
  } else {
    host.innerHTML = ''.toJS;
  }

  final c = Completer<String?>();
  void finish(String? token) {
    if (!c.isCompleted) c.complete(token);
  }

  try {
    final options = JSObject()
      ..setProperty('sitekey'.toJS, siteKey.toJS)
      ..setProperty('execution'.toJS, 'execute'.toJS)
      ..setProperty('appearance'.toJS, 'interaction-only'.toJS)
      ..setProperty(
        'callback'.toJS,
        ((JSString token) => finish(token.toDart)).toJS,
      )
      ..setProperty('error-callback'.toJS, (() => finish(null)).toJS)
      ..setProperty('expired-callback'.toJS, (() => finish(null)).toJS);
    final widgetId = ts.callMethod<JSAny?>('render'.toJS, host, options);
    if (widgetId == null) return null;
    ts.callMethod<JSAny?>('execute'.toJS, widgetId);
    final token = await c.future.timeout(const Duration(seconds: 15), onTimeout: () => null);
    try {
      ts.callMethod<JSAny?>('remove'.toJS, widgetId);
    } catch (_) {}
    return token;
  } catch (_) {
    return null;
  }
}
