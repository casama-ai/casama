import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';

/// Native form for Admin → Services → Advanced → Call limits (D-426).
class CallLimitsForm extends StatefulWidget {
  const CallLimitsForm({
    super.key,
    required this.value,
    required this.builtIn,
    required this.extra,
    required this.revision,
    required this.enabled,
    required this.onChanged,
    required this.onValidChanged,
  });

  final Map<String, dynamic> value;
  final Map<String, dynamic> builtIn;
  final Map<String, dynamic> extra;
  final int revision;
  final bool enabled;
  final ValueChanged<Map<String, dynamic>> onChanged;
  final ValueChanged<bool> onValidChanged;

  static const defaultRanges = <String, (int, int)>{
    'silence_seconds': (20, 900),
    'heartbeat_seconds': (5, 60),
    'abandoned_seconds': (60, 900),
    'max_call_minutes': (5, 240),
    'warning_seconds': (15, 300),
    'ring_daily_cap': (0, 20),
    'ring_cooldown_minutes': (0, 1440),
  };

  static const defaultBuiltIn = <String, int>{
    'silence_seconds': 60,
    'heartbeat_seconds': 15,
    'abandoned_seconds': 60,
    'max_call_minutes': 60,
    'warning_seconds': 60,
    'ring_daily_cap': 3,
    'ring_cooldown_minutes': 30,
  };

  static const keys = <String>[
    'silence_seconds',
    'heartbeat_seconds',
    'abandoned_seconds',
    'max_call_minutes',
    'warning_seconds',
    'ring_daily_cap',
    'ring_cooldown_minutes',
  ];

  @override
  State<CallLimitsForm> createState() => _CallLimitsFormState();
}

class _CallLimitsFormState extends State<CallLimitsForm> {
  final _controllers = <String, TextEditingController>{};
  final _errors = <String, String?>{};

  @override
  void initState() {
    super.initState();
    for (final k in CallLimitsForm.keys) {
      _controllers[k] = TextEditingController();
    }
    _syncFromValue();
  }

  @override
  void didUpdateWidget(CallLimitsForm old) {
    super.didUpdateWidget(old);
    if (widget.revision != old.revision) {
      _syncFromValue();
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncFromValue() {
    _errors.clear();
    for (final k in CallLimitsForm.keys) {
      final raw = widget.value[k];
      _controllers[k]!.text = raw is num ? raw.toInt().toString() : '';
    }
  }

  (int, int) _rangeOf(String key) {
    final ranges = widget.extra['ranges'];
    if (ranges is Map && ranges[key] is List && (ranges[key] as List).length == 2) {
      final list = ranges[key] as List;
      final lo = list[0];
      final hi = list[1];
      if (lo is num && hi is num) return (lo.toInt(), hi.toInt());
    }
    return CallLimitsForm.defaultRanges[key] ?? (0, 10000);
  }

  int _builtInOf(String key) {
    final v = widget.builtIn[key];
    if (v is num) return v.toInt();
    return CallLimitsForm.defaultBuiltIn[key] ?? 0;
  }

  int? _inUseOf(String key) {
    final inUse = widget.extra['in_use'];
    if (inUse is Map && inUse[key] is num) return (inUse[key] as num).toInt();
    return null;
  }

  void _onFieldChanged(BuildContext context, String key, String raw) {
    final l10n = context.l10n;
    final trimmed = raw.trim();
    final next = Map<String, dynamic>.from(widget.value);
    if (trimmed.isEmpty) {
      next.remove(key);
      _errors.remove(key);
    } else {
      final parsed = int.tryParse(trimmed);
      final (lo, hi) = _rangeOf(key);
      if (parsed == null || parsed < lo || parsed > hi) {
        _errors[key] = l10n.adminWholeNumberRange(lo, hi);
      } else {
        _errors.remove(key);
        next[key] = parsed;
      }
    }
    setState(() {});
    widget.onValidChanged(_errors.isEmpty);
    if (_errors.isEmpty) widget.onChanged(next);
  }

  (String, String) _meta(BuildContext context, String key) {
    final l10n = context.l10n;
    return switch (key) {
      'silence_seconds' => (l10n.adminCallSilence, l10n.adminCallSilenceHelp),
      'heartbeat_seconds' => (l10n.adminCallHeartbeat, l10n.adminCallHeartbeatHelp),
      'abandoned_seconds' => (l10n.adminCallAbandoned, l10n.adminCallAbandonedHelp),
      'max_call_minutes' => (l10n.adminCallMaxMinutes, l10n.adminCallMaxMinutesHelp),
      'warning_seconds' => (l10n.adminCallWarning, l10n.adminCallWarningHelp),
      'ring_daily_cap' => (l10n.adminCallRingCap, l10n.adminCallRingCapHelp),
      'ring_cooldown_minutes' => (l10n.adminCallRingCooldown, l10n.adminCallRingCooldownHelp),
      _ => (key, ''),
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
        for (final key in CallLimitsForm.keys) ...[
          Builder(
            builder: (context) {
              final (label, help) = _meta(context, key);
              final (lo, hi) = _rangeOf(key);
              final def = _builtInOf(key);
              final inUse = _inUseOf(key);
              final extraNote = inUse != null && inUse != def
                  ? ' · ${l10n.adminInUseHint('$inUse')}'
                  : '';
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      key: Key('callLimit-$key'),
                      controller: _controllers[key],
                      enabled: widget.enabled,
                      keyboardType: TextInputType.number,
                      textInputAction: key == CallLimitsForm.keys.last ? TextInputAction.done : TextInputAction.next,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: label,
                        hintText: l10n.adminDefaultHint('$def'),
                        helperText: '$help (${l10n.adminRangeHint('$lo', '$hi')}$extraNote)',
                        helperMaxLines: 3,
                        errorText: _errors[key],
                        filled: true,
                        fillColor: scheme.surfaceContainerLow,
                      ),
                      onChanged: (v) => _onFieldChanged(context, key, v),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}
