import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'intro_video.dart'
    show kIntroFilmLocales, kIntroFilmMediaBase, kIntroFilmVersion;

/// The film's public manifest (docs/HERO-FILM-L10N-PLAN.md): which languages have a cut, so a
/// new language goes live without an app release. Only its `locales` are used; the address and
/// file names stay built in, so a bad manifest can't point the player anywhere else.
const kIntroFilmManifestUrl = '$kIntroFilmMediaBase/manifest.json';

const _prefKey = 'introFilm.locales';
const _timeout = Duration(seconds: 4);
final _code = RegExp(r'^[a-z]{2}(-[a-z]{2,4})?$');

/// The language codes in a manifest [body], or null when it isn't one we trust: wrong version,
/// another media base, or any malformed code. An empty list is valid (no cuts).
Set<String>? parseIntroFilmManifest(Object? body) {
  try {
    final json = body is String ? jsonDecode(body) : body;
    if (json is! Map) return null;
    if (json['version'] != kIntroFilmVersion) return null;
    if (json['media_base'] != kIntroFilmMediaBase) return null;
    final locales = json['locales'];
    if (locales is! List || locales.length > 64) return null;
    final out = <String>{};
    for (final l in locales) {
      if (l is! String || !_code.hasMatch(l)) return null;
      out.add(l);
    }
    return out;
  } catch (_) {
    return null;
  }
}

/// The locales the app uses: the manifest's (fresh or saved) when valid, else the built-in list.
Set<String> effectiveIntroFilmLocales(Set<String>? remote) =>
    remote ?? kIntroFilmLocales;

Set<String>? _loaded;
Future<void>? _loading;

/// The film's languages right now: the manifest's once read this run, else the built-in list.
Set<String> get introFilmLocales => effectiveIntroFilmLocales(_loaded);

/// Off in widget tests (test/flutter_test_config.dart): there the real request and the saved
/// list never answer under the fake clock, and their timeouts outlived every chat test that drew
/// the film row. Tests of the manifest itself pass a client and still load.
bool introFilmManifestLoadingEnabled = true;

/// Reads the saved list, then the manifest, at most once per run. Never throws; any failure
/// keeps what was there. Called lazily from the film row and when the film opens, not at start.
Future<void> loadIntroFilmManifest({http.Client? client}) {
  if (client == null && !introFilmManifestLoadingEnabled) return Future.value();
  return _loading ??= _load(client);
}

Future<void> _load(http.Client? client) async {
  SharedPreferences? prefs;
  try {
    prefs = await SharedPreferences.getInstance().timeout(
      const Duration(seconds: 2),
    );
    final saved = parseIntroFilmManifest(prefs.getString(_prefKey));
    if (saved != null) _loaded = saved;
  } catch (_) {}
  try {
    final uri = Uri.parse(kIntroFilmManifestUrl);
    final res = await (client != null ? client.get(uri) : http.get(uri))
        .timeout(_timeout);
    if (res.statusCode != 200) return;
    final fresh = parseIntroFilmManifest(utf8.decode(res.bodyBytes));
    if (fresh == null) return;
    _loaded = fresh;
    // Saved in the manifest's own shape, so the next run checks it the same way.
    await prefs?.setString(
      _prefKey,
      jsonEncode({
        'version': kIntroFilmVersion,
        'media_base': kIntroFilmMediaBase,
        'locales': fresh.toList(),
      }),
    );
  } catch (_) {}
}

/// Forgets this run's manifest, for tests.
@visibleForTesting
void resetIntroFilmManifest() {
  _loaded = null;
  _loading = null;
}
