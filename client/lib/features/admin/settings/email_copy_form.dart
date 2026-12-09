import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../admin_json_editor.dart';

/// Native form for Admin → Services → App settings → Email words (D-372, D-597).
class EmailCopyForm extends StatefulWidget {
  const EmailCopyForm({
    super.key,
    required this.value,
    required this.defaults,
    required this.revision,
    required this.enabled,
    required this.onChanged,
  });

  final Map<String, dynamic> value;
  final Map<String, dynamic> defaults;
  final int revision;
  final bool enabled;
  final ValueChanged<Map<String, dynamic>> onChanged;

  static const kinds = <String>[
    'welcome',
    'first_bot_nudge',
    'get_the_apps',
    'week_one_tips',
    'come_back',
    'gallery_digest',
  ];

  static const kindLabels = <String, String>{
    'welcome': 'Welcome',
    'first_bot_nudge': 'First bot nudge',
    'get_the_apps': 'Get the apps',
    'week_one_tips': 'Week one tips',
    'come_back': 'Come back',
    'gallery_digest': 'Gallery digest',
  };

  @override
  State<EmailCopyForm> createState() => _EmailCopyFormState();
}

class _EmailCopyFormState extends State<EmailCopyForm> {
  static final _localeTag = RegExp(r'^[a-zA-Z]{2,3}(-[a-zA-Z0-9]{2,8})*$');

  String _kind = EmailCopyForm.kinds.first;
  String? _locale; // null = English (top-level fields)

  final _subject = TextEditingController();
  final _preheader = TextEditingController();
  final _title = TextEditingController();
  final _intro = TextEditingController();
  final _button = TextEditingController();

  @override
  void initState() {
    super.initState();
    _syncFields();
  }

  @override
  void didUpdateWidget(EmailCopyForm old) {
    super.didUpdateWidget(old);
    if (widget.revision != old.revision) {
      // If selected locale was wiped by reset or JSON edit, fall back to English.
      if (_locale != null && !_localesFor(_kind).contains(_locale)) {
        _locale = null;
      }
      _syncFields();
    }
  }

  @override
  void dispose() {
    _subject.dispose();
    _preheader.dispose();
    _title.dispose();
    _intro.dispose();
    _button.dispose();
    super.dispose();
  }

  Map<String, dynamic> _mapOf(Object? raw) =>
      raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};

  List<String> _localesFor(String kind) {
    final entry = _mapOf(widget.value[kind]);
    final locales = _mapOf(entry['locales']);
    return locales.keys.toList()..sort();
  }

  Map<String, dynamic> _activeFields(Map<String, dynamic> source) {
    final entry = _mapOf(source[_kind]);
    if (_locale == null) return entry;
    final locales = _mapOf(entry['locales']);
    return _mapOf(locales[_locale]);
  }

  Map<String, dynamic> _defaultFields() => _mapOf(widget.defaults[_kind]);

  String _introText(Map<String, dynamic> fields) {
    final raw = fields['intro'];
    if (raw is! List) return '';
    return [for (final p in raw) if (p is String) p].join('\n\n');
  }

  void _syncFields() {
    final f = _activeFields(widget.value);
    _subject.text = f['subject'] is String ? f['subject'] as String : '';
    _preheader.text = f['preheader'] is String ? f['preheader'] as String : '';
    _title.text = f['title'] is String ? f['title'] as String : '';
    _intro.text = _introText(f);
    _button.text = f['button'] is String ? f['button'] as String : '';
  }

  void _updateField(String field, dynamic newValue) {
    final next = deepCopyJsonMap(widget.value);
    final entry = next[_kind] is Map
        ? Map<String, dynamic>.from(next[_kind] as Map)
        : <String, dynamic>{};

    final target = _locale == null
        ? entry
        : (entry['locales'] is Map && (entry['locales'] as Map)[_locale] is Map
              ? Map<String, dynamic>.from((entry['locales'] as Map)[_locale] as Map)
              : <String, dynamic>{});

    final empty =
        newValue == null ||
        (newValue is String && newValue.trim().isEmpty) ||
        (newValue is List && newValue.isEmpty);
    if (empty) {
      target.remove(field);
    } else {
      target[field] = newValue;
    }

    if (_locale != null) {
      final locales = entry['locales'] is Map
          ? Map<String, dynamic>.from(entry['locales'] as Map)
          : <String, dynamic>{};
      if (target.isEmpty) {
        locales.remove(_locale);
      } else {
        locales[_locale!] = target;
      }
      if (locales.isEmpty) {
        entry.remove('locales');
      } else {
        entry['locales'] = locales;
      }
    }

    if (entry.isEmpty) {
      next.remove(_kind);
    } else {
      next[_kind] = entry;
    }
    widget.onChanged(next);
  }

  void _onIntroChanged(String raw) {
    final paragraphs = raw
        .split(RegExp(r'\n\s*\n'))
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();
    _updateField('intro', paragraphs);
  }

  void _resetThisEmail() {
    final next = deepCopyJsonMap(widget.value)..remove(_kind);
    _locale = null;
    widget.onChanged(next);
    setState(() {
      _subject.clear();
      _preheader.clear();
      _title.clear();
      _intro.clear();
      _button.clear();
    });
  }

  Future<void> _addLanguageDialog() async {
    final l10n = context.l10n;
    final ctrl = TextEditingController();
    String? err;
    final picked = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(l10n.adminEmailAddLanguage),
          content: TextField(
            key: const Key('emailCopyAddLocaleInput'),
            controller: ctrl,
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: l10n.adminEmailLanguageTagHint,
              errorText: err,
            ),
            onChanged: (_) {
              if (err != null) setLocal(() => err = null);
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            FilledButton(
              key: const Key('emailCopyAddLocaleConfirm'),
              onPressed: () {
                final tag = ctrl.text.trim();
                if (!_localeTag.hasMatch(tag) || tag.toLowerCase() == 'en') {
                  setLocal(() => err = l10n.adminEmailBadLanguage);
                  return;
                }
                Navigator.pop(ctx, tag);
              },
              child: Text(l10n.add),
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
    if (picked == null || !mounted) return;
    setState(() {
      _locale = picked;
      _syncFields();
    });
  }

  void _removeLocale(String tag) {
    final next = deepCopyJsonMap(widget.value);
    if (next[_kind] is Map) {
      final entry = Map<String, dynamic>.from(next[_kind] as Map);
      if (entry['locales'] is Map) {
        final locales = Map<String, dynamic>.from(entry['locales'] as Map)..remove(tag);
        if (locales.isEmpty) {
          entry.remove('locales');
        } else {
          entry['locales'] = locales;
        }
      }
      if (entry.isEmpty) {
        next.remove(_kind);
      } else {
        next[_kind] = entry;
      }
    }
    setState(() {
      if (_locale == tag) _locale = null;
    });
    widget.onChanged(next);
    _syncFields();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final defaults = _defaultFields();
    final locales = _localesFor(_kind);
    final allLocales = {
      ...locales,
      ?_locale,
    }.toList()..sort();
    final hasOverride = _mapOf(widget.value[_kind]).isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                key: const Key('emailCopyKind'),
                initialValue: _kind,
                decoration: InputDecoration(
                  labelText: l10n.adminEmailKind,
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                ),
                items: [
                  for (final k in EmailCopyForm.kinds)
                    DropdownMenuItem(
                      value: k,
                      child: Row(
                        children: [
                          Text(EmailCopyForm.kindLabels[k] ?? k),
                          if (_mapOf(widget.value[k]).isNotEmpty) ...[
                            const SizedBox(width: 6),
                            Icon(LucideIcons.sparkles, size: 13, color: scheme.primary),
                          ],
                        ],
                      ),
                    ),
                ],
                onChanged: widget.enabled
                    ? (v) {
                        if (v == null || v == _kind) return;
                        setState(() {
                          _kind = v;
                          _locale = null;
                          _syncFields();
                        });
                      }
                    : null,
              ),
            ),
            if (hasOverride) ...[
              const SizedBox(width: AppSpace.xs),
              TextButton(
                key: const Key('emailCopyResetOne'),
                onPressed: widget.enabled ? _resetThisEmail : null,
                child: Text(l10n.adminEmailResetThis),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpace.md),
        Text(
          l10n.adminEmailLanguage,
          style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpace.xxs),
        Wrap(
          spacing: AppSpace.xs,
          runSpacing: AppSpace.xxs,
          children: [
            ChoiceChip(
              key: const Key('emailCopyLocale-en'),
              label: Text(l10n.adminEmailEnglishDefault),
              selected: _locale == null,
              onSelected: widget.enabled
                  ? (_) => setState(() {
                      _locale = null;
                      _syncFields();
                    })
                  : null,
            ),
            for (final tag in allLocales)
              InputChip(
                key: Key('emailCopyLocale-$tag'),
                label: Text(tag),
                selected: _locale == tag,
                onSelected: widget.enabled
                    ? (_) => setState(() {
                        _locale = tag;
                        _syncFields();
                      })
                    : null,
                onDeleted: widget.enabled ? () => _removeLocale(tag) : null,
              ),
            ActionChip(
              key: const Key('emailCopyAddLocale'),
              avatar: const Icon(LucideIcons.plus, size: 15),
              label: Text(l10n.adminEmailAddLanguage),
              onPressed: widget.enabled ? _addLanguageDialog : null,
            ),
          ],
        ),
        const SizedBox(height: AppSpace.md),
        TextField(
          key: const Key('emailCopySubject'),
          controller: _subject,
          enabled: widget.enabled,
          maxLength: 120,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.adminEmailSubject,
            hintText: _locale == null && defaults['subject'] is String
                ? defaults['subject'] as String
                : null,
            filled: true,
            fillColor: scheme.surfaceContainerLow,
          ),
          onChanged: (v) => _updateField('subject', v.trim()),
        ),
        const SizedBox(height: AppSpace.sm),
        TextField(
          key: const Key('emailCopyPreheader'),
          controller: _preheader,
          enabled: widget.enabled,
          maxLength: 160,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.adminEmailPreheader,
            hintText: _locale == null && defaults['preheader'] is String
                ? defaults['preheader'] as String
                : null,
            filled: true,
            fillColor: scheme.surfaceContainerLow,
          ),
          onChanged: (v) => _updateField('preheader', v.trim()),
        ),
        const SizedBox(height: AppSpace.sm),
        TextField(
          key: const Key('emailCopyTitle'),
          controller: _title,
          enabled: widget.enabled,
          maxLength: 120,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l10n.adminEmailTitle,
            hintText: _locale == null && defaults['title'] is String
                ? defaults['title'] as String
                : null,
            filled: true,
            fillColor: scheme.surfaceContainerLow,
          ),
          onChanged: (v) => _updateField('title', v.trim()),
        ),
        const SizedBox(height: AppSpace.sm),
        TextField(
          key: const Key('emailCopyIntro'),
          controller: _intro,
          enabled: widget.enabled,
          minLines: 4,
          maxLines: 10,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            labelText: l10n.adminEmailIntro,
            helperText: l10n.adminEmailIntroHelp,
            hintText: _locale == null ? _introText(defaults) : null,
            alignLabelWithHint: true,
            filled: true,
            fillColor: scheme.surfaceContainerLow,
          ),
          onChanged: _onIntroChanged,
        ),
        const SizedBox(height: AppSpace.md),
        TextField(
          key: const Key('emailCopyButton'),
          controller: _button,
          enabled: widget.enabled,
          maxLength: 40,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: l10n.adminEmailButton,
            hintText: _locale == null && defaults['button'] is String
                ? defaults['button'] as String
                : null,
            filled: true,
            fillColor: scheme.surfaceContainerLow,
          ),
          onChanged: (v) => _updateField('button', v.trim()),
        ),
      ],
    );
  }
}
