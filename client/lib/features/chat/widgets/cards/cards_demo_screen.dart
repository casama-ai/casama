import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_tokens.dart';
import '../../../../ui/shell_header.dart';
import '../bot_ui.dart';
import 'cards_demo_fixtures.dart';

class _DemoCardEntry {
  const _DemoCardEntry({
    required this.id,
    required this.category,
    required this.componentName,
    required this.components,
  });

  final String id;
  final String category;
  final String componentName;
  final List<Map<String, Object?>> components;
}

/// Grid showcase of every A2UI and rich live card in Casama: `/debug/cards` in debug builds, and
/// Admin → Services → Advanced → Card Gallery for the instance owner.
class CardsDemoScreen extends ConsumerStatefulWidget {
  const CardsDemoScreen({super.key});

  @override
  ConsumerState<CardsDemoScreen> createState() => _CardsDemoScreenState();
}

class _CardsDemoScreenState extends ConsumerState<CardsDemoScreen> {
  late final BotUiHost _host;
  late final List<_DemoCardEntry> _entries;
  String _category = 'all';
  String _query = '';
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _host = BotUiHost(
      onAction: (action) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Action: ${action.name} (${action.label ?? ''})'), // l10n-ok: debug-only card gallery
          ),
        );
      },
    );
    _entries = _buildEntries();
  }

  List<_DemoCardEntry> _buildEntries() {
    final fixtures = loadDemoCardFixtures();
    final out = <_DemoCardEntry>[];

    // Containers & A2UI form first so multi-card nesting is easy to inspect.
    final live = fixtures['live'] ?? const {};
    final composed = fixtures['composed'] ?? const {};
    if (live['weather_now'] != null && live['sun'] != null) {
      out.add(
        _DemoCardEntry(
          id: 'dashboard_weather_sun',
          category: 'containers',
          componentName: 'Dashboard (Weather + SunMoon)',
          components: [
            {
              'id': 'root',
              'component': 'Dashboard',
              'title': 'Manila today',
              'children': ['w', 's'],
            },
            {'id': 'w', ...live['weather_now']!},
            {'id': 's', ...live['sun']!},
          ],
        ),
      );
    }
    if (live['quote_crypto'] != null && composed['countdown'] != null) {
      out.add(
        _DemoCardEntry(
          id: 'carousel_sample',
          category: 'containers',
          componentName: 'Carousel',
          components: [
            {
              'id': 'root',
              'component': 'Carousel',
              'title': 'Quick glance',
              'children': ['q', 'c'],
            },
            {'id': 'q', ...live['quote_crypto']!},
            {'id': 'c', ...composed['countdown']!},
          ],
        ),
      );
    }
    out.add(
      const _DemoCardEntry(
        id: 'a2ui_form_sample',
        category: 'containers',
        componentName: 'A2UI Form (ChoicePicker + Button)',
        components: [
          {
            'id': 'root',
            'component': 'Column',
            'children': ['title', 'picker', 'row'],
          },
          {
            'id': 'title',
            'component': 'Text',
            'text': 'Which morning brief sections do you want?',
            'usageHint': 'h3',
          },
          {
            'id': 'picker',
            'component': 'ChoicePicker',
            'variant': 'multipleSelection',
            'value': ['weather', 'calendar'],
            'options': [
              {'value': 'weather', 'label': 'Weather'},
              {'value': 'calendar', 'label': 'Calendar'},
              {'value': 'inbox', 'label': 'Top emails'},
              {'value': 'news', 'label': 'News'},
            ],
          },
          {
            'id': 'row',
            'component': 'Row',
            'children': ['save', 'skip'],
          },
          {
            'id': 'save',
            'component': 'Button',
            'variant': 'primary',
            'child': 'saveLabel',
            'action': {
              'event': {'name': 'demo.save'},
            },
          },
          {'id': 'saveLabel', 'component': 'Text', 'text': 'Save preferences'},
          {
            'id': 'skip',
            'component': 'Button',
            'child': 'skipLabel',
            'action': {
              'event': {'name': 'demo.skip'},
            },
          },
          {'id': 'skipLabel', 'component': 'Text', 'text': 'Skip'},
        ],
      ),
    );

    for (final cat in ['live', 'composed', 'fares', 'stays_products']) {
      final map = fixtures[cat] ?? const {};
      for (final e in map.entries) {
        final comp = e.value['component']?.toString() ?? e.key;
        out.add(
          _DemoCardEntry(
            id: '${cat}_${e.key}',
            category: cat,
            componentName: '${e.key} · $comp',
            components: [
              {'id': 'root', ...e.value},
            ],
          ),
        );
      }
    }
    return out;
  }

  List<Object?> _surfaceMessages(_DemoCardEntry entry) => [
    {
      'version': '1.0',
      'createSurface': {
        'surfaceId': 'demo_${entry.id}',
        'catalogId':
            'https://a2ui.org/specification/v1_0/catalogs/basic/catalog.json',
      },
    },
    {
      'version': '1.0',
      'updateComponents': {
        'surfaceId': 'demo_${entry.id}',
        'components': entry.components,
      },
    },
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    _host.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final filtered = _entries.where((e) {
      if (_category != 'all' && e.category != _category) return false;
      if (_query.isNotEmpty) {
        final q = _query.toLowerCase();
        return e.componentName.toLowerCase().contains(q) ||
            e.id.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    final categories = <(String, String)>[
      ('all', 'All (${_entries.length})'),
      (
        'containers',
        'Containers & Forms (${_entries.where((e) => e.category == 'containers').length})',
      ),
      ('live', 'Live (${_entries.where((e) => e.category == 'live').length})'),
      (
        'composed',
        'Composed (${_entries.where((e) => e.category == 'composed').length})',
      ),
      (
        'fares',
        'Fares (${_entries.where((e) => e.category == 'fares').length})',
      ),
      (
        'stays_products',
        'Stays & Products (${_entries.where((e) => e.category == 'stays_products').length})',
      ),
    ];

    return Scaffold(
      appBar: ShellHeader(
        title: 'A2UI Card Gallery (${filtered.length})', // l10n-ok: debug-only card gallery
        subtitle: 'All rich & A2UI cards rendered live', // l10n-ok: debug-only card gallery
        phoneFallback: '/bots',
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.md,
              AppSpace.xs,
              AppSpace.md,
              AppSpace.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.xs,
              children: [
                TextField(
                  controller: _searchCtrl,
                  textInputAction: TextInputAction.search,
                  onChanged: (v) => setState(() => _query = v.trim()),
                  decoration: InputDecoration(
                    hintText:
                        'Filter cards (e.g. weather, sun, fares, stays, quiz)…', // l10n-ok: debug-only card gallery
                    prefixIcon: const Icon(LucideIcons.search, size: 18),
                    isDense: true,
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(LucideIcons.x, size: 16),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: AppSpace.xs,
                    children: [
                      for (final (id, label) in categories)
                        ChoiceChip(
                          label: Text(label),
                          selected: _category == id,
                          onSelected: (_) => setState(() => _category = id),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxW = constraints.maxWidth - AppSpace.md * 2;
                final cols = maxW >= 1360
                    ? 3
                    : maxW >= 860
                    ? 2
                    : 1;
                final gap = AppSpace.lg;
                final colW = (maxW - gap * (cols - 1)) / cols;
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpace.md,
                    AppSpace.xs,
                    AppSpace.md,
                    AppSpace.xxl,
                  ),
                  child: Wrap(
                    spacing: gap,
                    runSpacing: AppSpace.xl,
                    children: [
                      for (final entry in filtered)
                        SizedBox(
                          width: colW,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  start: 4,
                                  bottom: 6,
                                ),
                                child: Text(
                                  entry.componentName,
                                  style: AppText.mono.copyWith(
                                    fontSize: 12,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              BotUiCard(
                                key: ValueKey('demo-card-${entry.id}'),
                                host: _host,
                                surfaceId: 'demo_${entry.id}',
                                messages: _surfaceMessages(entry),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
