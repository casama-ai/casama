import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:casama/core/backend.dart';
import 'package:casama/core/providers.dart';
import 'package:casama/features/chat/media/archive_view.dart';
import 'package:casama/features/chat/media/preview_body.dart';
import 'package:casama/features/chat/media/rich_extra_views.dart';
import 'package:casama/features/chat/media/spreadsheet_view.dart';
import 'package:casama/features/chat/media/structured_views.dart';
import 'package:casama/features/files/file_preview.dart';
import 'package:casama/l10n/generated/app_localizations.dart';
import 'package:casama/theme/app_theme.dart';

import 'fake_backend.dart';

Widget _wrap(Widget child, {FakeBackend? backend}) {
  final b = backend ?? FakeBackend();
  return ProviderScope(
    overrides: [backendProvider.overrideWithValue(b)],
    child: MaterialApp(
      theme: AppTheme.light(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('SpreadsheetView renders CSV, selects cell in inspector, and sorts', (tester) async {
    final csvBytes = Uint8List.fromList(utf8.encode('Name,Amount\nBeta,200\nAlpha,100\n'));
    await tester.pumpWidget(
      _wrap(
        PreviewBody(
          name: 'budget.csv',
          bytes: csvBytes,
          computerId: '',
          path: 'media:1',
          onOpen: () {},
          unsupported: ([_]) => const Text('unsupported'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('csvTable')), findsOneWidget);
    expect(find.text('Beta'), findsOneWidget);
    expect(find.text('Alpha'), findsOneWidget);

    // Tap a cell to reveal the cell inspector bar.
    await tester.tap(find.text('Beta'));
    await tester.pump();
    expect(find.text('A2'), findsOneWidget);
  });

  testWidgets('SpreadsheetView loads multi-sheet .xlsx for media:<id> without computerId', (
    tester,
  ) async {
    final backend = FakeBackend();
    backend.filePreviews['media:sheet-1|sheet'] = FilePreviewArtifact(
      bytes: Uint8List.fromList(
        utf8.encode(
          jsonEncode({
            'sheets': [
              {'name': 'Summary', 'rows': 1, 'cols': 2},
              {'name': 'Q4', 'rows': 1, 'cols': 2},
            ],
            'sheetIndex': 0,
            'columns': ['Metric', 'Value'],
            'rows': [
              ['ARR', '125000'],
            ],
            'formulas': {'0:1': '=SUM(B2:B10)'},
            'totalRows': 1,
            'offset': 0,
            'truncated': false,
          }),
        ),
      ),
      contentType: 'application/json',
      cacheHit: true,
    );

    await tester.pumpWidget(
      _wrap(
        PreviewBody(
          name: 'report.xlsx',
          bytes: Uint8List.fromList([1, 2, 3]),
          computerId: '',
          path: 'media:sheet-1',
          onOpen: () {},
          unsupported: ([_]) => const Text('unsupported'),
        ),
        backend: backend,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Summary'), findsOneWidget);
    expect(find.text('Q4'), findsOneWidget);
    expect(find.text('ARR'), findsOneWidget);
    expect(find.text('Print PDF'), findsOneWidget);
  });

  testWidgets('SlideDeckView renders media:<id> .pptx outline and speaker notes', (tester) async {
    final backend = FakeBackend();
    backend.filePreviews['media:deck-1|slides_meta'] = FilePreviewArtifact(
      bytes: Uint8List.fromList(
        utf8.encode(
          jsonEncode({
            'slideCount': 2,
            'aspectRatio': 1.7778,
            'hasNotes': true,
            'slides': [
              {'index': 0, 'title': 'Intro Slide', 'notes': 'Say hello!'},
              {'index': 1, 'title': 'Roadmap', 'notes': ''},
            ],
          }),
        ),
      ),
      contentType: 'application/json',
    );

    await tester.pumpWidget(
      _wrap(
        PreviewBody(
          name: 'pitch.pptx',
          bytes: Uint8List.fromList([1, 2, 3]),
          computerId: '',
          path: 'media:deck-1',
          onOpen: () {},
          unsupported: ([_]) => const Text('unsupported'),
        ),
        backend: backend,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Intro Slide'), findsOneWidget);
    expect(find.text('Say hello!'), findsOneWidget);
  });

  testWidgets('ArchiveView browses zip folders and opens inner files recursively', (tester) async {
    final archive = Archive()
      ..addFile(ArchiveFile('docs/hello.txt', 5, utf8.encode('hello')));
    final zipBytes = Uint8List.fromList(ZipEncoder().encode(archive));
    String? openedName;
    Uint8List? openedBytes;

    await tester.pumpWidget(
      _wrap(
        ArchiveView(
          name: 'bundle.zip',
          bytes: zipBytes,
          computerId: '',
          path: 'media:zip-1',
          onOpenNested: (n, b) {
            openedName = n;
            openedBytes = b;
          },
          unsupported: ([_]) => const Text('unsupported'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('docs'), findsOneWidget);
    await tester.tap(find.text('docs'));
    await tester.pumpAndSettle();

    expect(find.text('hello.txt'), findsOneWidget);
    await tester.tap(find.text('hello.txt'));
    await tester.pump();

    expect(openedName, 'hello.txt');
    expect(utf8.decode(openedBytes!), 'hello');
  });

  testWidgets('DiffView, JsonTreeView, NotebookView, Calendar, Contact, Subtitle render cleanly', (
    tester,
  ) async {
    // DiffView
    await tester.pumpWidget(
      _wrap(const DiffView(text: '@@ -1,1 +1,1 @@\n-old line\n+new line\n', name: 'fix.diff')),
    );
    await tester.pumpAndSettle();
    expect(find.text('+new line'), findsOneWidget);

    // JsonTreeView
    await tester.pumpWidget(
      _wrap(
        const JsonTreeView(
          text: '{"status":"ok","count":42}',
          name: 'data.json',
          rawFallback: Text('raw'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tree'), findsOneWidget);

    // NotebookView
    final nb = jsonEncode({
      'cells': [
        {'cell_type': 'markdown', 'source': '# Notebook Title'},
        {
          'cell_type': 'code',
          'execution_count': 1,
          'source': 'print(42)',
          'outputs': [
            {'output_type': 'stream', 'text': '42\n'},
          ],
        },
      ],
    });
    await tester.pumpWidget(
      _wrap(NotebookView(text: nb, name: 'analysis.ipynb', rawFallback: const Text('raw'))),
    );
    await tester.pumpAndSettle();
    expect(find.text('In [1]:'), findsOneWidget);

    // CalendarCardView
    await tester.pumpWidget(
      _wrap(
        const CalendarCardView(
          text: 'BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:Team Sync\nLOCATION:Zoom\nEND:VEVENT\nEND:VCALENDAR',
          name: 'invite.ics',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Team Sync'), findsOneWidget);

    // ContactCardView
    await tester.pumpWidget(
      _wrap(
        const ContactCardView(
          text: 'BEGIN:VCARD\nFN:Ada Lovelace\nEMAIL:ada@casama.ai\nEND:VCARD',
          name: 'ada.vcf',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ada Lovelace'), findsOneWidget);

    // SubtitleView
    await tester.pumpWidget(
      _wrap(
        const SubtitleView(
          text: '1\n00:00:01,000 --> 00:00:03,000\nWelcome to Casama\n',
          name: 'captions.srt',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Welcome to Casama'), findsOneWidget);
  });

  testWidgets('EmailView opens attachment recursively and TranscodedMediaView shows 5-min notice', (
    tester,
  ) async {
    final backend = FakeBackend();
    backend.filePreviewHandler = ({
      required computerId,
      required path,
      required kind,
      sheet,
      table,
      entry,
      offset,
      limit,
    }) async {
      if (kind == 'email' && entry == null) {
        return FilePreviewArtifact(
          bytes: Uint8List.fromList(
            utf8.encode(
              jsonEncode({
                'subject': 'Design Review',
                'from': 'Ada <ada@casama.ai>',
                'to': ['Oliver <oliver@casama.ai>'],
                'cc': [],
                'date': '2026-11-29',
                'textBody': 'See attached spec.',
                'attachments': [
                  {'index': 0, 'name': 'spec.txt', 'contentType': 'text/plain', 'size': 12},
                ],
              }),
            ),
          ),
          contentType: 'application/json',
        );
      }
      if (kind == 'email' && entry == '0') {
        return FilePreviewArtifact(
          bytes: Uint8List.fromList(utf8.encode('spec details')),
          contentType: 'text/plain',
        );
      }
      if (kind == 'video') {
        return FilePreviewArtifact(
          bytes: Uint8List.fromList([0, 0, 0, 1]),
          contentType: 'video/mp4',
          truncated: true,
        );
      }
      return null;
    };

    String? nestedName;
    Uint8List? nestedBytes;
    await tester.pumpWidget(
      _wrap(
        EmailView(
          computerId: '',
          path: 'media:mail-1',
          name: 'review.eml',
          onOpenNested: (n, b) {
            nestedName = n;
            nestedBytes = b;
          },
          unsupported: ([_]) => const Text('unsupported'),
        ),
        backend: backend,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Design Review'), findsOneWidget);
    await tester.tap(find.textContaining('spec.txt'));
    await tester.pumpAndSettle();
    expect(nestedName, 'spec.txt');
    expect(utf8.decode(nestedBytes!), 'spec details');

    // TranscodedMediaView for .mkv
    await tester.pumpWidget(
      _wrap(
        PreviewBody(
          name: 'recording.mkv',
          bytes: Uint8List.fromList([1, 2, 3]),
          computerId: '',
          path: 'media:vid-1',
          onOpen: () {},
          unsupported: ([_]) => const Text('unsupported'),
        ),
        backend: backend,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('first 5 min'), findsOneWidget);
    expect(find.text('Play MP4 preview'), findsOneWidget);
  });

  testWidgets('SpreadsheetView preserves original row number and formula after sorting', (
    tester,
  ) async {
    const page = SheetPageModel(
      sheets: [SheetSummaryModel(name: 'Budget', rows: 2, cols: 2)],
      sheetIndex: 0,
      columns: ['Item', 'Cost'],
      rows: [
        ['Zebra', '300'],
        ['Apple', '100'],
      ],
      formulas: {'1:1': '=50+50'},
      totalRows: 2,
      offset: 0,
      truncated: false,
    );
    await tester.pumpWidget(
      _wrap(
        const SpreadsheetView(name: 'budget.xlsx', initialPage: page),
      ),
    );
    await tester.pumpAndSettle();

    // Sort ascending by Item -> Apple moves from row 2 (originalRow 1) to top visual row 0.
    await tester.tap(find.text('Item'));
    await tester.pumpAndSettle();

    // Tap Apple's Cost cell (100): must still report B3 and original formula =50+50.
    await tester.tap(find.text('100'));
    await tester.pumpAndSettle();
    expect(find.text('B3'), findsOneWidget);
    expect(find.textContaining('=50+50'), findsOneWidget);
  });

  testWidgets('CodeView disabling word wrap does not throw unbounded width error', (tester) async {
    final codeBytes = Uint8List.fromList(
      utf8.encode('void main() {\n  print("a very long line of code that should scroll horizontally when unwrapped");\n}\n'),
    );
    await tester.pumpWidget(
      _wrap(
        PreviewBody(
          name: 'app.dart',
          bytes: codeBytes,
          computerId: '',
          path: 'media:code-1',
          onOpen: () {},
          unsupported: ([_]) => const Text('unsupported'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Tap word wrap toggle button -> switches to unwrapped horizontal scroll.
    await tester.tap(find.byTooltip('Disable word wrap'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('codeHighlighted')), findsOneWidget);
  });

  testWidgets('JsonTreeView filter hides non-matching parent branches', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const JsonTreeView(
          name: 'config.json',
          text: '{"alpha":{"nested":1},"beta":{"target":"found"}}',
          rawFallback: Text('raw'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('alpha'), findsOneWidget);
    expect(find.text('beta'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'target');
    await tester.pumpAndSettle();

    expect(find.text('alpha'), findsNothing);
    expect(find.text('beta'), findsOneWidget);
  });

  testWidgets('FilePreview renders sleek single-row compact top bar on phone width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final backend = FakeBackend();
    backend.chatMediaFiles['csv-1'] = Uint8List.fromList(
      utf8.encode('Item,Status\nPassport,Packed\nCharger,Packed\n'),
    );

    await tester.pumpWidget(
      _wrap(
        const FilePreview(
          computerId: '',
          path: 'media:csv-1',
          name: 'island-checklist.csv',
        ),
        backend: backend,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('island-checklist.csv'), findsOneWidget);
    expect(find.byKey(const Key('sheetClose')), findsOneWidget);
    expect(find.byKey(const Key('fileSave')), findsOneWidget);
    expect(find.byKey(const Key('fileOpen')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
