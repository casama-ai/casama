import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/backend.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'admin_json_editor.dart';
import 'settings/browser_guard_form.dart';
import 'settings/call_limits_form.dart';
import 'settings/cost_tables_form.dart';
import 'settings/model_catalog_form.dart';

export '../../core/backend.dart' show AdminJsonSettingKind;

/// Admin rows for the lists the owner edits without a release (D-373, D-374, D-426): the model
/// catalog, the cost tables, the browser guard's added sites and the call limits. Each opens a
/// guided Form by default, with a JSON tab for power users and bulk copy-paste.
class AdminJsonSettingTile extends StatelessWidget {
  const AdminJsonSettingTile({super.key, required this.kind});
  final AdminJsonSettingKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, title, help) = switch (kind) {
      AdminJsonSettingKind.modelCatalog => (
        LucideIcons.bookOpen,
        l10n.adminModelCatalog,
        l10n.adminModelCatalogHelp,
      ),
      AdminJsonSettingKind.priceTables => (
        LucideIcons.receipt,
        l10n.adminCostTables,
        l10n.adminCostTablesHelp,
      ),
      AdminJsonSettingKind.browserGuard => (
        LucideIcons.shieldCheck,
        l10n.adminGuardSites,
        l10n.adminGuardSitesHelp,
      ),
      AdminJsonSettingKind.callLimits => (
        LucideIcons.phoneCall,
        l10n.adminCallLimits,
        l10n.adminCallLimitsHelp,
      ),
      AdminJsonSettingKind.computerSleep => (
        LucideIcons.moon,
        'Computer sleep timers',
        'Idle sleep, keep-awake heartbeats, live pool TTL, and per-platform/build overrides',
      ),
      AdminJsonSettingKind.clientTuning => (
        LucideIcons.slidersHorizontal,
        'Client limits & growth prompts',
        'Upload caps, group caps, refresh gaps, and review/invite/star prompt cadences',
      ),
    };
    return GroupedTile(
      key: Key('adminJson-${kind.name}'),
      icon: icon,
      title: title,
      subtitle: help,
      onTap: () => adminOpenJsonSheet(
        context,
        builder: (_) =>
            _JsonSettingSheet(kind: kind, icon: icon, title: title, help: help),
      ),
    );
  }
}

class _JsonSettingSheet extends ConsumerStatefulWidget {
  const _JsonSettingSheet({
    required this.kind,
    required this.icon,
    required this.title,
    required this.help,
  });
  final AdminJsonSettingKind kind;
  final IconData icon;
  final String title;
  final String help;

  @override
  ConsumerState<_JsonSettingSheet> createState() => _JsonSettingSheetState();
}

class _JsonSettingSheetState extends ConsumerState<_JsonSettingSheet> {
  final _json = TextEditingController();
  Map<String, dynamic> _data = {};
  Map<String, dynamic> _builtInMap = {};
  Map<String, dynamic> _extra = {};
  String _builtIn = '';

  var _mode = AdminSettingMode.form;
  var _revision = 0;
  var _loaded = false;
  var _busy = false;
  var _jsonValid = true;
  var _formValid = true;
  var _usedReset = false;
  String? _error;

  String get _analyticsName => switch (widget.kind) {
    AdminJsonSettingKind.modelCatalog => 'model_catalog',
    AdminJsonSettingKind.priceTables => 'price_tables',
    AdminJsonSettingKind.browserGuard => 'browser_guard',
    AdminJsonSettingKind.callLimits => 'call_limits',
    AdminJsonSettingKind.computerSleep => 'computer_sleep',
    AdminJsonSettingKind.clientTuning => 'client_tuning',
  };

  @override
  void initState() {
    super.initState();
    if (widget.kind == AdminJsonSettingKind.computerSleep ||
        widget.kind == AdminJsonSettingKind.clientTuning) {
      _mode = AdminSettingMode.json;
    }
    trackAdminSettingOpened(_analyticsName, _mode);
    _load();
  }

  @override
  void dispose() {
    _json.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final setting = await runGuarded(
      context,
      () => ref.read(backendProvider).adminJsonSetting(widget.kind),
    );
    if (!mounted) return;
    setState(() {
      _loaded = true;
      if (setting != null) _show(setting);
    });
  }

  void _show(AdminJsonSetting setting) {
    _data = deepCopyJsonMap(setting.saved);
    _builtInMap = deepCopyJsonMap(setting.builtIn);
    _extra = deepCopyJsonMap(setting.extra);
    _json.text = adminJsonPretty.convert(_data);
    _builtIn = adminJsonPretty.convert(_builtInMap);
    _revision++;
  }

  int _overrideCount() {
    switch (widget.kind) {
      case AdminJsonSettingKind.callLimits:
      case AdminJsonSettingKind.computerSleep:
      case AdminJsonSettingKind.clientTuning:
        return _data.length;
      case AdminJsonSettingKind.browserGuard:
        var n = 0;
        for (final v in _data.values) {
          if (v is List) n += v.length;
        }
        return n;
      case AdminJsonSettingKind.priceTables:
        final ct = _data['cost_tables'];
        if (ct is! Map) return 0;
        var n = 0;
        for (final v in ct.values) {
          if (v is Map) n += v.length;
        }
        return n;
      case AdminJsonSettingKind.modelCatalog:
        var n = 0;
        for (final v in _data.values) {
          if (v is Map) {
            n += v.length;
          } else if (v is List) {
            n += v.length;
          }
        }
        return n;
    }
  }

  void _switchMode(AdminSettingMode next) {
    if (next == _mode) return;
    if (next == AdminSettingMode.json) {
      _json.text = adminJsonPretty.convert(_data);
      setState(() {
        _mode = next;
        _jsonValid = true;
        _error = null;
      });
      trackAdminSettingModeSwitched(_analyticsName, next);
      return;
    }
    // Switching JSON -> Form: validate JSON first.
    final problem = adminJsonProblem(context, _json.text);
    if (problem != null) {
      setState(() => _error = context.l10n.adminFixJsonToSwitch);
      return;
    }
    final parsed = (jsonDecode(_json.text) as Map).cast<String, dynamic>();
    setState(() {
      _data = deepCopyJsonMap(parsed);
      _revision++;
      _mode = next;
      _formValid = true;
      _error = null;
    });
    trackAdminSettingModeSwitched(_analyticsName, next);
  }

  void _resetToDefaults() {
    final next = switch (widget.kind) {
      AdminJsonSettingKind.priceTables => <String, dynamic>{
        ..._data,
        'cost_tables': <String, dynamic>{},
      },
      _ => <String, dynamic>{},
    };
    setState(() {
      _data = next;
      _json.text = adminJsonPretty.convert(next);
      _revision++;
      _formValid = true;
      _jsonValid = true;
      _usedReset = true;
      _error = null;
    });
  }

  bool get _canSave =>
      _loaded && !_busy && (_mode == AdminSettingMode.json ? _jsonValid : _formValid);

  Future<void> _save() async {
    late Map<String, dynamic> value;
    if (_mode == AdminSettingMode.json) {
      final problem = adminJsonProblem(context, _json.text);
      if (problem != null) {
        setState(() => _error = problem);
        trackAdminSettingSaveFailed(_analyticsName, _mode, 'invalid_json');
        return;
      }
      value = (jsonDecode(_json.text) as Map).cast<String, dynamic>();
    } else {
      if (!_formValid) {
        trackAdminSettingSaveFailed(_analyticsName, _mode, 'validation');
        return;
      }
      value = deepCopyJsonMap(_data);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final saved = await runGuarded(
      context,
      () => ref.read(backendProvider).saveAdminJsonSetting(widget.kind, value),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) {
      trackAdminSettingSaveFailed(_analyticsName, _mode, 'server_error');
      return;
    }
    trackAdminSettingSaved(_analyticsName, _mode, usedReset: _usedReset);
    Navigator.pop(context, true);
  }

  Widget _buildForm() => switch (widget.kind) {
    AdminJsonSettingKind.callLimits => CallLimitsForm(
      value: _data,
      builtIn: _builtInMap,
      extra: _extra,
      revision: _revision,
      enabled: _loaded,
      onChanged: (v) => setState(() => _data = v),
      onValidChanged: (valid) => setState(() => _formValid = valid),
    ),
    AdminJsonSettingKind.browserGuard => BrowserGuardForm(
      value: _data,
      builtIn: _builtInMap,
      revision: _revision,
      enabled: _loaded,
      onChanged: (v) => setState(() => _data = v),
    ),
    AdminJsonSettingKind.priceTables => CostTablesForm(
      value: _data,
      builtIn: _builtInMap,
      revision: _revision,
      enabled: _loaded,
      onChanged: (v) => setState(() => _data = v),
      onValidChanged: (valid) => setState(() => _formValid = valid),
    ),
    AdminJsonSettingKind.modelCatalog => ModelCatalogForm(
      value: _data,
      builtIn: _builtInMap,
      revision: _revision,
      enabled: _loaded,
      onChanged: (v) => setState(() => _data = v),
    ),
    AdminJsonSettingKind.computerSleep || AdminJsonSettingKind.clientTuning =>
      AdminJsonEditor(
        fieldKey: Key('adminJsonField-${widget.kind.name}'),
        controller: _json,
        enabled: _loaded,
        error: _error,
        minLines: 10,
        maxLines: 20,
        onValidChanged: (valid) => setState(() {
          _jsonValid = valid;
          _formValid = valid;
          _error = null;
        }),
      ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final mono = adminMonoStyle(context);
    return FormSheet(
      icon: widget.icon,
      title: widget.title,
      subtitle: widget.help,
      submitLabel: l10n.save,
      submitKey: Key('adminJsonSave-${widget.kind.name}'),
      busy: _busy,
      onSubmit: _canSave ? _save : null,
      children: [
        AdminSettingModeBar(
          id: widget.kind.name,
          mode: _mode,
          enabled: _loaded && !_busy,
          overrideCount: _loaded ? _overrideCount() : null,
          onModeChanged: _switchMode,
          onReset: _resetToDefaults,
        ),
        const SizedBox(height: AppSpace.md),
        if (_mode == AdminSettingMode.form)
          _buildForm()
        else ...[
          AdminJsonEditor(
            fieldKey: Key('adminJsonField-${widget.kind.name}'),
            controller: _json,
            enabled: _loaded,
            error: _error,
            minLines: 10,
            maxLines: 20,
            onValidChanged: (valid) => setState(() {
              _jsonValid = valid;
              _error = null;
            }),
          ),
          if (_builtIn.isNotEmpty)
            ExpansionTile(
              key: Key('adminJsonBuiltIn-${widget.kind.name}'),
              tilePadding: EdgeInsets.zero,
              title: Text(l10n.adminBuiltInValues),
              trailing: IconButton(
                tooltip: l10n.copy,
                icon: const Icon(LucideIcons.copy, size: 18),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _builtIn));
                  if (context.mounted) showSuccess(context, l10n.copied);
                },
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpace.md),
                  child: SelectableText(_builtIn, style: mono),
                ),
              ],
            ),
        ],
      ],
    );
  }
}
