import 'dart:convert';
import 'dart:io';

import 'package:casama/core/remote_content.dart';
import 'package:casama/features/chat/widgets/intro_film_manifest.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:casama/features/chat/widgets/intro_video.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';
import 'package:casama/l10n/delegates.dart';

/// The intro film row in an empty chat, and its remote links.
void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    RemoteContent.reset();
    resetIntroFilmManifest();
  });

  testWidgets('a new person sees the film row, and closing it keeps it closed', (tester) async {
    await setSize(tester, const Size(600, 900));
    await tester.pumpWidget(harness(FakeBackend(), const ChatScreen(botId: botId)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('introVideo')), findsOneWidget);
    await tester.tap(find.byKey(const Key('dismissIntroVideo')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('introVideo')), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('introVideo.done'), isTrue);
  });

  testWidgets('no row once it was watched or closed before', (tester) async {
    SharedPreferences.setMockInitialValues({'introVideo.done': true});
    await setSize(tester, const Size(600, 900));
    await tester.pumpWidget(harness(FakeBackend(), const ChatScreen(botId: botId)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('introVideo')), findsNothing);
  });

  RemoteAppConfig config(Map<String, String> links) => RemoteAppConfig.fromJson({
        'min_versions': <String, dynamic>{},
        'update_urls': <String, dynamic>{},
        'maintenance': null,
        'announcements': <dynamic>[],
        'flags': <String, dynamic>{},
        'links': links,
      });
  const phone = Size(390, 844), desktop = Size(1280, 800);

  test('upright phones get the 9:16 film and Short; everything else 16:9', () {
    expect(introFilmUri(phone).toString(), kIntroFilmVerticalUrl);
    expect(introFilmUri(desktop).toString(), kIntroFilmUrl);
    expect(introFilmUri(const Size(844, 390)).toString(), kIntroFilmUrl); // a phone held sideways
    expect(introFilmUri(const Size(820, 1180)).toString(), kIntroFilmUrl); // a tablet
    expect(introYoutubeUri(phone).toString(), kIntroYoutubeVerticalUrl);
    expect(introYoutubeUri(desktop).toString(), kIntroYoutubeUrl);
  });

  test('remote links replace every address', () {
    applyRemoteContent(config({
      'intro_video': 'https://cdn.example.com/film-v9.mp4',
      'intro_video_vertical': 'https://cdn.example.com/film-v9-tall.mp4',
      'intro_video_youtube': 'https://www.youtube.com/watch?v=new16x9',
      'intro_video_youtube_vertical': 'https://www.youtube.com/shorts/new9x16',
    }));
    expect(introFilmUri(phone).toString(), 'https://cdn.example.com/film-v9-tall.mp4');
    expect(introFilmUri(desktop).toString(), 'https://cdn.example.com/film-v9.mp4');
    expect(introYoutubeUri(phone).toString(), 'https://www.youtube.com/shorts/new9x16');
    expect(introYoutubeUri(desktop).toString(), 'https://www.youtube.com/watch?v=new16x9');
  });

  test('only the 16:9 link set: phones use it too, not the old built-in cut', () {
    applyRemoteContent(config({
      'intro_video': 'https://cdn.example.com/film-v9.mp4',
      'intro_video_youtube': 'https://www.youtube.com/watch?v=new16x9',
    }));
    expect(introFilmUri(phone).toString(), 'https://cdn.example.com/film-v9.mp4');
    expect(introYoutubeUri(phone).toString(), 'https://www.youtube.com/watch?v=new16x9');
  });

  test('a link that is not https is ignored and the built-in film stays', () {
    applyRemoteContent(config({'intro_video': 'http://cdn.example.com/film.mp4'}));
    expect(introFilmUri(desktop).toString(), kIntroFilmUrl);
  });

  test('video files play in the app; pages and Windows/Linux go to the browser', () {
    bool inApp(String url, {bool player = true}) => introPlaysInApp(Uri.parse(url), playerAvailable: player);
    expect(inApp(kIntroFilmUrl), isTrue);
    expect(inApp('https://cdn.example.com/a/film.MOV'), isTrue);
    expect(inApp('https://cdn.example.com/live/index.m3u8'), isTrue);
    expect(inApp('https://cdn.example.com/film.webm?v=2'), isTrue);
    expect(inApp('https://www.youtube.com/watch?v=QCdp2VIByDs'), isFalse);
    expect(inApp('https://youtu.be/QCdp2VIByDs'), isFalse);
    expect(inApp('https://casama.ai/#film'), isFalse);
    expect(inApp(kIntroFilmUrl, player: false), isFalse);
  });

  test('browser fallback uses YouTube for direct video files, and keeps non-video remote links', () {
    expect(introBrowserUri(desktop).toString(), kIntroYoutubeUrl);
    expect(introBrowserUri(phone).toString(), kIntroYoutubeVerticalUrl);
    applyRemoteContent(config({
      'intro_video': 'https://cdn.example.com/film-v9.mp4',
      'intro_video_youtube': 'https://www.youtube.com/watch?v=new16x9',
      'intro_video_youtube_vertical': 'https://www.youtube.com/shorts/new9x16',
    }));
    expect(introBrowserUri(desktop).toString(), 'https://www.youtube.com/watch?v=new16x9');
    expect(introBrowserUri(phone).toString(), 'https://www.youtube.com/shorts/new9x16');
    applyRemoteContent(config({'intro_video': 'https://casama.ai/#film'}));
    expect(introBrowserUri(desktop).toString(), 'https://casama.ai/#film');
  });

  group('localized film', () {
    String film(Size screen, Locale? locale) => introFilmUri(screen, locale: locale).toString();
    const es = Locale('es'), pt = Locale('pt'), ptBr = Locale('pt', 'BR'), en = Locale('en');

    test('a language with a cut gets it from media.casama.ai', () {
      expect(introFilmLocale(es), 'es');
      expect(film(desktop, es), 'https://media.casama.ai/film/es/casama-film-v10-16x9.mp4');
      expect(film(phone, es), 'https://media.casama.ai/film/es/casama-film-v10-9x16.mp4');
      expect(film(desktop, pt), 'https://media.casama.ai/film/pt/casama-film-v10-16x9.mp4');
      expect(introFilmLocale(ptBr), 'pt');
      expect(film(phone, ptBr), 'https://media.casama.ai/film/pt/casama-film-v10-9x16.mp4');
    });

    test('English, unknown languages and no locale keep the English film', () {
      for (final l in [en, const Locale('en', 'US'), const Locale('xx'), null]) {
        expect(introFilmLocale(l), isNull);
        expect(film(desktop, l), kIntroFilmUrl);
        expect(film(phone, l), kIntroFilmVerticalUrl);
      }
    });

    test('Traditional Chinese normalizes to zh-hant and gets its own cut', () {
      expect(introFilmLocaleCode(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')), 'zh-hant');
      expect(introFilmLocaleCode(const Locale('zh', 'TW')), 'zh-hant');
      expect(introFilmLocaleCode(const Locale('zh', 'HK')), 'zh-hant');
      expect(introFilmLocaleCode(const Locale('zh', 'MO')), 'zh-hant');
      expect(introFilmLocaleCode(const Locale('zh', 'CN')), 'zh');
      expect(introFilmLocaleCode(const Locale('ES')), 'es');
      const hant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
      expect(introFilmLocale(hant), 'zh-hant');
      expect(film(desktop, hant), 'https://media.casama.ai/film/zh-hant/casama-film-v10-16x9.mp4');
      expect(introFilmLocale(hant, enabled: {'es'}), isNull);
      // A language with no cut plays the English film.
      expect(introFilmLocale(const Locale('sv')), isNull);
      expect(film(desktop, const Locale('sv')), kIntroFilmUrl);
    });

    test('a localized cut wins over the English remote links', () {
      applyRemoteContent(config({'intro_video': 'https://cdn.example.com/film-v9.mp4'}));
      expect(film(desktop, es), 'https://media.casama.ai/film/es/casama-film-v10-16x9.mp4');
      expect(film(desktop, en), 'https://cdn.example.com/film-v9.mp4');
    });

    test('the browser fallback opens casama.ai in that language, else YouTube', () {
      expect(introBrowserUri(desktop, locale: es).toString(), 'https://casama.ai/es/#film');
      expect(introBrowserUri(phone, locale: ptBr).toString(), 'https://casama.ai/pt/#film');
      expect(introBrowserUri(desktop, locale: en).toString(), kIntroYoutubeUrl);
      expect(introBrowserUri(desktop, locale: const Locale('zh', 'TW')).toString(), 'https://casama.ai/zh-hant/#film');
      expect(introBrowserUri(desktop, locale: const Locale('sv')).toString(), kIntroYoutubeUrl);
    });
  });

  group('film manifest', () {
    Map<String, Object?> manifest({
      Object? version = 'v10',
      Object? base = 'https://media.casama.ai/film',
      Object? locales = const ['es', 'pt', 'fr', 'zh-hant'],
    }) => {
      'version': version,
      'media_base': base,
      'locales': locales,
      'files': {'wide': 'casama-film-v10-16x9.mp4', 'tall': 'casama-film-v10-9x16.mp4'},
    };

    test('a valid manifest gives its locales', () {
      expect(parseIntroFilmManifest(manifest()), {'es', 'pt', 'fr', 'zh-hant'});
      expect(parseIntroFilmManifest(jsonEncode(manifest())), {'es', 'pt', 'fr', 'zh-hant'});
      expect(parseIntroFilmManifest(manifest(locales: <String>[])), <String>{});
    });

    test('wrong version, a foreign media base or a bad code is ignored', () {
      expect(parseIntroFilmManifest(manifest(version: 'v11')), isNull);
      expect(parseIntroFilmManifest(manifest(version: null)), isNull);
      expect(parseIntroFilmManifest(manifest(base: 'https://evil.example.com/film')), isNull);
      expect(parseIntroFilmManifest(manifest(base: 'https://media.casama.ai/film/')), isNull);
      for (final bad in ['ES', 'e', 'spa', 'es_ES', 'zh-', 'zh-hantx', '../x', '', 3]) {
        expect(parseIntroFilmManifest(manifest(locales: ['es', bad])), isNull, reason: '$bad');
      }
      expect(parseIntroFilmManifest(manifest(locales: 'es')), isNull);
      expect(parseIntroFilmManifest('not json'), isNull);
      expect(parseIntroFilmManifest(null), isNull);
      expect(parseIntroFilmManifest(['es']), isNull);
    });

    test('a valid remote list beats the built-in one; none falls back', () {
      expect(effectiveIntroFilmLocales({'fr'}), {'fr'});
      expect(effectiveIntroFilmLocales(null), kIntroFilmLocales);
      expect(effectiveIntroFilmLocales(parseIntroFilmManifest(manifest(version: 'v9'))), kIntroFilmLocales);
    });

    test('the loader fetches once, uses the list, and saves it for the next run', () async {
      var calls = 0;
      final client = MockClient((req) async {
        calls++;
        expect(req.url.toString(), kIntroFilmManifestUrl);
        return http.Response(jsonEncode(manifest(locales: ['fr'])), 200);
      });
      expect(introFilmLocales, kIntroFilmLocales);
      await loadIntroFilmManifest(client: client);
      await loadIntroFilmManifest(client: client);
      expect(calls, 1);
      expect(introFilmLocales, {'fr'});
      expect(introFilmLocale(const Locale('fr')), 'fr');
      expect(introFilmLocale(const Locale('es')), isNull);
      expect(introFilmUri(desktop, locale: const Locale('fr')).toString(),
          'https://media.casama.ai/film/fr/casama-film-v10-16x9.mp4');

      // Next run, offline: the saved list still applies.
      resetIntroFilmManifest();
      await loadIntroFilmManifest(client: MockClient((_) async => throw const SocketException('offline')));
      expect(introFilmLocales, {'fr'});
    });

    test('a failed or invalid manifest keeps the built-in list, silently', () async {
      await loadIntroFilmManifest(client: MockClient((_) async => http.Response('nope', 404)));
      expect(introFilmLocales, kIntroFilmLocales);
      resetIntroFilmManifest();
      await loadIntroFilmManifest(
        client: MockClient((_) async => http.Response(jsonEncode(manifest(base: 'https://x.example/film')), 200)),
      );
      expect(introFilmLocales, kIntroFilmLocales);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('introFilm.locales'), isNull);
    });

    test('a corrupt saved list is ignored', () async {
      SharedPreferences.setMockInitialValues({'introFilm.locales': '{"version":"v10","locales":["es"]}'});
      await loadIntroFilmManifest(client: MockClient((_) async => http.Response('', 500)));
      expect(introFilmLocales, kIntroFilmLocales);
    });

    test('the built-in list matches the film block in packages/formats/src/reels.json', () {
      final reels = jsonDecode(File('../packages/formats/src/reels.json').readAsStringSync()) as Map;
      final film = reels['film'] as Map;
      expect(film['media_base'], kIntroFilmMediaBase);
      expect(film['version'], kIntroFilmVersion);
      expect((film['locales'] as List).toSet(), kIntroFilmLocales);
      expect((film['files'] as Map)['wide'], kIntroFilmWideFile);
      expect((film['files'] as Map)['tall'], kIntroFilmTallFile);
      expect(parseIntroFilmManifest(film), kIntroFilmLocales);
    });
  });

  test('a failed localized cut falls back to English once, never again', () {
    final es = Uri.parse('https://media.casama.ai/film/es/casama-film-v10-16x9.mp4');
    final en = Uri.parse(kIntroFilmUrl);
    expect(introFilmFallback(filmLocale: 'es', film: es, english: en), en);
    expect(introFilmFallback(filmLocale: 'en', film: en, english: en), isNull);
    expect(introFilmFallback(filmLocale: 'es', film: en, english: en), isNull);
  });

  testWidgets('a localized cut that fails retries the English film before showing the error', (tester) async {
    await setSize(tester, phone);
    final tried = <Uri>[];
    final es = Uri.parse('https://media.casama.ai/film/es/casama-film-v10-9x16.mp4');
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: testLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: IntroFilmPlayer(
        film: es,
        youtube: Uri.parse(kIntroYoutubeUrl),
        filmLocale: 'es',
        english: Uri.parse(kIntroFilmVerticalUrl),
        controllerFor: (film) {
          tried.add(film);
          return _Offline(film);
        },
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tried, [es, Uri.parse(kIntroFilmVerticalUrl)]);
    expect(find.byKey(const Key('introFilmFailed')), findsOneWidget);
    // Try again starts from English, without another fallback round.
    await tester.tap(find.byKey(const Key('introFilmRetry')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tried.length, 3);
    expect(tried.last, Uri.parse(kIntroFilmVerticalUrl));
  });

  testWidgets('a film that cannot load shows Try again and Watch on YouTube, not a blank screen', (tester) async {
    await setSize(tester, phone);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: testLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: IntroFilmPlayer(
        film: Uri.parse(kIntroFilmUrl),
        youtube: Uri.parse(kIntroYoutubeUrl),
        controllerFor: (film) => _Offline(film),
      ),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const Key('introFilmFailed')), findsOneWidget);
    expect(find.byKey(const Key('introFilmRetry')), findsOneWidget);
    expect(find.byKey(const Key('introFilmYoutube')), findsOneWidget);
    expect(find.byKey(const Key('introFilmClose')), findsOneWidget);
  });

  testWidgets('a film that never started keeps the empty-chat row', (tester) async {
    await setSize(tester, const Size(600, 900));
    await tester.pumpWidget(harness(FakeBackend(), const ChatScreen(botId: botId)));
    await tester.pumpAndSettle();
    // Under flutter test there's no player or browser, so the film can't start.
    await tester.tap(find.byKey(const Key('introVideo')));
    await tester.pumpAndSettle();
    if (find.byKey(const Key('introFilmClose')).evaluate().isNotEmpty) {
      await tester.tap(find.byKey(const Key('introFilmClose')));
      await tester.pumpAndSettle();
    }
    expect(find.byKey(const Key('introVideo')), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('introVideo.done'), isNull);
  });
}

/// A player that fails to load, the way it does offline.
class _Offline extends VideoPlayerController {
  _Offline(super.dataSource) : super.networkUrl();

  @override
  Future<void> initialize() async => throw Exception('offline');

  @override
  // ignore: must_call_super
  Future<void> dispose() async {}
}
