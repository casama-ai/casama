// Save buttons outside the previewer: a chat's audio player and video card, and a Library item's
// own page. Each fetches the file, opens the system save dialog and records saved or cancelled.
import 'dart:typed_data';

import 'package:casama/core/analytics.dart';
import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/media/chat_audio.dart';
import 'package:casama/features/chat/media/chat_video.dart';
import 'package:casama/features/files/file_preview.dart';
import 'package:casama/features/library/creation_detail.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_backend.dart';

final class _Saver extends FilePickerPlatform {
  _Saver({this.cancel = false});
  final bool cancel;
  final saved = <(String, Uint8List)>[];

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
    String? dialogTitle,
    String? initialDirectory,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileSaving,
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    if (cancel) return null;
    saved.add((fileName, bytes));
    return Uri.file('/tmp/$fileName');
  }
}

Widget _wrap(FakeBackend backend, Widget child) => ProviderScope(
  overrides: [backendProvider.overrideWithValue(backend)],
  child: MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: Center(child: child)),
  ),
);

void main() {
  final events = <(String, Map<String, Object>?)>[];
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    events.clear();
    Analytics.onCaptureForTest = (e, p) => events.add((e, p));
  });
  tearDown(() => Analytics.onCaptureForTest = null);

  Map<String, Object>? lastSave() =>
      events.lastWhere((e) => e.$1 == 'file_preview_action').$2;

  testWidgets('a chat sound saves its file', (tester) async {
    final saver = _Saver();
    FilePickerPlatform.instance = saver;
    final backend = FakeBackend()
      ..chatMediaFiles['song'] = Uint8List.fromList([1, 2, 3]);
    await tester.pumpWidget(
      _wrap(
        backend,
        const ChatAudio(
          attachment: AttachmentRef(
            path: 'media:song',
            name: 'song.mp3',
            mimeType: 'audio/mpeg',
            size: 3,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveFile-chat_audio')));
    await tester.pumpAndSettle();
    expect(saver.saved.single.$1, 'song.mp3');
    expect(saver.saved.single.$2, [1, 2, 3]);
    expect(lastSave(), containsPair('surface', 'chat_audio'));
    expect(lastSave(), containsPair('result', 'saved'));
    expect(find.text('Saved song.mp3'), findsOneWidget);
  });

  testWidgets('a chat video saves its file, and a cancel is recorded as one', (
    tester,
  ) async {
    final saver = _Saver(cancel: true);
    FilePickerPlatform.instance = saver;
    final backend = FakeBackend()
      ..creationBytes['c-clip'] = Uint8List.fromList([9]);
    await tester.pumpWidget(
      _wrap(
        backend,
        const ChatVideo(
          attachment: AttachmentRef(
            path: 'clip.mp4',
            name: 'clip.mp4',
            mimeType: 'video/mp4',
            size: 1,
            creationId: 'c-clip',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveFile-chat_video')));
    await tester.pumpAndSettle();
    expect(saver.saved, isEmpty);
    expect(lastSave(), containsPair('surface', 'chat_video'));
    expect(lastSave(), containsPair('result', 'cancelled'));
  });

  testWidgets('a Library document saves from its page; a page has no Save', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final saver = _Saver();
    FilePickerPlatform.instance = saver;
    final backend = FakeBackend()
      ..creationList = [
        fakeCreation(
          'c-doc',
          kind: CreationKind.document,
          title: 'Report.pdf',
          mime: 'application/pdf',
        ),
        fakeCreation('c-game', title: 'Space Dodger', pageId: 'page-1'),
      ]
      ..creationBytes['c-doc'] = Uint8List.fromList([4, 5]);
    await tester.pumpWidget(
      _wrap(backend, const CreationDetailView(creationId: 'c-doc')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('saveFile-library')));
    await tester.pumpAndSettle();
    expect(saver.saved.single.$1, 'Report.pdf');
    expect(saver.saved.single.$2, [4, 5]);
    expect(lastSave(), containsPair('surface', 'library'));
    expect(lastSave(), containsPair('viewer_kind', 'document'));

    await tester.pumpWidget(
      _wrap(backend, const CreationDetailView(creationId: 'c-game')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('saveFile-library')), findsNothing);
  });

  test('Library file names carry an extension for text documents', () {
    expect(
      creationFileName(
        fakeCreation(
          'c-md',
          kind: CreationKind.document,
          title: 'Notes',
          mime: 'text/markdown',
        ),
      ),
      'Notes.md',
    );
    expect(
      creationFileName(
        fakeCreation(
          'c-txt',
          kind: CreationKind.document,
          title: 'Log',
          mime: 'text/plain',
        ),
      ),
      'Log.txt',
    );
  });

  testWidgets(
    'a name without an extension still saves (the web dialog needs one)',
    (tester) async {
      final saver = _Saver();
      FilePickerPlatform.instance = saver;
      await tester.pumpWidget(
        _wrap(
          FakeBackend(),
          SaveFileButton(
            name: 'Notes',
            surface: 'library',
            load: () => Uint8List.fromList([1]),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('saveFile-library')));
      await tester.pumpAndSettle();
      expect(saver.saved.single.$1, 'Notes.bin');
    },
  );
}
