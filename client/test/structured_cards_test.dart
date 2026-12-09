import 'package:casama/core/analytics.dart';
import 'package:casama/core/backend.dart';
import 'package:casama/features/chat/chat_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_test.dart' show harness, setSize;
import 'fake_backend.dart';

Future<void> _showCard(WidgetTester tester, Map<String, Object?> card) async {
  await setSize(tester, const Size(500, 1200));
  final backend = FakeBackend()
    ..storedMessages = [
      ChatMessageView(
        id: 'msg-1',
        role: 'assistant',
        text: 'Here is what I found.',
        createdAt: DateTime(2026),
        ui: [
          UiPart(
            surfaceId: 'ui_struct',
            messages: [
              {
                'version': '1.0',
                'createSurface': {
                  'surfaceId': 'ui_struct',
                  'catalogId': 'https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json',
                },
              },
              {
                'version': '1.0',
                'updateComponents': {
                  'surfaceId': 'ui_struct',
                  'components': [
                    {'id': 'root', ...card},
                  ],
                },
              },
            ],
          ),
        ],
      ),
    ];
  await tester.pumpWidget(
    harness(backend, const ChatScreen(botId: botId, conversationId: convId)),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Results card renders group headers, link arrows, source footer, and 3-row collapse', (
    tester,
  ) async {
    final items = [
      for (var i = 0; i < 8; i++)
        {
          'group': i < 3 ? 'Best for pay · ₱25k+' : 'Solid mid-range',
          'title': 'Plumber Role ${i + 1}',
          'subtitle': 'Metro Manila · Full-time',
          'price': '₱${28 - i},000/mo',
          'url': 'https://ph.jobstreet.com/job/${i + 1}',
        },
    ];

    await _showCard(tester, {
      'component': 'Results',
      'title': 'Plumber Jobs — Manila',
      'layout': 'list',
      'items': items,
      'source': {'name': 'Jobstreet & Indeed'},
    });

    // Compact rows (SHORT-REPLIES-PLAN §5): three show, the rest wait behind "Show N more".
    expect(find.text('BEST FOR PAY · ₱25K+'), findsOneWidget);
    expect(find.text('SOLID MID-RANGE'), findsNothing);
    expect(find.text('Plumber Role 1'), findsOneWidget);
    expect(find.text('Plumber Role 3'), findsOneWidget);
    expect(find.text('Plumber Role 4'), findsNothing);
    expect(find.text('Show 5 more'), findsOneWidget);
    expect(find.text('ph.jobstreet.com'), findsWidgets);
    expect(find.byIcon(LucideIcons.arrowUpRight), findsWidgets);
    expect(find.text('Jobstreet & Indeed'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('results-toggle-more')));
    await tester.tap(find.byKey(const Key('results-toggle-more')));
    await tester.pumpAndSettle();
    expect(find.text('SOLID MID-RANGE'), findsOneWidget);
    expect(find.text('Plumber Role 7'), findsOneWidget);
    expect(find.text('Plumber Role 8'), findsOneWidget);
    expect(find.text('Show less'), findsOneWidget);
  });

  testWidgets('Results with layout "sources" is a small strip that opens the list in a sheet', (
    tester,
  ) async {
    final events = <(String, Map<String, Object?>?)>[];
    Analytics.onCaptureForTest = (e, p) => events.add((e, p));
    addTearDown(() => Analytics.onCaptureForTest = null);
    await _showCard(tester, {
      'component': 'Results',
      'layout': 'sources',
      'items': [
        for (var i = 0; i < 6; i++)
          {'title': 'Forecast page ${i + 1}', 'url': 'https://site$i.example.com/weather'},
      ],
    });

    expect(find.byKey(const Key('results-sources')), findsOneWidget);
    expect(find.text('6 sources'), findsOneWidget);
    expect(find.text('Forecast page 1'), findsNothing);

    await tester.tap(find.byKey(const Key('results-sources')));
    await tester.pumpAndSettle();
    expect(find.text('Sources'), findsOneWidget);
    expect(find.text('Forecast page 1'), findsOneWidget);
    expect(find.text('site0.example.com'), findsOneWidget);
    expect(events.map((e) => e.$2?['action']), contains('open_sources'));
  });

  testWidgets('DataTable card renders columns, rows, and 5-row collapse with full table sheet', (
    tester,
  ) async {
    final rows = [
      for (var i = 0; i < 10; i++) ['Category ${i + 1}', '\$${(i + 1) * 100}', 'OK'],
    ];
    await _showCard(tester, {
      'component': 'DataTable',
      'title': 'Monthly Budget',
      'columns': ['Category', 'Amount', 'Status'],
      'align': ['left', 'right', 'center'],
      'highlightRow': 0,
      'rows': rows,
      'footer': 'Q1 2026',
    });

    expect(find.text('Monthly Budget'), findsOneWidget);
    expect(find.text('Category 1'), findsOneWidget);
    expect(find.text('Category 5'), findsOneWidget);
    expect(find.text('Category 6'), findsNothing);
    expect(find.text('Show 5 more'), findsOneWidget);
    expect(find.text('View full table'), findsOneWidget);

    await tester.ensureVisible(find.byKey(const Key('datatable-toggle-more')));
    await tester.tap(find.byKey(const Key('datatable-toggle-more')));
    await tester.pumpAndSettle();
    expect(find.text('Category 10'), findsOneWidget);
  });

  testWidgets('DataTable fits 3-column table with long venue names inside phone width', (
    tester,
  ) async {
    await setSize(tester, const Size(390, 844));
    final backend = FakeBackend()
      ..storedMessages = [
        ChatMessageView(
          id: 'msg-tour',
          role: 'assistant',
          text: 'Two Asia dates announced.',
          createdAt: DateTime(2026),
          ui: [
            UiPart(
              surfaceId: 'ui_tour',
              messages: [
                {
                  'version': '1.0',
                  'createSurface': {
                    'surfaceId': 'ui_tour',
                    'catalogId': 'https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json',
                  },
                },
                {
                  'version': '1.0',
                  'updateComponents': {
                    'surfaceId': 'ui_tour',
                    'components': [
                      {
                        'id': 'root',
                        'component': 'DataTable',
                        'title': 'Limp Bizkit in Asia',
                        'columns': ['Date', 'City / Venue', 'Price (PHP)'],
                        'align': ['left', 'left', 'right'],
                        'rows': [
                          ['Wed 9 Dec 2026', 'Kuala Lumpur, National Hockey Stadium', '₱6,120–₱12,086'],
                          ['Sat 23 Jan 2027', 'Mumbai, Mahalaxmi Racecourse', '₱5,515+'],
                        ],
                      },
                    ],
                  },
                },
              ],
            ),
          ],
        ),
      ];
    await tester.pumpWidget(
      harness(backend, const ChatScreen(botId: botId, conversationId: convId)),
    );
    await tester.pumpAndSettle();

    final priceFinder = find.text('₱6,120–₱12,086');
    expect(priceFinder, findsOneWidget);
    // Price column must be inside the 390px phone viewport, not clipped off-screen.
    final priceRect = tester.getRect(priceFinder);
    expect(priceRect.right, lessThanOrEqualTo(390));
  });

  testWidgets('DataTable that fits keeps its last column clear (no edge fade)', (tester) async {
    // Six short columns: the scrolling layout, but everything fits.
    await _showCard(tester, {
      'component': 'DataTable',
      'columns': ['A', 'B', 'C', 'D', 'E', 'F'],
      'rows': [
        ['1', '2', '3', '4', '5', '6'],
      ],
    });
    expect(find.text('F'), findsOneWidget);
    expect(find.byKey(const ValueKey('data-table-edge-fade')), findsNothing);
  });

  testWidgets('DataTable wider than the card fades its edge until scrolled to the end', (
    tester,
  ) async {
    final fade = find.byKey(const ValueKey('data-table-edge-fade'));
    await _showCard(tester, {
      'component': 'DataTable',
      'columns': [for (var c = 0; c < 6; c++) 'A much longer column name $c'],
      'rows': [
        [for (var c = 0; c < 6; c++) 'A long cell value $c'],
      ],
    });
    expect(fade, findsOneWidget);
    await tester.drag(find.text('A long cell value 1'), const Offset(-3000, 0));
    await tester.pumpAndSettle();
    expect(fade, findsNothing);
  });

  testWidgets('Details card renders Calm UI rows with source footer and Copy/Share menu', (
    tester,
  ) async {
    await _showCard(tester, {
      'component': 'Details',
      'title': 'Booking Summary',
      'rows': [
        {'label': 'Hotel', 'value': 'Grand Hyatt BGC'},
        {'label': 'Total', 'value': '₱18,500'},
      ],
      'source': {'name': 'Booking.com'},
    });

    expect(find.text('Booking Summary'), findsOneWidget);
    expect(find.text('Grand Hyatt BGC'), findsOneWidget);
    expect(find.text('Booking.com'), findsOneWidget);
    expect(find.byIcon(LucideIcons.ellipsis), findsWidgets);
  });
}
