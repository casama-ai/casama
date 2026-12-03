import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/backend.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';
import '../../../ui/form_sheet.dart';
import '../admin_json_editor.dart';

/// Admin → Pricing → Domain sales: splits TLD allowlist and monthly registration caps out of the
/// Cost tables JSON blob into a dedicated native form.
class DomainSalesTile extends StatelessWidget {
  const DomainSalesTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedTile(
      key: const Key('adminDomainSales'),
      icon: LucideIcons.globe,
      title: l10n.adminDomainSales,
      subtitle: l10n.adminDomainSalesHelp,
      onTap: () => adminOpenJsonSheet(
        context,
        builder: (_) => const _DomainSalesSheet(),
      ),
    );
  }
}

class _DomainSalesSheet extends ConsumerStatefulWidget {
  const _DomainSalesSheet();

  @override
  ConsumerState<_DomainSalesSheet> createState() => _DomainSalesSheetState();
}

class _DomainSalesSheetState extends ConsumerState<_DomainSalesSheet> {
  static final _tldPattern = RegExp(r'^[a-z0-9]{2,24}(\.[a-z]{2,12})?$');

  final _tldInput = TextEditingController();
  final _firstMonth = TextEditingController();
  final _perMonth = TextEditingController();

  List<String>? _tlds; // null = server default
  List<String> _defaultTlds = const [];
  var _loaded = false;
  var _busy = false;
  var _usedReset = false;
  String? _tldError;
  String? _firstMonthError;
  String? _perMonthError;

  @override
  void initState() {
    super.initState();
    trackAdminSettingOpened('domain_sales', AdminSettingMode.form);
    _load();
  }

  @override
  void dispose() {
    _tldInput.dispose();
    _firstMonth.dispose();
    _perMonth.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final setting = await runGuarded(
      context,
      () => ref.read(backendProvider).adminJsonSetting(AdminJsonSettingKind.priceTables),
    );
    if (!mounted) return;
    setState(() {
      _loaded = true;
      if (setting != null) {
        final rawTlds = setting.saved['domain_tlds'];
        _tlds = rawTlds is List ? [for (final t in rawTlds) if (t is String) t] : null;
        final builtInTlds = setting.builtIn['domain_tlds'];
        _defaultTlds = builtInTlds is List
            ? [for (final t in builtInTlds) if (t is String) t]
            : const [];
        final first = setting.saved['domain_cap_first_month'];
        final per = setting.saved['domain_cap_per_month'];
        _firstMonth.text = first is num ? first.toInt().toString() : '';
        _perMonth.text = per is num ? per.toInt().toString() : '';
      }
    });
  }

  void _addTld(BuildContext context) {
    final clean = _tldInput.text.trim().toLowerCase().replaceFirst(RegExp(r'^\.'), '');
    if (!_tldPattern.hasMatch(clean)) {
      setState(() => _tldError = context.l10n.adminDomainBadTld);
      return;
    }
    final next = List<String>.from(_tlds ?? _defaultTlds);
    if (!next.contains(clean)) next.add(clean);
    _tldInput.clear();
    setState(() {
      _tlds = next;
      _tldError = null;
    });
  }

  void _removeTld(String tld) {
    final next = List<String>.from(_tlds ?? _defaultTlds)..remove(tld);
    setState(() {
      _tlds = next.isEmpty ? null : next;
      if (_tlds == null) _usedReset = true;
    });
  }

  bool get _valid => _firstMonthError == null && _perMonthError == null;

  void _validateCaps(BuildContext context) {
    final l10n = context.l10n;
    String? check(String text) {
      final t = text.trim();
      if (t.isEmpty) return null;
      final n = int.tryParse(t);
      if (n == null || n < 0 || n > 1000) return l10n.adminWholeNumberRange(0, 1000);
      return null;
    }

    setState(() {
      _firstMonthError = check(_firstMonth.text);
      _perMonthError = check(_perMonth.text);
    });
  }

  Future<void> _save() async {
    _validateCaps(context);
    if (!_valid) {
      trackAdminSettingSaveFailed('domain_sales', AdminSettingMode.form, 'validation');
      return;
    }
    setState(() => _busy = true);
    final payload = <String, dynamic>{
      'domain_tlds': _tlds,
      if (_firstMonth.text.trim().isNotEmpty)
        'domain_cap_first_month': int.parse(_firstMonth.text.trim()),
      if (_perMonth.text.trim().isNotEmpty)
        'domain_cap_per_month': int.parse(_perMonth.text.trim()),
    };
    final saved = await runGuarded(
      context,
      () => ref.read(backendProvider).saveAdminJsonSetting(
        AdminJsonSettingKind.priceTables,
        payload,
      ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) {
      trackAdminSettingSaveFailed('domain_sales', AdminSettingMode.form, 'server_error');
      return;
    }
    trackAdminSettingSaved('domain_sales', AdminSettingMode.form, usedReset: _usedReset);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final shownTlds = _tlds ?? _defaultTlds;
    return FormSheet(
      icon: LucideIcons.globe,
      title: l10n.adminDomainSales,
      subtitle: l10n.adminDomainSalesHelp,
      submitLabel: l10n.save,
      submitKey: const Key('adminDomainSalesSave'),
      busy: _busy,
      onSubmit: !_loaded || _busy || !_valid ? null : _save,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.adminDomainTlds,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            if (_tlds != null)
              TextButton.icon(
                key: const Key('adminDomainTldsReset'),
                onPressed: _loaded
                    ? () => setState(() {
                        _tlds = null;
                        _usedReset = true;
                      })
                    : null,
                icon: const Icon(LucideIcons.rotateCcw, size: 15),
                label: Text(l10n.adminResetDefaults),
              ),
          ],
        ),
        Text(
          l10n.adminDomainTldsHelp,
          style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpace.sm),
        if (shownTlds.isNotEmpty)
          Wrap(
            spacing: AppSpace.xs,
            runSpacing: AppSpace.xxs,
            children: [
              for (final tld in shownTlds)
                InputChip(
                  key: Key('domainTldChip-$tld'),
                  label: Text('.$tld'),
                  onDeleted: _loaded ? () => _removeTld(tld) : null,
                ),
            ],
          ),
        const SizedBox(height: AppSpace.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                key: const Key('adminDomainTldInput'),
                controller: _tldInput,
                enabled: _loaded,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  hintText: l10n.adminDomainAddTldHint,
                  errorText: _tldError,
                  isDense: true,
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                ),
                onChanged: (_) {
                  if (_tldError != null) setState(() => _tldError = null);
                },
                onSubmitted: (_) => _addTld(context),
              ),
            ),
            const SizedBox(width: AppSpace.xs),
            FilledButton.tonalIcon(
              key: const Key('adminDomainTldAdd'),
              onPressed: _loaded ? () => _addTld(context) : null,
              icon: const Icon(LucideIcons.plus, size: 16),
              label: Text(l10n.add),
            ),
          ],
        ),
        const SizedBox(height: AppSpace.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextField(
                key: const Key('adminDomainCapFirstMonth'),
                controller: _firstMonth,
                enabled: _loaded,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.adminDomainCapFirstMonth,
                  errorText: _firstMonthError,
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                ),
                onChanged: (_) => _validateCaps(context),
              ),
            ),
            const SizedBox(width: AppSpace.md),
            Expanded(
              child: TextField(
                key: const Key('adminDomainCapPerMonth'),
                controller: _perMonth,
                enabled: _loaded,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.adminDomainCapPerMonth,
                  errorText: _perMonthError,
                  filled: true,
                  fillColor: scheme.surfaceContainerLow,
                ),
                onChanged: (_) => _validateCaps(context),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
