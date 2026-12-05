import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../files/file_preview.dart';
import 'chat_pdf.dart';
import 'media_kind.dart';
import 'preview_analytics.dart';
import 'preview_chrome.dart';
import 'spreadsheet_view.dart';

// ---------------------------------------------------------------------------
// 1. Database Browser (.sqlite / .sqlite3 / .db / .duckdb)
// ---------------------------------------------------------------------------

class _DbTableMeta {
  const _DbTableMeta({
    required this.name,
    required this.type,
    required this.rowCount,
    required this.ddl,
  });
  final String name;
  final String type;
  final int rowCount;
  final String ddl;
}

class DatabaseView extends ConsumerStatefulWidget {
  const DatabaseView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.unsupported,
  });
  final String computerId;
  final String path;
  final String name;
  final Widget Function([String? hint]) unsupported;

  @override
  ConsumerState<DatabaseView> createState() => _DatabaseViewState();
}

class _DatabaseViewState extends ConsumerState<DatabaseView> {
  final _sw = Stopwatch()..start();
  bool _loadingTables = true;
  bool _loadingRows = false;
  bool _showSchema = false;
  List<_DbTableMeta> _tables = const [];
  String? _selectedTable;
  SheetPageModel? _rowsPage;

  @override
  void initState() {
    super.initState();
    _loadTables();
  }

  Future<void> _loadTables() async {
    final art = await ref
        .read(backendProvider)
        .filePreview(computerId: widget.computerId, path: widget.path, kind: 'db_tables')
        .catchError((Object _) => null);
    if (!mounted) return;
    if (art == null) {
      setState(() => _loadingTables = false);
      return;
    }
    try {
      final raw = jsonDecode(utf8.decode(art.bytes)) as Map<String, dynamic>;
      final tables = (raw['tables'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(
            (t) => _DbTableMeta(
              name: (t['name'] as String?) ?? '',
              type: (t['type'] as String?) ?? 'table',
              rowCount: (t['rowCount'] as num?)?.toInt() ?? 0,
              ddl: (t['ddl'] as String?) ?? '',
            ),
          )
          .where((t) => t.name.isNotEmpty)
          .toList();
      setState(() {
        _tables = tables;
        _selectedTable = tables.isNotEmpty ? tables.first.name : null;
        _loadingTables = false;
      });
      PreviewAnalytics.rendered(
        viewerKind: 'db',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: art.cacheHit,
        usedServerConvert: true,
      );
      if (_selectedTable != null) {
        await _loadRows(_selectedTable!);
      }
    } catch (_) {
      setState(() => _loadingTables = false);
    }
  }

  Future<void> _loadRows(String table) async {
    setState(() {
      _selectedTable = table;
      _loadingRows = true;
    });
    final art = await ref
        .read(backendProvider)
        .filePreview(
          computerId: widget.computerId,
          path: widget.path,
          kind: 'db_rows',
          table: table,
          offset: 0,
          limit: 200,
        )
        .catchError((Object _) => null);
    if (!mounted) return;
    if (art != null) {
      try {
        final raw = jsonDecode(utf8.decode(art.bytes)) as Map<String, dynamic>;
        final cols = (raw['columns'] as List<dynamic>? ?? const []).map((e) => e.toString()).toList();
        final rows = (raw['rows'] as List<dynamic>? ?? const [])
            .whereType<List<dynamic>>()
            .map((r) => r.map((c) => c.toString()).toList())
            .toList();
        final total = (raw['totalRows'] as num?)?.toInt() ?? rows.length;
        setState(() {
          _rowsPage = SheetPageModel(
            sheets: [SheetSummaryModel(name: table, rows: total, cols: cols.length)],
            sheetIndex: 0,
            columns: cols,
            rows: rows,
            formulas: const {},
            totalRows: total,
            offset: 0,
            truncated: false,
          );
          _loadingRows = false;
        });
        return;
      } catch (_) {}
    }
    setState(() => _loadingRows = false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loadingTables) return const Center(child: CircularProgressIndicator());
    if (_tables.isEmpty) return widget.unsupported('No tables found in database');

    final activeMeta = _tables.firstWhere(
      (t) => t.name == _selectedTable,
      orElse: () => _tables.first,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final t in _tables) ...[
                        ChoiceChip(
                          label: Text('${t.name} (${t.rowCount})'),
                          selected: t.name == _selectedTable,
                          visualDensity: VisualDensity.compact,
                          onSelected: (_) {
                            PreviewAnalytics.interacted(
                              viewerKind: 'db',
                              action: 'table_switch',
                            );
                            _loadRows(t.name);
                          },
                        ),
                        const SizedBox(width: 6),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              PreviewSegmentedControl<bool>(
                selected: _showSchema,
                onChanged: (schema) => setState(() => _showSchema = schema),
                segments: [
                  (value: false, label: context.l10n.previewRows, icon: LucideIcons.table2),
                  (value: true, label: context.l10n.previewSchema, icon: LucideIcons.codeXml),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _showSchema
              ? SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpace.md),
                  child: SelectableText(
                    activeMeta.ddl.isNotEmpty
                        ? activeMeta.ddl
                        : '-- No DDL available for ${activeMeta.name}', // l10n-ok: SQL comment syntax
                    style: AppText.mono.copyWith(fontSize: 12.5, height: 1.5),
                  ),
                )
              : _loadingRows || _rowsPage == null
              ? const Center(child: CircularProgressIndicator())
              : SpreadsheetView(
                  key: ValueKey('db-${activeMeta.name}'),
                  name: '${activeMeta.name}.csv',
                  initialPage: _rowsPage,
                ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 2. Email Reader (.eml / .msg)
// ---------------------------------------------------------------------------

class EmailView extends ConsumerStatefulWidget {
  const EmailView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.unsupported,
    this.onOpenNested,
  });
  final String computerId;
  final String path;
  final String name;
  final Widget Function([String? hint]) unsupported;
  final void Function(String name, Uint8List bytes)? onOpenNested;

  @override
  ConsumerState<EmailView> createState() => _EmailViewState();
}

class _EmailViewState extends ConsumerState<EmailView> {
  final _sw = Stopwatch()..start();
  bool _loading = true;
  int? _extractingIdx;
  Map<String, dynamic>? _mail;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final art = await ref
        .read(backendProvider)
        .filePreview(computerId: widget.computerId, path: widget.path, kind: 'email')
        .catchError((Object _) => null);
    if (!mounted) return;
    if (art != null) {
      try {
        _mail = jsonDecode(utf8.decode(art.bytes)) as Map<String, dynamic>;
        PreviewAnalytics.rendered(
          viewerKind: 'mail',
          fileName: widget.name,
          durationMs: _sw.elapsedMilliseconds,
          cacheHit: art.cacheHit,
          usedServerConvert: true,
        );
      } catch (_) {}
    }
    setState(() => _loading = false);
  }

  Future<void> _openAttachment(int idx, String attName) async {
    if (widget.onOpenNested == null) return;
    setState(() => _extractingIdx = idx);
    final art = await ref
        .read(backendProvider)
        .filePreview(
          computerId: widget.computerId,
          path: widget.path,
          kind: 'email',
          entry: '$idx',
        )
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() => _extractingIdx = null);
    if (art != null) {
      widget.onOpenNested!(attName, art.bytes);
    } else {
      showWarning(context, context.l10n.previewCouldNotOpenAttachment(attName));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loading) return const Center(child: CircularProgressIndicator());
    final m = _mail;
    if (m == null) return widget.unsupported();

    final subject = (m['subject'] as String?) ?? '(No subject)';
    final from = (m['from'] as String?) ?? '';
    final to = (m['to'] as List<dynamic>? ?? const []).map((e) => e.toString()).join(', ');
    final cc = (m['cc'] as List<dynamic>? ?? const []).map((e) => e.toString()).join(', ');
    final date = (m['date'] as String?) ?? '';
    final body = (m['textBody'] as String?) ?? '';
    final attachments = (m['attachments'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    return ListView(
      padding: const EdgeInsets.all(AppSpace.md),
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(
                subject,
                style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              if (from.isNotEmpty) _MetaRow(label: context.l10n.previewMailFrom, value: from),
              if (to.isNotEmpty) _MetaRow(label: context.l10n.previewMailTo, value: to),
              if (cc.isNotEmpty) _MetaRow(label: context.l10n.previewMailCc, value: cc),
              if (date.isNotEmpty) _MetaRow(label: context.l10n.previewMailDate, value: date),
              if (attachments.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final a in attachments)
                      ActionChip(
                        avatar: _extractingIdx == (a['index'] as num?)?.toInt()
                            ? const SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : Icon(fileIconFor((a['name'] as String?) ?? ''), size: 15),
                        label: Text(
                          '${a['name'] ?? 'file'} (${formatBytes((a['size'] as num?)?.toInt() ?? 0, context.l10n.localeName)})', // l10n-ok: filename + formatted size
                          style: context.textTheme.labelSmall,
                        ),
                        onPressed: widget.onOpenNested == null || _extractingIdx != null
                            ? null
                            : () => _openAttachment(
                                  (a['index'] as num?)?.toInt() ?? 0,
                                  (a['name'] as String?) ?? 'file',
                                ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpace.md),
        SelectableText(
          body.isNotEmpty ? body : context.l10n.previewEmptyMessageBody,
          style: context.textTheme.bodyMedium?.copyWith(height: 1.55),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 3. Calendar (.ics) & Contacts (.vcf) Native Cards
// ---------------------------------------------------------------------------

class CalendarCardView extends StatelessWidget {
  const CalendarCardView({super.key, required this.text, required this.name});
  final String text;
  final String name;

  List<Map<String, String>> _parseEvents() {
    final unfolded = text.replaceAll(RegExp(r'\r?\n[ \t]'), '');
    final events = <Map<String, String>>[];
    Map<String, String>? current;
    for (final rawLine in unfolded.split(RegExp(r'\r?\n'))) {
      final line = rawLine.trim();
      if (line == 'BEGIN:VEVENT') {
        current = {};
      } else if (line == 'END:VEVENT') {
        if (current != null) events.add(current);
        current = null;
      } else if (current != null && line.contains(':')) {
        final idx = line.indexOf(':');
        final key = line.substring(0, idx).split(';').first.toUpperCase();
        final val = line.substring(idx + 1).replaceAll(r'\n', '\n').replaceAll(r'\,', ',');
        current[key] = current.containsKey(key) ? '${current[key]}\n$val' : val;
      }
    }
    return events;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final events = _parseEvents();
    if (events.isEmpty) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.md),
        child: SelectableText(text, style: AppText.mono.copyWith(fontSize: 12.5)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpace.md),
      itemCount: events.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpace.sm),
      itemBuilder: (context, idx) {
        final e = events[idx];
        return Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.calendar, size: 18, color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      e['SUMMARY'] ?? context.l10n.previewEventNumber(idx + 1),
                      style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (e['DTSTART'] != null)
                _MetaRow(label: context.l10n.previewStarts, value: e['DTSTART']!),
              if (e['DTEND'] != null)
                _MetaRow(label: context.l10n.previewEnds, value: e['DTEND']!),
              if (e['LOCATION'] != null)
                _MetaRow(label: context.l10n.previewLocation, value: e['LOCATION']!),
              if (e['ORGANIZER'] != null)
                _MetaRow(label: context.l10n.previewOrganizer, value: e['ORGANIZER']!),
              if (e['DESCRIPTION'] != null) ...[
                const SizedBox(height: 8),
                SelectableText(e['DESCRIPTION']!, style: context.textTheme.bodySmall),
              ],
            ],
          ),
        );
      },
    );
  }
}

class ContactCardView extends StatelessWidget {
  const ContactCardView({super.key, required this.text, required this.name});
  final String text;
  final String name;

  List<Map<String, List<String>>> _parseContacts() {
    final unfolded = text.replaceAll(RegExp(r'\r?\n[ \t]'), '');
    final cards = <Map<String, List<String>>>[];
    Map<String, List<String>>? current;
    for (final rawLine in unfolded.split(RegExp(r'\r?\n'))) {
      final line = rawLine.trim();
      if (line == 'BEGIN:VCARD') {
        current = {};
      } else if (line == 'END:VCARD') {
        if (current != null) cards.add(current);
        current = null;
      } else if (current != null && line.contains(':')) {
        final idx = line.indexOf(':');
        final key = line.substring(0, idx).split(';').first.toUpperCase();
        final val = line.substring(idx + 1).trim();
        if (val.isNotEmpty) (current[key] ??= []).add(val);
      }
    }
    return cards;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final contacts = _parseContacts();
    if (contacts.isEmpty) {
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpace.md),
        child: SelectableText(text, style: AppText.mono.copyWith(fontSize: 12.5)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpace.md),
      itemCount: contacts.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpace.sm),
      itemBuilder: (context, idx) {
        final c = contacts[idx];
        final fullName = c['FN']?.first ?? c['N']?.first ?? 'Contact ${idx + 1}';
        return Container(
          padding: const EdgeInsets.all(AppSpace.md),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: scheme.primary.withValues(alpha: 0.14),
                    child: Icon(LucideIcons.user, size: 18, color: scheme.primary),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fullName,
                          style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        if (c['ORG'] != null || c['TITLE'] != null)
                          Text(
                            [...?c['TITLE'], ...?c['ORG']].join(' · '),
                            style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final tel in c['TEL'] ?? const <String>[])
                _CopyableMetaRow(label: context.l10n.previewPhone, value: tel),
              for (final email in c['EMAIL'] ?? const <String>[])
                _CopyableMetaRow(label: context.l10n.previewEmail, value: email),
              for (final url in c['URL'] ?? const <String>[])
                _CopyableMetaRow(label: context.l10n.previewWeb, value: url),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// 4. Subtitles / Transcripts (.srt / .vtt)
// ---------------------------------------------------------------------------

class SubtitleView extends StatefulWidget {
  const SubtitleView({super.key, required this.text, required this.name});
  final String text;
  final String name;

  @override
  State<SubtitleView> createState() => _SubtitleViewState();
}

class _SubtitleViewState extends State<SubtitleView> {
  String _filter = '';

  List<({String time, String caption})> _parseCues() {
    final blocks = widget.text.replaceAll('\r\n', '\n').split(RegExp(r'\n{2,}'));
    final cues = <({String time, String caption})>[];
    for (final b in blocks) {
      final lines = b.trim().split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
      if (lines.isEmpty || lines.first.startsWith('WEBVTT')) continue;
      final timeIdx = lines.indexWhere((l) => l.contains('-->'));
      if (timeIdx < 0) continue;
      final time = lines[timeIdx];
      final caption = lines.skip(timeIdx + 1).join('\n').replaceAll(RegExp(r'<[^>]+>'), '');
      if (caption.isNotEmpty) cues.add((time: time, caption: caption));
    }
    return cues;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final all = _parseCues();
    final filtered = _filter.isEmpty
        ? all
        : all.where((c) => c.caption.toLowerCase().contains(_filter)).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 36,
                  child: TextField(
                    textInputAction: TextInputAction.search,
                    style: context.textTheme.bodySmall,
                    decoration: InputDecoration(
                      isDense: true,
                      prefixIcon: const Icon(LucideIcons.search, size: 15),
                      hintText: context.l10n.previewSearchTranscript(all.length),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onChanged: (v) => setState(() => _filter = v.trim().toLowerCase()),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () {
                  final full = all.map((c) => c.caption).join('\n');
                  Clipboard.setData(ClipboardData(text: full));
                  showSuccess(context, context.l10n.previewTranscriptCopied);
                },
                icon: const Icon(LucideIcons.copy, size: 15),
                label: Text(context.l10n.previewCopyAll),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpace.md),
            itemCount: filtered.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final cue = filtered[idx];
              return InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () {
                  Clipboard.setData(ClipboardData(text: cue.caption));
                  showSuccess(context, context.l10n.previewLineCopied);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 110,
                        child: Text(
                          cue.time.split('-->').first.trim(),
                          style: AppText.mono.copyWith(
                            fontSize: 11.5,
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(child: Text(cue.caption, style: context.textTheme.bodyMedium)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 5. Lottie Player & Font Specimen (.ttf / .otf)
// ---------------------------------------------------------------------------

class LottiePreviewView extends StatefulWidget {
  const LottiePreviewView({super.key, required this.bytes});
  final Uint8List bytes;

  @override
  State<LottiePreviewView> createState() => _LottiePreviewViewState();
}

class _LottiePreviewViewState extends State<LottiePreviewView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(vsync: this);
  bool _playing = true;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Lottie.memory(
              widget.bytes,
              controller: _ctrl,
              onLoaded: (comp) {
                _ctrl
                  ..duration = comp.duration
                  ..repeat();
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(AppSpace.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.tonalIcon(
                onPressed: () {
                  setState(() {
                    _playing = !_playing;
                    if (_playing) {
                      _ctrl.repeat();
                    } else {
                      _ctrl.stop();
                    }
                  });
                },
                icon: Icon(_playing ? LucideIcons.pause : LucideIcons.play, size: 16),
                label: Text(_playing ? context.l10n.previewPause : context.l10n.previewPlay),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class FontSpecimenView extends StatefulWidget {
  const FontSpecimenView({super.key, required this.bytes, required this.name});
  final Uint8List bytes;
  final String name;

  @override
  State<FontSpecimenView> createState() => _FontSpecimenViewState();
}

class _FontSpecimenViewState extends State<FontSpecimenView> {
  late final String _family = 'preview_font_${widget.name.hashCode}_${widget.bytes.length}';
  bool _loaded = false;
  late final TextEditingController _sampleCtrl = TextEditingController(
    text: 'The quick brown fox jumps over the lazy dog 0123456789', // l10n-ok: standard pangram font specimen
  );

  @override
  void initState() {
    super.initState();
    _loadFont();
  }

  @override
  void dispose() {
    _sampleCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadFont() async {
    try {
      final loader = FontLoader(_family);
      loader.addFont(Future.value(ByteData.sublistView(widget.bytes)));
      await loader.load();
    } catch (_) {}
    if (mounted) setState(() => _loaded = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const Center(child: CircularProgressIndicator());
    const sizes = [14.0, 18.0, 24.0, 32.0, 44.0];
    final sample = _sampleCtrl.text;
    return ListView(
      padding: const EdgeInsets.all(AppSpace.lg),
      children: [
        TextField(
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: context.l10n.previewTypeSampleText,
            border: const OutlineInputBorder(),
          ),
          controller: _sampleCtrl,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppSpace.lg),
        for (final sz in sizes) ...[
          Text(
            context.l10n.previewPxSize(sz.toInt()),
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          SelectableText(
            sample,
            style: TextStyle(fontFamily: _family, fontSize: sz, height: 1.3),
          ),
          const SizedBox(height: AppSpace.md),
        ],
      ],
    );
  }
}

/// Transcodes exotic video (`mkv`, `avi`, `wmv`, `flv`) or audio (`aiff`, `wma`, `amr`)
/// via `/preview?kind=video|audio` on the server and hands the playable bytes to Open/Save
/// or inline playback with a clear 5-minute preview notice when truncated.
class TranscodedMediaView extends ConsumerStatefulWidget {
  const TranscodedMediaView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.isVideo,
    required this.onOpen,
    required this.unsupported,
  });

  final String computerId;
  final String path;
  final String name;
  final bool isVideo;
  final VoidCallback onOpen;
  final Widget Function([String? hint]) unsupported;

  @override
  ConsumerState<TranscodedMediaView> createState() => _TranscodedMediaViewState();
}

class _TranscodedMediaViewState extends ConsumerState<TranscodedMediaView> {
  final _sw = Stopwatch()..start();
  bool _loading = true;
  Uint8List? _transcoded;
  bool _truncated = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final kind = widget.isVideo ? 'video' : 'audio';
    final art = await ref
        .read(backendProvider)
        .filePreview(computerId: widget.computerId, path: widget.path, kind: kind)
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() {
      _transcoded = art?.bytes;
      _truncated = art?.truncated ?? false;
      _loading = false;
    });
    if (_transcoded != null) {
      PreviewAnalytics.rendered(
        viewerKind: kind,
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: art?.cacheHit ?? false,
        usedServerConvert: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    if (_loading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: AppSpace.md),
            Text(
              widget.isVideo
                  ? context.l10n.previewPreparingVideo
                  : context.l10n.previewPreparingAudio,
              style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }
    final bytes = _transcoded;
    if (bytes == null) return widget.unsupported();
    final previewName = widget.isVideo ? '${widget.name}.mp4' : '${widget.name}.mp3';
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_truncated)
                Container(
                  margin: const EdgeInsets.only(bottom: AppSpace.md),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.row),
                  ),
                  child: Text(
                    context.l10n.previewVideoTruncatedNotice,
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelSmall?.copyWith(color: scheme.primary),
                  ),
                ),
              Icon(
                widget.isVideo ? LucideIcons.film : LucideIcons.music,
                size: 42,
                color: scheme.primary,
              ),
              const SizedBox(height: 10),
              Text(
                context.l10n.previewMediaReady(
                  widget.name,
                  formatBytes(bytes.length, context.l10n.localeName),
                ),
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () => openFileBytes(context, previewName, bytes),
                icon: const Icon(LucideIcons.play, size: 16),
                label: Text(
                  widget.isVideo ? context.l10n.previewPlayMp4 : context.l10n.previewPlayMp3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 6. Rendered Web / Diagram (HTML / Mermaid / Graphviz) & Exotic Image Convert
// ---------------------------------------------------------------------------

class RenderedWebOrDiagramView extends ConsumerStatefulWidget {
  const RenderedWebOrDiagramView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.sourceView,
  });
  final String computerId;
  final String path;
  final String name;
  final Widget sourceView;

  @override
  ConsumerState<RenderedWebOrDiagramView> createState() => _RenderedWebOrDiagramViewState();
}

class _RenderedWebOrDiagramViewState extends ConsumerState<RenderedWebOrDiagramView> {
  bool _sourceMode = false;
  bool _loading = true;
  Uint8List? _renderedBytes;
  String _contentType = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ext = fileExtOf(widget.name);
    final kind = (ext == 'html' || ext == 'htm') ? 'pdf' : 'image';
    final art = await ref
        .read(backendProvider)
        .filePreview(computerId: widget.computerId, path: widget.path, kind: kind)
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() {
      _renderedBytes = art?.bytes;
      _contentType = art?.contentType ?? '';
      _loading = false;
      if (_renderedBytes == null) _sourceMode = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow.withValues(alpha: 0.7),
            border: Border(bottom: BorderSide(color: context.appColors.hairline)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PreviewSegmentedControl<bool>(
                selected: _sourceMode,
                onChanged: (src) {
                  setState(() => _sourceMode = src);
                  PreviewAnalytics.interacted(
                    viewerKind: 'rendered_doc',
                    action: 'mode_toggle',
                  );
                },
                segments: [
                  (value: false, label: context.l10n.previewRendered, icon: LucideIcons.eye),
                  (value: true, label: context.l10n.previewSource, icon: LucideIcons.codeXml),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: _sourceMode
              ? widget.sourceView
              : _loading
              ? const Center(child: CircularProgressIndicator())
              : _renderedBytes == null
              ? widget.sourceView
              : _contentType.contains('pdf') && mediaPluginsAvailable
              ? PdfPages(bytes: _renderedBytes!, name: '${widget.name}.pdf')
              : InteractiveViewer(
                  maxScale: 6,
                  child: Center(child: Image.memory(_renderedBytes!, fit: BoxFit.contain)),
                ),
        ),
      ],
    );
  }
}

class ServerImageConvertView extends ConsumerStatefulWidget {
  const ServerImageConvertView({
    super.key,
    required this.computerId,
    required this.path,
    required this.name,
    required this.unsupported,
  });
  final String computerId;
  final String path;
  final String name;
  final Widget Function([String? hint]) unsupported;

  @override
  ConsumerState<ServerImageConvertView> createState() => _ServerImageConvertViewState();
}

class _ServerImageConvertViewState extends ConsumerState<ServerImageConvertView> {
  final _sw = Stopwatch()..start();
  bool _loading = true;
  Uint8List? _bytes;
  int _quarterTurns = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final ext = fileExtOf(widget.name);
    final art = await ref
        .read(backendProvider)
        .filePreview(
          computerId: widget.computerId,
          path: widget.path,
          kind: ext == 'ai' ? 'pdf' : 'image',
        )
        .catchError((Object _) => null);
    if (!mounted) return;
    setState(() {
      _bytes = art?.bytes;
      _loading = false;
    });
    if (_bytes != null) {
      PreviewAnalytics.rendered(
        viewerKind: 'image',
        fileName: widget.name,
        durationMs: _sw.elapsedMilliseconds,
        cacheHit: art?.cacheHit ?? false,
        usedServerConvert: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_bytes == null) return widget.unsupported();
    if (fileExtOf(widget.name) == 'ai' && mediaPluginsAvailable) {
      return PdfPages(bytes: _bytes!, name: widget.name);
    }
    return Stack(
      children: [
        InteractiveViewer(
          maxScale: 8,
          child: Center(
            child: RotatedBox(
              quarterTurns: _quarterTurns,
              child: Image.memory(
                _bytes!,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => widget.unsupported(),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 14,
          end: 14,
          child: FilledButton.tonalIcon(
            onPressed: () => setState(() => _quarterTurns = (_quarterTurns + 1) % 4),
            icon: const Icon(LucideIcons.rotateCw, size: 16),
            label: Text(context.l10n.previewRotate),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 7. Safe Binary Metadata Fallback
// ---------------------------------------------------------------------------

class BinaryMetadataFallback extends StatefulWidget {
  const BinaryMetadataFallback({
    super.key,
    required this.name,
    required this.bytes,
    required this.onOpen,
  });
  final String name;
  final Uint8List bytes;
  final VoidCallback onOpen;

  @override
  State<BinaryMetadataFallback> createState() => _BinaryMetadataFallbackState();
}

class _BinaryMetadataFallbackState extends State<BinaryMetadataFallback> {
  late String _hash = sha256.convert(widget.bytes).toString();

  @override
  void didUpdateWidget(covariant BinaryMetadataFallback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.bytes, widget.bytes)) {
      _hash = sha256.convert(widget.bytes).toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final hash = _hash;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.lg),
          child: Container(
            padding: const EdgeInsets.all(AppSpace.lg),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.tile),
              border: Border.all(color: context.appColors.hairline),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(fileIconFor(widget.name), size: 36, color: scheme.primary),
                const SizedBox(height: 12),
                Text(
                  widget.name,
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                _MetaRow(label: context.l10n.previewTypeLabel, value: mimeFor(widget.name)),
                _MetaRow(
                  label: context.l10n.previewSizeLabel,
                  value: formatBytes(widget.bytes.length, context.l10n.localeName),
                ),
                Row(
                  children: [
                    Expanded(
                      child: _MetaRow(
                        label: 'SHA-256', // l10n-ok: cryptographic hash algorithm name
                        value: '${hash.substring(0, 16)}…${hash.substring(56)}',
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      iconSize: 15,
                      tooltip: context.l10n.previewCopy,
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: hash));
                        showSuccess(context, context.l10n.previewLabelCopied('SHA-256')); // l10n-ok: hash label
                      },
                      icon: const Icon(LucideIcons.copy),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: widget.onOpen,
                  icon: const Icon(LucideIcons.squareArrowOutUpRight, size: 16),
                  label: Text(opensInDefaultApp ? context.l10n.openFile : context.l10n.shareFile),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: SelectableText(value, style: context.textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _CopyableMetaRow extends StatelessWidget {
  const _CopyableMetaRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: _MetaRow(label: label, value: value)),
      IconButton(
        visualDensity: VisualDensity.compact,
        iconSize: 15,
        tooltip: context.l10n.previewCopy,
        onPressed: () {
          Clipboard.setData(ClipboardData(text: value));
          showSuccess(context, context.l10n.previewLabelCopied(label));
        },
        icon: const Icon(LucideIcons.copy),
      ),
    ],
  );
}
