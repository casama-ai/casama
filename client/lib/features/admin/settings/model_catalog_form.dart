import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../admin_json_editor.dart';

/// Native form for Admin → Services → Advanced → Model catalog (D-373).
/// Covers default/small/test models per provider, featured models, image prices, and custom
/// model price rules, while the parent sheet keeps Raw JSON one tap away for bulk edits.
class ModelCatalogForm extends StatefulWidget {
  const ModelCatalogForm({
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

  @override
  State<ModelCatalogForm> createState() => _ModelCatalogFormState();
}

class _ModelCatalogFormState extends State<ModelCatalogForm> {
  static final _providerRe = RegExp(r'^[a-z][a-z0-9_]{0,39}$');
  final _controllers = <String, TextEditingController>{};
  final _extraProviders = <String>{};
  final _newProvider = TextEditingController();
  final _newImgId = TextEditingController();
  final _newImgPrice = TextEditingController();
  String? _providerError;
  String? _imgError;

  List<Map<String, dynamic>> _featuredFor(String provider) {
    final raw = _mapOf(widget.value['featured_models'])[provider];
    if (raw is! List) return const [];
    return [for (final item in raw) if (item is Map) item.cast<String, dynamic>()];
  }

  Future<void> _addFeaturedModel(String provider) async {
    final l10n = context.l10n;
    final idCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    String? err;
    final item = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text('${l10n.adminCatalogAddFeatured} ($provider)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                key: const Key('catalogFeaturedId'),
                controller: idCtrl,
                autofocus: true,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Model ID'),
              ),
              const SizedBox(height: AppSpace.sm),
              TextField(
                key: const Key('catalogFeaturedName'),
                controller: nameCtrl,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(labelText: 'Display name (optional)'),
              ),
              if (err != null) ...[
                const SizedBox(height: AppSpace.xs),
                Text(err!, style: ctx.textTheme.bodySmall?.copyWith(color: ctx.colorScheme.error)),
              ],
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            FilledButton(
              key: const Key('catalogFeaturedSave'),
              onPressed: () {
                final id = idCtrl.text.trim();
                if (id.isEmpty || id.contains(RegExp(r'\s'))) {
                  setLocal(() => err = 'Enter a valid model ID.');
                  return;
                }
                final name = nameCtrl.text.trim();
                Navigator.pop(ctx, {'id': id, 'name': name.isEmpty ? id : name});
              },
              child: Text(l10n.add),
            ),
          ],
        ),
      ),
    );
    idCtrl.dispose();
    nameCtrl.dispose();
    if (item == null || !mounted) return;
    final next = deepCopyJsonMap(widget.value);
    final featured = next['featured_models'] is Map
        ? Map<String, dynamic>.from(next['featured_models'] as Map)
        : <String, dynamic>{};
    final list = List<Map<String, dynamic>>.from(_featuredFor(provider));
    if (!list.any((m) => m['id'] == item['id'])) {
      list.add(item);
      featured[provider] = list;
      next['featured_models'] = featured;
      widget.onChanged(next);
    }
  }

  void _removeFeaturedModel(String provider, String id) {
    final next = deepCopyJsonMap(widget.value);
    final featured = next['featured_models'] is Map
        ? Map<String, dynamic>.from(next['featured_models'] as Map)
        : <String, dynamic>{};
    final list = List<Map<String, dynamic>>.from(_featuredFor(provider))
      ..removeWhere((m) => m['id'] == id);
    if (list.isEmpty) {
      featured.remove(provider);
    } else {
      featured[provider] = list;
    }
    if (featured.isEmpty) {
      next.remove('featured_models');
    } else {
      next['featured_models'] = featured;
    }
    widget.onChanged(next);
  }

  @override
  void initState() {
    super.initState();
    _syncControllers();
  }

  @override
  void didUpdateWidget(ModelCatalogForm old) {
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
    _newImgId.dispose();
    _newImgPrice.dispose();
    super.dispose();
  }

  Map<String, dynamic> _mapOf(Object? raw) =>
      raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};

  TextEditingController _ctrl(String key, String initial) =>
      _controllers.putIfAbsent(key, () => TextEditingController(text: initial));

  List<String> _providers() {
    final ids = <String>{
      ..._extraProviders,
      for (final section in const ['default_models', 'small_models', 'test_models']) ...[
        ..._mapOf(widget.builtIn[section]).keys,
        ..._mapOf(widget.value[section]).keys,
      ],
    }.toList()..sort();
    return ids;
  }

  void _syncControllers() {
    for (final p in _providers()) {
      for (final section in const ['default_models', 'small_models', 'test_models']) {
        final v = _mapOf(widget.value[section])[p];
        _ctrl('$section.$p', v is String ? v : '').text = v is String ? v : '';
      }
    }
  }

  void _onProviderModelChanged(String section, String provider, String raw) {
    final trimmed = raw.trim();
    final next = deepCopyJsonMap(widget.value);
    final map = next[section] is Map
        ? Map<String, dynamic>.from(next[section] as Map)
        : <String, dynamic>{};
    if (trimmed.isEmpty) {
      map.remove(provider);
    } else {
      map[provider] = trimmed;
    }
    if (map.isEmpty) {
      next.remove(section);
    } else {
      next[section] = map;
    }
    widget.onChanged(next);
  }

  void _addProvider() {
    final id = _newProvider.text.trim().toLowerCase();
    if (!_providerRe.hasMatch(id)) {
      setState(() => _providerError = 'Use lowercase letters, digits and underscores.');
      return;
    }
    _newProvider.clear();
    setState(() {
      _extraProviders.add(id);
      _providerError = null;
    });
  }

  void _addImagePrice() {
    final id = _newImgId.text.trim();
    final price = double.tryParse(_newImgPrice.text.trim());
    if (id.isEmpty || id.contains(RegExp(r'\s')) || price == null || price < 0 || price > 5) {
      setState(() => _imgError = 'Enter a model ID and USD price from 0 to 5.');
      return;
    }
    final next = deepCopyJsonMap(widget.value);
    final imgs = next['image_prices'] is Map
        ? Map<String, dynamic>.from(next['image_prices'] as Map)
        : <String, dynamic>{};
    imgs[id] = price;
    next['image_prices'] = imgs;
    _newImgId.clear();
    _newImgPrice.clear();
    setState(() => _imgError = null);
    widget.onChanged(next);
  }

  void _removeImagePrice(String id) {
    final next = deepCopyJsonMap(widget.value);
    final imgs = next['image_prices'] is Map
        ? Map<String, dynamic>.from(next['image_prices'] as Map)
        : <String, dynamic>{};
    imgs.remove(id);
    if (imgs.isEmpty) {
      next.remove('image_prices');
    } else {
      next['image_prices'] = imgs;
    }
    widget.onChanged(next);
  }

  List<Map<String, dynamic>> get _priceRules {
    final raw = widget.value['models'];
    if (raw is! List) return const [];
    return [for (final item in raw) if (item is Map) item.cast<String, dynamic>()];
  }

  Future<void> _editPriceRule({int? index}) async {
    final l10n = context.l10n;
    final existing = index != null ? _priceRules[index] : null;
    var isPattern = existing?['pattern'] is String;
    final matchCtrl = TextEditingController(
      text: (existing?['id'] as String?) ?? (existing?['pattern'] as String?) ?? '',
    );
    final inCtrl = TextEditingController(
      text: existing?['input_price'] is num ? '${existing!['input_price']}' : '',
    );
    final outCtrl = TextEditingController(
      text: existing?['output_price'] is num ? '${existing!['output_price']}' : '',
    );
    var tools = existing?['tools'] == true;
    var vision = existing?['vision'] == true;
    var caching = existing?['caching'] == true;
    String? err;

    final saved = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(l10n.adminCatalogPriceRules),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('catalogRuleMatch'),
                  controller: matchCtrl,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: l10n.adminCatalogRuleIdOrPattern),
                ),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: const Text('Treat as regex pattern'),
                  value: isPattern,
                  onChanged: (v) => setLocal(() => isPattern = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        key: const Key('catalogRuleInputPrice'),
                        controller: inCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.adminCatalogInputPrice,
                          prefixText: '\$ ',
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpace.sm),
                    Expanded(
                      child: TextField(
                        key: const Key('catalogRuleOutputPrice'),
                        controller: outCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          labelText: l10n.adminCatalogOutputPrice,
                          prefixText: '\$ ',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.sm),
                Wrap(
                  spacing: AppSpace.xs,
                  children: [
                    FilterChip(
                      label: const Text('Tools'),
                      selected: tools,
                      onSelected: (v) => setLocal(() => tools = v),
                    ),
                    FilterChip(
                      label: const Text('Vision'),
                      selected: vision,
                      onSelected: (v) => setLocal(() => vision = v),
                    ),
                    FilterChip(
                      label: const Text('Caching'),
                      selected: caching,
                      onSelected: (v) => setLocal(() => caching = v),
                    ),
                  ],
                ),
                if (err != null) ...[
                  const SizedBox(height: AppSpace.sm),
                  Text(err!, style: ctx.textTheme.bodySmall?.copyWith(color: ctx.colorScheme.error)),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            FilledButton(
              key: const Key('catalogRuleSaveBtn'),
              onPressed: () {
                final match = matchCtrl.text.trim();
                final inp = double.tryParse(inCtrl.text.trim());
                final out = double.tryParse(outCtrl.text.trim());
                if (match.isEmpty ||
                    inp == null ||
                    inp < 0 ||
                    inp > 1000 ||
                    out == null ||
                    out < 0 ||
                    out > 1000) {
                  setLocal(() => err = 'Enter a model ID/pattern and prices from 0 to 1000.');
                  return;
                }
                final row = <String, dynamic>{
                  if (isPattern) 'pattern': match else 'id': match,
                  'input_price': inp,
                  'output_price': out,
                  if (tools) 'tools': true,
                  if (vision) 'vision': true,
                  if (caching) 'caching': true,
                };
                Navigator.pop(ctx, row);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    matchCtrl.dispose();
    inCtrl.dispose();
    outCtrl.dispose();
    if (saved == null || !mounted) return;
    final next = deepCopyJsonMap(widget.value);
    final list = List<Map<String, dynamic>>.from(_priceRules);
    if (index == null) {
      list.add(saved);
    } else {
      list[index] = saved;
    }
    next['models'] = list;
    widget.onChanged(next);
  }

  void _deletePriceRule(int index) {
    final next = deepCopyJsonMap(widget.value);
    final list = List<Map<String, dynamic>>.from(_priceRules)..removeAt(index);
    if (list.isEmpty) {
      next.remove('models');
    } else {
      next['models'] = list;
    }
    widget.onChanged(next);
  }

  Widget _card(BuildContext context, {required List<Widget> children}) {
    final scheme = context.colorScheme;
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
            children: children,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final providers = _providers();
    final imagePrices = _mapOf(widget.value['image_prices']);
    final rules = _priceRules;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Default / Small / Test models per provider
        _card(
          context,
          children: [
            Text(
              l10n.adminCatalogProviderModels,
              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpace.sm),
            for (final p in providers) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpace.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      p,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpace.xxs),
                    for (final (section, label) in [
                      ('default_models', l10n.adminCatalogDefaultModel),
                      ('small_models', l10n.adminCatalogSmallModel),
                      ('test_models', l10n.adminCatalogTestModel),
                    ]) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpace.xs),
                        child: TextField(
                          key: Key('catalog-$section-$p'),
                          controller: _ctrl('$section.$p', ''),
                          enabled: widget.enabled,
                          autocorrect: false,
                          enableSuggestions: false,
                          textInputAction: TextInputAction.next,
                          style: adminMonoStyle(context),
                          decoration: InputDecoration(
                            labelText: label,
                            hintText: _mapOf(widget.builtIn[section])[p] is String
                                ? l10n.adminDefaultHint('${_mapOf(widget.builtIn[section])[p]}')
                                : null,
                            isDense: true,
                            filled: true,
                            fillColor: scheme.surface,
                          ),
                          onChanged: (v) => _onProviderModelChanged(section, p, v),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('catalogAddProviderInput'),
                    controller: _newProvider,
                    enabled: widget.enabled,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: l10n.adminCatalogProviderIdHint,
                      errorText: _providerError,
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                    onChanged: (_) {
                      if (_providerError != null) setState(() => _providerError = null);
                    },
                    onSubmitted: (_) => _addProvider(),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                FilledButton.tonalIcon(
                  key: const Key('catalogAddProviderBtn'),
                  onPressed: widget.enabled ? _addProvider : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: Text(l10n.adminCatalogAddProvider),
                ),
              ],
            ),
          ],
        ),

        // 2. Featured models per provider
        if (providers.isNotEmpty)
          _card(
            context,
            children: [
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(
                  l10n.adminCatalogFeatured,
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                children: [
                  for (final p in providers) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpace.sm),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  p,
                                  style: context.textTheme.labelMedium?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                key: Key('catalogAddFeatured-$p'),
                                onPressed: widget.enabled ? () => _addFeaturedModel(p) : null,
                                icon: const Icon(LucideIcons.plus, size: 15),
                                label: Text(l10n.add),
                              ),
                            ],
                          ),
                          for (final m in _featuredFor(p))
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              title: Text('${m['name'] ?? m['id']}'),
                              subtitle: Text('${m['id']}', style: adminMonoStyle(context)),
                              trailing: IconButton(
                                icon: const Icon(LucideIcons.trash2, size: 16),
                                onPressed: widget.enabled
                                    ? () => _removeFeaturedModel(p, '${m['id']}')
                                    : null,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),

        // 3. Custom model price rules
        _card(
          context,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.adminCatalogPriceRules,
                    style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                FilledButton.tonalIcon(
                  key: const Key('catalogAddPriceRuleBtn'),
                  onPressed: widget.enabled ? () => _editPriceRule() : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: Text(l10n.add),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.xs),
            if (rules.isEmpty)
              Text(
                l10n.adminCatalogNoPriceRules,
                style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              )
            else
              for (var i = 0; i < rules.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    '${rules[i]['id'] ?? rules[i]['pattern'] ?? ''}',
                    style: adminMonoStyle(context),
                  ),
                  subtitle: Text(
                    'In \$${rules[i]['input_price']} · Out \$${rules[i]['output_price']} / 1M',
                  ),
                  onTap: widget.enabled ? () => _editPriceRule(index: i) : null,
                  trailing: IconButton(
                    icon: const Icon(LucideIcons.trash2, size: 16),
                    onPressed: widget.enabled ? () => _deletePriceRule(i) : null,
                  ),
                ),
          ],
        ),

        // 3. Image prices
        _card(
          context,
          children: [
            Text(
              l10n.adminCatalogImagePrices,
              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpace.xs),
            for (final entry in imagePrices.entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(entry.key, style: adminMonoStyle(context)),
                subtitle: Text('\$${entry.value} / image'),
                trailing: IconButton(
                  icon: const Icon(LucideIcons.trash2, size: 16),
                  onPressed: widget.enabled ? () => _removeImagePrice(entry.key) : null,
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    key: const Key('catalogImgPriceId'),
                    controller: _newImgId,
                    enabled: widget.enabled,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: 'model/id',
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                Expanded(
                  flex: 2,
                  child: TextField(
                    key: const Key('catalogImgPriceVal'),
                    controller: _newImgPrice,
                    enabled: widget.enabled,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      prefixText: '\$ ',
                      hintText: '0.04',
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                IconButton.filledTonal(
                  key: const Key('catalogImgPriceAdd'),
                  onPressed: widget.enabled ? _addImagePrice : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                ),
              ],
            ),
            if (_imgError != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpace.xxs),
                child: Text(
                  _imgError!,
                  style: context.textTheme.bodySmall?.copyWith(color: scheme.error),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
