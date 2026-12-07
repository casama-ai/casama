import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/analytics.dart';
import '../../core/distribution.dart';
import '../../core/providers.dart';
import '../../core/sign_in_sheet.dart';
import '../../core/widgets.dart';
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
  bool _oauthPending = false;
  bool _showManualApiKey = false;
  Timer? _oauthPollTimer;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _oauthPollTimer?.cancel();
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    final orgId = ref.read(currentOrgIdProvider) ?? ref.read(selectedOrgIdProvider);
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
        _error = errorText(context, e);
      });
    }
  }

  void _resetControllers(Map<String, dynamic> values) {
    for (final c in _controllers.values) {
      c.dispose();
    }
    _controllers.clear();
    for (final entry in values.entries) {
      _controllers[entry.key] = TextEditingController(text: entry.value?.toString() ?? '');
    }
  }

  void _applyData(Map<String, dynamic> res) {
    final active = (res['provider'] as String?) ?? 'default';
    final values = (res['values'] as Map?)?.cast<String, dynamic>() ?? {};
    _resetControllers(values);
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
    final orgId = ref.read(currentOrgIdProvider) ?? ref.read(selectedOrgIdProvider);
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
        _statusMsg = errorText(context, e);
      });
    }
  }

  Future<void> _save(Map<String, dynamic>? descriptor) async {
    final orgId = ref.read(currentOrgIdProvider) ?? ref.read(selectedOrgIdProvider);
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
        _statusMsg = errorText(context, e);
      });
    }
  }

  Future<void> _startProviderOAuth(String providerId, String displayName) async {
    final orgId = ref.read(currentOrgIdProvider) ?? ref.read(selectedOrgIdProvider);
    if (orgId == null) return;
    _oauthPollTimer?.cancel();
    setState(() {
      _oauthPending = true;
      _statusMsg = null;
    });
    try {
      final apiUrl = providerId == 'boat' ? _ctrl('apiUrl').text.trim() : '';
      final started = await ref.read(backendProvider).startWorkspaceSandboxProviderOAuth(
        orgId,
        providerId,
        apiUrl: apiUrl.isEmpty ? null : apiUrl,
        returnToApp: signInSheetAvailable,
      );
      if (!mounted) return;
      final flowId = started['flow_id']?.toString();
      final url = started['url']?.toString();
      if (flowId == null || url == null) {
        throw StateError('Invalid $displayName sign-in response');
      }
      final sheet = await openSignIn(url);
      if (!mounted) return;
      if (sheet == SignInSheetResult.closed) {
        setState(() {
          _oauthPending = false;
          _statusOk = false;
          _statusMsg = '$displayName sign-in was cancelled.';
        });
        return;
      }
      if (sheet == SignInSheetResult.finished || sheet == SignInSheetResult.failed) {
        await _checkProviderOAuthStatus(orgId, providerId, displayName, flowId);
        return;
      }
      // Browser flow: poll status until completed, failed, or cancelled.
      var attempts = 0;
      _oauthPollTimer = Timer.periodic(const Duration(seconds: 2), (t) async {
        attempts++;
        if (!mounted || !_oauthPending || attempts > 150) {
          t.cancel();
          if (mounted && _oauthPending) {
            setState(() {
              _oauthPending = false;
              _statusOk = false;
              _statusMsg = '$displayName sign-in timed out. Try again.';
            });
          }
          return;
        }
        final done = await _checkProviderOAuthStatus(orgId, providerId, displayName, flowId);
        if (done) t.cancel();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _oauthPending = false;
        _statusOk = false;
        _statusMsg = errorText(context, e);
      });
    }
  }

  Future<bool> _checkProviderOAuthStatus(
    String orgId,
    String providerId,
    String displayName,
    String flowId,
  ) async {
    try {
      final st = await ref
          .read(backendProvider)
          .workspaceSandboxProviderOAuthStatus(orgId, providerId, flowId);
      if (!mounted) return true;
      final status = st['status']?.toString();
      if (status == 'completed') {
        final view = (st['provider_view'] as Map?)?.cast<String, dynamic>();
        if (view != null) _applyData(view);
        final missing = ((st['missing_scopes'] as List?) ?? const []).map((e) => e.toString()).toList();
        setState(() {
          _oauthPending = false;
          _showManualApiKey = false;
          _statusOk = missing.isEmpty;
          _statusMsg = missing.isEmpty
              ? 'Connected to $displayName. New computers will run on your $displayName account (\$0 Casama computer hours).'
              : 'Connected to $displayName, but missing permissions: ${missing.join(', ')}. Reconnect to grant all permissions.';
        });
        return true;
      }
      if (status == 'error') {
        setState(() {
          _oauthPending = false;
          _statusOk = false;
          _statusMsg = st['error']?.toString() ?? '$displayName sign-in failed.';
        });
        return true;
      }
      return false;
    } catch (e) {
      if (!mounted) return true;
      setState(() {
        _oauthPending = false;
        _statusOk = false;
        _statusMsg = errorText(context, e);
      });
      return true;
    }
  }

  void _cancelProviderOAuth() {
    _oauthPollTimer?.cancel();
    setState(() {
      _oauthPending = false;
      _statusMsg = null;
    });
  }

  bool _hasSavedSecret(Map<String, dynamic> savedSecrets) =>
      savedSecrets.values.any((v) => v == true);

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final providers = ((_data?['providers'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .where((p) => !(isMacAppStoreBuild && p['id'] == 'local-vm'))
        .toList();
    final savedSecrets = (_data?['savedSecrets'] as Map?)?.cast<String, dynamic>() ?? const {};
    final oauthProviders = ((_data?['oauthProviders'] as List?) ?? const []).map((e) => e.toString()).toSet();
    final oauthMeta = (_data?['oauth'] as Map?)?.cast<String, dynamic>();
    final activeProvider = (_data?['provider'] as String?) ?? 'default';
    final defaultProvider = (_data?['defaultProvider'] as String?) ?? 'docker';
    final byoEnabled = (_data?['byoEnabled'] as bool?) ?? true;
    final selectedDesc = providers.where((p) => p['id'] == _selected).firstOrNull;
    final selectedName = selectedDesc?['displayName']?.toString() ?? _selected;
    final isOAuthProvider = selectedDesc != null && oauthProviders.contains(_selected);
    final oauthConnected =
        isOAuthProvider && activeProvider == _selected && oauthMeta?['connected'] == true;
    final manualConnected =
        isOAuthProvider && activeProvider == _selected && !oauthConnected && _hasSavedSecret(savedSecrets);
    final showFields = !isOAuthProvider || _showManualApiKey || manualConnected;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settingsSandboxProviderTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_error!),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _load, child: Text(context.l10n.reachabilityRetry)),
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
                      Text(
                        context.l10n.sandboxByoTitle,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        byoEnabled
                            ? context.l10n.sandboxByoHelp
                            : context.l10n.sandboxByoDisabled,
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
                          decoration: InputDecoration(
                            labelText: context.l10n.sandboxRunOn,
                            border: OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: 'default',
                              child: Text(context.l10n.sandboxDefaultProvider(defaultProvider)),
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
                                  if (v == null || v == _selected) return;
                                  final saved = (_data?['values'] as Map?)?.cast<String, dynamic>() ?? const {};
                                  _resetControllers(v == activeProvider ? saved : const {});
                                  setState(() {
                                    _selected = v;
                                    _showManualApiKey = false;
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
                          if (isOAuthProvider) ...[
                            _ProviderOAuthCard(
                              providerName: selectedName,
                              connected: oauthConnected,
                              pending: _oauthPending,
                              busy: _busy,
                              account: oauthMeta?['account']?.toString(),
                              projectName: oauthMeta?['projectName']?.toString(),
                              error: oauthMeta?['error']?.toString(),
                              missingScopes: ((oauthMeta?['missingScopes'] as List?) ?? const [])
                                  .map((e) => e.toString())
                                  .toList(),
                              onSignIn: () => _startProviderOAuth(_selected, selectedName),
                              onCancel: _cancelProviderOAuth,
                              onVerify: oauthConnected ? () => _verify(selectedDesc) : null,
                              onDisconnect: oauthConnected
                                  ? () {
                                      setState(() => _selected = 'default');
                                      _save(null);
                                    }
                                  : null,
                            ),
                            const SizedBox(height: 12),
                            TextButton.icon(
                              onPressed: _busy || _oauthPending
                                  ? null
                                  : () => setState(() => _showManualApiKey = !showFields),
                              icon: Icon(
                                showFields ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                                size: 16,
                              ),
                              label: Text(
                                showFields
                                    ? context.l10n.sandboxHideManualKey
                                    : context.l10n.sandboxConnectWithKey(selectedName),
                              ),
                            ),
                            if (showFields) const SizedBox(height: 8),
                          ],
                          if (showFields)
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
                        if (!isOAuthProvider || showFields) ...[
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              if (selectedDesc != null) ...[
                                OutlinedButton.icon(
                                  onPressed: _busy ||
                                          _oauthPending ||
                                          !_hasRequiredFields(
                                            selectedDesc,
                                            activeProvider: activeProvider,
                                            savedSecrets: savedSecrets,
                                          )
                                      ? null
                                      : () => _verify(selectedDesc),
                                  icon: const Icon(LucideIcons.plugZap, size: 16),
                                  label: Text(context.l10n.sandboxTestConnection),
                                ),
                                const SizedBox(width: 12),
                              ],
                              FilledButton(
                                onPressed: _busy ||
                                        _oauthPending ||
                                        (selectedDesc != null &&
                                            !_hasRequiredFields(
                                              selectedDesc,
                                              activeProvider: activeProvider,
                                              savedSecrets: savedSecrets,
                                            ))
                                    ? null
                                    : () => _save(selectedDesc),
                                child: _busy
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    : Text(context.l10n.save),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }

  bool _hasRequiredFields(
    Map<String, dynamic> desc, {
    required String activeProvider,
    required Map<String, dynamic> savedSecrets,
  }) {
    for (final raw in (desc['fields'] as List? ?? const [])) {
      final field = raw as Map<String, dynamic>;
      if (field['required'] != true) continue;
      final key = field['key'] as String;
      final isSavedSecret = activeProvider == _selected && savedSecrets[key] == true;
      if (_ctrl(key).text.trim().isEmpty && !isSavedSecret) return false;
    }
    return true;
  }

  Widget _buildField(Map<String, dynamic> field, {required bool isSavedSecret}) {
    final key = field['key'] as String;
    final label = field['label'] as String;
    final isSecret = field['kind'] == 'secret';
    final isUrl = key.toLowerCase().contains('url') ||
        key.toLowerCase().contains('endpoint') ||
        key.toLowerCase().contains('host');
    final required = field['required'] == true;
    final placeholder = field['placeholder']?.toString();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: _ctrl(key),
        obscureText: isSecret,
        keyboardType: isUrl ? TextInputType.url : TextInputType.text,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.next,
        enabled: !_busy,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          hintText: isSavedSecret ? context.l10n.sandboxSavedKeep : placeholder,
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
  bool _oauthPending = false;
  bool _showManualApiKey = false;
  Timer? _oauthPollTimer;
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
    _oauthPollTimer?.cancel();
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

  void _resetControllers(Map<String, dynamic> values) {
    for (final c in _controllers.values) {
      c.dispose();
    }
    _controllers.clear();
    for (final entry in values.entries) {
      _controllers[entry.key] = TextEditingController(text: entry.value?.toString() ?? '');
    }
  }

  void _apply(Map<String, dynamic> res) {
    final values = (res['values'] as Map?)?.cast<String, dynamic>() ?? {};
    _resetControllers(values);
    setState(() {
      _data = res;
      _selected = (res['provider'] as String?) ?? 'default';
      _ownEnabled = (res['ownProvidersEnabled'] as bool?) ?? true;
      _loading = false;
    });
  }

  TextEditingController _ctrl(String key) =>
      _controllers.putIfAbsent(key, () => TextEditingController());

  bool _hasRequiredFields(
    Map<String, dynamic> desc, {
    required String active,
    required Map<String, dynamic> savedSecrets,
  }) {
    for (final raw in (desc['fields'] as List? ?? const [])) {
      final field = raw as Map<String, dynamic>;
      if (field['required'] != true) continue;
      final key = field['key'] as String;
      final isSavedSecret = active == _selected && savedSecrets[key] == true;
      if (_ctrl(key).text.trim().isEmpty && !isSavedSecret) return false;
    }
    return true;
  }

  Map<String, String> _collect(Map<String, dynamic> desc) {
    final out = <String, String>{};
    for (final raw in (desc['fields'] as List? ?? const [])) {
      final k = (raw as Map<String, dynamic>)['key'] as String;
      out[k] = _ctrl(k).text.trim();
    }
    return out;
  }

  Future<void> _verify(Map<String, dynamic> desc) async {
    setState(() {
      _busy = true;
      _statusMsg = null;
    });
    try {
      final res = await ref.read(backendProvider).verifyAdminSandboxProvider(_selected, _collect(desc));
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
        _statusMsg = errorText(context, e);
      });
    }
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
        _statusMsg = errorText(context, e);
      });
    }
  }

  Future<void> _startProviderOAuth(String providerId, String displayName) async {
    _oauthPollTimer?.cancel();
    setState(() {
      _oauthPending = true;
      _statusMsg = null;
    });
    try {
      final apiUrl = providerId == 'boat' ? _ctrl('apiUrl').text.trim() : '';
      final started = await ref.read(backendProvider).startAdminSandboxProviderOAuth(
        providerId,
        apiUrl: apiUrl.isEmpty ? null : apiUrl,
        returnToApp: signInSheetAvailable,
      );
      if (!mounted) return;
      final flowId = started['flow_id']?.toString();
      final url = started['url']?.toString();
      if (flowId == null || url == null) {
        throw StateError('Invalid $displayName sign-in response');
      }
      final sheet = await openSignIn(url);
      if (!mounted) return;
      if (sheet == SignInSheetResult.closed) {
        setState(() {
          _oauthPending = false;
          _statusOk = false;
          _statusMsg = '$displayName sign-in was cancelled.';
        });
        return;
      }
      if (sheet == SignInSheetResult.finished || sheet == SignInSheetResult.failed) {
        await _checkProviderOAuthStatus(providerId, displayName, flowId);
        return;
      }
      var attempts = 0;
      _oauthPollTimer = Timer.periodic(const Duration(seconds: 2), (t) async {
        attempts++;
        if (!mounted || !_oauthPending || attempts > 150) {
          t.cancel();
          if (mounted && _oauthPending) {
            setState(() {
              _oauthPending = false;
              _statusOk = false;
              _statusMsg = '$displayName sign-in timed out. Try again.';
            });
          }
          return;
        }
        final done = await _checkProviderOAuthStatus(providerId, displayName, flowId);
        if (done) t.cancel();
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _oauthPending = false;
        _statusOk = false;
        _statusMsg = errorText(context, e);
      });
    }
  }

  Future<bool> _checkProviderOAuthStatus(
    String providerId,
    String displayName,
    String flowId,
  ) async {
    try {
      final st = await ref.read(backendProvider).adminSandboxProviderOAuthStatus(providerId, flowId);
      if (!mounted) return true;
      final status = st['status']?.toString();
      if (status == 'completed') {
        final view = (st['provider_view'] as Map?)?.cast<String, dynamic>();
        if (view != null) _apply(view);
        final missing = ((st['missing_scopes'] as List?) ?? const []).map((e) => e.toString()).toList();
        setState(() {
          _oauthPending = false;
          _showManualApiKey = false;
          _statusOk = missing.isEmpty;
          _statusMsg = missing.isEmpty
              ? 'Connected deployment default to $displayName.'
              : 'Connected to $displayName, but missing permissions: ${missing.join(', ')}.';
        });
        return true;
      }
      if (status == 'error') {
        setState(() {
          _oauthPending = false;
          _statusOk = false;
          _statusMsg = st['error']?.toString() ?? '$displayName sign-in failed.';
        });
        return true;
      }
      return false;
    } catch (e) {
      if (!mounted) return true;
      setState(() {
        _oauthPending = false;
        _statusOk = false;
        _statusMsg = errorText(context, e);
      });
      return true;
    }
  }

  void _cancelProviderOAuth() {
    _oauthPollTimer?.cancel();
    setState(() {
      _oauthPending = false;
      _statusMsg = null;
    });
  }

  bool _hasSavedSecret(Map<String, dynamic> savedSecrets) =>
      savedSecrets.values.any((v) => v == true);

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const AppCard(child: LinearProgressIndicator());
    }
    final providers = ((_data?['providers'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .where((p) => !(isMacAppStoreBuild && p['id'] == 'local-vm'))
        .toList();
    final savedSecrets = (_data?['savedSecrets'] as Map?)?.cast<String, dynamic>() ?? const {};
    final oauthProviders = ((_data?['oauthProviders'] as List?) ?? const []).map((e) => e.toString()).toSet();
    final oauthMeta = (_data?['oauth'] as Map?)?.cast<String, dynamic>();
    final active = (_data?['provider'] as String?) ?? 'default';
    final selectedDesc = providers.where((p) => p['id'] == _selected).firstOrNull;
    final selectedName = selectedDesc?['displayName']?.toString() ?? _selected;
    final isOAuthProvider = selectedDesc != null && oauthProviders.contains(_selected);
    final oauthConnected =
        isOAuthProvider && active == _selected && oauthMeta?['connected'] == true;
    final manualConnected =
        isOAuthProvider && active == _selected && !oauthConnected && _hasSavedSecret(savedSecrets);
    final showFields = !isOAuthProvider || _showManualApiKey || manualConnected;
    final canSubmit =
        selectedDesc == null || _hasRequiredFields(selectedDesc, active: active, savedSecrets: savedSecrets);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.sandboxAdminTitle,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.l10n.sandboxAdminAllowOwn),
            value: _ownEnabled,
            onChanged: _busy ? null : (v) => setState(() => _ownEnabled = v),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            key: ValueKey(_selected),
            initialValue: _selected,
            decoration: InputDecoration(
              labelText: context.l10n.sandboxAdminDefaultProvider,
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(value: 'default', child: Text(context.l10n.sandboxAdminDefaultDocker)),
              for (final p in providers)
                DropdownMenuItem(
                  value: p['id'] as String,
                  child: Text(p['displayName'] as String),
                ),
            ],
            onChanged: _busy || _oauthPending
                ? null
                : (v) {
                    if (v == null || v == _selected) return;
                    final saved = (_data?['values'] as Map?)?.cast<String, dynamic>() ?? const {};
                    _resetControllers(v == active ? saved : const {});
                    setState(() {
                      _selected = v;
                      _showManualApiKey = false;
                      _statusMsg = null;
                    });
                  },
          ),
          if (selectedDesc != null) ...[
            const SizedBox(height: 12),
            if (isOAuthProvider) ...[
              _ProviderOAuthCard(
                providerName: selectedName,
                connected: oauthConnected,
                pending: _oauthPending,
                busy: _busy,
                account: oauthMeta?['account']?.toString(),
                projectName: oauthMeta?['projectName']?.toString(),
                error: oauthMeta?['error']?.toString(),
                missingScopes: ((oauthMeta?['missingScopes'] as List?) ?? const [])
                    .map((e) => e.toString())
                    .toList(),
                onSignIn: () => _startProviderOAuth(_selected, selectedName),
                onCancel: _cancelProviderOAuth,
                onVerify: oauthConnected ? () => _verify(selectedDesc) : null,
                onDisconnect: oauthConnected
                    ? () {
                        setState(() => _selected = 'default');
                        _save(null);
                      }
                    : null,
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: _busy || _oauthPending
                    ? null
                    : () => setState(() => _showManualApiKey = !showFields),
                icon: Icon(
                  showFields ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                  size: 16,
                ),
                label: Text(
                  showFields
                      ? context.l10n.sandboxHideManualKey
                      : context.l10n.sandboxConnectWithKey(selectedName),
                ),
              ),
              if (showFields) const SizedBox(height: 8),
            ],
            if (showFields)
              for (final raw in (selectedDesc['fields'] as List? ?? const [])) ...[
                Builder(
                  builder: (context) {
                    final field = raw as Map<String, dynamic>;
                    final key = field['key'] as String;
                    final lowerKey = key.toLowerCase();
                    final isUrl = lowerKey.contains('url') ||
                        lowerKey.contains('endpoint') ||
                        lowerKey.contains('host');
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TextField(
                        controller: _ctrl(key),
                        obscureText: field['kind'] == 'secret',
                        keyboardType: isUrl ? TextInputType.url : TextInputType.text,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        enabled: !_busy && !_oauthPending,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: field['required'] == true ? '${field['label']} *' : field['label'] as String,
                          hintText: active == _selected && savedSecrets[key] == true
                              ? context.l10n.sandboxSavedKeep
                              : field['placeholder']?.toString(),
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    );
                  },
                ),
              ],
          ],
          if (_statusMsg != null) ...[
            const SizedBox(height: 8),
            Text(
              _statusMsg!,
              style: TextStyle(color: _statusOk ? Colors.green.shade700 : Colors.red.shade700),
            ),
          ],
          if (!isOAuthProvider || showFields) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                if (selectedDesc != null)
                  OutlinedButton.icon(
                    onPressed: _busy || _oauthPending || !canSubmit ? null : () => _verify(selectedDesc),
                    icon: const Icon(LucideIcons.plugZap, size: 16),
                    label: Text(context.l10n.sandboxTestConnection),
                  ),
                FilledButton(
                  onPressed: _busy || _oauthPending || !canSubmit ? null : () => _save(selectedDesc),
                  child: Text(context.l10n.sandboxAdminSave),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ProviderOAuthCard extends StatelessWidget {
  const _ProviderOAuthCard({
    required this.providerName,
    required this.connected,
    required this.pending,
    required this.busy,
    required this.missingScopes,
    required this.onSignIn,
    required this.onCancel,
    this.account,
    this.projectName,
    this.error,
    this.onVerify,
    this.onDisconnect,
  });

  final String providerName;
  final bool connected;
  final bool pending;
  final bool busy;
  final String? account;
  final String? projectName;
  final String? error;
  final List<String> missingScopes;
  final VoidCallback onSignIn;
  final VoidCallback onCancel;
  final VoidCallback? onVerify;
  final VoidCallback? onDisconnect;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final needsReauth = error == 'reauth_required';
    final detailParts = [
      if (account != null && account!.isNotEmpty) account!,
      if (projectName != null && projectName!.isNotEmpty) projectName!,
    ];
    final connectedTitle = detailParts.isNotEmpty
        ? 'Connected to $providerName (${detailParts.join(' · ')})'
        : 'Connected to $providerName';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: needsReauth
              ? cs.error.withValues(alpha: 0.5)
              : connected
                  ? Colors.green.withValues(alpha: 0.45)
                  : cs.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                needsReauth
                    ? LucideIcons.triangleAlert
                    : connected
                        ? LucideIcons.circleCheck
                        : LucideIcons.logInDir,
                size: 18,
                color: needsReauth
                    ? cs.error
                    : connected
                        ? Colors.green.shade700
                        : cs.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  connected ? connectedTitle : context.l10n.sandboxSignInWith(providerName),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            needsReauth
                ? context.l10n.sandboxReauthHelp(providerName)
                : connected
                    ? context.l10n.sandboxConnectedHelp(providerName)
                    : context.l10n.sandboxConnectHelp(providerName),
            style: TextStyle(fontSize: 13, color: needsReauth ? cs.error : cs.onSurfaceVariant),
          ),
          if (missingScopes.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              context.l10n.sandboxMissingScopes(missingScopes.join(', ')),
              style: TextStyle(fontSize: 12, color: cs.error, fontWeight: FontWeight.w500),
            ),
          ],
          const SizedBox(height: 12),
          if (pending)
            Row(
              children: [
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(context.l10n.sandboxWaitingSignIn(providerName))),
                TextButton(onPressed: onCancel, child: Text(context.l10n.cancel)),
              ],
            )
          else
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: busy ? null : onSignIn,
                  icon: const Icon(LucideIcons.logInDir, size: 16),
                  label: Text(connected ? context.l10n.sandboxReconnectWith(providerName) : context.l10n.sandboxSignInWith(providerName)),
                ),
                if (connected && onVerify != null)
                  OutlinedButton.icon(
                    onPressed: busy ? null : onVerify,
                    icon: const Icon(LucideIcons.plugZap, size: 16),
                    label: Text(context.l10n.sandboxTestConnection),
                  ),
                if (connected && onDisconnect != null)
                  OutlinedButton(
                    onPressed: busy ? null : onDisconnect,
                    child: Text(context.l10n.disconnect),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
