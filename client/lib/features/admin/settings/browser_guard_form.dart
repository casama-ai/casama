import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';

/// Native form for Admin → Services → Advanced → Browser guard sites (D-374).
class BrowserGuardForm extends StatefulWidget {
  const BrowserGuardForm({
    super.key,
    required this.value,
    required this.builtIn,
    required this.revision,
    required this.enabled,
    required this.onChanged,
  });

  final Map<String, dynamic> value;
  final Map<String, dynamic> builtIn;
  final int revision;
  final bool enabled;
  final ValueChanged<Map<String, dynamic>> onChanged;

  static const kinds = <String>['passwords', 'banking', 'health', 'government'];

  /// Normalizes a pasted URL, wildcard (`*.bank.example`), or bare host to a lowercase host,
  /// or returns null if it isn't a valid host (matches server `checkGuardAdditions`).
  static String? normalizeHost(String raw) {
    var s = raw.trim().toLowerCase();
    if (s.isEmpty) return null;
    if (s.contains('://')) {
      final parsed = Uri.tryParse(s);
      if (parsed == null || parsed.host.isEmpty) return null;
      s = parsed.host.toLowerCase();
    } else {
      final slash = s.indexOf('/');
      if (slash != -1) s = s.substring(0, slash);
      final colon = s.indexOf(':');
      if (colon != -1) s = s.substring(0, colon);
    }
    s = s.replaceFirst(RegExp(r'^\*\.'), '').replaceFirst(RegExp(r'^\.'), '').trim();
    if (s.isEmpty || s == 'localhost' || !s.contains('.') || s.contains(RegExp(r'\s'))) {
      return null;
    }
    return s;
  }

  @override
  State<BrowserGuardForm> createState() => _BrowserGuardFormState();
}

class _BrowserGuardFormState extends State<BrowserGuardForm> {
  final _inputs = <String, TextEditingController>{};
  final _errors = <String, String?>{};

  @override
  void initState() {
    super.initState();
    for (final k in BrowserGuardForm.kinds) {
      _inputs[k] = TextEditingController();
    }
  }

  @override
  void didUpdateWidget(BrowserGuardForm old) {
    super.didUpdateWidget(old);
    if (widget.revision != old.revision) {
      _errors.clear();
    }
  }

  @override
  void dispose() {
    for (final c in _inputs.values) {
      c.dispose();
    }
    super.dispose();
  }

  List<String> _hostsOf(Map<String, dynamic> src, String kind) {
    final raw = src[kind];
    if (raw is! List) return const [];
    return [for (final item in raw) if (item is String && item.trim().isNotEmpty) item.trim()];
  }

  void _addHost(BuildContext context, String kind) {
    final ctrl = _inputs[kind]!;
    final normalized = BrowserGuardForm.normalizeHost(ctrl.text);
    if (normalized == null) {
      setState(() => _errors[kind] = context.l10n.adminGuardBadHost);
      return;
    }
    final next = Map<String, dynamic>.from(widget.value);
    final current = List<String>.from(_hostsOf(next, kind));
    if (!current.contains(normalized)) {
      current.add(normalized);
      next[kind] = current;
      widget.onChanged(next);
    }
    ctrl.clear();
    setState(() => _errors.remove(kind));
  }

  void _removeHost(String kind, String host) {
    final next = Map<String, dynamic>.from(widget.value);
    final current = List<String>.from(_hostsOf(next, kind))..remove(host);
    if (current.isEmpty) {
      next.remove(kind);
    } else {
      next[kind] = current;
    }
    widget.onChanged(next);
  }

  (IconData, String) _meta(BuildContext context, String kind) {
    final l10n = context.l10n;
    return switch (kind) {
      'passwords' => (LucideIcons.keyRound, l10n.adminGuardPasswords),
      'banking' => (LucideIcons.landmark, l10n.adminGuardBanking),
      'health' => (LucideIcons.heartPulse, l10n.adminGuardHealth),
      'government' => (LucideIcons.building2, l10n.adminGuardGovernment),
      _ => (LucideIcons.shield, kind),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final kind in BrowserGuardForm.kinds) ...[
          Builder(
            builder: (context) {
              final (icon, title) = _meta(context, kind);
              final added = _hostsOf(widget.value, kind);
              final builtIn = _hostsOf(widget.builtIn, kind);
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
                    Row(
                      children: [
                        Icon(icon, size: 18, color: scheme.primary),
                        const SizedBox(width: AppSpace.xs),
                        Expanded(
                          child: Text(
                            title,
                            style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpace.sm),
                    if (added.isEmpty)
                      Text(
                        l10n.adminGuardNoAdded,
                        style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      )
                    else
                      Wrap(
                        spacing: AppSpace.xs,
                        runSpacing: AppSpace.xxs,
                        children: [
                          for (final host in added)
                            InputChip(
                              key: Key('guardChip-$kind-$host'),
                              label: Text(host),
                              onDeleted: widget.enabled ? () => _removeHost(kind, host) : null,
                            ),
                        ],
                      ),
                    const SizedBox(height: AppSpace.sm),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextField(
                            key: Key('guardInput-$kind'),
                            controller: _inputs[kind],
                            enabled: widget.enabled,
                            autocorrect: false,
                            enableSuggestions: false,
                            keyboardType: TextInputType.url,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              hintText: l10n.adminGuardAddHostHint,
                              errorText: _errors[kind],
                              isDense: true,
                              filled: true,
                              fillColor: scheme.surface,
                            ),
                            onChanged: (_) {
                              if (_errors[kind] != null) setState(() => _errors.remove(kind));
                            },
                            onSubmitted: (_) => _addHost(context, kind),
                          ),
                        ),
                        const SizedBox(width: AppSpace.xs),
                        FilledButton.tonalIcon(
                          key: Key('guardAdd-$kind'),
                          onPressed: widget.enabled ? () => _addHost(context, kind) : null,
                          icon: const Icon(LucideIcons.plus, size: 16),
                          label: Text(l10n.add),
                        ),
                      ],
                    ),
                    if (builtIn.isNotEmpty) ...[
                      const SizedBox(height: AppSpace.xs),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        dense: true,
                        title: Text(
                          l10n.adminGuardBuiltInCount(builtIn.length),
                          style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: AppSpace.xs),
                              child: Wrap(
                                spacing: AppSpace.xxs,
                                runSpacing: AppSpace.xxs,
                                children: [
                                  for (final h in builtIn)
                                    Chip(
                                      label: Text(h, style: context.textTheme.labelSmall),
                                      visualDensity: VisualDensity.compact,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
            },
          ),
        ],
      ],
    );
  }
}
