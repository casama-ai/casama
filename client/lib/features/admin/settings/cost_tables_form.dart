import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../admin_json_editor.dart';

/// Native form for Admin → Pricing → Cost tables (D-373).
/// Operates on the `cost_tables` key of the price-tables payload while preserving domain fields
/// untouched in the parent payload.
class CostTablesForm extends StatefulWidget {
  const CostTablesForm({
    super.key,
    required this.value,
    required this.builtIn,
    required this.revision,
    required this.enabled,
    required this.onChanged,
    required this.onValidChanged,
  });

  final Map<String, dynamic> value;
  final Map<String, dynamic> builtIn;
  final int revision;
  final bool enabled;
  final ValueChanged<Map<String, dynamic>> onChanged;
  final ValueChanged<bool> onValidChanged;

  static const _voiceFields = <(String, String, double)>[
    ('stt_per_minute', 'Dictation (per min)', 10),
    ('gemini_tts_per_thousand_chars', 'Gemini TTS (per 1k chars)', 10),
    ('gemini_live_per_minute', 'Gemini Live fallback (per min)', 10),
  ];

  static const _geminiLiveFields = <(String, String, double)>[
    ('input_audio', 'Input audio', 1000),
    ('input_text', 'Input text', 1000),
    ('input_image', 'Input image', 1000),
    ('output_audio', 'Output audio', 1000),
    ('output_text', 'Output text', 1000),
  ];

  static const _mediaFields = <(String, String, double)>[
    ('image', 'Image (per image)', 5),
    ('video_per_second', 'Video (per sec)', 10),
    ('openrouter_video_per_second', 'OpenRouter video (per sec)', 10),
  ];

  @override
  State<CostTablesForm> createState() => _CostTablesFormState();
}

class _CostTablesFormState extends State<CostTablesForm> {
  static final _providerPattern = RegExp(r'^[a-z][a-z0-9-]{0,39}$');
  final _controllers = <String, TextEditingController>{};
  final _errors = <String, String?>{};
  final _newProvider = TextEditingController();
  String? _newProviderError;

  @override
  void initState() {
    super.initState();
    _syncControllers();
  }

  @override
  void didUpdateWidget(CostTablesForm old) {
    super.didUpdateWidget(old);
    if (widget.revision != old.revision) {
      _syncControllers();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    _newProvider.dispose();
    super.dispose();
  }

  Map<String, dynamic> _mapOf(Object? raw) =>
      raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};

  Map<String, dynamic> get _tables => _mapOf(widget.value['cost_tables']);
  Map<String, dynamic> get _builtInTables => _mapOf(widget.builtIn['cost_tables']);

  TextEditingController _ctrl(String id, String initial) =>
      _controllers.putIfAbsent(id, () => TextEditingController(text: initial));

  void _syncControllers() {
    _errors.clear();
    void syncSection(String section, List<(String, String, double)> fields) {
      final sec = _mapOf(_tables[section]);
      for (final (k, _, _) in fields) {
        final v = sec[k];
        _ctrl('$section.$k', v is num ? '$v' : '').text = v is num ? '$v' : '';
      }
    }

    syncSection('voice', CostTablesForm._voiceFields);
    syncSection('gemini_live', CostTablesForm._geminiLiveFields);
    syncSection('media', CostTablesForm._mediaFields);

    final comps = _mapOf(_tables['computers']);
    for (final id in _allComputerProviders()) {
      final row = _mapOf(comps[id]);
      final cpu = row['cpu_hour'];
      final gb = row['gb_hour'];
      _ctrl('computers.$id.cpu_hour', cpu is num ? '$cpu' : '').text = cpu is num ? '$cpu' : '';
      _ctrl('computers.$id.gb_hour', gb is num ? '$gb' : '').text = gb is num ? '$gb' : '';
    }
  }

  List<String> _allComputerProviders() {
    final ids = <String>{
      ..._mapOf(_builtInTables['computers']).keys,
      ..._mapOf(_tables['computers']).keys,
    }.toList()..sort();
    return ids;
  }

  void _onScalarChanged(BuildContext context, String section, String key, double max, String raw) {
    final id = '$section.$key';
    final trimmed = raw.trim();
    final next = deepCopyJsonMap(widget.value);
    final tables = next['cost_tables'] is Map
        ? Map<String, dynamic>.from(next['cost_tables'] as Map)
        : <String, dynamic>{};
    final sec = tables[section] is Map
        ? Map<String, dynamic>.from(tables[section] as Map)
        : <String, dynamic>{};

    if (trimmed.isEmpty) {
      sec.remove(key);
      _errors.remove(id);
    } else {
      final parsed = double.tryParse(trimmed);
      if (parsed == null || parsed < 0 || parsed > max) {
        _errors[id] = context.l10n.adminNumberRange('0', '${max.toInt()}');
      } else {
        _errors.remove(id);
        sec[key] = parsed;
      }
    }

    if (sec.isEmpty) {
      tables.remove(section);
    } else {
      tables[section] = sec;
    }
    next['cost_tables'] = tables;
    setState(() {});
    widget.onValidChanged(_errors.isEmpty);
    if (_errors.isEmpty) widget.onChanged(next);
  }

  void _onComputerChanged(BuildContext context, String provider) {
    final cpuId = 'computers.$provider.cpu_hour';
    final gbId = 'computers.$provider.gb_hour';
    final cpuRaw = _controllers[cpuId]?.text.trim() ?? '';
    final gbRaw = _controllers[gbId]?.text.trim() ?? '';

    final next = deepCopyJsonMap(widget.value);
    final tables = next['cost_tables'] is Map
        ? Map<String, dynamic>.from(next['cost_tables'] as Map)
        : <String, dynamic>{};
    final comps = tables['computers'] is Map
        ? Map<String, dynamic>.from(tables['computers'] as Map)
        : <String, dynamic>{};

    if (cpuRaw.isEmpty && gbRaw.isEmpty) {
      _errors.remove(cpuId);
      _errors.remove(gbId);
      comps.remove(provider);
    } else {
      final cpu = double.tryParse(cpuRaw);
      final gb = double.tryParse(gbRaw);
      final errMsg = context.l10n.adminNumberRange('0', '100');
      if (cpu == null || cpu < 0 || cpu > 100) {
        _errors[cpuId] = errMsg;
      } else {
        _errors.remove(cpuId);
      }
      if (gb == null || gb < 0 || gb > 100) {
        _errors[gbId] = errMsg;
      } else {
        _errors.remove(gbId);
      }
      if (!_errors.containsKey(cpuId) && !_errors.containsKey(gbId)) {
        comps[provider] = {'cpu_hour': cpu, 'gb_hour': gb};
      }
    }

    if (comps.isEmpty) {
      tables.remove('computers');
    } else {
      tables['computers'] = comps;
    }
    next['cost_tables'] = tables;
    setState(() {});
    widget.onValidChanged(_errors.isEmpty);
    if (_errors.isEmpty) widget.onChanged(next);
  }

  void _addComputerProvider() {
    final id = _newProvider.text.trim().toLowerCase();
    if (!_providerPattern.hasMatch(id)) {
      setState(() => _newProviderError = 'Use lowercase letters, digits and hyphens (e.g. fly).');
      return;
    }
    final next = deepCopyJsonMap(widget.value);
    final tables = next['cost_tables'] is Map
        ? Map<String, dynamic>.from(next['cost_tables'] as Map)
        : <String, dynamic>{};
    final comps = tables['computers'] is Map
        ? Map<String, dynamic>.from(tables['computers'] as Map)
        : <String, dynamic>{};
    comps.putIfAbsent(id, () => {'cpu_hour': 0.0, 'gb_hour': 0.0});
    tables['computers'] = comps;
    next['cost_tables'] = tables;
    _ctrl('computers.$id.cpu_hour', '0.0').text = '0.0';
    _ctrl('computers.$id.gb_hour', '0.0').text = '0.0';
    _newProvider.clear();
    setState(() => _newProviderError = null);
    widget.onChanged(next);
  }

  Widget _sectionCard(
    BuildContext context, {
    required String title,
    required String section,
    required List<(String, String, double)> fields,
  }) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final builtInSec = _mapOf(_builtInTables[section]);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.md),
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.tileAll,
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: AppSpace.sm),
              for (final (key, label, max) in fields) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpace.sm),
                  child: TextField(
                    key: Key('cost-$section-$key'),
                    controller: _ctrl('$section.$key', ''),
                    enabled: widget.enabled,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: label,
                      prefixText: '\$ ',
                      hintText: builtInSec[key] != null
                          ? l10n.adminDefaultHint('${builtInSec[key]}')
                          : null,
                      errorText: _errors['$section.$key'],
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                    onChanged: (v) => _onScalarChanged(context, section, key, max, v),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final providers = _allComputerProviders();
    final builtInComps = _mapOf(_builtInTables['computers']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _sectionCard(
          context,
          title: l10n.adminCostVoice,
          section: 'voice',
          fields: CostTablesForm._voiceFields,
        ),
        _sectionCard(
          context,
          title: l10n.adminCostGeminiLive,
          section: 'gemini_live',
          fields: CostTablesForm._geminiLiveFields,
        ),
        _sectionCard(
          context,
          title: l10n.adminCostMedia,
          section: 'media',
          fields: CostTablesForm._mediaFields,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpace.md),
          child: Material(
            color: scheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.tileAll,
              side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(AppSpace.md),
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.adminCostComputers,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: AppSpace.sm),
              for (final id in providers) ...[
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpace.sm),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        id,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppSpace.xxs),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TextField(
                              key: Key('cost-computers-$id-cpu'),
                              controller: _ctrl('computers.$id.cpu_hour', ''),
                              enabled: widget.enabled,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: l10n.adminCostCpuHour,
                                prefixText: '\$ ',
                                hintText: _mapOf(builtInComps[id])['cpu_hour'] != null
                                    ? '${_mapOf(builtInComps[id])['cpu_hour']}'
                                    : null,
                                errorText: _errors['computers.$id.cpu_hour'],
                                isDense: true,
                                filled: true,
                                fillColor: scheme.surface,
                              ),
                              onChanged: (_) => _onComputerChanged(context, id),
                            ),
                          ),
                          const SizedBox(width: AppSpace.sm),
                          Expanded(
                            child: TextField(
                              key: Key('cost-computers-$id-gb'),
                              controller: _ctrl('computers.$id.gb_hour', ''),
                              enabled: widget.enabled,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                labelText: l10n.adminCostGbHour,
                                prefixText: '\$ ',
                                hintText: _mapOf(builtInComps[id])['gb_hour'] != null
                                    ? '${_mapOf(builtInComps[id])['gb_hour']}'
                                    : null,
                                errorText: _errors['computers.$id.gb_hour'],
                                isDense: true,
                                filled: true,
                                fillColor: scheme.surface,
                              ),
                              onChanged: (_) => _onComputerChanged(context, id),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('costAddProviderInput'),
                      controller: _newProvider,
                      enabled: widget.enabled,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        hintText: l10n.adminCatalogProviderIdHint,
                        errorText: _newProviderError,
                        isDense: true,
                        filled: true,
                        fillColor: scheme.surface,
                      ),
                      onChanged: (_) {
                        if (_newProviderError != null) setState(() => _newProviderError = null);
                      },
                      onSubmitted: (_) => _addComputerProvider(),
                    ),
                  ),
                  const SizedBox(width: AppSpace.xs),
                  FilledButton.tonalIcon(
                    key: const Key('costAddProviderBtn'),
                    onPressed: widget.enabled ? _addComputerProvider : null,
                    icon: const Icon(LucideIcons.plus, size: 16),
                    label: Text(l10n.adminCostAddProvider),
                  ),
                ],
              ),
            ],
          ),
        ),
        ),
        ),
      ],
    );
  }
}
