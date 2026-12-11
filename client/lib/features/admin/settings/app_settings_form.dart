import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../admin_json_editor.dart';

/// Native form for Admin → Services → App settings (D-241, D-372, D-417).
class AppSettingsForm extends StatefulWidget {
  const AppSettingsForm({
    super.key,
    required this.value,
    required this.revision,
    required this.enabled,
    required this.onChanged,
    required this.onValidChanged,
    this.newestBuilds = const {},
  });

  final Map<String, dynamic> value;
  final int revision;
  final bool enabled;
  final ValueChanged<Map<String, dynamic>> onChanged;
  final ValueChanged<bool> onValidChanged;

  /// The newest build seen from each platform in the last day (Admin → Builds in use): a minimum
  /// above it would leave people with nothing to update to (docs/UPDATE-PROMPTS-PLAN.md D13).
  final Map<String, int> newestBuilds;

  static const versionPlatforms = <String>[
    'ios',
    'android',
    'macos',
    'windows',
    'linux',
    'web',
    'chrome',
  ];

  static const appPlatforms = <String>['ios', 'android', 'macos', 'windows', 'linux', 'web'];

  static const crashReporterPlatforms = <String>[
    'ios',
    'android',
    'macos',
    'windows',
    'linux',
    'web',
    'wear',
    'watchos',
    'extension',
  ];

  static const crashReporters = <String>['sentry', 'crashlytics', 'posthog', 'none'];

  @override
  State<AppSettingsForm> createState() => _AppSettingsFormState();
}

class _AppSettingsFormState extends State<AppSettingsForm> {
  static final _versionRe = RegExp(r'^\d{1,4}\.\d{1,4}\.\d{1,4}$');
  static final _flagRe = RegExp(r'^[a-z0-9][a-z0-9_.-]{0,62}$');
  static final _idRe = RegExp(r'^[a-z0-9][a-z0-9-]{0,62}$');

  final _maintenanceMsg = TextEditingController();
  final _minVersionCtrls = <String, TextEditingController>{};
  final _minBuildCtrls = <String, TextEditingController>{};
  final _updateUrlCtrls = <String, TextEditingController>{};
  final _reactionInput = TextEditingController();
  final _flagInput = TextEditingController();
  final _linkKeyInput = TextEditingController();
  final _linkUrlInput = TextEditingController();
  final _promptKeyInput = TextEditingController();
  final _promptValInput = TextEditingController();

  final _errors = <String, String?>{};
  String? _flagError;
  String? _linkError;

  @override
  void initState() {
    super.initState();
    for (final p in AppSettingsForm.versionPlatforms) {
      _minVersionCtrls[p] = TextEditingController();
      _minBuildCtrls[p] = TextEditingController();
      _updateUrlCtrls[p] = TextEditingController();
    }
    _syncControllers();
  }

  @override
  void didUpdateWidget(AppSettingsForm old) {
    super.didUpdateWidget(old);
    if (widget.revision != old.revision) {
      _syncControllers();
    }
  }

  @override
  void dispose() {
    _maintenanceMsg.dispose();
    for (final c in _minVersionCtrls.values) {
      c.dispose();
    }
    for (final c in _updateUrlCtrls.values) {
      c.dispose();
    }
    for (final c in _minBuildCtrls.values) {
      c.dispose();
    }
    _reactionInput.dispose();
    _flagInput.dispose();
    _linkKeyInput.dispose();
    _linkUrlInput.dispose();
    _promptKeyInput.dispose();
    _promptValInput.dispose();
    super.dispose();
  }

  Map<String, dynamic> _mapOf(Object? raw) =>
      raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};

  void _syncControllers() {
    _errors.clear();
    final maint = widget.value['maintenance'];
    _maintenanceMsg.text = maint is Map && maint['message'] is String
        ? maint['message'] as String
        : '';
    final mins = _mapOf(widget.value['min_versions']);
    final urls = _mapOf(widget.value['update_urls']);
    final builds = _mapOf(widget.value['min_builds']);
    for (final p in AppSettingsForm.versionPlatforms) {
      _minBuildCtrls[p]!.text = builds[p] is num ? '${(builds[p] as num).toInt()}' : '';
      _minVersionCtrls[p]!.text = mins[p] is String ? mins[p] as String : '';
      _updateUrlCtrls[p]!.text = urls[p] is String ? urls[p] as String : '';
    }
  }

  void _emit(Map<String, dynamic> next) {
    widget.onValidChanged(_errors.isEmpty);
    if (_errors.isEmpty) widget.onChanged(next);
  }

  bool get _maintenanceOn => widget.value['maintenance'] is Map;

  void _toggleMaintenance(bool on) {
    final next = deepCopyJsonMap(widget.value);
    if (on) {
      final msg = _maintenanceMsg.text.trim();
      final text = msg.isEmpty ? 'Scheduled maintenance. Back shortly.' : msg;
      _maintenanceMsg.text = text;
      next['maintenance'] = {'message': text};
      _errors.remove('maintenance');
    } else {
      next['maintenance'] = null;
      _errors.remove('maintenance');
    }
    setState(() {});
    _emit(next);
  }

  void _onMaintenanceMessageChanged(String raw) {
    if (!_maintenanceOn) return;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      _errors['maintenance'] = 'Enter a maintenance message.';
      setState(() {});
      widget.onValidChanged(false);
      return;
    }
    _errors.remove('maintenance');
    final next = deepCopyJsonMap(widget.value);
    next['maintenance'] = {'message': trimmed};
    setState(() {});
    _emit(next);
  }

  void _onMinVersionChanged(String platform, String raw) {
    final trimmed = raw.trim();
    final errKey = 'min_versions.$platform';
    final next = deepCopyJsonMap(widget.value);
    final map = next['min_versions'] is Map
        ? Map<String, dynamic>.from(next['min_versions'] as Map)
        : <String, dynamic>{};
    if (trimmed.isEmpty) {
      map.remove(platform);
      _errors.remove(errKey);
    } else if (!_versionRe.hasMatch(trimmed)) {
      _errors[errKey] = 'Use x.y.z (e.g. 1.2.0).';
    } else {
      _errors.remove(errKey);
      map[platform] = trimmed;
    }
    next['min_versions'] = map;
    setState(() {});
    _emit(next);
  }

  void _onMinBuildChanged(String platform, String raw) {
    final trimmed = raw.trim();
    final errKey = 'min_builds.$platform';
    final next = deepCopyJsonMap(widget.value);
    final map = next['min_builds'] is Map
        ? Map<String, dynamic>.from(next['min_builds'] as Map)
        : <String, dynamic>{};
    final build = int.tryParse(trimmed);
    if (trimmed.isEmpty) {
      map.remove(platform);
      _errors.remove(errKey);
    } else if (build == null || build < 1 || build > 10000000) {
      _errors[errKey] = 'Use a build number (e.g. 160).';
    } else {
      _errors.remove(errKey);
      map[platform] = build;
    }
    next['min_builds'] = map;
    setState(() {});
    _emit(next);
  }

  /// A minimum above every build seen from the platform: people couldn't update to it.
  String? _minBuildWarning(String platform) {
    final build = int.tryParse(_minBuildCtrls[platform]!.text.trim());
    final newest = widget.newestBuilds[platform];
    if (build == null || newest == null || build <= newest) return null;
    return 'Not every store\'s installs have a build above $newest yet (TestFlight aside); '
        'people there would be stuck.';
  }

  void _onUpdateUrlChanged(String platform, String raw) {
    final trimmed = raw.trim();
    final errKey = 'update_urls.$platform';
    final next = deepCopyJsonMap(widget.value);
    final map = next['update_urls'] is Map
        ? Map<String, dynamic>.from(next['update_urls'] as Map)
        : <String, dynamic>{};
    if (trimmed.isEmpty) {
      map.remove(platform);
      _errors.remove(errKey);
    } else {
      final uri = Uri.tryParse(trimmed);
      if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
        _errors[errKey] = 'Must be an https:// URL.';
      } else {
        _errors.remove(errKey);
        map[platform] = trimmed;
      }
    }
    next['update_urls'] = map;
    setState(() {});
    _emit(next);
  }

  void _setCrashReporter(String key, String? reporter) {
    final next = deepCopyJsonMap(widget.value);
    final map = next['crash_reporter'] is Map
        ? Map<String, dynamic>.from(next['crash_reporter'] as Map)
        : <String, dynamic>{};
    if (reporter == null || reporter.isEmpty) {
      map.remove(key);
    } else {
      map[key] = reporter;
    }
    if (map.isEmpty) {
      next.remove('crash_reporter');
    } else {
      next['crash_reporter'] = map;
    }
    widget.onChanged(next);
  }

  List<String> get _reactions {
    final raw = widget.value['quick_reactions'];
    if (raw is! List) return const [];
    return [for (final r in raw) if (r is String && r.trim().isNotEmpty) r.trim()];
  }

  void _addReaction() {
    final emoji = _reactionInput.text.trim();
    if (emoji.isEmpty) return;
    final list = List<String>.from(_reactions);
    if (!list.contains(emoji)) list.add(emoji);
    _reactionInput.clear();
    final next = deepCopyJsonMap(widget.value);
    next['quick_reactions'] = list;
    widget.onChanged(next);
  }

  void _removeReaction(String emoji) {
    final list = List<String>.from(_reactions)..remove(emoji);
    final next = deepCopyJsonMap(widget.value);
    if (list.isEmpty) {
      next.remove('quick_reactions');
    } else {
      next['quick_reactions'] = list;
    }
    widget.onChanged(next);
  }

  void _setFlag(String name, bool value) {
    final next = deepCopyJsonMap(widget.value);
    final flags = next['flags'] is Map
        ? Map<String, dynamic>.from(next['flags'] as Map)
        : <String, dynamic>{};
    flags[name] = value;
    next['flags'] = flags;
    widget.onChanged(next);
  }

  void _removeFlag(String name) {
    final next = deepCopyJsonMap(widget.value);
    final flags = next['flags'] is Map
        ? Map<String, dynamic>.from(next['flags'] as Map)
        : <String, dynamic>{};
    flags.remove(name);
    next['flags'] = flags;
    widget.onChanged(next);
  }

  void _addFlag() {
    final name = _flagInput.text.trim();
    if (!_flagRe.hasMatch(name)) {
      setState(() => _flagError = 'Use lowercase letters, digits, _, . or -.');
      return;
    }
    _flagInput.clear();
    setState(() => _flagError = null);
    _setFlag(name, true);
  }

  void _addLink() {
    final key = _linkKeyInput.text.trim();
    final url = _linkUrlInput.text.trim();
    final uri = Uri.tryParse(url);
    if (!_flagRe.hasMatch(key) || uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      setState(() => _linkError = 'Enter a link key and an https:// URL.');
      return;
    }
    final next = deepCopyJsonMap(widget.value);
    final links = next['links'] is Map
        ? Map<String, dynamic>.from(next['links'] as Map)
        : <String, dynamic>{};
    links[key] = url;
    next['links'] = links;
    _linkKeyInput.clear();
    _linkUrlInput.clear();
    setState(() => _linkError = null);
    widget.onChanged(next);
  }

  void _removeLink(String key) {
    final next = deepCopyJsonMap(widget.value);
    final links = next['links'] is Map
        ? Map<String, dynamic>.from(next['links'] as Map)
        : <String, dynamic>{};
    links.remove(key);
    if (links.isEmpty) {
      next.remove('links');
    } else {
      next['links'] = links;
    }
    widget.onChanged(next);
  }

  void _addPrompt() {
    final key = _promptKeyInput.text.trim();
    final val = _promptValInput.text.trim();
    if (!_flagRe.hasMatch(key) || val.isEmpty) return;
    final next = deepCopyJsonMap(widget.value);
    final prompts = next['prompts'] is Map
        ? Map<String, dynamic>.from(next['prompts'] as Map)
        : <String, dynamic>{};
    prompts[key] = val;
    next['prompts'] = prompts;
    _promptKeyInput.clear();
    _promptValInput.clear();
    widget.onChanged(next);
  }

  void _removePrompt(String key) {
    final next = deepCopyJsonMap(widget.value);
    final prompts = next['prompts'] is Map
        ? Map<String, dynamic>.from(next['prompts'] as Map)
        : <String, dynamic>{};
    prompts.remove(key);
    if (prompts.isEmpty) {
      next.remove('prompts');
    } else {
      next['prompts'] = prompts;
    }
    widget.onChanged(next);
  }

  List<Map<String, dynamic>> get _announcements {
    final raw = widget.value['announcements'];
    if (raw is! List) return const [];
    return [for (final item in raw) if (item is Map) item.cast<String, dynamic>()];
  }

  String _slugify(String text) {
    final slug = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    if (slug.isEmpty) return 'notice-${DateTime.now().millisecondsSinceEpoch % 10000}';
    return slug.length > 48 ? slug.substring(0, 48) : slug;
  }

  Future<void> _editAnnouncement({int? index}) async {
    final l10n = context.l10n;
    final existing = index != null ? _announcements[index] : null;
    final idCtrl = TextEditingController(text: existing?['id'] as String? ?? '');
    final titleCtrl = TextEditingController(text: existing?['title'] as String? ?? '');
    final bodyCtrl = TextEditingController(text: existing?['body'] as String? ?? '');
    final urlCtrl = TextEditingController(text: existing?['url'] as String? ?? '');
    final startsCtrl = TextEditingController(text: existing?['starts_at'] as String? ?? '');
    final endsCtrl = TextEditingController(text: existing?['ends_at'] as String? ?? '');
    var level = (existing?['level'] as String?) == 'warning' ? 'warning' : 'info';
    final platforms = <String>{
      if (existing?['platforms'] is List)
        for (final p in existing!['platforms'] as List) if (p is String) p,
    };
    String? err;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text(index == null ? l10n.adminAddAnnouncement : l10n.adminAnnouncements),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  key: const Key('announcementTitle'),
                  controller: titleCtrl,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementTitle),
                  onChanged: (v) {
                    if (existing == null && idCtrl.text.isEmpty && v.trim().isNotEmpty) {
                      // Auto-slug on save if still empty.
                    }
                  },
                ),
                const SizedBox(height: AppSpace.sm),
                TextField(
                  key: const Key('announcementBody'),
                  controller: bodyCtrl,
                  minLines: 2,
                  maxLines: 5,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.newline,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementBody),
                ),
                const SizedBox(height: AppSpace.sm),
                DropdownButtonFormField<String>(
                  key: const Key('announcementLevel'),
                  initialValue: level,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementLevel),
                  items: [
                    DropdownMenuItem(value: 'info', child: Text(l10n.adminAnnouncementInfo)),
                    DropdownMenuItem(value: 'warning', child: Text(l10n.adminAnnouncementWarning)),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => level = v);
                  },
                ),
                const SizedBox(height: AppSpace.sm),
                TextField(
                  key: const Key('announcementUrl'),
                  controller: urlCtrl,
                  keyboardType: TextInputType.url,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementUrl),
                ),
                const SizedBox(height: AppSpace.sm),
                TextField(
                  key: const Key('announcementStartsAt'),
                  controller: startsCtrl,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementStartsAt),
                ),
                const SizedBox(height: AppSpace.sm),
                TextField(
                  key: const Key('announcementEndsAt'),
                  controller: endsCtrl,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(labelText: l10n.adminAnnouncementEndsAt),
                ),
                const SizedBox(height: AppSpace.sm),
                Text(l10n.adminAnnouncementPlatforms, style: ctx.textTheme.labelMedium),
                const SizedBox(height: AppSpace.xxs),
                Wrap(
                  spacing: AppSpace.xxs,
                  runSpacing: AppSpace.xxs,
                  children: [
                    for (final p in AppSettingsForm.appPlatforms)
                      FilterChip(
                        label: Text(p),
                        selected: platforms.contains(p),
                        onSelected: (on) => setLocal(() {
                          if (on) {
                            platforms.add(p);
                          } else {
                            platforms.remove(p);
                          }
                        }),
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
              key: const Key('announcementSaveBtn'),
              onPressed: () {
                final title = titleCtrl.text.trim();
                final body = bodyCtrl.text.trim();
                if (title.isEmpty || body.isEmpty) {
                  setLocal(() => err = 'Title and message are required.');
                  return;
                }
                final id = idCtrl.text.trim().isEmpty ? _slugify(title) : idCtrl.text.trim();
                if (!_idRe.hasMatch(id)) {
                  setLocal(() => err = 'ID must be lowercase letters, digits and hyphens.');
                  return;
                }
                final url = urlCtrl.text.trim();
                if (url.isNotEmpty) {
                  final u = Uri.tryParse(url);
                  if (u == null || u.scheme != 'https' || u.host.isEmpty) {
                    setLocal(() => err = 'Link must be an https:// URL.');
                    return;
                  }
                }
                final starts = startsCtrl.text.trim();
                if (starts.isNotEmpty && DateTime.tryParse(starts) == null) {
                  setLocal(() => err = 'Starts at must be a valid ISO date/time.');
                  return;
                }
                final ends = endsCtrl.text.trim();
                if (ends.isNotEmpty && DateTime.tryParse(ends) == null) {
                  setLocal(() => err = 'Ends at must be a valid ISO date/time.');
                  return;
                }
                final out = <String, dynamic>{
                  'id': id,
                  'title': title,
                  'body': body,
                  'level': level,
                  if (url.isNotEmpty) 'url': url,
                  if (starts.isNotEmpty) 'starts_at': starts,
                  if (ends.isNotEmpty) 'ends_at': ends,
                  if (platforms.isNotEmpty) 'platforms': platforms.toList()..sort(),
                  if (existing?['min_version'] is String) 'min_version': existing!['min_version'],
                  if (existing?['max_version'] is String) 'max_version': existing!['max_version'],
                };
                Navigator.pop(ctx, out);
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    idCtrl.dispose();
    titleCtrl.dispose();
    bodyCtrl.dispose();
    urlCtrl.dispose();
    startsCtrl.dispose();
    endsCtrl.dispose();
    if (result == null || !mounted) return;
    final next = deepCopyJsonMap(widget.value);
    final list = List<Map<String, dynamic>>.from(_announcements);
    if (index == null) {
      list.add(result);
    } else {
      list[index] = result;
    }
    next['announcements'] = list;
    widget.onChanged(next);
  }

  void _deleteAnnouncement(int index) {
    final next = deepCopyJsonMap(widget.value);
    final list = List<Map<String, dynamic>>.from(_announcements)..removeAt(index);
    next['announcements'] = list;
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
    final announcements = _announcements;
    final crashReporter = _mapOf(widget.value['crash_reporter']);
    final flags = _mapOf(widget.value['flags']);
    final links = _mapOf(widget.value['links']);
    final prompts = _mapOf(widget.value['prompts']);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Maintenance mode
        _card(
          context,
          children: [
            SwitchListTile.adaptive(
              key: const Key('appSettingsMaintenanceSwitch'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                l10n.adminMaintenanceMode,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(l10n.adminMaintenanceModeHelp),
              value: _maintenanceOn,
              onChanged: widget.enabled ? _toggleMaintenance : null,
            ),
            if (_maintenanceOn) ...[
              const SizedBox(height: AppSpace.xs),
              TextField(
                key: const Key('appSettingsMaintenanceMsg'),
                controller: _maintenanceMsg,
                enabled: widget.enabled,
                minLines: 2,
                maxLines: 4,
                keyboardType: TextInputType.multiline,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  labelText: l10n.adminMaintenanceMessage,
                  errorText: _errors['maintenance'],
                  filled: true,
                  fillColor: scheme.surface,
                ),
                onChanged: _onMaintenanceMessageChanged,
              ),
            ],
          ],
        ),

        // 2. Announcements
        _card(
          context,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.adminAnnouncements,
                    style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                FilledButton.tonalIcon(
                  key: const Key('appSettingsAddAnnouncement'),
                  onPressed: widget.enabled ? () => _editAnnouncement() : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: Text(l10n.add),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.xs),
            if (announcements.isEmpty)
              Text(
                l10n.adminNoAnnouncements,
                style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              )
            else
              for (var i = 0; i < announcements.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    announcements[i]['level'] == 'warning'
                        ? LucideIcons.triangleAlert
                        : LucideIcons.megaphone,
                    size: 18,
                    color: announcements[i]['level'] == 'warning'
                        ? scheme.error
                        : scheme.primary,
                  ),
                  title: Text('${announcements[i]['title'] ?? announcements[i]['id']}'),
                  subtitle: Text(
                    '${announcements[i]['body'] ?? ''}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: widget.enabled ? () => _editAnnouncement(index: i) : null,
                  trailing: IconButton(
                    icon: const Icon(LucideIcons.trash2, size: 16),
                    onPressed: widget.enabled ? () => _deleteAnnouncement(i) : null,
                  ),
                ),
          ],
        ),

        // 3. Minimum versions & update URLs
        _card(
          context,
          children: [
            ExpansionTile(
              key: const Key('appSettingsVersionsTile'),
              tilePadding: EdgeInsets.zero,
              title: Text(
                l10n.adminMinVersions,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              children: [
                for (final p in AppSettingsForm.versionPlatforms) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          p.toUpperCase(),
                          style: context.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: AppSpace.xxs),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextField(
                                key: Key('appSettingsMinVer-$p'),
                                controller: _minVersionCtrls[p],
                                enabled: widget.enabled,
                                autocorrect: false,
                                enableSuggestions: false,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  hintText: l10n.adminMinVersionHint,
                                  errorText: _errors['min_versions.$p'],
                                  isDense: true,
                                  filled: true,
                                  fillColor: scheme.surface,
                                ),
                                onChanged: (v) => _onMinVersionChanged(p, v),
                              ),
                            ),
                            const SizedBox(width: AppSpace.xs),
                            Expanded(
                              flex: 2,
                              child: TextField(
                                key: Key('appSettingsMinBuild-$p'),
                                controller: _minBuildCtrls[p],
                                enabled: widget.enabled,
                                keyboardType: TextInputType.number,
                                autocorrect: false,
                                enableSuggestions: false,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  hintText: l10n.adminMinBuildHint,
                                  errorText: _errors['min_builds.$p'],
                                  helperText: _minBuildWarning(p),
                                  helperMaxLines: 2,
                                  isDense: true,
                                  filled: true,
                                  fillColor: scheme.surface,
                                ),
                                onChanged: (v) => _onMinBuildChanged(p, v),
                              ),
                            ),
                            const SizedBox(width: AppSpace.xs),
                            Expanded(
                              flex: 3,
                              child: TextField(
                                key: Key('appSettingsUpdateUrl-$p'),
                                controller: _updateUrlCtrls[p],
                                enabled: widget.enabled,
                                keyboardType: TextInputType.url,
                                autocorrect: false,
                                enableSuggestions: false,
                                textInputAction: TextInputAction.next,
                                decoration: InputDecoration(
                                  hintText: l10n.adminUpdateUrlHint,
                                  errorText: _errors['update_urls.$p'],
                                  isDense: true,
                                  filled: true,
                                  fillColor: scheme.surface,
                                ),
                                onChanged: (v) => _onUpdateUrlChanged(p, v),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),

        // 4. Crash reporter
        _card(
          context,
          children: [
            Text(
              l10n.adminCrashReporter,
              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpace.sm),
            DropdownButtonFormField<String>(
              key: ValueKey('appSettingsCrashDefault-${widget.revision}-${crashReporter['default'] ?? ''}'),
              initialValue: crashReporter['default'] is String
                  ? crashReporter['default'] as String
                  : '',
              decoration: InputDecoration(
                labelText: l10n.adminCrashReporterDefault,
                isDense: true,
                filled: true,
                fillColor: scheme.surface,
              ),
              items: [
                DropdownMenuItem(value: '', child: Text(l10n.adminCrashReporterInherit)),
                for (final r in AppSettingsForm.crashReporters)
                  DropdownMenuItem(value: r, child: Text(r)),
              ],
              onChanged: widget.enabled
                  ? (v) => _setCrashReporter('default', v == '' ? null : v)
                  : null,
            ),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              dense: true,
              title: Text(
                l10n.adminAnnouncementPlatforms,
                style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              children: [
                for (final p in AppSettingsForm.crashReporterPlatforms)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpace.xs),
                    child: DropdownButtonFormField<String>(
                      key: ValueKey('appSettingsCrash-$p-${widget.revision}-${crashReporter[p] ?? ''}'),
                      initialValue: crashReporter[p] is String ? crashReporter[p] as String : '',
                      decoration: InputDecoration(
                        labelText: p,
                        isDense: true,
                        filled: true,
                        fillColor: scheme.surface,
                      ),
                      items: [
                        DropdownMenuItem(value: '', child: Text(l10n.adminCrashReporterInherit)),
                        for (final r in AppSettingsForm.crashReporters)
                          DropdownMenuItem(value: r, child: Text(r)),
                      ],
                      onChanged: widget.enabled
                          ? (v) => _setCrashReporter(p, v == '' ? null : v)
                          : null,
                    ),
                  ),
              ],
            ),
          ],
        ),

        // 5. Quick reactions
        _card(
          context,
          children: [
            Text(
              l10n.adminQuickReactions,
              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpace.xs),
            if (_reactions.isNotEmpty)
              Wrap(
                spacing: AppSpace.xs,
                runSpacing: AppSpace.xxs,
                children: [
                  for (final r in _reactions)
                    InputChip(
                      label: Text(r),
                      onDeleted: widget.enabled ? () => _removeReaction(r) : null,
                    ),
                ],
              ),
            const SizedBox(height: AppSpace.xs),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('appSettingsReactionInput'),
                    controller: _reactionInput,
                    enabled: widget.enabled,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: l10n.adminQuickReactionsAddHint,
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                    onSubmitted: (_) => _addReaction(),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                FilledButton.tonalIcon(
                  key: const Key('appSettingsReactionAdd'),
                  onPressed: widget.enabled ? _addReaction : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: Text(l10n.add),
                ),
              ],
            ),
          ],
        ),

        // 6. Feature flags
        _card(
          context,
          children: [
            Text(
              l10n.adminFeatureFlags,
              style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            for (final entry in flags.entries)
              Row(
                children: [
                  Expanded(
                    child: SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(entry.key, style: adminMonoStyle(context)),
                      value: entry.value == true,
                      onChanged: widget.enabled ? (v) => _setFlag(entry.key, v) : null,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(LucideIcons.trash2, size: 16),
                    onPressed: widget.enabled ? () => _removeFlag(entry.key) : null,
                  ),
                ],
              ),
            const SizedBox(height: AppSpace.xs),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('appSettingsFlagInput'),
                    controller: _flagInput,
                    enabled: widget.enabled,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: l10n.adminFlagNameHint,
                      errorText: _flagError,
                      isDense: true,
                      filled: true,
                      fillColor: scheme.surface,
                    ),
                    onChanged: (_) {
                      if (_flagError != null) setState(() => _flagError = null);
                    },
                    onSubmitted: (_) => _addFlag(),
                  ),
                ),
                const SizedBox(width: AppSpace.xs),
                FilledButton.tonalIcon(
                  key: const Key('appSettingsFlagAdd'),
                  onPressed: widget.enabled ? _addFlag : null,
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: Text(l10n.adminAddFlag),
                ),
              ],
            ),
          ],
        ),

        // 7. Custom links & Chrome prompts (collapsible)
        _card(
          context,
          children: [
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(
                l10n.adminCustomLinks,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              children: [
                for (final e in links.entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(e.key, style: adminMonoStyle(context)),
                    subtitle: Text('${e.value}', maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: IconButton(
                      icon: const Icon(LucideIcons.trash2, size: 16),
                      onPressed: widget.enabled ? () => _removeLink(e.key) : null,
                    ),
                  ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: _linkKeyInput,
                        enabled: widget.enabled,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          hintText: 'docs',
                          isDense: true,
                          filled: true,
                          fillColor: scheme.surface,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _linkUrlInput,
                        enabled: widget.enabled,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: 'https://...',
                          isDense: true,
                          filled: true,
                          fillColor: scheme.surface,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    IconButton.filledTonal(
                      onPressed: widget.enabled ? _addLink : null,
                      icon: const Icon(LucideIcons.plus, size: 16),
                    ),
                  ],
                ),
                if (_linkError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpace.xxs),
                    child: Text(
                      _linkError!,
                      style: context.textTheme.bodySmall?.copyWith(color: scheme.error),
                    ),
                  ),
              ],
            ),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(
                l10n.adminChromePrompts,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              children: [
                for (final e in prompts.entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(e.key, style: adminMonoStyle(context)),
                    subtitle: Text('${e.value}', maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: IconButton(
                      icon: const Icon(LucideIcons.trash2, size: 16),
                      onPressed: widget.enabled ? () => _removePrompt(e.key) : null,
                    ),
                  ),
                TextField(
                  controller: _promptKeyInput,
                  enabled: widget.enabled,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    hintText: 'selection.explain',
                    isDense: true,
                    filled: true,
                    fillColor: scheme.surface,
                  ),
                ),
                const SizedBox(height: AppSpace.xs),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _promptValInput,
                        enabled: widget.enabled,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          hintText: 'Prompt text',
                          isDense: true,
                          filled: true,
                          fillColor: scheme.surface,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpace.xs),
                    FilledButton.tonalIcon(
                      onPressed: widget.enabled ? _addPrompt : null,
                      icon: const Icon(LucideIcons.plus, size: 16),
                      label: Text(l10n.adminAddPrompt),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
