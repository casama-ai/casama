import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/analytics.dart';
import '../../../core/billing.dart';
import '../../../core/distribution.dart' show upsellsAllowed;
import '../../../core/haptics.dart';
import '../../../core/providers.dart';
import '../../../core/review_prompt.dart';
import '../../../core/widgets.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/adaptive_modal.dart';
import '../../../ui/ambient_motion.dart';
import '../../../ui/bot_avatar.dart';
import '../../../ui/bottom_padding.dart';
import '../../../ui/celebration.dart';
import '../../../ui/form_sheet.dart';
import '../../../ui/glow_button.dart';
import '../../../ui/mascot.dart';
import '../../billing/paywall.dart';
import '../../settings/model_keys_screen.dart';
import '../agent_import.dart';
import '../bot_picture.dart';
import '../bot_template.dart';
import '../model_picker.dart';
import '../template_picker.dart';

/// Where the New bot sheet was opened from (`create_bot_opened.source`).
enum CreateBotSource { plusMenu, emptyChats, sidebar, rail, macMenu, onboarding, other }

extension on CreateBotSource {
  String get wire => switch (this) {
    CreateBotSource.plusMenu => 'plus_menu',
    CreateBotSource.emptyChats => 'empty_chats',
    CreateBotSource.sidebar => 'sidebar',
    CreateBotSource.rail => 'rail',
    CreateBotSource.macMenu => 'mac_menu',
    CreateBotSource.onboarding => 'onboarding',
    CreateBotSource.other => 'other',
  };
}

enum _Step { start, meet }

/// The New bot sheet (docs/NEW-BOT-SHEET-PLAN.md): two short steps.
///
/// 1. **Start**: describe the bot in a sentence, tap a persona, start blank or import one.
/// 2. **Meet**: the bot that will be made (its look, name, what it does, what to ask it first),
///    with everything else (instructions, key and model) folded under Customize. Required steps (a
///    missing key, a key with no default model) stay in plain sight.
class CreateBotSheet extends ConsumerStatefulWidget {
  const CreateBotSheet({super.key, this.embedded = false, this.source = CreateBotSource.other});

  /// Shown inside a page (onboarding) instead of a sheet: no close button.
  final bool embedded;

  final CreateBotSource source;

  @override
  ConsumerState<CreateBotSheet> createState() => _CreateBotSheetState();
}

class _CreateBotSheetState extends ConsumerState<CreateBotSheet> {
  var _step = _Step.start;
  CreateBotPath? _path;

  final _describe = TextEditingController();
  final _describeFocus = FocusNode();
  var _drafting = false;

  /// What the Meet step says the bot does, and what to ask it first.
  String? _summary;
  List<String> _starters = const [];
  var _draftOffline = false;

  final _name = TextEditingController();
  final _persona = TextEditingController();
  String? _autoName;
  String? _autoPersona;
  Template? _template;

  /// New bots start as a random cloud bot; a persona or draft picks its own.
  String? _avatar = Mascot.random().avatarValue;
  NewBotPicture? _picture;
  var _usePicture = false;

  String _model = '';
  var _modelPicked = false;
  var _keyPicked = false;
  String? _credentialId;

  /// A key with no default model makes picking one a required step, so it stays in sight.
  var _modelInSight = false;
  var _customizeOpen = false;

  var _busy = false;
  var _created = false;
  var _discarded = false;
  var _lastNeedsKey = false;

  @override
  void initState() {
    super.initState();
    Analytics.log('create_bot_opened', {'source': widget.source.wire});
    scheduleMicrotask(() {
      if (!mounted) return;
      if (ref.read(templatesProvider).hasError) ref.invalidate(templatesProvider);
      if (ref.read(credentialsProvider).hasError) ref.invalidate(credentialsProvider);
    });
  }

  @override
  void dispose() {
    if (!_created) {
      Analytics.log('create_bot_abandoned', {
        'step': _step.name,
        'reason': _discarded ? 'discarded' : (_lastNeedsKey ? 'no_key' : 'closed'),
        'path': ?_path?.value,
      });
    }
    _describe.dispose();
    _describeFocus.dispose();
    _name.dispose();
    _persona.dispose();
    super.dispose();
  }

  // ---- State helpers ----

  String _finalName(BuildContext context) =>
      _name.text.trim().isEmpty ? context.l10n.defaultBotName : _name.text.trim();

  void _setAutoName(String? name) {
    if (_name.text.trim().isEmpty || _name.text == _autoName) _name.text = name ?? '';
    _autoName = name;
  }

  void _setAutoPersona(String? persona) {
    if (_persona.text.trim().isEmpty || _persona.text == _autoPersona) _persona.text = persona ?? '';
    _autoPersona = persona;
  }

  bool get _dirty =>
      _describe.text.trim().isNotEmpty ||
      (_name.text.trim().isNotEmpty && _name.text != _autoName) ||
      (_persona.text.trim().isNotEmpty && _persona.text != _autoPersona) ||
      _template != null ||
      _picture != null;

  void _choose(CreateBotPath path, {String? templateId}) {
    _path = path;
    Analytics.log('create_bot_path_chosen', {'path': path.value, 'template_id': ?templateId});
  }

  void _goMeet() {
    HapticsHelper.selection();
    setState(() => _step = _Step.meet);
  }

  void _usePersona(Template t, CreateBotPath path) {
    _choose(path, templateId: t.id);
    setState(() {
      _template = t;
      _setAutoName(t.botName ?? t.name);
      _setAutoPersona(t.persona ?? '');
      if (t.mascot != null) _avatar = 'mascot:${t.mascot}';
      _summary = t.description;
      _starters = (t.starters ?? const <String>[]).take(3).toList();
      _draftOffline = false;
    });
    _goMeet();
  }

  void _startBlank() {
    _choose(CreateBotPath.blank);
    setState(() {
      _template = null;
      _setAutoName(null);
      _setAutoPersona('');
      _summary = null;
      _starters = const [];
      _draftOffline = false;
    });
    _goMeet();
  }

  Future<void> _draft() async {
    final text = _describe.text.trim();
    if (text.length < 3 || _drafting) return;
    FocusScope.of(context).unfocus();
    _choose(CreateBotPath.describe);
    setState(() => _drafting = true);
    final org = ref.read(currentOrgProvider);
    final started = DateTime.now();
    DraftBotResponse? draft;
    if (org != null) {
      try {
        draft = await ref
            .read(backendProvider)
            .draftBot(org.id, description: text, locale: Localizations.localeOf(context).toLanguageTag())
            .timeout(const Duration(seconds: 15));
      } catch (_) {
        draft = null;
      }
    }
    if (!mounted) return;
    Analytics.log('create_bot_drafted', {
      'draft_source': draft == null ? 'offline' : draft.source_.value,
      'duration_ms': DateTime.now().difference(started).inMilliseconds,
    });
    setState(() {
      _drafting = false;
      _template = null;
      _setAutoName(draft?.name);
      _setAutoPersona(draft?.personaMd.trim().isNotEmpty == true ? draft!.personaMd : text);
      if (draft?.mascot != null) _avatar = 'mascot:${draft!.mascot!.value}';
      _summary = draft?.summary ?? text;
      _starters = draft?.starters ?? const [];
      _draftOffline = draft == null || draft.source_ == DraftBotResponseSource_Enum.rules;
    });
    _goMeet();
  }

  Future<void> _import() async {
    final l10n = context.l10n;
    final choice = await showChoiceSheet<CreateBotPath>(
      context,
      title: l10n.newBotImport,
      choices: [
        Choice(
          key: const Key('newBotImportFile'),
          value: CreateBotPath.importFile,
          icon: LucideIcons.fileDown,
          label: l10n.importBot,
        ),
        Choice(
          key: const Key('newBotImportAgent'),
          value: CreateBotPath.importAgent,
          icon: LucideIcons.folderInput,
          label: l10n.importAgent,
          subtitle: l10n.importAgentHelp,
        ),
        Choice(
          key: const Key('newBotImportPaste'),
          value: CreateBotPath.importPaste,
          icon: LucideIcons.clipboardPaste,
          label: l10n.importPasteChoice,
          subtitle: l10n.importPasteChoiceHelp,
        ),
      ],
    );
    if (choice == null || !mounted) return;
    _choose(choice.value);
    final before = ref.read(botsProvider).value?.length ?? 0;
    // The import runs on top of this sheet; when it made a bot, this sheet has done its job.
    switch (choice.value) {
      case CreateBotPath.importFile:
        await importBotFromFile(context);
      case CreateBotPath.importAgent:
        await importAgentFolder(context, ref);
      default:
        await importPastedBot(context, ref);
    }
    if (!mounted) return;
    final after = (await ref.refresh(botsProvider.future).catchError((Object _) => const <Bot>[])).length;
    if (!mounted) return;
    if (after > before) {
      _created = true;
      if (!widget.embedded) Navigator.of(context).maybePop();
    }
  }

  Future<void> _pickLook() async {
    final l10n = context.l10n;
    await showAdaptiveSheet<void>(
      context: context,
      contentPadsBottom: true,
      builder: (c) => StatefulBuilder(
        builder: (c, setSheet) => SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpace.lg, AppSpace.sm, AppSpace.lg, AppSpace.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.newBotLookTitle, style: c.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: AppSpace.md),
                MascotPicker(
                  value: _usePicture ? null : _avatar,
                  initials: botInitials(_finalName(context)),
                  initialsLabel: l10n.botIconInitials,
                  name: _finalName(context),
                  pictureLabel: l10n.botPicture,
                  picturePreview: _picture?.cropped.png,
                  pictureSelected: _usePicture,
                  onChanged: (v) {
                    Analytics.log('create_bot_identity_changed', {'kind': v == null || v.isEmpty ? 'initials' : 'mascot'});
                    setState(() {
                      _avatar = v;
                      _usePicture = false;
                    });
                    setSheet(() {});
                  },
                  onPicture: () async {
                    if (_picture != null && !_usePicture) {
                      setState(() => _usePicture = true);
                      setSheet(() {});
                      return;
                    }
                    final picked = await pickNewBotPicture(context, name: _finalName(context), current: _picture);
                    if (picked == null || !mounted) return;
                    HapticsHelper.success();
                    Analytics.log('create_bot_identity_changed', {'kind': 'picture'});
                    setState(() {
                      _picture = picked;
                      _usePicture = true;
                    });
                    if (c.mounted) setSheet(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _create({required bool fixedModel}) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    final org = ref.read(currentOrgProvider)!;
    final picture = _usePicture ? _picture : null;
    var failed = false;
    var bot = await runGuarded(context, () async {
      try {
        return await ref.read(backendProvider).createBot(
          org.id,
          name: _finalName(context),
          credentialId: _credentialId!,
          model: casamaLockedModel(ref, _credentialId, listen: false) ?? _model,
          persona: _persona.text.trim(),
          templateId: _template?.id,
          avatarUrl: _avatar,
          // On Cloud with own providers, an untouched key means "follow the workspace" (D-465).
          followWorkspace: !fixedModel &&
              !_keyPicked &&
              !_modelPicked &&
              ref.read(billingProvider).value?.enabled == true &&
              ref.read(backendProvider).ownProviders,
          createPath: _path,
        );
      } catch (_) {
        failed = true;
        rethrow;
      }
    });
    if (!mounted) return;
    if (failed) {
      Analytics.log('create_bot_failed', {'reason': 'request_failed', 'path': ?_path?.value});
    }
    if (bot != null && picture != null) {
      bot = await runGuarded(context, () => picture.save(ref, bot!.id)) ?? bot;
      if (!mounted) return;
    }
    setState(() => _busy = false);
    if (bot == null) return;
    _created = true;
    ref.invalidate(botsProvider);
    if (widget.embedded) {
      Analytics.log('onboarding_complete', {'path': 'manual'});
      unawaited(ref.read(reviewPromptProvider).markFirstRun());
    }
    showCelebration(context, l10n.celebrateNewBot(bot.name), mascot: Mascot.fromAvatar(bot.avatarUrl));
    final router = GoRouter.maybeOf(context);
    if (!widget.embedded) Navigator.of(context).pop();
    router?.go('/bots/${bot.id}/chat');
  }

  // ---- Build ----

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final keysAsync = ref.watch(credentialsProvider);
    final keys = (keysAsync.value ?? const <Credential>[])
        .where((k) => chatKeyProviders(ref).contains(k.provider))
        .toList();
    if (_credentialId == null || !keys.any((k) => k.id == _credentialId)) {
      _credentialId = preferredKeyId(ref, keys);
      _fillDefaultModel(keys);
      if (_credentialId != null && _model.isEmpty) _modelInSight = true;
    }
    final needsKey = keysAsync.hasValue && keys.isEmpty;
    _lastNeedsKey = needsKey;
    final fixedModel = casamaModelFixed(ref);
    final rejected = keys.any((k) => k.id == _credentialId && keyRejected(k));
    if (!fixedModel && !rejected && !_modelPicked && _model.isEmpty && _credentialId != null) {
      final options = ref.watch(modelOptionsProvider(_credentialId!)).value?.items ?? const <ModelOption>[];
      final first = options.where((m) => m.featured == true).firstOrNull ?? options.firstOrNull;
      if (first != null) _model = first.id;
    }

    final step = switch (_step) {
      _Step.start => _startStep(context),
      _Step.meet => _meetStep(
        context,
        keys: keys,
        needsKey: needsKey,
        fixedModel: fixedModel,
        rejected: rejected,
      ),
    };
    final body = AnimatedSwitcher(
      duration: AppMotion.of(context, const Duration(milliseconds: 240)),
      switchInCurve: AppMotion.curve,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, a) {
        final forward = (child.key as ValueKey<_Step>?)?.value == _Step.meet;
        return FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: Offset(forward ? 0.06 : -0.06, 0), end: Offset.zero).animate(a),
            child: child,
          ),
        );
      },
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [...previous, ?current],
      ),
      child: KeyedSubtree(key: ValueKey(_step), child: step),
    );
    if (widget.embedded) return body;
    return PopScope(
      canPop: _busy || !_dirty || _created,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _busy) return;
        final navigator = Navigator.of(context);
        final discard = await showConfirm(
          context: context,
          title: l10n.createBotDiscardTitle,
          message: l10n.createBotDiscardBody,
          confirmLabel: l10n.discard,
          confirmKey: const Key('createBotDiscard'),
          destructive: true,
        );
        if (discard && mounted) {
          _discarded = true;
          navigator.pop();
        }
      },
      child: AnimatedSize(
        duration: AppMotion.of(context, const Duration(milliseconds: 240)),
        curve: AppMotion.curve,
        alignment: Alignment.topCenter,
        child: body,
      ),
    );
  }

  void _fillDefaultModel(List<Credential> keys) {
    if (_modelPicked) return;
    for (final k in keys) {
      if (k.id == _credentialId) _model = ref.read(backendProvider).defaultModelFor(k.provider.value) ?? '';
    }
  }

  /// The sheet's top row: back (on the Meet step), the title, close.
  Widget _topBar(BuildContext context, {required String title, String? subtitle, bool back = false}) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(back ? AppSpace.xs : AppSpace.lg, AppSpace.sm, AppSpace.xs, 0),
      child: Row(
        children: [
          if (back)
            IconButton(
              key: const Key('newBotBack'),
              tooltip: context.l10n.back,
              icon: const Icon(LucideIcons.arrowLeft),
              onPressed: _busy
                  ? null
                  : () {
                      HapticsHelper.selection();
                      setState(() => _step = _Step.start);
                    },
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.3),
                ),
                if (subtitle != null)
                  Text(subtitle, style: context.textTheme.bodySmall?.copyWith(color: context.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          if (!widget.embedded)
            IconButton(
              key: const Key('closeCreateBot'),
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              icon: const Icon(LucideIcons.x),
              onPressed: _busy ? null : () => Navigator.of(context).maybePop(),
            ),
        ],
      ),
    );
  }

  // ---- Step 1: Start ----

  Widget _startStep(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final templatesValue = ref.watch(templatesProvider);
    final templates = [...?templatesValue.value]..sort((a, b) => (a.pick == null ? 1 : 0).compareTo(b.pick == null ? 1 : 0));
    final hPad = widget.embedded ? 0.0 : AppSpace.lg;
    final canContinue = _describe.text.trim().length >= 3 && !_drafting;

    final describe = Material(
      color: context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: _describeFocus.hasFocus ? scheme.primary : context.appColors.hairline, width: _describeFocus.hasFocus ? 1.5 : 1),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.xs, AppSpace.xs, AppSpace.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const Key('newBotDescribe'),
              controller: _describe,
              focusNode: _describeFocus,
              enabled: !_drafting,
              minLines: 2,
              maxLines: 5,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _draft(),
              onChanged: (_) => setState(() {}),
              onTap: () => setState(() {}),
              onTapOutside: (_) => setState(() {}),
              style: context.textTheme.bodyLarge?.copyWith(height: 1.4),
              decoration: InputDecoration(
                hintText: l10n.newBotDescribeHint,
                hintMaxLines: 3,
                counterText: '',
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: AppSpace.sm),
              ),
            ),
            Row(
              children: [
                Icon(LucideIcons.sparkles, size: 14, color: scheme.primary),
                const SizedBox(width: AppSpace.xxs),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: AppMotion.of(context, AppMotion.fast),
                    child: Text(
                      _drafting ? l10n.newBotDrafting : '',
                      key: ValueKey(_drafting),
                      style: context.textTheme.labelMedium?.copyWith(color: scheme.primary),
                    ),
                  ),
                ),
                FilledButton(
                  key: const Key('newBotContinue'),
                  onPressed: canContinue ? _draft : null,
                  style: FilledButton.styleFrom(visualDensity: VisualDensity.compact),
                  child: _drafting
                      ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: scheme.onPrimary))
                      : Row(mainAxisSize: MainAxisSize.min, children: [Text(l10n.continueLabel), const SizedBox(width: 4), const Icon(LucideIcons.arrowRight, size: 16)]),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    Future<void> browse() async {
      final choice = await showPersonaGallery(context, selected: _template?.id);
      if (choice == null || !mounted) return;
      final t = choice.template;
      if (t == null) {
        _startBlank();
      } else {
        _usePersona(t, CreateBotPath.personaGallery);
      }
    }

    final personas = LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 560 ? 3 : 2;
        const gap = AppSpace.xs;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        final shown = templates.take(6).toList();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final t in shown)
              SizedBox(width: w, child: _PersonaCard(template: t, onTap: () => _usePersona(t, CreateBotPath.personaQuick))),
          ],
        );
      },
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        describe,
        const SizedBox(height: AppSpace.lg),
        if (templatesValue.hasError && !templatesValue.hasValue)
          InlineError(error: templatesValue.error!, onRetry: () => ref.invalidate(templatesProvider))
        else if (templates.isNotEmpty || templatesValue.isLoading) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.newBotOrPersona,
                  style: context.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w700),
                ),
              ),
              if (templates.isNotEmpty)
                TextButton(
                  key: const Key('browsePersonas'),
                  style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
                  onPressed: browse,
                  child: Text(l10n.browseAllPersonas),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.xs),
          if (templates.isEmpty)
            const SizedBox(height: 120, child: Center(child: CircularProgressIndicator.adaptive()))
          else
            personas,
        ],
        const SizedBox(height: AppSpace.md),
        _QuietRow(
          key: const Key('newBotBlank'),
          icon: LucideIcons.filePlus2,
          title: l10n.newBotStartBlank,
          subtitle: l10n.newBotStartBlankHelp,
          onTap: _startBlank,
        ),
        _QuietRow(
          key: const Key('newBotImport'),
          icon: LucideIcons.download,
          title: l10n.newBotImport,
          subtitle: l10n.newBotImportHelp,
          onTap: _import,
        ),
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget.embedded) _topBar(context, title: l10n.newBotStartTitle, subtitle: l10n.newBotSubtitle),
        Flexible(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              hPad,
              widget.embedded ? 0 : AppSpace.md,
              hPad,
              widget.embedded ? 0 : BottomPadding.of(context, minimum: AppSpace.md),
            ),
            child: content,
          ),
        ),
      ],
    );
  }

  // ---- Step 2: Meet ----

  Widget _meetStep(
    BuildContext context, {
    required List<Credential> keys,
    required bool needsKey,
    required bool fixedModel,
    required bool rejected,
  }) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final name = _finalName(context);
    final hPad = widget.embedded ? 0.0 : AppSpace.lg;

    final keyFields = [
      DropdownButtonFormField<String>(
        isExpanded: true,
        key: ValueKey('key-$_credentialId-${keys.length}'),
        initialValue: _credentialId,
        decoration: InputDecoration(labelText: l10n.modelKey),
        items: [
          for (final k in keys)
            DropdownMenuItem(
              value: k.id,
              child: Text([k.label, providerLabel(k.provider), if (keyRejected(k)) l10n.keyFailing].join(' · ')),
            ),
        ],
        onChanged: hapticOnChanged(
          (v) => setState(() {
            _credentialId = v;
            _keyPicked = true;
            _modelPicked = false;
            _fillDefaultModel(keys);
          }),
        ),
      ),
      const SizedBox(height: AppSpace.xs),
      ModelPickerField(
        credentialId: _credentialId,
        value: _model,
        onChanged: (m) => setState(() {
          _model = m;
          _modelPicked = true;
        }),
      ),
    ];

    final String? missing = needsKey || _credentialId == null
        ? null
        : rejected
        ? l10n.createBotKeyRejected
        : (_model.isEmpty && !fixedModel)
        ? l10n.createBotNeedsModel
        : null;

    // ---- The bot being made ----
    final avatar = Semantics(
      button: true,
      label: l10n.newBotChangeLook,
      child: InkWell(
        key: const Key('newBotLook'),
        customBorder: const CircleBorder(),
        onTap: _busy ? null : _pickLook,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedSwitcher(
              duration: AppMotion.of(context, const Duration(milliseconds: 260)),
              switchInCurve: Curves.easeOutBack,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(a), child: child),
              ),
              child: KeyedSubtree(
                key: ValueKey('${_usePicture ? _picture : _avatar}|${_avatar == null || _avatar!.isEmpty ? name : ''}'),
                child: _usePicture && _picture != null
                    ? BotAvatar(name: name, preview: _picture!.cropped.png, size: 96)
                    : switch (Mascot.fromAvatar(_avatar)) {
                        final m? => MascotHero([m], size: 96),
                        null when _avatar == null || _avatar!.isEmpty => BotAvatar(name: name, avatar: '', size: 96),
                        null => BlankBotImage(size: 96, animate: ambientMotionOn(context)),
                      },
              ),
            ),
            PositionedDirectional(
              end: -2,
              bottom: -2,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: scheme.surface, width: 2),
                ),
                child: Icon(LucideIcons.palette, size: 14, color: scheme.onPrimary),
              ),
            ),
          ],
        ),
      ),
    );

    final nameField = IntrinsicWidth(
      child: TextField(
        key: const Key('newBotName'),
        controller: _name,
        textAlign: TextAlign.center,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.done,
        maxLength: 80,
        style: context.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4),
        decoration: InputDecoration(
          hintText: l10n.defaultBotName,
          counterText: '',
          filled: false,
          isDense: true,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: scheme.primary, width: 1.5)),
          contentPadding: const EdgeInsets.symmetric(vertical: 4),
          suffixIcon: Tooltip(
            message: l10n.newBotEditName,
            child: Icon(LucideIcons.pencil, size: 16, color: scheme.onSurfaceVariant),
          ),
          suffixIconConstraints: const BoxConstraints(minWidth: 28, minHeight: 20),
        ),
        onChanged: (_) => setState(() {}),
        onEditingComplete: () {
          Analytics.log('create_bot_identity_changed', {'kind': 'name'});
          FocusScope.of(context).unfocus();
        },
      ),
    );

    final summary = _summary?.trim().isNotEmpty == true ? _summary!.trim() : l10n.newBotBlankSummary;
    final routines = _template?.routines ?? const <TemplateRoutinesInner>[];

    final preview = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpace.sm),
        avatar,
        const SizedBox(height: AppSpace.md),
        nameField,
        const SizedBox(height: AppSpace.xxs),
        Text(
          summary,
          key: const Key('newBotSummary'),
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
        ),
        if (_draftOffline && _path == CreateBotPath.describe) ...[
          const SizedBox(height: AppSpace.xs),
          Text(
            l10n.newBotDraftOffline,
            textAlign: TextAlign.center,
            style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
        if (routines.isNotEmpty) ...[
          const SizedBox(height: AppSpace.sm),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.alarmClock, size: 13, color: scheme.tertiary),
              const SizedBox(width: AppSpace.xxs),
              Flexible(
                child: Text(
                  l10n.templateIncludesRoutines(routines.map((r) => r.name).join(', ')),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelSmall?.copyWith(color: scheme.tertiary),
                ),
              ),
            ],
          ),
        ],
        if (_starters.isNotEmpty) ...[
          const SizedBox(height: AppSpace.lg),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              l10n.personaTryAsking,
              style: context.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: AppSpace.xs),
          for (final s in _starters)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpace.xs),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.sm),
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: context.isDark ? 0.14 : 0.07),
                  borderRadius: BorderRadius.circular(AppRadius.card),
                ),
                child: Row(
                  children: [
                    Icon(LucideIcons.messageCircle, size: 15, color: scheme.primary),
                    const SizedBox(width: AppSpace.xs),
                    Expanded(child: Text(s, style: context.textTheme.bodyMedium)),
                  ],
                ),
              ),
            ),
        ],
      ],
    );

    // ---- Required steps, in plain sight ----
    final required = <Widget>[
      if (needsKey) ...[
        const SizedBox(height: AppSpace.lg),
        _NeedsKey(onAdded: () => ref.invalidate(credentialsProvider)),
      ] else if (_modelInSight && !fixedModel) ...[
        const SizedBox(height: AppSpace.lg),
        ...keyFields,
      ],
    ];

    // ---- Customize ----
    final customizeChildren = [
      _InstructionsField(controller: _persona),
      if (!needsKey && !_modelInSight && !fixedModel) ...[const SizedBox(height: AppSpace.md), ...keyFields],
    ];
    Widget customize({required bool alwaysOpen}) => alwaysOpen
        ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: customizeChildren)
        : _Fold(
            key: const Key('newBotCustomize'),
            open: _customizeOpen,
            title: l10n.newBotCustomize,
            subtitle: fixedModel || needsKey || _modelInSight ? l10n.newBotCustomizeHelpCloud : l10n.newBotCustomizeHelp,
            onToggle: () {
              HapticsHelper.selection();
              if (!_customizeOpen) Analytics.log('create_bot_customize_opened', {'path': ?_path?.value});
              setState(() => _customizeOpen = !_customizeOpen);
            },
            children: customizeChildren,
          );

    final create = GlowButton(
      key: const Key('createBotButton'),
      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
      onPressed: _busy || _credentialId == null || missing != null ? null : () => _create(fixedModel: fixedModel),
      child: _busy
          ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: scheme.onPrimary))
          : Text(l10n.newBotCreateNamed(name), maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    final actions = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        create,
        if (missing != null)
          Padding(
            padding: const EdgeInsets.only(top: AppSpace.xs),
            child: Text(
              missing,
              key: const Key('createBotMissing'),
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
      ],
    );

    return LayoutBuilder(
      builder: (context, c) {
        // Wide dialogs: the bot on the left, Customize open on the right.
        final wide = c.maxWidth >= 680;
        final scroll = wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 280, child: preview),
                  const SizedBox(width: AppSpace.xl),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.newBotCustomize,
                          style: context.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: AppSpace.xs),
                        ...required,
                        if (required.isNotEmpty) const SizedBox(height: AppSpace.md),
                        AppCardSurface(child: customize(alwaysOpen: true)),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [preview, ...required, const SizedBox(height: AppSpace.md), customize(alwaysOpen: false)],
              );
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _topBar(context, title: l10n.newBotMeetTitle(name), back: true),
            Flexible(
              child: SingleChildScrollView(
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(hPad, AppSpace.xs, hPad, AppSpace.md),
                child: scroll,
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                hPad,
                AppSpace.xs,
                hPad,
                widget.embedded ? 0 : BottomPadding.of(context, minimum: AppSpace.md),
              ),
              child: actions,
            ),
          ],
        );
      },
    );
  }
}

/// A persona as a small card in the Start step's grid: its look, name and one line.
class _PersonaCard extends StatelessWidget {
  const _PersonaCard({required this.template, required this.onTap});
  final Template template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Material(
      key: Key('personaCard-${template.id}'),
      color: context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: context.appColors.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          HapticsHelper.selection();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonaIcon(template: template, size: 36),
              const SizedBox(height: AppSpace.xs),
              Text(
                template.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              SizedBox(
                height: 34,
                child: Text(
                  template.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A quiet, full-width choice under the personas (Start blank, Import a bot).
class _QuietRow extends StatelessWidget {
  const _QuietRow({super.key, required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.card),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.xxs, vertical: AppSpace.sm),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: scheme.onSurface.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: scheme.onSurfaceVariant),
            ),
            const SizedBox(width: AppSpace.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(subtitle, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                ],
              ),
            ),
            Icon(LucideIcons.chevronRightDir, size: 18, color: scheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

/// A card-coloured box with a hairline, for Customize on wide screens.
class AppCardSurface extends StatelessWidget {
  const AppCardSurface({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpace.md),
      decoration: BoxDecoration(
        color: context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: context.appColors.hairline),
      ),
      child: child,
    );
  }
}

/// One fold with a title row; its [children] show when [open].
class _Fold extends StatelessWidget {
  const _Fold({super.key, required this.open, required this.title, required this.subtitle, required this.onToggle, required this.children});
  final bool open;
  final String title;
  final String subtitle;
  final VoidCallback onToggle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: context.isDark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: context.appColors.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.sm),
              child: Row(
                children: [
                  Icon(LucideIcons.slidersHorizontal, size: 18, color: scheme.onSurfaceVariant),
                  const SizedBox(width: AppSpace.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                        Text(subtitle, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  AnimatedRotation(
                    turns: open ? 0.5 : 0,
                    duration: AppMotion.of(context, AppMotion.fast),
                    child: Icon(LucideIcons.chevronDown, size: 18, color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: AppMotion.of(context, AppMotion.fast),
            curve: AppMotion.curve,
            alignment: Alignment.topCenter,
            child: open
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpace.md, 0, AppSpace.md, AppSpace.md),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// No key yet: the one required step, said plainly with the form to add one.
class _NeedsKey extends ConsumerWidget {
  const _NeedsKey({required this.onAdded});
  final VoidCallback onAdded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final billing = ref.watch(billingProvider).value;
    final casamaOff = billing?.casamaModels == BillingSummaryCasamaModelsEnum.off;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpace.xs,
      children: [
        Text(
          casamaOff
              ? ((billing?.casamaModelsNote?.trim().isNotEmpty ?? false) ? billing!.casamaModelsNote! : l10n.ownProviderRequiredBody)
              : l10n.addModelKeyFirst,
          style: context.textTheme.bodyMedium,
        ),
        if (casamaOff && upsellsAllowed)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('createBotSeePlans'),
              onPressed: () {
                Analytics.log('own_provider_required_shown', {'surface': 'create_bot', 'outcome': 'upgrade'});
                openPaywall(context, source: 'own_provider_required');
              },
              icon: const Icon(LucideIcons.gem, size: 16),
              label: Text(l10n.seePlans),
            ),
          ),
        AddKeyForm(onAdded: onAdded),
      ],
    );
  }
}

/// The bot's instructions inside Customize: a labelled text area.
class _InstructionsField extends StatelessWidget {
  const _InstructionsField({required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(LucideIcons.scrollText, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: AppSpace.xxs + 2),
            Text(
              context.l10n.persona,
              style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(context.l10n.newBotInstructionsHelp, style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: AppSpace.xs),
        TextField(
          key: const Key('botInstructions'),
          controller: controller,
          minLines: 4,
          maxLines: 12,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          style: context.textTheme.bodyMedium?.copyWith(height: 1.45),
          decoration: InputDecoration(hintText: context.l10n.personaHint, hintMaxLines: 3),
        ),
      ],
    );
  }
}
