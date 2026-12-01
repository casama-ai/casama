import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/providers.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';

/// Workspace Settings → Computers → Sandbox Provider (docs/OWN-SANDBOX-PROVIDERS-PLAN.md).
class SandboxProviderScreen extends ConsumerStatefulWidget {
  const SandboxProviderScreen({super.key});

  @override
  ConsumerState<SandboxProviderScreen> createState() => _SandboxProviderScreenState();
}

class _SandboxProviderScreenState extends ConsumerState<SandboxProviderScreen> {
  Map<String, dynamic>? _data;
  String? _error;
  bool _loading = true;
  bool _busy = false;
  String? _statusMsg;
  bool _statusOk = false;

  String _selected = 'default';
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final orgId = ref.read(selectedOrgIdProvider);
    if (orgId == null) {
      setState(() {
        _loading = false;
        _error = 'No workspace selected';
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ref.read(backendProvider).workspaceSandboxProvider(orgId);
      if (!mounted) return;
      _applyData(res);
      Analytics.log('sandbox_provider_settings_viewed', {
        'scope': 'workspace',
        'current_provider': (res['provider'] as String?) ?? 'default',
        'byo_enabled': (res['byoEnabled'] as bool?) ?? true,
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  void _applyData(Map<String, dynamic> res) {
    final active = (res['provider'] as String?) ?? 'default';
    final values = (res['values'] as Map?)?.cast<String, dynamic>() ?? {};
    for (final c in _controllers.values) {
      c.dispose();
    }
    _controllers.clear();
    for (final entry in values.entries) {
      _controllers[entry.key] = TextEditingController(text: entry.value?.toString() ?? '');
    }
    setState(() {
      _data = res;
      _selected = active;
      _loading = false;
    });
  }

  TextEditingController _ctrl(String key) =>
      _controllers.putIfAbsent(key, () => TextEditingController());

  Map<String, String> _collectValues(Map<String, dynamic> descriptor) {
    final fields = (descriptor['fields'] as List?) ?? const [];
    final out = <String, String>{};
    for (final raw in fields) {
      final f = raw as Map<String, dynamic>;
      final k = f['key'] as String;
      out[k] = _ctrl(k).text.trim();
    }
    return out;
  }

  Future<void> _verify(Map<String, dynamic> descriptor) async {
    final orgId = ref.read(selectedOrgIdProvider);
    if (orgId == null) return;
    setState(() {
      _busy = true;
      _statusMsg = null;
    });
    try {
      final res = await ref
          .read(backendProvider)
          .verifyWorkspaceSandboxProvider(orgId, _selected, _collectValues(descriptor));
      if (!mounted) return;
      final ok = res['ok'] == true;
      setState(() {
        _busy = false;
        _statusOk = ok;
        _statusMsg = ok ? 'Connection verified.' : (res['message']?.toString() ?? 'Verification failed');
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _statusOk = false;
        _statusMsg = e.toString();
      });
    }
  }

  Future<void> _save(Map<String, dynamic>? descriptor) async {
    final orgId = ref.read(selectedOrgIdProvider);
    if (orgId == null) return;
    setState(() {
      _busy = true;
      _statusMsg = null;
    });
    try {
      final res = _selected == 'default' || descriptor == null
          ? await ref.read(backendProvider).deleteWorkspaceSandboxProvider(orgId)
          : await ref
              .read(backendProvider)
              .saveWorkspaceSandboxProvider(orgId, _selected, _collectValues(descriptor));
      if (!mounted) return;
      _applyData(res);
      setState(() {
        _busy = false;
        _statusOk = true;
        _statusMsg = _selected == 'default'
            ? 'Switched back to default sandbox provider.'
            : 'Saved. New computers will run on ${descriptor?['displayName'] ?? _selected} (\$0 Casama computer hours).';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _statusOk = false;
        _statusMsg = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final providers = ((_data?['providers'] as List?) ?? const []).cast<Map<String, dynamic>>();
    final savedSecrets = (_data?['savedSecrets'] as Map?)?.cast<String, dynamic>() ?? const {};
    final activeProvider = (_data?['provider'] as String?) ?? 'default';
    final defaultProvider = (_data?['defaultProvider'] as String?) ?? 'docker';
    final byoEnabled = (_data?['byoEnabled'] as bool?) ?? true;
    final selectedDesc = providers.where((p) => p['id'] == _selected).firstOrNull;

    return Scaffold(
      appBar: AppBar(title: const Text('Sandbox provider')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_error!),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _load, child: const Text('Retry')),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpace.md),
              children: [
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bring your own sandbox provider',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        byoEnabled
                            ? 'Choose where new bot computers run. Computers using your own API key are billed directly by that provider and cost \$0 in Casama computer hours.'
                            : 'Bring-your-own sandbox providers are currently disabled by this server\'s administrator.',
                        style: TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
                if (byoEnabled) ...[
                  const SizedBox(height: AppSpace.md),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DropdownButtonFormField<String>(
                          key: ValueKey(_selected),
                          initialValue: _selected,
                          decoration: const InputDecoration(
                            labelText: 'New computers run on',
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'default',
                              child: Text('Default ($defaultProvider)'),
                            ),
                            for (final p in providers)
                              DropdownMenuItem(
                                value: p['id'] as String,
                                child: Text(p['displayName'] as String),
                              ),
                          ],
                          onChanged: _busy
                              ? null
                              : (v) {
                                  if (v == null) return;
                                  setState(() {
                                    _selected = v;
                                    _statusMsg = null;
                                  });
                                },
                        ),
                        if (selectedDesc != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            selectedDesc['tagline']?.toString() ?? '',
                            style: TextStyle(color: muted),
                          ),
                          if ((selectedDesc['pricingHint']?.toString() ?? '').isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              selectedDesc['pricingHint'].toString(),
                              style: TextStyle(fontSize: 12, color: muted),
                            ),
                          ],
                          const SizedBox(height: 16),
                          for (final raw in (selectedDesc['fields'] as List? ?? const []))
                            _buildField(
                              raw as Map<String, dynamic>,
                              isSavedSecret:
                                  activeProvider == _selected && savedSecrets[raw['key']] == true,
                            ),
                        ],
                        if (_statusMsg != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            _statusMsg!,
                            style: TextStyle(
                              color: _statusOk ? Colors.green.shade700 : Colors.red.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            if (selectedDesc != null) ...[
                              OutlinedButton.icon(
                                onPressed: _busy ? null : () => _verify(selectedDesc),
                                icon: const Icon(LucideIcons.plugZap, size: 16),
                                label: const Text('Test connection'),
                              ),
                              const SizedBox(width: 12),
                            ],
                            FilledButton(
                              onPressed: _busy ? null : () => _save(selectedDesc),
                              child: _busy
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : const Text('Save'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  Widget _buildField(Map<String, dynamic> field, {required bool isSavedSecret}) {
    final key = field['key'] as String;
    final label = field['label'] as String;
    final isSecret = field['kind'] == 'secret';
    final required = field['required'] == true;
    final placeholder = field['placeholder']?.toString();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: _ctrl(key),
        obscureText: isSecret,
        enabled: !_busy,
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          hintText: isSavedSecret ? 'Saved — leave blank to keep' : placeholder,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

/// Admin → Services card for configuring the deployment-wide default sandbox provider
/// and toggling workspace BYO sandbox keys.
class AdminSandboxProviderCard extends ConsumerStatefulWidget {
  const AdminSandboxProviderCard({super.key});

  @override
  ConsumerState<AdminSandboxProviderCard> createState() => _AdminSandboxProviderCardState();
}

class _AdminSandboxProviderCardState extends ConsumerState<AdminSandboxProviderCard> {
  Map<String, dynamic>? _data;
  bool _loading = true;
  bool _busy = false;
  String _selected = 'default';
  bool _ownEnabled = true;
  String? _statusMsg;
  bool _statusOk = false;
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final res = await ref.read(backendProvider).adminSandboxProvider();
      if (!mounted) return;
      _apply(res);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  void _apply(Map<String, dynamic> res) {
    final values = (res['values'] as Map?)?.cast<String, dynamic>() ?? {};
    for (final c in _controllers.values) {
      c.dispose();
    }
    _controllers.clear();
    for (final entry in values.entries) {
      _controllers[entry.key] = TextEditingController(text: entry.value?.toString() ?? '');
    }
    setState(() {
      _data = res;
      _selected = (res['provider'] as String?) ?? 'default';
      _ownEnabled = (res['ownProvidersEnabled'] as bool?) ?? true;
      _loading = false;
    });
  }

  TextEditingController _ctrl(String key) =>
      _controllers.putIfAbsent(key, () => TextEditingController());

  Map<String, String> _collect(Map<String, dynamic> desc) {
    final out = <String, String>{};
    for (final raw in (desc['fields'] as List? ?? const [])) {
      final k = (raw as Map<String, dynamic>)['key'] as String;
      out[k] = _ctrl(k).text.trim();
    }
    return out;
  }

  Future<void> _save(Map<String, dynamic>? desc) async {
    setState(() {
      _busy = true;
      _statusMsg = null;
    });
    try {
      final res = await ref.read(backendProvider).saveAdminSandboxProvider(
        provider: _selected,
        values: desc == null ? const {} : _collect(desc),
        ownProvidersEnabled: _ownEnabled,
      );
      if (!mounted) return;
      _apply(res);
      setState(() {
        _busy = false;
        _statusOk = true;
        _statusMsg = 'Deployment sandbox settings saved.';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _statusOk = false;
        _statusMsg = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const AppCard(child: LinearProgressIndicator());
    }
    final providers = ((_data?['providers'] as List?) ?? const []).cast<Map<String, dynamic>>();
    final savedSecrets = (_data?['savedSecrets'] as Map?)?.cast<String, dynamic>() ?? const {};
    final active = (_data?['provider'] as String?) ?? 'default';
    final selectedDesc = providers.where((p) => p['id'] == _selected).firstOrNull;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sandbox provider (Computers)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Allow workspaces to bring their own sandbox API key'),
            value: _ownEnabled,
            onChanged: _busy ? null : (v) => setState(() => _ownEnabled = v),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            key: ValueKey(_selected),
            initialValue: _selected,
            decoration: const InputDecoration(
              labelText: 'Default provider for new computers',
              border: OutlineInputBorder(),
            ),
            items: [
              const DropdownMenuItem(value: 'default', child: Text('Default (Docker / .env)')),
              for (final p in providers)
                DropdownMenuItem(
                  value: p['id'] as String,
                  child: Text(p['displayName'] as String),
                ),
            ],
            onChanged: _busy
                ? null
                : (v) {
                    if (v != null) setState(() => _selected = v);
                  },
          ),
          if (selectedDesc != null) ...[
            const SizedBox(height: 12),
            for (final raw in (selectedDesc['fields'] as List? ?? const []))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TextField(
                  controller: _ctrl((raw as Map<String, dynamic>)['key'] as String),
                  obscureText: raw['kind'] == 'secret',
                  enabled: !_busy,
                  decoration: InputDecoration(
                    labelText: raw['label'] as String,
                    hintText: active == _selected && savedSecrets[raw['key']] == true
                        ? 'Saved — leave blank to keep'
                        : raw['placeholder']?.toString(),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
          ],
          if (_statusMsg != null) ...[
            const SizedBox(height: 8),
            Text(
              _statusMsg!,
              style: TextStyle(color: _statusOk ? Colors.green.shade700 : Colors.red.shade700),
            ),
          ],
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : () => _save(selectedDesc),
            child: const Text('Save sandbox settings'),
          ),
        ],
      ),
    );
  }
}
