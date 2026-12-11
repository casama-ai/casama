import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'builds_in_use_card.dart' show adminBuildsInUseProvider, newestBuildsByPlatform;
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/widgets.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';
import '../../ui/form_sheet.dart';
import 'admin_json_editor.dart';
import 'settings/app_settings_form.dart';
import 'settings/email_copy_form.dart';

/// Admin → Services → App settings (D-241): the remote settings every installed app reads, and
/// the welcome/digest email copy (D-372). Both open in a guided Form by default, with a JSON tab
/// for power users.
class AppSettingsCard extends ConsumerWidget {
  const AppSettingsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return GroupedCard(
      children: [
        GroupedTile(
          key: const Key('adminAppSettings'),
          icon: LucideIcons.slidersHorizontal,
          title: l10n.adminAppSettings,
          subtitle: l10n.adminAppSettingsHelp,
          onTap: () => adminOpenJsonSheet(
            context,
            builder: (_) => const _AppSettingsSheet(),
          ),
        ),
        // The welcome emails' and gallery digest's words (D-372).
        GroupedTile(
          key: const Key('adminEmailCopy'),
          icon: LucideIcons.mail,
          title: l10n.adminEmailCopy,
          subtitle: l10n.adminEmailCopyHelp,
          onTap: () => adminOpenJsonSheet(
            context,
            builder: (_) => const _EmailCopySheet(),
          ),
        ),
      ],
    );
  }
}

/// The words of the welcome emails and gallery digest. Opens in Form mode by default; JSON tab
/// opens on the text in code when no custom copy is saved yet.
class _EmailCopySheet extends ConsumerStatefulWidget {
  const _EmailCopySheet();

  @override
  ConsumerState<_EmailCopySheet> createState() => _EmailCopySheetState();
}

class _EmailCopySheetState extends ConsumerState<_EmailCopySheet> {
  final _json = TextEditingController();
  Map<String, dynamic> _copy = {};
  Map<String, dynamic> _defaults = {};
  var _mode = AdminSettingMode.form;
  var _revision = 0;
  var _loaded = false;
  var _busy = false;
  var _jsonValid = true;
  var _usedReset = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    trackAdminSettingOpened('email_copy', _mode);
    _load();
  }

  @override
  void dispose() {
    _json.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final got = await runGuarded(context, () => ref.read(backendProvider).adminEmailCopy());
    if (!mounted) return;
    setState(() {
      _loaded = true;
      if (got != null) {
        _copy = deepCopyJsonMap(got.copy);
        _defaults = deepCopyJsonMap(got.defaults);
        _json.text = adminJsonPretty.convert(_copy.isEmpty ? _defaults : _copy);
        _revision++;
      }
    });
  }

  void _switchMode(AdminSettingMode next) {
    if (next == _mode) return;
    if (next == AdminSettingMode.json) {
      _json.text = adminJsonPretty.convert(_copy.isEmpty ? _defaults : _copy);
      setState(() {
        _mode = next;
        _jsonValid = true;
        _error = null;
      });
      trackAdminSettingModeSwitched('email_copy', next);
      return;
    }
    final problem = adminJsonProblem(context, _json.text);
    if (problem != null) {
      setState(() => _error = context.l10n.adminFixJsonToSwitch);
      return;
    }
    final parsed = (jsonDecode(_json.text) as Map).cast<String, dynamic>();
    setState(() {
      _copy = deepCopyJsonMap(parsed);
      _revision++;
      _mode = next;
      _error = null;
    });
    trackAdminSettingModeSwitched('email_copy', next);
  }

  void _resetAll() {
    setState(() {
      _copy = {};
      _json.text = adminJsonPretty.convert(_defaults);
      _revision++;
      _jsonValid = true;
      _usedReset = true;
      _error = null;
    });
  }

  Future<void> _save() async {
    late Map<String, dynamic> copy;
    if (_mode == AdminSettingMode.json) {
      final problem = adminJsonProblem(context, _json.text);
      if (problem != null) {
        setState(() => _error = problem);
        trackAdminSettingSaveFailed('email_copy', _mode, 'invalid_json');
        return;
      }
      copy = (jsonDecode(_json.text) as Map).cast<String, dynamic>();
    } else {
      copy = deepCopyJsonMap(_copy);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final saved = await runGuarded(context, () => ref.read(backendProvider).setAdminEmailCopy(copy));
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) {
      trackAdminSettingSaveFailed('email_copy', _mode, 'server_error');
      return;
    }
    trackAdminSettingSaved('email_copy', _mode, usedReset: _usedReset);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canSave = _loaded && !_busy && (_mode == AdminSettingMode.form || _jsonValid);
    return FormSheet(
      icon: LucideIcons.mail,
      title: l10n.adminEmailCopy,
      subtitle: l10n.adminEmailCopyHelp,
      submitLabel: l10n.save,
      submitKey: const Key('adminEmailCopySave'),
      busy: _busy,
      onSubmit: canSave ? _save : null,
      children: [
        AdminSettingModeBar(
          id: 'emailCopy',
          mode: _mode,
          enabled: _loaded && !_busy,
          overrideCount: _loaded ? _copy.length : null,
          onModeChanged: _switchMode,
          onReset: _resetAll,
        ),
        const SizedBox(height: AppSpace.md),
        if (_mode == AdminSettingMode.form)
          EmailCopyForm(
            value: _copy,
            defaults: _defaults,
            revision: _revision,
            enabled: _loaded,
            onChanged: (v) => setState(() => _copy = v),
          )
        else
          AdminJsonEditor(
            fieldKey: const Key('adminEmailCopyJson'),
            controller: _json,
            enabled: _loaded,
            error: _error,
            onValidChanged: (valid) => setState(() {
              _jsonValid = valid;
              _error = null;
            }),
          ),
      ],
    );
  }
}

class _AppSettingsSheet extends ConsumerStatefulWidget {
  const _AppSettingsSheet();

  @override
  ConsumerState<_AppSettingsSheet> createState() => _AppSettingsSheetState();
}

class _AppSettingsSheetState extends ConsumerState<_AppSettingsSheet> {
  static const _emptyConfig = <String, dynamic>{
    'min_versions': <String, dynamic>{},
    'update_urls': <String, dynamic>{},
    'maintenance': null,
    'announcements': <dynamic>[],
    'flags': <String, dynamic>{},
  };

  final _json = TextEditingController();
  Map<String, dynamic> _data = deepCopyJsonMap(_emptyConfig);
  var _mode = AdminSettingMode.form;
  var _revision = 0;
  var _loaded = false;
  var _busy = false;
  var _jsonValid = true;
  var _formValid = true;
  var _usedReset = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    trackAdminSettingOpened('app_config', _mode);
    _load();
  }

  @override
  void dispose() {
    _json.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final config = await runGuarded(
      context,
      () => ref.read(backendProvider).adminAppConfig(),
    );
    if (!mounted) return;
    setState(() {
      _loaded = true;
      if (config != null) {
        _data = deepCopyJsonMap(config.toJson());
        _json.text = adminJsonPretty.convert(_data);
        _revision++;
      }
    });
  }

  int _overrideCount() {
    var n = 0;
    if (_data['maintenance'] is Map) n++;
    if (_data['announcements'] is List) n += (_data['announcements'] as List).length;
    if (_data['min_versions'] is Map) n += (_data['min_versions'] as Map).length;
    if (_data['update_urls'] is Map) n += (_data['update_urls'] as Map).length;
    if (_data['flags'] is Map) n += (_data['flags'] as Map).length;
    if (_data['links'] is Map) n += (_data['links'] as Map).length;
    if (_data['prompts'] is Map) n += (_data['prompts'] as Map).length;
    if (_data['crash_reporter'] is Map) n += (_data['crash_reporter'] as Map).length;
    if (_data['quick_reactions'] is List && (_data['quick_reactions'] as List).isNotEmpty) n++;
    return n;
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
      trackAdminSettingModeSwitched('app_config', next);
      return;
    }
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
    trackAdminSettingModeSwitched('app_config', next);
  }

  void _resetAll() {
    setState(() {
      _data = deepCopyJsonMap(_emptyConfig);
      _json.text = adminJsonPretty.convert(_data);
      _revision++;
      _formValid = true;
      _jsonValid = true;
      _usedReset = true;
      _error = null;
    });
  }

  Future<void> _save() async {
    late Map<String, dynamic> parsed;
    if (_mode == AdminSettingMode.json) {
      final problem = adminJsonProblem(context, _json.text);
      if (problem != null) {
        setState(() => _error = problem);
        trackAdminSettingSaveFailed('app_config', _mode, 'invalid_json');
        return;
      }
      parsed = (jsonDecode(_json.text) as Map).cast<String, dynamic>();
    } else {
      if (!_formValid) {
        trackAdminSettingSaveFailed('app_config', _mode, 'validation');
        return;
      }
      parsed = deepCopyJsonMap(_data);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    final saved = await runGuarded(
      context,
      () => ref.read(backendProvider).setAdminAppConfig(parsed),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) {
      trackAdminSettingSaveFailed('app_config', _mode, 'server_error');
      return;
    }
    trackAdminSettingSaved('app_config', _mode, usedReset: _usedReset);
    // This app follows at once; others within half an hour or when they come back to the front.
    await ref.read(remoteConfigProvider.notifier).refresh();
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canSave =
        _loaded && !_busy && (_mode == AdminSettingMode.json ? _jsonValid : _formValid);
    return FormSheet(
      icon: LucideIcons.slidersHorizontal,
      title: l10n.adminAppSettings,
      subtitle: l10n.adminAppSettingsHelp,
      submitLabel: l10n.save,
      submitKey: const Key('adminAppSettingsSave'),
      busy: _busy,
      onSubmit: canSave ? _save : null,
      children: [
        AdminSettingModeBar(
          id: 'appSettings',
          mode: _mode,
          enabled: _loaded && !_busy,
          overrideCount: _loaded ? _overrideCount() : null,
          onModeChanged: _switchMode,
          onReset: _resetAll,
        ),
        const SizedBox(height: AppSpace.md),
        if (_mode == AdminSettingMode.form)
          AppSettingsForm(
            value: _data,
            revision: _revision,
            enabled: _loaded,
            onChanged: (v) => setState(() => _data = v),
            onValidChanged: (valid) => setState(() => _formValid = valid),
            newestBuilds: newestBuildsByPlatform(ref.watch(adminBuildsInUseProvider).value),
          )
        else
          AdminJsonEditor(
            fieldKey: const Key('adminAppSettingsJson'),
            controller: _json,
            enabled: _loaded,
            error: _error,
            onValidChanged: (valid) => setState(() {
              _jsonValid = valid;
              _error = null;
            }),
          ),
      ],
    );
  }
}
