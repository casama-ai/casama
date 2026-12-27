import 'dart:async';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../computer/bot_places.dart';
import '../computer/computer_screen.dart' show isPersonalComputer;
import '../voice/active_call.dart';
import '../voice/call_bubble.dart';
import '../voice/call_recap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dio/dio.dart' show DioException, DioExceptionType;

import '../share/share_moments.dart' show ChatShareRow;
import '../../core/app_update/app_update.dart' show holdWebReload;
import '../../core/backend.dart';
import '../../core/billing.dart';
import '../../core/country_warmth.dart';
import '../../core/cultural_calendar.dart';
import '../../core/rhythm_greeting.dart';
import '../../core/user_warmth.dart';
import '../billing/billing_screen.dart' show planCatalogProvider, storefrontProvider;
import 'widgets/home_action_tiles.dart';
import 'widgets/user_warmth_widgets.dart';
import '../../core/license_errors.dart';
import '../../core/chat_focus.dart';
import '../settings/model_keys_screen.dart' show casamaCloudCredentialId;
import '../../core/device_dictation.dart';
import '../../core/age_range.dart';
import '../../core/document_scanner.dart';
import '../../core/display_text.dart';
import '../../core/haptics.dart';
import '../../core/local_cache.dart';
import '../../core/media_cache.dart';
import '../../core/providers.dart';
import '../../core/remote_config.dart';
import '../../core/server_reachability.dart';
import '../../core/voice.dart';
import '../../core/widgets.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/wallpaper.dart';
import '../../ui/bottom_padding.dart';
import '../groups/empty_group.dart';
import 'delete_chat.dart';
import '../groups/group_chats.dart';
import '../integrations/integrations_screen.dart' show HubApp, hubAppsProvider;
import '../library/library_links.dart' show PublishedPageCard;
import '../island/run_tracker.dart';
import '../billing/out_of_credits.dart';
import '../billing/paywall.dart';
import '../billing/usage_trial_pill.dart';
import '../welcome/first_value_gate.dart' show FirstRunOverlayState;
import '../welcome/goal_picker_step.dart';
import '../welcome/heard_from_step.dart';
import '../bots/bot_email.dart';
import '../../ui/edge_fade.dart';
import '../../ui/form_sheet.dart';
import '../../ui/adaptive_modal.dart';
import '../../ui/app_card.dart';
import '../../ui/bot_avatar.dart';
import '../../ui/cover_image.dart';
import '../../ui/motion.dart';
import '../../ui/shell_header.dart';
import '../files/file_preview.dart';
import '../home/home_shell.dart';
import '../library/made_here.dart' show MadeHereButton, madeHereProvider, showMadeHereSheet, sidePanelMadeHereProvider;
import '../../core/dropped_files.dart';
import '../../ui/shell_layout.dart';
import '../../ui/labeled_icon_button.dart';
import '../projects/make_project.dart';
import 'chat_controller.dart';
import 'chat_detail.dart';
import 'local_actions.dart';
import 'photo_editor.dart';
import 'widgets/chat_time.dart';
import 'widgets/bot_ui.dart';
import 'widgets/bundle_summary_card.dart';
import 'widgets/app_tiles.dart';
import 'widgets/gallery_cards.dart';
import 'widgets/chat_delay.dart';
import 'widgets/chat_widgets.dart';
import 'widgets/mentions.dart';
import 'read_aloud.dart';
import 'widgets/composer.dart';
import 'widgets/screen_card.dart';
import '../app_browser/app_browser_chat.dart';
import '../app_browser/app_browser_flag.dart';
import '../app_browser/app_browser_header_button.dart';
import '../app_browser/app_browser_settings.dart' show appBrowserReadyProvider, openAppBrowserByHand;
import '../privacy/ai_consent_step.dart' show aiConsentAskedHereProvider;
import 'widgets/error_details.dart';
import 'widgets/limit_card.dart';
import 'widgets/reply_usage.dart';
import 'widgets/screen_held_actions.dart';
import 'widgets/reactions.dart';
import 'widgets/shared_files.dart';
import '../../core/analytics.dart';
import '../../core/client_tuning.dart';
import '../../core/snap_plugs.dart';
import 'widgets/intro_video.dart';
import '../permissions/permissions_card.dart';
import '../widgets/canvas_preview_card.dart';
import '../../core/distribution.dart' show upsellsAllowed;
import 'package:turns/scroll.dart';
import 'chat_scroll_style.dart';

/// The computer a bot uses, picked as the server picks it (`Computers.forBot`): its default
/// computer when it has one (and nothing else then), else its private computer, else the team
/// computer. Never some other computer in the workspace, so a file never lands on a computer the
/// bot can't see (Fix 17).
///
/// This is the bot's own computer, where files sent in chat go. A person's own computer is lent
/// to a bot, never its computer (computer places), so a default that still points at one counts
/// as none. [places], what the server says about the bot's places, matters on a server with no
/// cloud computers: there the person's computer is all the bot has, and it is the one used.
Computer? computerForBot(List<Computer> computers, String botId, {String? defaultComputerId, BotPlaces? places}) {
  if (places != null && places.home == null) {
    final mine = places.myComputer;
    for (final c in computers) {
      if (c.id == mine?.computerId) return c;
    }
  }
  if (defaultComputerId != null) {
    final picked = computers.where((c) => c.id == defaultComputerId).firstOrNull;
    if (picked == null) return null;
    if (picked.kind != ComputerKindEnum.local) return picked;
  }
  for (final c in computers) {
    if (c.ownerBotId == botId) return c;
  }
  for (final c in computers) {
    if (c.kind == ComputerKindEnum.team) return c;
  }
  return null;
}

Future<void> confirmRestore(BuildContext context, WidgetRef ref, String computerId, String checkpointId) async {
  final l10n = context.l10n;
  final ok = await showConfirm(context: context, title: l10n.restore, message: l10n.restoreConfirm, confirmLabel: l10n.restore);
  if (!ok || !context.mounted) return;
  final done = await runGuarded(context, () async {
    await ref.read(backendProvider).restoreCheckpoint(computerId, checkpointId);
    return true;
  });
  if (done == true && context.mounted) showSuccess(context, l10n.restored);
}

/// Phones close the keyboard after sending so the reply has the screen.
bool get _touchFirst => !kIsWeb && (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.android);

/// A computer with a keyboard, in the app or a browser (a phone's or tablet's browser reports its
/// own platform): a chat opens with the cursor in the message box (D-383).
bool get _keyboardFirst =>
    defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux;

/// Whether the app is in front: a window that isn't focused, or a hidden browser tab, isn't.
bool get _appInFront => switch (WidgetsBinding.instance.lifecycleState) {
  null || AppLifecycleState.resumed => true,
  _ => false,
};

/// The app's own starter requests, for when the server can't give personal ones (D-338,
/// CONVERSION-FUNNEL-PLAN §3): three one-tap tasks that show what Casama does that a plain chat
/// app can't (real browser lookup, tomorrow's morning brief, sorting today's to-dos).
List<(String, String)> _suggestions(BuildContext context) {
  final l10n = context.l10n;
  return [
    ('🌐', l10n.suggestBrowserLookup),
    ('☀️', l10n.suggestMorningBrief),
    ('✅', l10n.suggestPlanDay),
    ('💡', l10n.suggestCapabilities),
  ];
}

/// The thread while it opens: your message on the right and the bot's turns (its avatar and name
/// over a reply bubble) on the left, in the real bubbles' shapes, insets, line heights and gaps.
class ChatThreadSkeleton extends StatelessWidget {
  const ChatThreadSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final text = context.textTheme;
    final dark = context.isDark;
    Widget header() => Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.xs),
      child: Row(
        children: [
          const SkeletonBone(width: 24, height: 24, radius: 12),
          const SizedBox(width: AppSpace.xs),
          SizedBox(width: 72, child: SkeletonText(style: text.labelLarge?.copyWith(fontWeight: FontWeight.w700), widthFactor: 1)),
        ],
      ),
    );
    // AssistantMessage's bubble.
    Widget reply(double widthFactor, int lines) => LayoutBuilder(
      builder: (context, c) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: Container(
          width: c.maxWidth * widthFactor,
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: AppSpace.sm),
          decoration: BoxDecoration(
            color: dark ? scheme.surfaceContainer : scheme.surfaceContainerLowest,
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(6),
              topEnd: Radius.circular(20),
              bottomStart: Radius.circular(20),
              bottomEnd: Radius.circular(20),
            ),
            border: Border.all(color: context.appColors.hairline),
          ),
          child: SkeletonText(style: text.bodyLarge?.copyWith(height: 1.55), lines: lines, widthFactor: 0.9),
        ),
      ),
    );
    // UserBubble's bubble.
    Widget mine(double widthFactor) => LayoutBuilder(
      builder: (context, c) => Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Container(
          width: (c.maxWidth * 0.85).clamp(0.0, 560.0) * widthFactor,
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.md, vertical: 11),
          decoration: BoxDecoration(
            color: Color.alphaBlend(
              scheme.primary.withValues(alpha: dark ? 0.3 : 0.16),
              dark ? scheme.surfaceContainerHigh : scheme.surfaceContainerLowest,
            ),
            borderRadius: const BorderRadiusDirectional.only(
              topStart: Radius.circular(20),
              topEnd: Radius.circular(20),
              bottomStart: Radius.circular(20),
              bottomEnd: Radius.circular(6),
            ),
          ),
          child: SkeletonText(style: text.bodyLarge?.copyWith(height: 1.4), widthFactor: 0.8),
        ),
      ),
    );
    return SkeletonScope(
      child: ClipRect(
        // Cut off where the room ends (a keyboard, large text) rather than overflowing it.
        child: OverflowBox(
          alignment: Alignment.topCenter,
          minHeight: 0,
          maxHeight: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              mine(0.6),
              const SizedBox(height: AppSpace.xl),
              header(),
              reply(0.9, 3),
              const SizedBox(height: AppSpace.xl),
              mine(0.42),
              const SizedBox(height: AppSpace.xl),
              header(),
              reply(0.72, 2),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatScreen extends ConsumerStatefulWidget {
  /// Pause before dictation's automatic second try. Tests set it to zero.
  @visibleForTesting
  static Duration dictationRetryDelay = const Duration(milliseconds: 700);

  const ChatScreen({super.key, required this.botId, this.conversationId, this.focusMessageId, this.group = false, this.draft});

  /// A group chat (D-118): replies show which bot wrote them.
  final bool group;
  final String botId;
  final String? conversationId;

  /// A message to scroll to and highlight once the conversation loads (from search; D-103).
  final String? focusMessageId;

  /// Text to put in the composer, not sent (Change it from the Library: "About “Space Dodger”: ").
  final String? draft;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

/// How long a chat waits for its bot to show up in the list before it leaves (see `_watchGone`).
@visibleForTesting
const botGoneWait = Duration(seconds: 2);

class _ChatScreenState extends ConsumerState<ChatScreen> {
  late final ChatFocusReporter _chatFocus;
  String? _focusedConversation;
  // Highlights the @mentions that will count as they're typed (D-434).
  final _input = MentionTextEditingController();

  /// What the person was typing stays on the device per chat, so leaving and coming back (or a
  /// restart) keeps it. Bound to [_draftConversation] once the chat has opened.
  late final LocalCache _cache = ref.read(localCacheProvider);
  String? _draftKey;
  String? _draftConversation;
  Timer? _draftSave;

  static String _draftKeyFor(String botId, String? conversationId) => 'draft:$botId:${conversationId ?? 'new'}';

  /// Counts the chats this screen has shown: a send that comes back after the person moved on
  /// puts its words back in the chat it came from, never in the one on screen.
  int _chatGen = 0;

  /// The group's last speaker as the composer's "… will answer" line shows it (L7).
  ({String? conversationId, String? id})? _speaker;

  /// Leaves the chat on screen for another: its draft is saved and the box emptied, and until the
  /// next chat's draft is bound nothing typed or put back is saved as the old chat's (a request
  /// typed in one bot was posted to the group, build 108). Returns the new chat's number.
  int _leaveDraft() {
    _saveDraft();
    _draftKey = null;
    _draftConversation = null;
    _leftText = _input.text.trim().isEmpty ? null : _input.text;
    _leftAt = DateTime.now();
    if (_input.text.isNotEmpty) _input.clear();
    return ++_chatGen;
  }

  /// What the box held in the chat just left. The box is emptied then, but the system's text
  /// input can still hand that text back a moment later (it had an edit of its own on the way),
  /// and the next chat took it for something typed while it opened and kept it as its own draft:
  /// a draft showed in another bot's chat once in four switches (the customer's Windows build
  /// 117 round, W-N10). The box goes back to what it held when that text comes back within
  /// [_echoWindow] of the switch, and it is never kept as typed-while-opening.
  String? _leftText;
  DateTime? _leftAt;
  static const _echoWindow = Duration(milliseconds: 1500);

  /// The box's text as of its last change, for undoing an echo of [_leftText].
  String _lastText = '';

  /// [message] goes back to its own chat's draft, when the screen has moved to another chat
  /// meanwhile; true when it did.
  bool _restoreElsewhere(int gen, String botId, String? conversationId, String message) {
    if (gen == _chatGen) return false;
    unawaited(cacheWrite(_cache, _draftKeyFor(botId, conversationId), message));
    return true;
  }

  void _saveDraftSoon() {
    // The old chat's words handed back by the text input after a switch ([_leftText]): out of
    // this chat's box at once, not even for a frame, and never saved as its draft.
    final left = _leftText;
    if (left != null && _input.text == left && _input.text != _lastText) {
      if (DateTime.now().difference(_leftAt!) < _echoWindow) {
        _input.value = TextEditingValue(text: _lastText, selection: TextSelection.collapsed(offset: _lastText.length));
        return;
      }
      _leftText = null;
    }
    _lastText = _input.text;
    if (_draftKey == null) return;
    _draftSave?.cancel();
    _draftSave = Timer(const Duration(milliseconds: 400), _saveDraft);
  }

  void _saveDraft() {
    _draftSave?.cancel();
    final key = _draftKey;
    if (key == null) return;
    final text = _input.text;
    unawaited(cacheWrite(_cache, key, text.trim().isEmpty ? null : text));
  }

  /// Points the draft at [conversationId]: the old chat's text is saved and the new chat's comes
  /// back. A new chat that just got its id on the first send keeps what is in the box.
  Future<void> _bindDraft(String? conversationId) async {
    final key = _draftKeyFor(widget.botId, conversationId);
    if (key == _draftKey) return;
    final wasBound = _draftKey != null;
    final becameReal = wasBound && _draftConversation == null && conversationId != null && _draftKey == _draftKeyFor(widget.botId, null);
    if (becameReal) {
      unawaited(cacheWrite(_cache, _draftKey!, null));
      _draftKey = key;
      _draftConversation = conversationId;
      _saveDraft();
      return;
    }
    if (wasBound) _saveDraft();
    _draftKey = key;
    _draftConversation = conversationId;
    final saved = await cacheRead(_cache, key);
    if (!mounted || _draftKey != key) return;
    final text = saved is String ? saved : '';
    // On first open, what was typed while the chat loaded wins over an older draft; the old
    // chat's words coming back from the text input don't count as typed ([_leftText]).
    final echo = _leftText != null && _input.text == _leftText;
    if (!wasBound && _input.text.isNotEmpty && !echo) {
      _saveDraft();
      return;
    }
    if (_input.text == text) return;
    // This chat's own draft, even when it reads like the chat just left (not an echo).
    _lastText = text;
    _input.value = TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
  }

  // Group chats: @-mention suggestions for what's typed in [_input].
  late final _mentions = MentionController(_input);

  /// Read aloud (the player above the composer); a reply read from this chat stops when it closes.
  late final ReadAloudController _readAloud;

  /// Interactive UIs bots show in this chat (D-086); what the person does goes back as a message.
  late final _botUi = BotUiHost(onAction: _onUiAction);
  final _scroll = ScrollController();

  /// The turns thread (D-686): its own controller; [_scroll] drives the classic list. [_turns]
  /// says which is on screen (read each build). Every `if (_turns)` branch in this file is the
  /// turns side; the code around it is the classic list, unchanged, kept until one is chosen.
  final _turnsScroll = TurnScrollController();
  var _turns = true;

  /// The question the person just sent stays pinned at the top while its reply streams in
  /// below (turns only). Off when a chat opens, so it starts at the newest message.
  var _pinLatestQuestion = false;

  /// Following new messages waits while the person reads a reply to their own question: it comes
  /// back once that run has ended and they are at the bottom (turns only).
  var _holdFollow = false;
  final _focus = FocusNode();

  /// Marks the chat's notifications read when the app comes back to the front (D-383).
  late final AppLifecycleListener _lifecycle;
  final _showJump = ValueNotifier(false);
  var _recordingNow = false;
  final _recordingHold = Object();

  /// Recording a voice message. The web app doesn't reload itself for a new version meanwhile
  /// (docs/UPDATE-PROMPTS-PLAN.md D4).
  bool get _recording => _recordingNow;
  set _recording(bool on) {
    _recordingNow = on;
    holdWebReload(_recordingHold, on);
  }

  var _transcribing = false;
  /// The device's own recognizer is listening (words are typed live), not the recorder.
  DeviceDictation? _listening;

  /// Bumped when a device dictation starts or is cut short by Send: words from an older one are
  /// dropped, so the recognizer can't write a sent message back into the emptied box.
  var _dictationRun = 0;

  /// Bumped each time Send empties the box, so a dictation re-apply still pending (the keyboard
  /// echo workaround in [_applyInput]) never writes a sent message back.
  var _sentEpoch = 0;

  /// Enter was pressed in a group chat while its run worked: what's in the box goes when the run
  /// ends (a group run can't take a message mid-run, D-413).
  var _sendWhenDone = false;
  Dictation? _recorder;
  var _stickToBottom = true;
  var _opening = true;
  late String? _focusPending = widget.focusMessageId;
  String? _highlight;

  /// Find in this chat (Add 11): the bar above the thread.
  var _findOpen = false;

  void _openFind() => setState(() => _findOpen = true);

  /// Scrolls to a found message and highlights it, as a search result does.
  void _jumpToMessage(String id) => setState(() {
    _highlight = null;
    _focusPending = id;
  });
  final _focusKey = GlobalKey();
  final _pending = <_Pending>[];
  /// Skills picked with / for the next message (D-104).
  final _pickedSkills = <String>[];
  var _dragging = false;

  static int get _maxFileBytes => ClientTuning.maxFileBytes;
  static const int _maxAttachments = ClientTuning.maxAttachments;

  /// File links found in each reply (by entry: a changed reply is a new entry).
  final _sharedFiles = Expando<List<AttachmentRef>>();

  /// Rows built for the thread, with their inputs: while a reply streams, only its own row is
  /// built again on each word (see [_Row.inputs]).
  final _rowCache = <Key, (Object, Widget)>{};

  Widget _rowWidget(_Row row) {
    final inputs = row.inputs;
    if (inputs == null) return row.build();
    final hit = _rowCache[row.key];
    if (hit != null && hit.$1 == inputs) return hit.$2;
    final built = row.build();
    _rowCache[row.key] = (inputs, built);
    return built;
  }

  /// Uploads each file to `/v1/media` right away (never wakes a computer, works for bots with
  /// no computer; SERVER-TOOLS-PLAN Phase 4), so Send only waits for what is still in flight.
  Future<void> _addFiles(List<(String, Uint8List, String?)> files) async {
    final bot = ref.read(botsProvider).value?.where((b) => b.id == widget.botId).firstOrNull;
    final orgId = bot?.orgId ?? ref.read(currentOrgIdProvider);
    if (orgId == null) {
      showWarning(context, context.l10n.somethingWentWrong);
      return;
    }
    var limitWarned = false;
    for (final (name, bytes, mime) in files) {
      if (_pending.length >= _maxAttachments) {
        if (!limitWarned) {
          limitWarned = true;
          Analytics.log('attachment_limit_reached', {'source': 'chat', 'attempted': _pending.length + files.length});
          showWarning(context, context.l10n.tooManyAttachments(_maxAttachments));
        }
        break;
      }
      if (bytes.length > _maxFileBytes) {
        Analytics.log('attachment_too_large', {'source': 'chat', 'size_mb': (bytes.length / (1024 * 1024)).ceil()});
        showWarning(context, context.l10n.fileTooLarge(name));
        continue;
      }
      final item = _Pending(
        name: name,
        bytes: bytes,
        mime: (mime == null || mime.isEmpty) ? mimeFor(name) : mime,
        orgId: orgId,
      );
      setState(() => _pending.add(item));
      _upload(item);
    }
  }

  /// Uploads [item] in the background; [_Pending.upload] says how it went. Starting again (a
  /// retry, or an edited photo under a new name) makes any earlier try not count.
  void _upload(_Pending item) {
    final try_ = ++item.attempt;
    item
      ..failed = false
      ..error = null
      ..ref = null;
    final backend = ref.read(backendProvider);
    item.upload = () async {
      try {
        final mediaRef = await backend.uploadMedia(
          item.orgId,
          item.name,
          item.bytes,
          contentType: item.mime,
        );
        if (try_ != item.attempt) return false;
        // The chat shows the picture from the device, and never downloads it back.
        unawaited(MediaCache.write(MediaCache.keyFor('', mediaRef), item.bytes));
        item.ref = AttachmentRef(
          path: mediaRef,
          name: item.name,
          mimeType: item.mime,
          size: item.bytes.length,
        );
        if (mounted) setState(() {});
        return true;
      } catch (e) {
        if (try_ != item.attempt) return false;
        item.failed = true;
        if (mounted) {
          item.error = errorText(context, e);
          setState(() {});
          showFailure(context, context.l10n.attachFailed(item.name, item.error!));
        }
        return false;
      }
    }();
    // The web app doesn't reload itself for a new version while a file uploads (UPDATE-PROMPTS-PLAN D4).
    holdWebReload(item, true);
    unawaited(item.upload!.whenComplete(() => holdWebReload(item, false)));
  }

  /// Crop, rotate or draw on a photo before sending; the edited one replaces it.
  Future<void> _editPending(_Pending item) async {
    final edited = await editPhoto(context, item.bytes);
    if (edited == null || !mounted || !_pending.contains(item)) return;
    final base = item.name.contains('.') ? item.name.substring(0, item.name.lastIndexOf('.')) : item.name;
    final name = '$base.jpg';
    setState(() {
      item
        ..name = name
        ..bytes = edited
        ..mime = 'image/jpeg';
    });
    _upload(item);
  }

  Future<void> _pickFiles() async {
    final picked = await FilePicker.pickFiles();
    if (picked.isEmpty) return;
    await _addFiles([for (final f in picked) (f.name, await f.readAsBytes(), null)]);
  }

  var _pickingImage = false;

  Future<void> _pickPhotos() async {
    if (_pickingImage) return;
    _pickingImage = true;
    try {
      // 2048 px is more than vision models look at, and keeps a phone photo well under 1 MB.
      final images = await ImagePicker().pickMultiImage(imageQuality: 85, maxWidth: 2048, maxHeight: 2048);
      if (images.isEmpty || !mounted) return;
      await _addFiles([for (final x in images) (x.name, await x.readAsBytes(), x.mimeType)]);
    } on PlatformException catch (e) {
      if (e.code == 'already_active') return;
      if (!mounted) return;
      if (e.code == 'photo_access_denied') {
        showFailure(context, context.l10n.devicePermissionDenied);
      } else {
        showError(context, e);
      }
    } finally {
      _pickingImage = false;
    }
  }

  Future<void> _takePhoto() async {
    if (_pickingImage) return;
    _pickingImage = true;
    try {
      final x = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 85, maxWidth: 2048, maxHeight: 2048);
      if (x == null || !mounted) return;
      await _addFiles([(x.name, await x.readAsBytes(), x.mimeType)]);
    } on PlatformException catch (e) {
      if (e.code == 'already_active') return;
      if (!mounted) return;
      if (e.code == 'camera_access_denied') {
        showFailure(context, context.l10n.devicePermissionDenied);
      } else {
        showError(context, e);
      }
    } finally {
      _pickingImage = false;
    }
  }

  Future<void> _dropped(DropDoneDetails detail) async {
    setState(() => _dragging = false);
    await _addFiles([for (final f in detail.files) (f.name, await f.readAsBytes(), f.mimeType)]);
  }

  /// Dragged in from the app beside this one (D-411, Split View): text goes where the cursor is,
  /// files are attached.
  void _droppedFromApp(List<String> files, String text) {
    if (!mounted) return;
    if (text.isNotEmpty) {
      final at = _input.selection.isValid ? _input.selection.end : _input.text.length;
      _input.value = TextEditingValue(
        text: _input.text.replaceRange(at, at, text),
        selection: TextSelection.collapsed(offset: at + text.length),
      );
    }
    if (files.isEmpty) return;
    unawaited(() async {
      final read = [for (final path in files) (path.split('/').last, await XFile(path).readAsBytes(), null as String?)];
      if (mounted) await _addFiles(read);
    }());
  }

  @override
  void initState() {
    super.initState();
    _readAloud = ref.read(readAloudProvider.notifier);
    _chatFocus = ref.read(chatFocusProvider);
    _scroll.addListener(_onScroll);
    _turnsScroll.isAwayFromBottom.addListener(_onTurnsAway);
    _turnsScroll.isAutoScrolling.addListener(_onTurnsAway);
    // Change it (the Library): the request starts typed in, cursor at the end, ready to finish.
    final draft = widget.draft;
    if (draft != null && draft.isNotEmpty) {
      _input.value = TextEditingValue(text: draft, selection: TextSelection.collapsed(offset: draft.length));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
    }
    if (widget.focusMessageId == null) _focusComposerSoon();
    DroppedFiles.take(_droppedFromApp);
    _lifecycle = AppLifecycleListener(onResume: _backInFront);
    serverReachability.addListener(_serverBack);
    _input.addListener(_saveDraftSoon);
    _input.addListener(_syncComposerFocused);
    _focus.addListener(_syncComposerFocused);
    _listenToBot();
    // What this chat shows (a routine's result, a reply) is read once the chat is open, including
    // notifications that arrive while it is.
    ref.listenManual(chatControllerProvider(widget.botId).select((c) => c.running), (was, running) {
      if (was != true || running || !_sendWhenDone) return;
      _sendWhenDone = false;
      if (mounted && (_input.text.trim().isNotEmpty || _pending.any((p) => !p.failed))) unawaited(_sendFromComposer());
    });
    ref.listenManual(notificationsProvider, (_, next) {
      final botId = widget.botId;
      // A run in the chat on screen asks for the person while another run is being followed.
      final open = ref.read(chatControllerProvider(botId)).conversationId;
      for (final n in next.value ?? const <NotificationView>[]) {
        if (n.isRequest && n.readAt == null && open != null && n.conversationId == open && n.runId != null) {
          final run = n.runId!;
          Future.microtask(() {
            if (mounted) ref.read(chatControllerProvider(botId).notifier).followWaiting(open, run);
          });
        }
      }
      final fresh = [
        for (final n in next.value ?? const <NotificationView>[])
          if (n.readAt == null && !n.isRequest && n.botId == botId && (n.link?.startsWith('/bots/$botId/chat') ?? false)) n,
      ];
      if (fresh.isEmpty) return;
      // A routine just posted in the chat on screen (D-155): show its reply here.
      final controller = ref.read(chatControllerProvider(botId).notifier);
      final chat = ref.read(chatControllerProvider(botId));
      final conv = chat.conversationId;
      if (conv != null && !chat.running && fresh.any((n) => n.link!.contains('c=$conv'))) {
        Future.microtask(() {
          if (!mounted) return;
          unawaited(controller.open(conv).catchError((Object e) => debugPrint('chat refresh failed: $e')));
        });
      }
      // Read means seen: not while the window is behind others or the tab is hidden (D-383).
      // Coming back to the front marks them.
      if (_appInFront) Future.microtask(_markShownRead);
    }, fireImmediately: true);
    final gen = _chatGen;
    Future.microtask(() async {
      final c = ref.read(chatControllerProvider(widget.botId).notifier)..group = widget.group;
      try {
        await c.open(widget.conversationId, around: widget.focusMessageId);
      } finally {
        // Another chat opened meanwhile: that one binds its own draft.
        if (mounted && _opening && gen == _chatGen) setState(() => _opening = false);
        if (mounted && gen == _chatGen) unawaited(_bindDraft(ref.read(chatControllerProvider(widget.botId)).conversationId));
      }
    });
  }

  final _botListeners = <ProviderSubscription<String?>>[];

  /// Follows which conversation the bot on screen has open. The router keeps this screen when
  /// the person goes from one bot to another (the sidebar on a computer), so these are bound again
  /// for the new bot (D-413): they used to stay on the first bot, whose chat was then reported as
  /// "on screen" for good, and its replies stopped notifying on every device.
  void _listenToBot() {
    for (final s in _botListeners) {
      s.close();
    }
    _botListeners
      ..clear()
      // The chat's id changes without a reopen when the first send creates it or New chat clears it.
      ..add(
        ref.listenManual(chatControllerProvider(widget.botId).select((s) => s.conversationId), (_, next) {
          if (!_opening && _draftKey != null) _bindDraft(next);
        }),
      )
      // Replies to the chat on screen don't push to any of the person's devices (D-325).
      ..add(
        ref.listenManual(chatControllerProvider(widget.botId).select((s) => s.conversationId), (_, next) {
          _focusedConversation = next;
          _chatFocus.open(next);
          // Its notifications are read once it is the one showing.
          if (next != null && _appInFront) Future.microtask(_markShownRead);
        }, fireImmediately: true),
      );
  }

  /// On a computer, a chat opens ready to type in (D-383). Not over a dialog or sheet, which
  /// keeps the keyboard.
  void _focusComposerSoon() {
    if (!_keyboardFirst) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && (ModalRoute.of(context)?.isCurrent ?? true)) _focus.requestFocus();
    });
  }

  /// The app is back in front: the chat on screen catches up with what happened while it was
  /// away (its topics too), and what it shows counts as read.
  void _backInFront() {
    if (!mounted) return;
    unawaited(ref.read(chatControllerProvider(widget.botId).notifier).refresh());
    if (!widget.group) ref.invalidate(conversationsProvider(widget.botId));
    _markShownRead();
  }

  void _markShownRead() {
    if (mounted) {
      unawaited(
        ref
            .read(notificationsProvider.notifier)
            .markBotChatRead(widget.botId, conversationId: ref.read(chatControllerProvider(widget.botId)).conversationId)
            .catchError((_) {}),
      );
    }
  }

  @override
  void didUpdateWidget(ChatScreen old) {
    super.didUpdateWidget(old);
    if (old.botId != widget.botId) _listenToBot();
    if (old.botId != widget.botId || old.conversationId != widget.conversationId || old.focusMessageId != widget.focusMessageId || old.group != widget.group) {
      if (old.botId != widget.botId && widget.focusMessageId == null) _focusComposerSoon();
      // Keep what was typed in the chat being left before the next one opens.
      final gen = _leaveDraft();
      _rowCache.clear();
      _stickToBottom = true;
      _pinLatestQuestion = false;
      _rowAlias.clear();
      _holdFollow = false;
      _opening = true;
      _focusPending = widget.focusMessageId;
      Future.microtask(() async {
        final c = ref.read(chatControllerProvider(widget.botId).notifier)..group = widget.group;
        try {
          await c.open(widget.conversationId, around: widget.focusMessageId);
        } finally {
          if (mounted && _opening && gen == _chatGen) setState(() => _opening = false);
          if (mounted && gen == _chatGen) unawaited(_bindDraft(ref.read(chatControllerProvider(widget.botId)).conversationId));
        }
      });
    }
  }

  Future<void> _onUiAction(BotUiAction action) async {
    // Some card actions are the app's own: open a connection, a screen, an invite (D-129). A
    // connection made from a welcome card reports back here (D-204).
    if (await handleLocalUiAction(context, ref, action, send: _onUiAction)) return;
    if (!mounted) return;
    final chat = ref.read(chatControllerProvider(widget.botId));
    if (chat.running || chat.answeredUi.contains(action.surfaceId)) return;
    runGuarded(context, () => ref.read(chatControllerProvider(widget.botId).notifier).send(uiActionSummary(action), uiAction: action.toJson()));
  }

  /// The server answers again (it was restarting, or Docker on this computer was closed): a chat
  /// that failed to load while it was away, or shows its saved copy, opens again by itself.
  void _serverBack() {
    if (!mounted || serverReachability.value != Reachability.ok) return;
    final chat = ref.read(chatControllerProvider(widget.botId));
    if (!chat.loadFailed && !chat.offline) return;
    unawaited(ref.read(chatControllerProvider(widget.botId).notifier).open(widget.conversationId ?? chat.conversationId));
  }

  /// A bot that's gone from the list (archived or deleted elsewhere: by itself in chat, on another
  /// device, or before a restart that reopened its chat) leaves its chat for the bot list instead of
  /// "Say hello to ." with no name (customer 117 checks). It waits a moment, so a bot made a moment
  /// ago and not in the list yet isn't sent away.
  Timer? _goneTimer;

  void _watchGone(Bot? bot, bool listLoaded) {
    if (bot != null || !listLoaded || widget.group) {
      _goneTimer?.cancel();
      _goneTimer = null;
      return;
    }
    _goneTimer ??= Timer(botGoneWait, () {
      _goneTimer = null;
      if (!mounted || ref.read(botProvider(widget.botId)) != null) return;
      GoRouter.maybeOf(context)?.go('/bots');
    });
  }

  Timer? _convoRefreshTimer;

  /// Coalesces conversation-list invalidations onto the next turn so simultaneous changes to
  /// `botProvider`, `runTrackerProvider`, and `chatControllerProvider` never rebuild
  /// `conversationsProvider(botId)` twice in the same Riverpod flush.
  void _scheduleConversationsRefresh() {
    if (_convoRefreshTimer?.isActive ?? false) return;
    _convoRefreshTimer = Timer(Duration.zero, () {
      if (!mounted) return;
      ref.invalidate(conversationsProvider(widget.botId));
    });
  }

  void _syncComposerFocused() {
    final typing = _input.text.trim().isNotEmpty;
    FirstRunOverlayState.composerFocused =
        (_focus.hasFocus && (!_keyboardFirst || typing)) || typing;
  }

  @override
  void dispose() {
    _goneTimer?.cancel();
    _convoRefreshTimer?.cancel();
    serverReachability.removeListener(_serverBack);
    _input.removeListener(_syncComposerFocused);
    _focus.removeListener(_syncComposerFocused);
    FirstRunOverlayState.composerFocused = false;
    DroppedFiles.release(_droppedFromApp);
    _chatFocus.close(_focusedConversation);
    _lifecycle.dispose();
    unawaited(_readAloud.stop(chatKey: widget.botId));
    _listening?.cancel();
    if (_recording) _recorder?.cancel();
    holdWebReload(_recordingHold, false);
    _saveDraft();
    _botUi.dispose();
    _mentions.dispose();
    _input.dispose();
    _scroll.dispose();
    _turnsScroll.isAwayFromBottom.removeListener(_onTurnsAway);
    _turnsScroll.isAutoScrolling.removeListener(_onTurnsAway);
    _turnsScroll.dispose();
    _focus.dispose();
    _showJump.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final distance = _scroll.position.pixels;
    _stickToBottom = distance < 120;
    _showJump.value = distance > 400;
    // Near the top of what is loaded (the far end of the bottom-anchored list): fetch the page
    // before it. The list keeps its place, since new rows are added beyond the far end.
    if (_scroll.position.extentAfter < 600) {
      unawaited(ref.read(chatControllerProvider(widget.botId).notifier).loadEarlier().catchError((_) {}));
    }
  }

  /// The turns thread moved away from (or back to) the newest message: the jump button and
  /// following the bottom track it, as [_onScroll] does for the classic list.
  void _onTurnsAway() {
    if (!_turns) return;
    final away = _turnsScroll.isAwayFromBottom.value;
    _stickToBottom = !away;
    _showJump.value = away && !_turnsScroll.isAutoScrolling.value;
    if (!away) _releaseFollow();
  }

  /// Follows new messages again once the pinned question's run has ended and the reader is at
  /// the bottom. Never moves the view itself.
  void _releaseFollow() {
    if (!_holdFollow || _turnsScroll.isAwayFromBottom.value) return;
    if (ref.read(chatControllerProvider(widget.botId)).running) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _holdFollow && !_turnsScroll.isAwayFromBottom.value) setState(() => _holdFollow = false);
    });
  }

  /// Near the top of what is loaded in the turns thread: fetch the page before it. turns adds
  /// rows above without moving what is on screen.
  bool _onTurnsScroll(TurnScrollNotification n) {
    if (n.leadingExtent < 600) {
      unawaited(ref.read(chatControllerProvider(widget.botId).notifier).loadEarlier().catchError((_) {}));
    }
    return false;
  }

  /// What the turns thread does when the chat changes. A question the person just sent pins at
  /// the top (its reply streams in below it, nothing scrolls under the reader); a chat that just
  /// opened shows its newest message. Everything else, such as a reply arriving from another
  /// device, turns' own followBottom handles while no question is pinned.
  void _followTurns(ChatState? prev, ChatState next, {required bool opened}) {
    if (_focusPending != null) return;
    final last = next.entries.lastOrNull;
    final prevLast = prev?.entries.lastOrNull;
    // A message added at the end. A page of older messages loaded at the start also makes the list
    // longer, and when the person's own message is the newest one that must not read as a send.
    final grew = next.entries.length > (prev?.entries.length ?? 0) && !(last is MessageEntry && prevLast is MessageEntry && last.id == prevLast.id);
    _aliasConfirmedMessage(prev, next);
    if (opened || prev == null || prev.loading) {
      // A chat that just opened: its last message being the person's is history, not a send.
      if (opened) _settleTurnsOpen();
    } else if (grew && last is MessageEntry && last.role == 'user') {
      _pinLatestQuestion = true;
      _holdFollow = true;
    } else if (prev.running && !next.running) {
      _releaseFollow();
    }
  }

  /// The id a sent message had on this device, by the id the server gave it (turns only). turns
  /// knows each row by its id; when the server confirms a message its id changes, which would
  /// re-pin the question (pulling back someone who had scrolled away) and rebuild its bubble.
  final _rowAlias = <Object, Object>{};

  Object _turnsId(Object key) => _rowAlias[key] ?? key;

  void _aliasConfirmedMessage(ChatState? prev, ChatState next) {
    if (prev == null || prev.entries.length != next.entries.length) return;
    for (var i = prev.entries.length - 1; i >= 0 && i >= prev.entries.length - 6; i--) {
      final a = prev.entries[i], b = next.entries[i];
      if (a is MessageEntry && b is MessageEntry && a.role == 'user' && b.role == 'user' && a.id != b.id && a.id.startsWith('local-')) {
        _rowAlias[ValueKey(b.id)] = _rowAlias[ValueKey(a.id)] ?? ValueKey(a.id);
      }
    }
  }

  /// The turns thread's first row ([build] sets it).
  Object? _turnsFirstRow;

  /// A chat that just opened: one that fits on screen shows from its first row, a longer one from
  /// its newest. The first rows (the day divider, the first messages) can land after the view
  /// mounts, and turns keeps rows added at the start above the screen (so paging never moves
  /// what's read); without this a three-message chat opened scrolled past its first message.
  /// Whether it fits is measured, not counted: a few long replies fill several screens, and build
  /// 161 opened those on their first message.
  void _settleTurnsOpen() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_turns || _focusPending != null) return;
      final first = _turnsFirstRow;
      if (first != null && _turnsFits()) {
        unawaited(_turnsScroll.scrollTo(first, alignment: 0, animate: false));
      } else {
        unawaited(_turnsScroll.scrollToBottom(animate: false));
      }
    });
  }

  /// Whether the whole turns thread fits on screen as last laid out (nothing to scroll).
  bool _turnsFits() {
    if (!_turnsScroll.hasClients) return false;
    final p = _turnsScroll.position;
    return p.hasContentDimensions && p.maxScrollExtent - p.minScrollExtent <= 0.5;
  }

  /// Scrolls to the searched message: exactly when its row is built, else a rough jump first so
  /// the lazy list builds it, then exactly. It stays highlighted for a moment.
  void _scrollToFocus(String id, int index, int count) {
    _focusPending = null;
    _highlight = id;
    if (_turns) {
      // turns lands on the row itself, however far back, without building the rows between.
      _stickToBottom = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_turnsScroll.scrollTo(_turnsId(ValueKey(id)), alignment: 0.3));
      });
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted && _highlight == id) setState(() => _highlight = null);
      });
      return;
    }
    void exact([int tries = 3]) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final ctx = _focusKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(ctx, alignment: 0.3);
        } else if (tries > 0 && _scroll.hasClients) {
          _scroll.jumpTo(_scroll.position.maxScrollExtent * (count <= 1 ? 0 : (count - 1 - index) / (count - 1)));
          exact(tries - 1);
        }
      });
    }

    _stickToBottom = false;
    exact();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _highlight == id) setState(() => _highlight = null);
    });
  }

  void _followIfAtBottom({bool force = false}) {
    if (_focusPending != null) return;
    if (!force && !_stickToBottom) return;
    _toEnd();
  }

  /// Jumps to the end of the thread (offset 0 in the bottom-anchored list).
  void _toEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final p = _scroll.position;
      if (p.pixels != 0) p.jumpTo(0);
    });
  }

  double? _viewport;

  /// The thread got shorter (the keyboard opened, or the composer grew): keep what was at its
  /// bottom in view instead of leaving it under the composer. Following the latest message stays
  /// pinned to the end; otherwise the list moves up by as much as it shrank.
  bool _onThreadMetrics(ScrollMetricsNotification n) {
    // The turns thread moves with the keyboard itself (shiftWithBottomEdge).
    if (_turns || n.depth != 0) return false;
    final viewport = n.metrics.viewportDimension;
    final before = _viewport;
    _viewport = viewport;
    if (before == null || viewport >= before || _focusPending != null) return false;
    if (_stickToBottom) {
      _toEnd();
      return false;
    }
    return false;
  }

  /// Whether this chat exists on the server and this person may delete it (started it, or
  /// manages the bot).
  /// The open chat's row from the bot's list, once that has loaded.
  Conversation? _currentConversation(String? id) {
    if (id == null || widget.group) return null;
    return ref.watch(conversationsProvider(widget.botId)).value?.where((c) => c.id == id).firstOrNull;
  }

  /// A topic (never General) that isn't a project's chat yet can become one (D-295).
  bool _canMakeProject(String? id) {
    final c = _currentConversation(id);
    return c != null && c.isMain != true && c.parentConversationId != null && c.projectId == null;
  }

  Future<void> _makeProject(String id) => makeProjectFromTopic(
    context,
    ref,
    botId: widget.botId,
    conversationId: id,
    title: _currentConversation(id)?.title ?? '',
  );

  bool _canDeleteCurrent(String? id) {
    if (id == null) return false;
    final list = widget.group ? ref.watch(groupChatsProvider).value : ref.watch(conversationsProvider(widget.botId)).value;
    return list?.where((c) => c.id == id).firstOrNull?.canDelete == true;
  }

  Future<void> _deleteCurrent(String id, String botName) async {
    final deleted = await confirmDeleteChat(context, ref, conversationId: id, botId: widget.botId, botName: botName);
    if (!deleted || !mounted) return;
    // A group chat is gone from the sidebar too; a direct chat starts fresh with the same bot.
    if (widget.group) {
      context.go('/bots');
    } else {
      ref.read(chatControllerProvider(widget.botId).notifier).newChat();
    }
  }

  /// Starts the message to one group member (or everyone) from the empty group chat.
  /// Calls the bot in this chat, or goes back to its call when one is going on, whichever chat
  /// it's in (D-327).
  void _callBack(String? conversationId) {
    final live = ref.read(activeCallProvider).live;
    unawaited(
      context.pushOnce(
        live != null && live.botId == widget.botId
            ? callScreenPath(live)
            : '/bots/${widget.botId}/call${conversationId == null ? '' : '?c=$conversationId'}',
      ),
    );
  }

  void _startMention(String name) {
    final text = _input.text.trim();
    final value = '${text.isEmpty ? '' : '$text '}@$name ';
    _input.value = TextEditingValue(text: value, selection: TextSelection.collapsed(offset: value.length));
    _focus.requestFocus();
  }

  /// When [message] @mentions other bots, asks whether to start a group chat with them. Returns true
  /// when the message was dealt with here (taken to the group, or the sheet was dismissed and the
  /// draft stays), false to send it in this chat.
  Future<bool> _groupFromMention(String message) async {
    final picked = {for (final a in _mentions.pickedApps) a.label.toLowerCase()};
    final others = [
      for (final b in ref.read(botsProvider).value ?? const <Bot>[])
        if (b.id != widget.botId && b.archivedAt == null && !picked.contains(b.name.toLowerCase())) b,
    ];
    final named = mentionedOtherBots(others, message);
    if (named.isEmpty) return false;
    final l10n = context.l10n;
    final bot = ref.read(botProvider(widget.botId))?.name ?? '';
    final names = named.map((b) => b.name).join(', ');
    Analytics.log('group_mention_offered', {'bots': named.length});
    final choice = await showAdaptiveSheet<String>(
      context: context,
      dialogMaxWidth: 460,
      builder: (c) => FormSheet(
        key: const Key('groupFromMention'),
        icon: LucideIcons.usersRound,
        title: l10n.groupFromMentionTitle(names),
        subtitle: l10n.groupFromMentionBody(bot, names),
        submitLabel: l10n.groupFromMentionStart,
        submitKey: const Key('groupFromMentionStart'),
        cancelLabel: l10n.groupFromMentionSendHere,
        onCancel: () => Navigator.pop(c, 'here'),
        onSubmit: () => Navigator.pop(c, 'group'),
        children: const [],
      ),
    );
    Analytics.log('group_mention_choice', {'choice': choice ?? 'dismissed', 'bots': named.length});
    if (!mounted) return true;
    if (choice == 'here') return false;
    if (choice != 'group') return true;
    // Files waiting in the box stay in this chat's box; the words go to the group's.
    final opened = await openGroupWithBots(context, ref, botId: widget.botId, others: named, draft: message.trim());
    if (opened && mounted) {
      _mentions.clearPickedApps();
      _input.clear();
    }
    return true;
  }

  void _jumpToLatest() {
    Analytics.log('chat_jump_to_latest', {
      'scroll_style': _turns ? ChatScrollStyle.turns.name : ChatScrollStyle.classic.name,
      'streaming': ref.read(chatControllerProvider(widget.botId)).running,
    });
    if (_turns) {
      unawaited(_turnsScroll.scrollToBottom());
      return;
    }
    if (!_scroll.hasClients) return;
    final duration = AppMotion.of(context, const Duration(milliseconds: 380));
    if (duration == Duration.zero) {
      _scroll.jumpTo(0);
    } else {
      unawaited(_scroll.animateTo(0, duration: duration, curve: AppMotion.curve));
    }
  }

  Future<void> _send([String? text]) async {
    final message = text ?? _input.text;
    // Naming another bot in a direct chat changes nothing until here: Send asks whether to take the
    // message to a group chat with both, or send it here (build 117 leftovers, D-642).
    if (text == null && !widget.group && await _groupFromMention(message)) return;
    if (!mounted) return;
    // A file that failed to upload never drops out silently: the message stays in the box with the
    // failed chip, and goes only when the person picks Send without it (or retries the file).
    final failed = text == null ? [for (final p in _pending) if (p.failed) p] : const <_Pending>[];
    if (failed.isNotEmpty) {
      final names = failed.map((p) => p.name).join(', ');
      final without = await showConfirm(
        context: context,
        title: context.l10n.attachFailedTitle(names),
        message: failed.first.error,
        confirmLabel: failed.length == 1 ? context.l10n.sendWithoutIt : context.l10n.sendWithoutThem,
        confirmKey: const Key('sendWithoutFailed'),
      );
      if (!without || !mounted) return;
      setState(() => _pending.removeWhere(failed.contains));
    }
    // The rest go with the message. A file's media:<id> exists only once its upload is done, so Send
    // waits for the ones still in flight (each started the moment it was picked).
    final items = text == null ? [for (final p in _pending) if (!p.failed) p] : const <_Pending>[];
    if (message.trim().isEmpty && items.isEmpty) return;
    final inFlight = [for (final p in items) if (p.ref == null) p];
    if (inFlight.isNotEmpty) {
      final results = await Future.wait([for (final p in inFlight) p.upload!]);
      if (!mounted) return;
      if (!results.every((ok) => ok)) {
        showFailure(context, context.l10n.messageNotSent);
        return;
      }
    }
    final attachments = [for (final p in items) if (p.ref != null) p.ref!];
    if (message.trim().isEmpty && attachments.isEmpty) return;
    final skills = text == null ? [..._pickedSkills] : const <String>[];
    final apps = text == null ? [..._mentions.pickedApps] : const <MessageAppMention>[];
    if (text == null) {
      _sentEpoch++;
      _mentions.clearPickedApps();
      _input.clear();
      setState(() {
        _pending.removeWhere(items.contains);
        _pickedSkills.clear();
      });
    }
    _stickToBottom = true;
    if (_touchFirst) FocusManager.instance.primaryFocus?.unfocus();
    var notSent = false;
    // The chat this message belongs to, whatever is on screen when the send comes back.
    final gen = _chatGen;
    final fromBot = widget.botId;
    final fromConversation = ref.read(chatControllerProvider(fromBot)).conversationId;
    final ok = await runGuarded(context, () async {
      try {
        await ref.read(chatControllerProvider(fromBot).notifier).send(message, attachments: attachments, skills: skills, apps: apps);
      } on UploadsFailed {
        notSent = true;
      }
      return true;
    });
    // Failed before its bubble showed (the chat itself couldn't be created): back to the box.
    if (ok == null && mounted && text == null) {
      final kept = ref.read(chatControllerProvider(fromBot)).entries.any((e) => e is MessageEntry && e.failed && e.text == message.trim());
      if (!kept && _restoreElsewhere(gen, fromBot, fromConversation, message)) return;
      if (!kept) {
        setState(() {
          if (_input.text.trim().isEmpty) _input.text = message;
          _pending.insertAll(0, [for (final p in items) if (!_pending.contains(p)) p]);
          _pickedSkills.addAll([for (final s in skills) if (!_pickedSkills.contains(s)) s]);
        });
        _mentions.restorePickedApps(apps);
      }
      return;
    }
    if (notSent) {
      // Nothing is lost: the words and files come back to the box, failed ones marked to retry.
      if (!mounted) return;
      if (_restoreElsewhere(gen, fromBot, fromConversation, message)) {
        showFailure(context, context.l10n.messageNotSent);
        return;
      }
      setState(() {
        if (_input.text.trim().isEmpty) _input.text = message;
        _pending.insertAll(0, [for (final p in items) if (!_pending.contains(p)) p]);
        _pickedSkills.addAll([for (final s in skills) if (!_pickedSkills.contains(s)) s]);
      });
      _mentions.restorePickedApps(apps);
      showFailure(context, context.l10n.messageNotSent);
      return;
    }
    if (!_touchFirst && mounted) _focus.requestFocus();
  }

  ChatController controllerOf() => ref.read(chatControllerProvider(widget.botId).notifier);

  /// A message the server has (a uuid), so it can carry reactions (D-331).
  static final _savedMessageId = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', caseSensitive: false);
  static bool _reactable(MessageEntry e) => !e.failed && !e.uploading && _savedMessageId.hasMatch(e.id);

  /// Regenerate (Add 11): the reply is asked for again; the old one stays as another version.
  Future<void> _regenerate(String replyId) async {
    _stickToBottom = true;
    _pinLatestQuestion = true;
    _holdFollow = true;
    await runGuarded(context, () => controllerOf().regenerate(replyId));
  }

  /// Try Again on a failed run: the same question is asked again, so it pins like a new send.
  Future<void> _retryRun() async {
    _stickToBottom = true;
    _pinLatestQuestion = true;
    _holdFollow = true;
    await runGuarded(context, controllerOf().retry);
  }

  /// Your reaction to a message (D-331): [emoji] sets or replaces it, null takes it back.
  Future<void> _react(String messageId, String? emoji, ReactionSurface surface, {required bool onBot}) async {
    final props = {'on': onBot ? 'bot' : 'person', 'surface': surface.analyticsName};
    if (emoji == null) {
      Analytics.log('message_reaction_removed', props);
    } else {
      Analytics.log('message_reacted', {...props, 'emoji': emoji, 'conversation_kind': widget.group ? 'group' : 'direct'});
      Analytics.feature('reactions');
    }
    await runGuarded(context, () => controllerOf().react(messageId, emoji));
  }

  /// Who reacted to a message, a tab per emoji (D-331).
  void _showReactionPeople(String messageId, String emoji) {
    final chat = ref.read(chatControllerProvider(widget.botId));
    final id = chat.conversationId;
    final groups = chat.reactions[messageId] ?? const <ReactionGroup>[];
    if (id == null || groups.isEmpty) return;
    final backend = ref.read(backendProvider);
    final mine = ReactionGroup.mineOf(groups);
    final onBot = chat.entries.any((e) => e is MessageEntry && e.id == messageId && e.role != 'user');
    showReactionPeople(
      context,
      groups: groups,
      load: () => backend.reactionPeople(id, messageId),
      me: backend.userId,
      initialEmoji: emoji,
      onRemoveMine: mine == null ? null : () => _react(messageId, null, ReactionSurface.chip, onBot: onBot),
    );
  }

  /// The chips row under a message, when it has reactions.
  void _reactionRow(List<_Row> rows, String messageId, List<ReactionGroup>? groups, {required bool onBot}) {
    if (groups == null || groups.isEmpty) return;
    rows.add(
      _Row(
        ValueKey('rx-$messageId'),
        AppSpace.xxs,
        () => ReactionChips(
          key: Key('reactions-$messageId'),
          groups: groups,
          alignEnd: !onBot,
          onReact: (emoji, surface) => _react(messageId, emoji, surface, onBot: onBot),
          onShowPeople: (emoji) => _showReactionPeople(messageId, emoji),
        ),
        inputs: groups,
      ),
    );
  }

  /// Delete one message (Add 11), after asking.
  Future<void> _deleteMessage(String messageId) async {
    final l10n = context.l10n;
    final ok = await showConfirm(
      context: context,
      title: l10n.deleteMessageTitle,
      message: l10n.deleteMessageBody,
      confirmLabel: l10n.delete,
      destructive: true,
      icon: LucideIcons.trash2,
      confirmKey: const Key('confirmDeleteMessage'),
    );
    if (!ok || !mounted) return;
    final done = await runGuarded(context, () async {
      await controllerOf().deleteMessage(messageId);
      return true;
    });
    if (done == true && mounted) showSuccess(context, l10n.messageDeleted);
  }

  /// A picture pasted into the composer (Add 11): PNG unless its bytes say JPEG.
  Future<void> _pasteImage(Uint8List bytes) async {
    if (!mounted) return;
    final jpeg = bytes.length > 2 && bytes[0] == 0xFF && bytes[1] == 0xD8;
    final stamp = DateTime.now().millisecondsSinceEpoch;
    await _addFiles([(jpeg ? 'pasted-$stamp.jpg' : 'pasted-$stamp.png', bytes, jpeg ? 'image/jpeg' : 'image/png')]);
  }

  /// Native iOS/iPadOS document scanner (docs/APPLE-INTEGRATIONS-PLAN.md §6.4). Closing the
  /// scanner answers nothing and says nothing; a scan that failed says so in plain words.
  Future<void> _scanDocument() async {
    if (!mounted) return;
    final ScannedDocument? doc;
    try {
      doc = await ref.read(documentScannerProvider).scan();
    } catch (e) {
      debugPrint('document scan failed: $e');
      if (e is PlatformException && e.code == 'cancelled') return;
      if (mounted) showError(context, context.l10n.scanFailed);
      return;
    }
    if (doc == null || !mounted) return;
    await _addFiles([(doc.name, doc.bytes, 'application/pdf')]);
  }

  /// Edit and resend (D-108): the conversation forks at this message and reruns from it.
  Future<void> _editMessage(MessageEntry e) async {
    final text = await showAdaptiveSheet<String>(context: context, builder: (_) => _EditSheet(initial: e.text));
    if (text == null || text.trim().isEmpty || text.trim() == e.text.trim() || !mounted) return;
    _stickToBottom = true;
    _pinLatestQuestion = true;
    _holdFollow = true;
    Analytics.feature('edit_resend');
    final lower = text.toLowerCase();
    final keptApps = [
      for (final a in e.apps)
        if (lower.contains('@${a.label.toLowerCase()}')) a.toRef(),
    ];
    await runGuarded(context, () => ref.read(chatControllerProvider(widget.botId).notifier).edit(e.id, text, apps: keptApps));
  }

  /// Dictation: tap to start, tap again to stop. The recording goes to the server (Whisper, which
  /// copes with mixed languages); if that fails, the clip is tried once more, and after that the
  /// mic uses the device's own recognizer for a while, typing words as the person speaks.
  Future<void> _toggleDictation() async {
    Analytics.feature('dictation');
    final device = _listening;
    if (device != null) {
      await device.stop(); // onEnd finishes up.
      return;
    }
    if (_recording) return _stopRecording();
    final route = ref.read(dictationRouteProvider);
    final deviceDictation = ref.read(deviceDictationProvider);
    if (route.preferDevice && deviceDictation.supported) {
      if (await _startDevice(deviceDictation)) return;
      // Denied or missing: the server it is, and say nothing; the recorder may still work.
      route.useServer();
      if (!mounted) return;
    }
    await _startRecording();
  }

  /// Where this device remembers that the person agreed to send dictation audio to OpenAI.
  static const _dictationConsentKey = 'voice.dictationConsent.v1';

  /// App Store 5.1.2(i): asks once before sending voice recordings to OpenAI (via OpenRouter).
  Future<bool> _confirmServerDictation() async {
    if (!ref.read(aiConsentAskedHereProvider)) return true;
    final prefs = await SharedPreferences.getInstance()
        .then<SharedPreferences?>((p) => p)
        .catchError((_) => null);
    if (!mounted) return false;
    if (prefs?.getBool(_dictationConsentKey) == true) return true;
    final l10n = context.l10n;
    final ok = await showConfirm(
      context: context,
      icon: LucideIcons.mic,
      title: l10n.dictationConsentTitle,
      message: l10n.dictationConsentBody,
      confirmLabel: l10n.dictationConsentAgree,
      cancelLabel: l10n.dictationConsentNotNow,
      confirmKey: const Key('dictationConsentAgree'),
    );
    if (!mounted) return false;
    Analytics.log('ai_consent_prompt', {
      'surface': 'dictation',
      'action': ok ? 'agreed' : 'declined',
    });
    if (!ok) return false;
    await prefs?.setBool(_dictationConsentKey, true);
    return mounted;
  }

  Future<void> _startRecording() async {
    if (!await _confirmServerDictation()) return;
    final dictation = ref.read(dictationProvider);
    try {
      if (await snapMicMissing('dictation')) {
        if (mounted) showWarning(context, context.l10n.snapMicNotAllowed);
        return;
      }
      final ok = await dictation.start();
      if (!mounted) return;
      if (!ok) {
        showWarning(context, context.l10n.micPermissionNeeded);
        return;
      }
      _recorder = dictation;
      Haptic.tap();
      setState(() => _recording = true);
    } catch (e) {
      if (mounted) showError(context, e);
    }
  }

  Future<bool> _startDevice(DeviceDictation device) async {
    final before = _input.text.trimRight();
    String join(String words) => before.isEmpty ? words : '$before $words';
    var latest = '';
    final run = ++_dictationRun;
    final started = await device.start(
      onWords: (words) {
        if (!mounted || run != _dictationRun) return;
        latest = words;
        final next = join(words);
        _input.value = TextEditingValue(text: next, selection: TextSelection.collapsed(offset: next.length));
      },
      onEnd: (end) {
        if (!mounted || run != _dictationRun) return;
        setState(() {
          _listening = null;
          _recording = false;
        });
        switch (end) {
          case DeviceDictationEnd.done:
            Haptic.confirm();
            _applyInput(join(latest));
          case DeviceDictationEnd.nothingHeard:
            showWarning(context, context.l10n.dictationEmpty);
          case DeviceDictationEnd.failed:
            ref.read(dictationRouteProvider).useServer();
            showFailure(context, context.l10n.dictationDeviceFailed);
        }
      },
    );
    if (!started || !mounted) return false;
    Haptic.tap();
    setState(() {
      _listening = device;
      _recording = true;
    });
    return true;
  }

  /// Send from the composer. While dictating, it finishes first: the device's words are already
  /// in the box (and its recognizer is cut off so nothing comes back after), a recording is
  /// transcribed into the box, and then everything goes as one message.
  Future<void> _sendFromComposer() async {
    final device = _listening;
    if (device != null) {
      _dictationRun++;
      setState(() {
        _listening = null;
        _recording = false;
      });
      unawaited(device.cancel());
    } else if (_recording) {
      await _stopRecording();
      if (!mounted) return;
    }
    await _send();
  }

  Future<void> _stopRecording() async {
    final Dictation dictation = _recorder ?? ref.read(dictationProvider);
    setState(() {
      _recording = false;
      _transcribing = true;
    });
    try {
      final clip = await dictation.stop();
      if (!mounted) return;
      if (clip == null) {
        showWarning(context, context.l10n.dictationEmpty);
        return;
      }
      await _transcribe(clip);
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _transcribing = false);
    }
  }

  /// Sends [clip] to the server, once more on a failure that might pass, then falls back.
  Future<void> _transcribe((Uint8List, String) clip, {bool retried = false}) async {
    try {
      final text = await ref.read(backendProvider).transcribe(widget.botId, clip.$1, clip.$2);
      if (!mounted) return;
      final spoken = text.trim();
      if (spoken.isEmpty) {
        showWarning(context, context.l10n.dictationEmpty);
        return;
      }
      Haptic.confirm();
      _typeDictation(spoken);
    } catch (e) {
      if (!mounted) return;
      final status = e is DioException ? e.response?.statusCode : null;
      final paywall = onPaymentRequired;
      if (status == 402 && paywall != null && !licenseErrorCodes.contains(problemOf(e)?.code)) {
        await paywall(context, errorText(context, e), 'blocked_action');
        return;
      }
      final code = problemOf(e)?.code;
      final device = ref.read(deviceDictationProvider);
      final route = ref.read(dictationRouteProvider);
      if (code == 'dictation_unavailable') {
        // No service (or a key that was refused): nothing to retry. The device, if it can.
        if (device.supported) {
          route.useDevice(forSession: true);
          _offerDevice(context.l10n.dictationNoServiceUseDevice);
        } else {
          showError(context, e);
        }
        return;
      }
      if (!_mightPass(e, status, code)) {
        showError(context, e);
        return;
      }
      if (!retried) {
        await Future<void>.delayed(ChatScreen.dictationRetryDelay);
        if (mounted) await _transcribe(clip, retried: true);
        return;
      }
      if (device.supported) {
        route.useDevice();
        _offerDevice(context.l10n.dictationFailedUseDevice);
        return;
      }
      Haptic.reject();
      showToast(
        context,
        context.l10n.dictationFailed,
        kind: ToastKind.error,
        duration: const Duration(seconds: 8),
        action: SnackBarAction(label: context.l10n.dictationRetry, onPressed: () => _retryTranscribe(clip)),
      );
    }
  }

  /// Says why the server's dictation didn't work, with a button that starts the device listening
  /// right away. The snackbar floats over the composer, so "tap the mic" would mean reaching under it.
  void _offerDevice(String message) {
    Haptic.warn();
    showToast(
      context,
      message,
      kind: ToastKind.warning,
      duration: const Duration(seconds: 8),
      action: SnackBarAction(label: context.l10n.dictationSayAgain, onPressed: _listenOnDevice),
    );
  }

  Future<void> _listenOnDevice() async {
    if (!mounted || _recording || _transcribing) return;
    if (await _startDevice(ref.read(deviceDictationProvider)) || !mounted) return;
    // Speech permission denied, or no recognizer after all: the mic goes back to the server.
    ref.read(dictationRouteProvider).useServer();
    showWarning(context, context.l10n.dictationDevicePermission);
  }

  Future<void> _retryTranscribe((Uint8List, String) clip) async {
    if (!mounted || _transcribing) return;
    setState(() => _transcribing = true);
    try {
      await _transcribe(clip, retried: true);
    } finally {
      if (mounted) setState(() => _transcribing = false);
    }
  }

  /// A failure another try (or the device) could get past: the service choked on the clip, the
  /// server had a moment, or the connection dropped. Not a plan limit or a bad request.
  bool _mightPass(Object e, int? status, String? code) {
    if (code == 'transcription_failed') return true;
    if (e is! DioException) return false;
    if (status == null) {
      return const {
        DioExceptionType.connectionError,
        DioExceptionType.connectionTimeout,
        DioExceptionType.sendTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.unknown,
      }.contains(e.type);
    }
    return status >= 500 || status == 429 || status == 408;
  }

  /// Puts [spoken] in the message box. iOS and Android's keyboard writes the previous value back
  /// over a programmatic edit, so the transcript is applied again after that echo.
  void _typeDictation(String spoken) => _applyInput(_input.text.isEmpty ? spoken : '${_input.text} $spoken');

  void _applyInput(String next) {
    final value = TextEditingValue(text: next, selection: TextSelection.collapsed(offset: next.length));
    final epoch = _sentEpoch;
    void apply() {
      if (!mounted || epoch != _sentEpoch || _input.text.contains(next)) return;
      _input.value = value;
    }

    _input.value = value;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      apply();
      WidgetsBinding.instance.addPostFrameCallback((_) => apply());
    });
    Future<void>.delayed(const Duration(milliseconds: 150), apply);
  }

  /// Messages' @mentions of bots (in group chats, D-118) and apps (in any chat, D-434) show as
  /// pills that open the bot's profile or the app's connection page.
  Widget _withMentions(Widget thread) {
    final ids = widget.group
        ? (ref.watch(groupChatsProvider).value?.where((g) => g.id == widget.conversationId).firstOrNull?.botIds.toList() ?? const <String>[])
        : [widget.botId];
    final bots = widget.group
        ? [for (final b in ref.watch(botsProvider).value ?? const <Bot>[]) if (ids.contains(b.id)) b]
        : const <Bot>[];
    final integrationsAsync = ref.watch(integrationsProvider);
    final integrations = integrationsAsync.value ?? const <Integration>[];
    final catalog = ref.watch(appCatalogProvider).value;
    final hubApps = ref.watch(hubAppsProvider).value ?? const <HubApp>[];
    final attachedIds = <String>{
      for (final id in ids) ...(ref.watch(botIntegrationIdsProvider(id)).value ?? const <String>{}),
    };
    final built = buildMentionableApps(
      integrations: integrations,
      attachedIds: attachedIds,
      hubApps: hubApps,
      catalog: catalog,
    );
    final scope = MentionScope(
      bots: bots,
      apps: built.connected,
      knownIntegrationIds: integrationsAsync.hasValue ? {for (final i in integrations) i.id} : null,
      onOpen: (bot) => context.pushOnce('/bots/${bot.id}/settings'),
      onOpenApp: (id) => context.pushOnce('/settings/integrations/$id'),
      child: thread,
    );
    // The composer highlights the same names the sent message will show as pills.
    _input.pattern = bots.isEmpty && built.connected.isEmpty ? null : scope.pattern;
    return scope;
  }

  /// Reads [m] aloud in its bot's voice, or stops when it's the one being read.
  Future<void> _speak(MessageEntry m) async {
    if (ref.read(readAloudProvider)?.messageId == m.id) return _readAloud.stop();
    Analytics.feature('read_aloud');
    final bots = ref.read(botsProvider).value ?? const <Bot>[];
    final speaker = bots.where((b) => b.id == (m.botId ?? widget.botId)).firstOrNull ?? bots.where((b) => b.id == widget.botId).firstOrNull;
    final backend = ref.read(backendProvider);
    await runGuarded(
      context,
      () => _readAloud.toggle(
        chatKey: widget.botId,
        messageId: m.id,
        name: speaker?.name ?? '',
        avatar: speaker?.avatarUrl,
        text: m.text,
        fetch: () => backend.speech(m.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bot = ref.watch(botProvider(widget.botId));
    _watchGone(bot, ref.watch(botsProvider.select((b) => b.hasValue && !b.isLoading)));
    // Only what the screen around the thread shows. A streamed word changes none of it, so it
    // rebuilds the thread alone (the Consumer below), not the header and the composer.
    final chat = ref.watch(chatControllerProvider(widget.botId).select((c) => _chatFrame(c, group: widget.group)));
    final speaker = holdSpeaker(
      held: _speaker,
      conversationId: chat.conversationId,
      lastSpeakerId: chat.lastSpeakerId,
      running: chat.running,
    );
    _speaker = speaker;
    final controller = ref.read(chatControllerProvider(widget.botId).notifier);
    final computer = computerForBot(
      ref.watch(computersProvider).value ?? const [],
      widget.botId,
      defaultComputerId: bot?.defaultComputerId,
      places: ref.watch(botPlacesProvider(widget.botId)).value,
    );
    // A topic that finishes, or starts needing the person, while another one is on screen: its
    // chip follows (D-413). The chips used to keep "working" until this chat itself changed.
    ref.listen(botProvider(widget.botId).select((b) => b?.status), (prev, next) {
      if (prev != next) _scheduleConversationsRefresh();
    });
    ref.listen(
      runTrackerProvider.select(
        (runs) => [
          for (final r in runs)
            if (r.botId == widget.botId) '${r.runId}:${r.status}:${r.ended}',
        ].join(','),
      ),
      (prev, next) {
        if (prev != next) _scheduleConversationsRefresh();
      },
    );
    _turns = ref.watch(chatScrollStyleProvider) == ChatScrollStyle.turns;
    ref.listen(chatControllerProvider(widget.botId), (prev, next) {
      // General and topics (D-253): the chips and statuses follow what happens here.
      if (prev?.conversationId != next.conversationId || (prev?.running ?? false) != next.running) {
        _scheduleConversationsRefresh();
      }
      final opened = (prev?.loading ?? false) && !next.loading;
      if (_turns) {
        _followTurns(prev, next, opened: opened);
        return;
      }
      _followIfAtBottom(
        force:
            opened ||
            (next.entries.length > (prev?.entries.length ?? 0) &&
                next.entries.lastOrNull is MessageEntry &&
                (next.entries.last as MessageEntry).role == 'user'),
      );
    });
    final name = bot?.name ?? '';
    // Simple chats by default: what the bot is doing in a few words, not each step (D-162).
    final showSteps = ref.watch(showBotStepsProvider);
    // Power users can see what each reply cost under it (D-307).
    final showUsage = ref.watch(showReplyUsageProvider);
    final layout = layoutFor(MediaQuery.sizeOf(context).width);
    // Teen mode (13 to 17) has no computers (docs/APPLE-INTEGRATIONS-PLAN.md decision 1b): no way in.
    final teen = ref.watch(isTeenModeProvider);
    final shell = ShellLayout.maybeOf(context);
    // The chat list is on screen beside this chat.
    final besideList = shell != null && shell.size == LayoutSize.split && shell.pane == PaneRole.detail;
    final currentConv = _currentConversation(chat.conversationId);
    final topicLabel = widget.group
        ? null
        : (currentConv == null || currentConv.isMain == true)
            ? l10n.generalChat
            : (currentConv.title?.trim().isNotEmpty == true ? currentConv.title!.trim() : l10n.generalChat);
    // Calm UI header subtitle: "Working…" while active, else the current topic name with ⌄.
    final status = chat.running
        ? l10n.workingEllipsis
        : (topicLabel != null ? '$topicLabel ⌄' : (bot?.status == BotStatusEnum.waiting ? l10n.botStatusWaiting : null));
    // The bot is working on its computer: this run has used it, or the computer is waking for it.
    final computerInUse = ref.watch(chatControllerProvider(widget.botId).select(_computerInUse));
    final computerLive = computerInUse || (chat.running && const {ComputerState.provisioning, ComputerState.starting}.contains(computer?.state));
    // A group chat is headed by the group, not its lead: its name and its bots' faces.
    final group = widget.group ? ref.watch(groupChatsProvider).value?.where((c) => c.id == widget.conversationId).firstOrNull : null;
    final groupBots = ref.watch(botsProvider).value ?? const <Bot>[];

    final phone = layout == LayoutSize.phone;
    // A call is with one bot; in a group only the lead would hear you, so group chats have none.
    final Widget? callButton = widget.group
        ? null
        : HeaderIconButton(
            key: const Key('callButton'),
            icon: LucideIcons.phone,
            tooltip: l10n.startCall,
            onPressed: () {
              Analytics.log('chat_header_action', {'action': 'call', 'placement': 'header'});
              _callBack(chat.conversationId);
            },
          );
    final Widget moreMenu = _MoreMenu(
      botId: widget.botId,
      showComputer: layout != LayoutSize.desktop && !teen,
      madeHereIn: !widget.group && phone ? chat.conversationId ?? '' : null,
      onConversations: widget.group ? null : () => _showConversations(context, chat.conversationId),
      projectId: _currentConversation(chat.conversationId)?.projectId,
      onMakeProject: _canMakeProject(chat.conversationId) ? () => _makeProject(chat.conversationId!) : null,
      onFind: chat.empty ? null : _openFind,
      onDelete: chat.running || !_canDeleteCurrent(chat.conversationId) ? null : () => _deleteCurrent(chat.conversationId!, name),
      onMembers: widget.group ? () => _showMembers(context) : null,
    );

    return Wallpaper(
      force: true,
      // The iOS status-bar tap scrolls this list back to its start; reversed, that's the latest
      // message. Nothing else inherits it, so lists inside messages keep their own scrolling.
      child: PrimaryScrollController(
        controller: _scroll,
        automaticallyInheritForPlatforms: const <TargetPlatform>{},
        // Cmd/Ctrl+F finds in this chat (Add 11).
        child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyF, meta: true): _openFind,
          const SingleActivator(LogicalKeyboardKey.keyF, control: true): _openFind,
        },
        child: Scaffold(
        appBar: ShellHeader(
        title: group == null ? name : groupTitle(group, groupBots),
        subtitle: status,
        subtitleShimmer: chat.running,
        showBack: layout == LayoutSize.phone ? true : null,
        leading: layout == LayoutSize.phone
            ? HeaderIconButton(
                icon: LucideIcons.arrowLeftDir,
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: () => context.canPop() ? context.pop() : context.go('/bots'),
              )
            : null,
        titleLeading: group != null
            ? GroupAvatar(bots: [for (final id in group.botIds) ?groupBots.where((b) => b.id == id).firstOrNull], size: 36)
            // Phones: a little smaller, for a few more letters of the name.
            : BotAvatar(name: name.isEmpty ? '?' : name, avatar: bot?.avatarUrl, size: phone ? 32 : 36, status: chat.running ? BotStatusEnum.working : bot?.status),
        // Phones: a long name gets a little smaller before it's cut short.
        titleShrinkToFit: phone,
        // Tapping the header opens the topic switcher sheet (CALM-UI-PLAN §5), which also holds
        // New topic and back to General.
        onTitleTap: widget.group
            ? null
            : () => _showConversations(context, chat.conversationId, fromHeader: true),
        titleTooltip: widget.group ? null : l10n.topicsSheetTitle,
        actions: [
          HeaderTextAction(
            child: UsageTrialPill(
              hasMessages: !chat.empty,
              compact: phone,
            ),
          ),
          // Two panes (D-411): the bot's computer takes the list's place beside this chat, and back.
          if (besideList && !widget.group && !teen && computerLive)
            _LiveDot(
              live: computerLive,
              child: HeaderIconButton(
                key: const Key('computerPaneToggle'),
                icon: LucideIcons.monitor,
                tooltip: ref.watch(splitComputerProvider) ? l10n.hideComputer : l10n.showComputer,
                selected: ref.watch(splitComputerProvider),
                onPressed: ref.read(splitComputerProvider.notifier).toggle,
              ),
            )
          // Phones and tablets: a live way into the computer while the bot works on it.
          else if (layout != LayoutSize.desktop && computerLive && !teen)
            _LiveDot(
              live: true,
              child: HeaderIconButton(icon: LucideIcons.monitor, tooltip: l10n.chatComputerLive, onPressed: () => context.pushOnce('/computer?bot=${widget.botId}')),
            ),
          if (!widget.group && kAppBrowserCode && layout != LayoutSize.phone) const AppBrowserHeaderButton(),
          // Calm UI header: back, bot, call and more (New topic lives in the topic sheet).
          // On phones, show the browser globe contextually once a page is active or loaded.
          if (phone)
            HeaderButtonGroup(
              children: [
                if (!widget.group && kAppBrowserCode && ref.watch(appBrowserPhoneHeaderVisibleProvider))
                  const AppBrowserHeaderButton(),
                ?callButton,
                moreMenu,
              ],
            )
          else ...[
            ?callButton,
            if (!widget.group)
              MadeHereButton(
                botId: widget.botId,
                conversationId: chat.conversationId,
                onDesktop: layout == LayoutSize.desktop && !teen
                    ? () {
                        ref.read(sidePanelMadeHereProvider.notifier).set(widget.botId, true);
                        if (!ref.read(computerPanelProvider)) ref.read(computerPanelProvider.notifier).toggle();
                      }
                    : null,
              ),
            moreMenu,
          ],
          if (layout == LayoutSize.desktop && !widget.group && !teen && computerLive)
            _LiveDot(
              live: computerLive,
              child: HeaderIconButton(
                key: const Key('computerPanelToggle'),
                icon: LucideIcons.panelRightDir,
                tooltip: ref.watch(computerPanelProvider) ? l10n.hideComputer : l10n.showComputer,
                selected: ref.watch(computerPanelProvider),
                onPressed: ref.read(computerPanelProvider.notifier).toggle,
              ),
            ),
        ],
      ),
      body: _wrapFiles(
        computer,
        LayoutBuilder(
          builder: (context, constraints) {
            final side = AppSpace.gutter + AppBreakpoints.centeringInset(constraints.maxWidth);
            final background = Theme.of(context).scaffoldBackgroundColor;
            final Widget thread;
            if (chat.loadFailed) {
              thread = EmptyState(
                key: const Key('chatLoadError'),
                icon: LucideIcons.cloudOff,
                isError: true,
                title: l10n.chatLoadFailedTitle,
                message: l10n.chatLoadFailedBody,
                action: FilledButton.tonalIcon(
                  key: const Key('chatLoadRetry'),
                  onPressed: () => controller.open(widget.conversationId ?? chat.conversationId),
                  icon: const Icon(LucideIcons.rotateCw, size: 18),
                  label: Text(l10n.retry),
                ),
              );
            } else if (chat.loading || (_opening && chat.empty)) {
              // Placeholder bubbles where the thread will be, so opening a chat never flashes the
              // starter cards or a spinner.
              thread = Padding(
                padding: EdgeInsets.fromLTRB(side, AppSpace.md, side, 0),
                child: const ChatThreadSkeleton(),
              );
            } else if (chat.empty && widget.group) {
              final g = ref.watch(groupChatsProvider).value?.where((c) => c.id == widget.conversationId).firstOrNull;
              final bots = ref.watch(botsProvider).value ?? const <Bot>[];
              final members = [for (final id in g?.botIds ?? const <String>[]) ?bots.where((b) => b.id == id).firstOrNull];
              thread = EmptyGroupThread(
                title: g == null ? name : groupTitle(g, bots),
                members: members,
                side: side,
                onMention: _startMention,
              );
            } else if (chat.empty) {
              // A new bot goes straight to chat; the setup interview (D-105) is optional, from bot
              // settings (Run Setup Again).
              thread = _EmptyThread(botId: widget.botId, name: name, avatar: bot?.avatarUrl, side: side, width: constraints.maxWidth, onAsk: _send);
            } else {
              thread = Consumer(
                builder: (context, ref, _) {
                  final chat = ref.watch(chatControllerProvider(widget.botId));
                  final rows = _buildRows(context, chat, name, computer, bot?.avatarUrl, showSteps: showSteps, showUsage: showUsage);
                  final keys = {for (final r in rows) r.key};
                  _rowCache.removeWhere((k, _) => !keys.contains(k));
                  final focusId = _focusPending ?? _highlight;
                  final focusIndex = focusId == null ? -1 : rows.indexWhere((r) => r.key == ValueKey(focusId));
                  if (_focusPending != null && focusIndex >= 0) _scrollToFocus(_focusPending!, focusIndex, rows.length);
                  // Short threads shrink-wrap under topCenter so a fresh chat starts near the top;
                  // once there are enough rows to fill this viewport, drop shrinkWrap so SliverList
                  // lays out lazily in O(viewport) without jumping on tall windows.
                  final est = constraints.maxHeight.isFinite ? (constraints.maxHeight / 40).ceil() + 4 : 15;
                  final lazyThreshold = est > 15 ? est : 15;
                  final shortThread = !chat.hasEarlier && rows.length <= lazyThreshold;
                  if (_turns) {
                    // The turns thread (D-686): the newest question the person sent stays pinned
                    // at the top while its reply streams in below it.
                    Object? pinned;
                    if (_pinLatestQuestion) {
                      for (final e in chat.entries.reversed) {
                        if (e is MessageEntry && e.role == 'user') {
                          pinned = _turnsId(ValueKey(e.id));
                          break;
                        }
                      }
                    }
                    _turnsFirstRow = rows.isEmpty ? null : _turnsId(rows.first.key);
                    return NotificationListener<TurnScrollNotification>(
                      onNotification: _onTurnsScroll,
                      child: TurnScrollView<Object>(
                        key: ValueKey('chatThreadTurns-${chat.conversationId}'),
                        controller: _turnsScroll,
                        itemCount: rows.length,
                        itemId: (i) => _turnsId(rows[i].key),
                        pinnedId: pinned,
                        // While the reply to the pinned question streams, nothing moves under the
                        // reader; once that run has ended and they are at the bottom, new messages
                        // (a routine, another device, a group bot) are followed again.
                        followBottom: !_holdFollow,
                        shiftWithBottomEdge: true,
                        applyBottomPadding: false,
                        itemSpacing: 0,
                        padding: EdgeInsets.fromLTRB(side, AppSpace.md, side, AppSpace.xl),
                        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                        itemBuilder: (context, i) {
                          final row = _rowWidget(rows[i]);
                          final child = rows[i].fresh ? row.appMessageEntrance() : row;
                          final focused = i == focusIndex;
                          return Padding(
                            padding: EdgeInsets.only(top: i == 0 ? 0 : rows[i].gap),
                            child: !focused
                                ? child
                                : AnimatedContainer(
                                    key: const Key('focusedMessage'),
                                    duration: const Duration(milliseconds: 400),
                                    decoration: BoxDecoration(
                                      color: _highlight == focusId ? context.colorScheme.primary.withValues(alpha: 0.10) : Colors.transparent,
                                      borderRadius: AppRadius.cardAll,
                                    ),
                                    child: child,
                                  ),
                          );
                        },
                      ),
                    );
                  }
                  return Align(
                    alignment: Alignment.topCenter,
                    child: CustomScrollView(
                      key: const Key('chatThread'),
                      controller: _scroll,
                      reverse: true,
                      shrinkWrap: shortThread,
                      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(side, AppSpace.md, side, AppSpace.xl),
                          sliver: SliverList.builder(
                            itemCount: rows.length,
                            itemBuilder: (context, revIndex) {
                              final i = rows.length - 1 - revIndex;
                              final row = _rowWidget(rows[i]);
                              final child = rows[i].fresh ? row.appMessageEntrance() : row;
                              final focused = i == focusIndex;
                              return Padding(
                                key: focused ? _focusKey : rows[i].key,
                                padding: EdgeInsets.only(top: i == 0 ? 0 : rows[i].gap),
                                child: !focused
                                    ? child
                                    : AnimatedContainer(
                                        key: const Key('focusedMessage'),
                                        duration: const Duration(milliseconds: 400),
                                        decoration: BoxDecoration(
                                          color: _highlight == focusId ? context.colorScheme.primary.withValues(alpha: 0.10) : Colors.transparent,
                                          borderRadius: AppRadius.cardAll,
                                        ),
                                        child: child,
                                      ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return Column(
              children: [
                // This chat's call, minimised (D-327): tap to go back to it.
                if (!widget.group) CallReturnBar(botId: widget.botId, conversationId: chat.conversationId),
                // In-app browser status / reopen bar (keep-open notice while browsing, quick
                // reopen after finishing, or Android away summary): in-flow so it never overlaps
                // chat messages or the floating PiP tile.
                if (!widget.group && kAppBrowserCode)
                  AppBrowserChatBar(conversationId: chat.conversationId, layout: layout),
                if (_findOpen)
                  _FindBar(
                    key: const Key('findBar'),
                    botId: widget.botId,
                    onJump: _jumpToMessage,
                    onClose: () => setState(() => _findOpen = false),
                  ),
                // When the app-wide reachability bar is already up (D-296), don't stack a second
                // offline bar below the app bar; this note only covers a single chat falling back
                // to its saved copy while the server itself is reachable.
                ValueListenableBuilder<Reachability>(
                  valueListenable: serverReachability,
                  builder: (context, reachability, _) => ShowHide(
                    child: !chat.offline || reachability != Reachability.ok
                        ? null
                        : Padding(
                            key: const Key('offlineNote'),
                            padding: EdgeInsets.fromLTRB(side, AppSpace.xs, side, 0),
                            child: Row(
                              children: [
                                Icon(LucideIcons.wifiOff, size: 16, color: context.colorScheme.onSurfaceVariant),
                                const SizedBox(width: 6),
                                Expanded(child: Text(l10n.offlineSaved, style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.onSurfaceVariant))),
                                TextButton(onPressed: () => runGuarded(context, () => controller.open(chat.conversationId)), child: Text(l10n.retry)),
                              ],
                            ),
                          ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        // The top edge fades out instead of cutting a row in half: a pinned question
                        // leaves the day divider above it half out of view. The fade is as tall as
                        // the thread's top padding, so nothing at rest is touched. A mask, not a
                        // colour: the chat sits on the wallpaper, which has no one colour.
                        child: ShaderMask(
                          key: const Key('chatThreadTopFade'),
                          blendMode: BlendMode.dstIn,
                          shaderCallback: (bounds) => LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: const [Color(0x00000000), Color(0xFF000000)],
                            stops: [0, bounds.height <= 0 ? 1 : (AppSpace.md / bounds.height).clamp(0.0, 1.0)],
                          ).createShader(bounds),
                          child: NotificationListener<ScrollMetricsNotification>(onNotification: _onThreadMetrics, child: _withMentions(thread)),
                        ),
                      ),
                      // The thread fades out above the composer instead of being cut.
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: AppSpace.md,
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [background.withValues(alpha: 0), background],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: AppSpace.sm,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: ValueListenableBuilder<bool>(
                            valueListenable: _showJump,
                            builder: (context, show, _) => IgnorePointer(
                              ignoring: !show,
                              child: AnimatedSlide(
                                offset: show ? Offset.zero : const Offset(0, 0.4),
                                duration: AppMotion.of(context, AppMotion.fast),
                                curve: AppMotion.curve,
                                child: AnimatedOpacity(
                                  opacity: show ? 1 : 0,
                                  duration: AppMotion.of(context, AppMotion.fast),
                                  child: IconButton.filledTonal(
                                    tooltip: l10n.jumpToLatest,
                                    onPressed: _jumpToLatest,
                                    icon: const Icon(LucideIcons.arrowDown),
                                    style: IconButton.styleFrom(
                                      backgroundColor: context.colorScheme.surfaceContainerHigh,
                                      foregroundColor: context.colorScheme.onSurface,
                                      side: BorderSide(color: context.appColors.hairline),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // The bot's screen in a corner while it works on it (SCREEN-CARD-PLAN).
                      if (layout == LayoutSize.phone || layout == LayoutSize.tablet)
                        Positioned.fill(
                          child: screenCardPreview && !widget.group
                              ? ScreenCardPreview(botName: name, layout: layout)
                              : ScreenCard(
                                  botId: widget.botId,
                                  botName: name,
                                  computerId: computer?.id,
                                  layout: layout,
                                  onOpen: (id) => context.pushOnce('/computer/live?c=$id'),
                                  // A group: the card follows whichever bot is on its screen, with its face.
                                  computerFor: widget.group ? (id) => _groupComputer(id) : null,
                                  faceFor: widget.group ? (id) => _groupFace(id) : null,
                                  nameFor: widget.group ? (id) => _groupBot(id)?.name ?? name : null,
                                ),
                        ),
                      // A bot working in this device's in-app browser from this chat
                      // (docs/IN-APP-BROWSER-PLAN.md, docs/LINUX-BROWSER-PLAN.md).
                      if (kAppBrowserCode && !widget.group)
                        Positioned.fill(child: AppBrowserChatOverlay(conversationId: chat.conversationId, layout: layout, running: chat.running)),
                    ],
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(side, AppSpace.xxs, side, AppSpace.xs),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ReadAloudBar(chatKey: widget.botId, onShowMessage: (id) => setState(() => _focusPending = id)),
                        MentionPicker(
                          botIds: widget.group
                              ? (ref.watch(groupChatsProvider).value?.where((g) => g.id == widget.conversationId).firstOrNull?.botIds.toList() ?? const [])
                              : [widget.botId],
                          group: widget.group,
                          controller: _mentions,
                          lastSpeakerId: widget.group ? speaker.id : null,
                        ),
                        _SkillPicker(
                          botId: widget.botId,
                          input: _input,
                          picked: _pickedSkills,
                          onPick: (name) => setState(() {
                            if (!_pickedSkills.contains(name) && _pickedSkills.length < 5) _pickedSkills.add(name);
                            _input.clear();
                          }),
                          onRemove: (name) => setState(() => _pickedSkills.remove(name)),
                        ),
                        ChatComposer(
                          controller: _input,
                          focusNode: _focus,
                          keyHandler: _mentions.handleKey,
                          allowSendWhileRunning: !widget.group,
                          onSendWhenDone: () {
                            if (_sendWhenDone) return;
                            _sendWhenDone = true;
                            showMessage(context, l10n.chatSendsWhenDone);
                          },
                          // Calm UI placeholder: "Ask Kelly" (CALM-UI-PLAN §5).
                          hint: l10n.askBotPlaceholder(
                            group != null ? groupTitle(group, groupBots) : name,
                          ),
                          running: chat.running,
                          onSend: _sendFromComposer,
                          onStop: () => runGuarded(context, controller.cancel),
                          recording: _recording,
                          transcribing: _transcribing,
                          onDevice: _listening != null || ref.read(dictationRouteProvider).preferDevice,
                          onDictate: _toggleDictation,
                          attachButton: _AttachButton(
                            onFiles: _pickFiles,
                            onPhotos: _pickPhotos,
                            onCamera: _takePhoto,
                            onScan: _scanDocument,
                            onApps: () {
                              if (widget.group) {
                                unawaited(
                                  Analytics.capture(
                                    'connect_apps_opened',
                                    properties: {'source': 'composer_menu'},
                                  ),
                                );
                                context.pushOnce('/settings/integrations');
                              } else {
                                unawaited(
                                  openBotApps(
                                    context,
                                    ref,
                                    botId: widget.botId,
                                    botName: name,
                                    source: 'composer_menu',
                                  ),
                                );
                              }
                            },
                          ),
                          onPasteImage: _pasteImage,
                          hasAttachments: _pending.any((p) => !p.failed),
                          attachments: _pending.isEmpty
                              ? null
                              : SizedBox(
                                  height: 64,
                                  child: EdgeFade(child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _pending.length,
                                    separatorBuilder: (_, _) => const SizedBox(width: AppSpace.xs),
                                    itemBuilder: (context, i) {
                                      final item = _pending[i];
                                      return _PendingChip(
                                        item: item,
                                        onRemove: () => setState(() => _pending.remove(item)),
                                        onEdit: item.isEditablePhoto ? () => _editPending(item) : null,
                                        onRetry: item.failed ? () => setState(() => _upload(item)) : null,
                                      );
                                    },
                                  )),
                                ),
                        ),
                        // Spend per run lives in the run timeline and Usage, not under the composer.
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      ),
      ),
      ),
    );
  }

  /// File links and attachments open from the bot's computer; on desktop and the web, files
  /// dropped anywhere on the chat are attached.
  Bot? _groupBot(String id) => (ref.read(botsProvider).value ?? const <Bot>[]).where((b) => b.id == id).firstOrNull;

  String? _groupComputer(String botId) =>
      computerForBot(
        ref.read(computersProvider).value ?? const [],
        botId,
        defaultComputerId: _groupBot(botId)?.defaultComputerId,
        places: ref.read(botPlacesProvider(botId)).value,
      )?.id;

  Widget _groupFace(String botId) {
    final b = _groupBot(botId);
    return DecoratedBox(
      decoration: const BoxDecoration(shape: BoxShape.circle, border: Border.fromBorderSide(BorderSide(color: Colors.white, width: 1.5))),
      child: BotAvatar(name: (b?.name.isEmpty ?? true) ? '?' : b!.name, avatar: b?.avatarUrl, size: 18),
    );
  }

  Widget _wrapFiles(Computer? computer, Widget child) {
    Widget body = FileLinkScope(
      computerId: computer?.id,
      open: (path) {
        if (computer == null) {
          showWarning(context, context.l10n.noComputerForFiles);
          return;
        }
        showComputerFile(context, computerId: computer.id, path: path);
      },
      child: child,
    );
    if (_touchFirst) return body;
    body = DropTarget(
      onDragEntered: (_) => setState(() => _dragging = true),
      onDragExited: (_) => setState(() => _dragging = false),
      onDragDone: _dropped,
      child: Stack(
        children: [
          Positioned.fill(child: body),
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _dragging ? 1 : 0,
                duration: AppMotion.of(context, AppMotion.fast),
                child: Container(
                  margin: const EdgeInsets.all(AppSpace.md),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: AppRadius.cardAll,
                    border: Border.all(color: context.colorScheme.primary.withValues(alpha: 0.6), width: 2),
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.fileUp, size: 40, color: context.colorScheme.primary),
                      const SizedBox(height: AppSpace.xs),
                      Text(
                        context.l10n.dropToAttach,
                        style: context.textTheme.titleMedium?.copyWith(color: context.colorScheme.primary, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    return body;
  }

  /// Turns the chat into rows: one bot header per turn, consecutive tool steps grouped in a card,
  /// and a working indicator while the bot thinks between steps.
  List<_Row> _buildRows(BuildContext context, ChatState chat, String name, Computer? computer, String? avatar, {bool showSteps = false, bool showUsage = false}) {
    final rows = <_Row>[];
    // A shown card is its own row; its ui.show step would only repeat it (the timeline keeps it).
    final entries = [for (final e in chat.entries) if (!(e is ToolEntry && e.tool == 'ui.show')) e];
    var lastSide = '';
    var lastHeader = -1;
    final freshFrom = entries.length - 1;
    // The usage line goes under each run's last reply that shows (D-307).
    final lastOfRun = <String, String>{
      if (showUsage)
        for (final e in entries)
          if (e is MessageEntry && e.role == 'assistant' && e.runId != null && (e.text.trim().isNotEmpty || e.attachments.isNotEmpty)) e.runId!: e.id,
    };

    // A bot that publishes the same page several times in one turn (fix, check, fix again) gets
    // one direct preview card after its last publish, unless the turn's reply already carries a
    // page card of its own (no duplicate card and no "Show in Library" detour).
    final lastPublish = <String>{};
    String? pending;
    var turnHasPageCard = false;
    for (final e in entries) {
      if (e is MessageEntry && e.role == 'user') {
        if (pending != null && !turnHasPageCard) lastPublish.add(pending);
        pending = null;
        turnHasPageCard = false;
      } else if (e is MessageEntry && e.role == 'assistant' && e.attachments.any((a) => a.isPage)) {
        turnHasPageCard = true;
      } else if (e is ToolEntry && e.tool == 'pages.publish' && e.status == ToolStatus.done) {
        pending = e.callId;
      }
    }
    if (pending != null && !turnHasPageCard) lastPublish.add(pending);

    // Older messages exist (Fix 10): scrolling here loads them; the button is the same thing by hand.
    if (chat.hasEarlier) {
      rows.add(
        _Row(
          const ValueKey('earlier'),
          0,
          () => Padding(
            padding: const EdgeInsets.only(bottom: AppSpace.sm),
            child: Center(
              child: chat.loadingEarlier
                  ? const Padding(
                      padding: EdgeInsets.all(AppSpace.sm),
                      child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                    )
                  : TextButton.icon(
                      key: const Key('loadEarlier'),
                      onPressed: () => runGuarded(context, ref.read(chatControllerProvider(widget.botId).notifier).loadEarlier),
                      icon: const Icon(LucideIcons.arrowUp, size: 16),
                      label: Text(context.l10n.loadEarlierMessages),
                    ),
            ),
          ),
          inputs: chat.loadingEarlier,
        ),
      );
    }

    final allBots = ref.read(botsProvider).value ?? const <Bot>[];
    // Between turns: close with one bot (D-256); group chats leave room for each bot's name.
    final turnGap = widget.group ? AppSpace.xl : AppSpace.md;
    void botSide(String key, [String? fromBot]) {
      // In a group chat each bot's turn gets its own header (D-118).
      final speaker = widget.group && fromBot != null ? allBots.where((b) => b.id == fromBot).firstOrNull : null;
      final side = speaker == null ? 'bot' : 'bot:${speaker.id}';
      if (lastSide != side) {
        lastHeader = rows.length;
        rows.add(
          _Row(
            ValueKey('hdr-$key'),
            lastSide.isEmpty ? 0 : turnGap,
            // One bot (D-256): no name over each turn, only the space between turns. Group chats
            // keep the header, so you can tell the bots apart.
            widget.group ? () => BotTurnHeader(name: speaker?.name ?? name, avatar: speaker?.avatarUrl ?? avatar) : () => const SizedBox.shrink(),
            header: true,
            inputs: (speaker?.name ?? name, speaker?.avatarUrl ?? avatar),
          ),
        );
      }
      lastSide = side;
    }

    /// Who the working line shows: the bot whose turn is running.
    (String, String?) workingBot() {
      final b = widget.group ? allBots.where((x) => x.id == chat.activeBotId).firstOrNull : null;
      return (b?.name ?? name, b?.avatarUrl ?? avatar);
    }

    /// The newest "a person is in control" notice, while no "bot is back" notice came after it: it
    /// carries Hand Back (the buttons themselves check who holds the screen now).
    final heldNotice = () {
      for (var j = entries.length - 1; j >= 0; j--) {
        final e = entries[j];
        if (e is NoticeEntry && e.kind == NoticeKind.botControl) return -1;
        if (e is NoticeEntry && e.kind == NoticeKind.userControl) return e.refId == null ? -1 : j;
      }
      return -1;
    }();
    void openLive(String computerId) => context.pushOnce('/computer/live?c=$computerId');

    /// The running step in everyday words, or that the bot waits for the person while they have
    /// its screen: the newest of the control notices (or an unanswered takeover request) decides.
    String? workingStatus() {
      bool? paused;
      String? doing;
      for (final e in entries.reversed) {
        if (paused == null && e is NoticeEntry) {
          if (e.kind == NoticeKind.userControl) paused = true;
          if (e.kind == NoticeKind.botControl || e.kind == NoticeKind.info) paused = false;
        }
        if (paused == null && e is TakeoverEntry) paused = e.outcome == null;
        if (doing == null && e is ToolEntry && e.status == ToolStatus.running) doing = toolActivity(context.l10n, e.tool);
        if (e is MessageEntry) break;
      }
      return paused == true ? context.l10n.activityWaitingForScreen : doing;
    }

    // When messages were sent (D-387): a quiet label where the day changes or after a pause of an
    // hour or more. It starts a new turn, so the next bot's header shows again in a group chat.
    final now = DateTime.now();
    DateTime? lastAt;
    void timeBreak(DateTime? at, String key) {
      if (at == null) return;
      final kind = chatTimeBreak(lastAt, at);
      lastAt = at;
      if (kind == null) return;
      final label = chatTimeLabel(context, kind, at, now: now);
      rows.add(_Row(ValueKey('time-$key'), rows.any((r) => r.key != const ValueKey('earlier')) ? turnGap : 0, () => ChatTimeDivider(label: label), inputs: label));
      lastSide = '';
    }

    for (var i = 0; i < entries.length; i++) {
      final e = entries[i];
      final fresh = i >= freshFrom && chat.running;
      switch (e) {
        case MessageEntry(role: 'user'):
          timeBreak(e.at, e.id);
          rows.add(
            _Row(
              ValueKey(e.id),
              lastSide.isEmpty ? 0 : turnGap,
              () => UserBubble(
                text: e.text,
                sentAt: e.at,
                invitedAuthor: e.movedAuthor,
                attachments: e.attachments,
                apps: e.apps,
                uploading: e.uploading,
                onResend: e.failed ? () => runGuarded(context, () => ref.read(chatControllerProvider(widget.botId).notifier).resend(e.id)) : null,
                onDiscard: e.failed ? () => ref.read(chatControllerProvider(widget.botId).notifier).discardUnsent(e.id) : null,
                siblingIndex: e.siblingIndex,
                siblingCount: e.siblingCount,
                onEdit: chat.running || e.id.startsWith('local-') ? null : () => _editMessage(e),
                onDelete: chat.running || e.id.startsWith('local-') ? null : () => _deleteMessage(e.id),
                onBranch: chat.running ? null : (d) { Analytics.feature('branch_switch'); runGuarded(context, () => ref.read(chatControllerProvider(widget.botId).notifier).switchBranch(e.id, d)); },
                // Saved messages only: one still sending or failed has no server id yet (D-331).
                onReact: _reactable(e) ? (emoji, surface) => _react(e.id, emoji, surface, onBot: false) : null,
                myReaction: ReactionGroup.mineOf(chat.reactions[e.id] ?? const []),
              ),
              fresh: fresh,
              inputs: (e, chat.running, ReactionGroup.mineOf(chat.reactions[e.id] ?? const [])),
            ),
          );
          _reactionRow(rows, e.id, chat.reactions[e.id], onBot: false);
          lastSide = 'user';
        case final MessageEntry m:
          // Files the reply links to (a report, a chart) show under it: images inline, others as cards.
          final shared = m.streaming ? const <AttachmentRef>[] : (_sharedFiles[m] ??= sharedFilesIn(m.text, alreadyShown: m.attachments));
          // A finished reply with no words and nothing to show (only a card or a tool step came of it)
          // gets no row, so no empty bubble or gap.
          // A reply still empty with something after it (a step that went to a tool, or crashed and
          // was re-run) gets no row either: only the newest entry may say Thinking, or they stack.
          final blank = (!m.streaming && m.attachments.isEmpty && textWithoutSharedLinks(m.text, alreadyShown: m.attachments).trim().isEmpty) ||
              (m.streaming && m.attachments.isEmpty && m.text.trim().isEmpty && i != entries.length - 1);
          if (blank && shared.isEmpty) continue;
          timeBreak(m.at, m.id);
          botSide(m.id, m.botId ?? (m.streaming ? chat.activeBotId : null));
          if (!blank) {
            rows.add(
              _Row(
                ValueKey(m.id),
                rows.last.header ? 0 : AppSpace.sm,
                () => AssistantMessage(
                  entry: m,
                  status: workingStatus(),
                  botName: workingBot().$1,
                  botAvatar: workingBot().$2,
                  // The turn's header above already shows the bot, wiggling while it works.
                  workingIcon: !widget.group,
                  onSpeak: !m.streaming ? () => _speak(m) : null,
                  onRegenerate: chat.running || m.streaming || widget.group || controllerOf().questionFor(m.id) == null ? null : () => _regenerate(m.id),
                  onDelete: chat.running || m.streaming || m.id.startsWith('local-') ? null : () => _deleteMessage(m.id),
                  onReact: !m.streaming && _reactable(m) ? (emoji, surface) => _react(m.id, emoji, surface, onBot: true) : null,
                  myReaction: ReactionGroup.mineOf(chat.reactions[m.id] ?? const []),
                ),
                // The status only shows while the reply is still empty; Regenerate and Delete hide while
                // the bot works.
                inputs: (m, m.text.isEmpty && m.streaming ? workingStatus() : null, chat.running, ReactionGroup.mineOf(chat.reactions[m.id] ?? const [])),
              ),
            );
            _reactionRow(rows, m.id, chat.reactions[m.id], onBot: true);
          }
          if (shared.isNotEmpty) rows.add(_Row(ValueKey('files-${m.id}'), AppSpace.xs, () => SharedFiles(files: shared), inputs: shared));
          if (m.runId case final run? when lastOfRun[run] == m.id) {
            rows.add(_Row(ValueKey('usage-$run'), AppSpace.xxs, () => ReplyUsageLine(runId: run, botId: widget.botId), inputs: run));
          }
        case ToolEntry():
          final group = <ToolEntry>[e];
          // Consecutive steps share one card; the computer starting up in between doesn't split it.
          while (i + 1 < entries.length) {
            final next = entries[i + 1];
            if (next is ToolEntry) {
              group.add(next);
              i++;
            } else if (next is NoticeEntry && next.kind == NoticeKind.computer && next.text != 'error' && i + 2 < entries.length && entries[i + 2] is ToolEntry) {
              i++;
            } else {
              break;
            }
          }
          final published = group.any((t) => lastPublish.contains(t.callId));
          // Simple chats leave the steps out; the working line says what's happening (D-162).
          if (showSteps || published) botSide(e.callId, e.botId);
          if (showSteps) {
            rows.add(_Row(ValueKey('tools-${e.callId}'), rows.last.header ? 0 : AppSpace.sm, () => ToolGroupCard(steps: group), inputs: _Same(group)));
          }
          // Direct 1-tap preview card for a published page before the final reply attaches its own
          // PageCard (long-press / right-click still offers Show in Library).
          if (published) {
            rows.add(
              _Row(
                ValueKey('pages-${e.callId}'),
                AppSpace.xs,
                () => Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: PublishedPageCard(
                    key: Key('openPages-${e.callId}'),
                    botId: e.botId ?? widget.botId,
                    steps: group,
                  ),
                ),
                inputs: _Same(group),
              ),
            );
          }
          // Transparent control chip whenever the bot saved a personal or reply-style memory
          // (USER-WARMTH-PLAN §3.5).
          final memStep = group
              .where(
                (t) =>
                    t.tool == 'memory.write' &&
                    t.status == ToolStatus.done &&
                    (t.args['about'] == 'person' || t.args['about'] == 'replies'),
              )
              .lastOrNull;
          if (memStep != null && remoteFlag(ref, 'user_warmth_enabled', fallback: true)) {
            final about = memStep.args['about'] == 'replies' ? 'replies' : 'person';
            rows.add(
              _Row(
                ValueKey('memory-chip-${memStep.callId}'),
                AppSpace.xxs,
                () => Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: MemorySavedChip(
                    key: Key('memoryChip-${memStep.callId}'),
                    about: about,
                    onEdit: () => context.pushOnce('/settings/about-you'),
                    onForget: () => context.pushOnce('/bots/${memStep.botId ?? widget.botId}/memory'),
                  ),
                ),
                inputs: memStep.callId,
              ),
            );
          }
        case final ApprovalEntry a:
          botSide(a.approvalId, a.botId);
          // In a group chat, the bot that's asking, not the one that leads the chat (D-118).
          final asking = (widget.group ? allBots.where((b) => b.id == a.botId).firstOrNull?.name : null) ?? name;
          rows.add(
            _Row(
              ValueKey(a.approvalId),
              AppSpace.sm,
              () => ApprovalPrompt(entry: a, botName: asking),
              fresh: fresh,
              inputs: (a, asking),
            ),
          );
        case final BundleSummaryEntry b:
          botSide('bundle-summary-${b.runId}');
          rows.add(_Row(ValueKey('bundle-summary-${b.runId}'), AppSpace.sm, () => BundleSummaryCard(entry: b), fresh: fresh, inputs: b));
        case final TakeoverEntry t:
          botSide('takeover-$i');
          rows.add(
            _Row(
              ValueKey('takeover-$i'),
              AppSpace.sm,
              () => TakeoverPrompt(
                entry: t,
                botName: name,
                onOpen: () => context.pushOnce(
                  '/computer/live?c=${t.computerId}${t.takeoverId != null ? '&takeover=${t.takeoverId}' : ''}&autoTake=1',
                ),
              ),
              fresh: fresh,
              inputs: (t, name),
            ),
          );
        case final SecretEntry k:
          botSide('secret-${k.requestId}');
          rows.add(_Row(ValueKey('secret-${k.requestId}'), AppSpace.sm, () => k.loginHost != null ? LoginRequestPrompt(entry: k, botName: name) : SecretPrompt(entry: k, botName: name), fresh: fresh, inputs: (k, name)));
        case final McpSignInEntry m:
          botSide('mcp-sign-in-${m.integrationId}');
          rows.add(_Row(ValueKey('mcp-sign-in-${m.integrationId}'), AppSpace.sm, () => McpSignInPrompt(entry: m), fresh: fresh, inputs: m));
        case final McpQuestionEntry q:
          botSide('mcp-question-${q.questionId}');
          rows.add(_Row(ValueKey('mcp-question-${q.questionId}'), AppSpace.sm, () => McpQuestionPrompt(entry: q), fresh: fresh, inputs: q));
        case final BrowserChoiceEntry c:
          botSide('browser-choice-${c.choiceId}');
          rows.add(_Row(ValueKey('browser-choice-${c.choiceId}'), AppSpace.sm, () => BrowserChoicePrompt(entry: c, botName: name), fresh: fresh, inputs: (c, name)));
        case final SuggestionEntry e:
          botSide('suggestion-${e.suggestion.id}');
          rows.add(
            _Row(
              ValueKey('suggestion-${e.suggestion.id}'),
              AppSpace.sm,
              () => SuggestionPrompt(entry: e, botId: widget.botId, botName: name, onOpenTopic: _openConversation),
              fresh: fresh,
              inputs: (e, name),
            ),
          );
        case final SuggestionListEntry e:
          botSide('suggestions-${e.messageId}');
          rows.add(
            _Row(
              ValueKey('suggestions-${e.messageId}'),
              AppSpace.sm,
              () => SuggestionListPrompt(entry: e, botId: widget.botId, onOpenTopic: _openConversation),
              fresh: fresh,
              inputs: e,
            ),
          );
        case final TopicLinkEntry e:
          botSide('topic-${e.messageId}');
          rows.add(
            _Row(
              ValueKey('topic-${e.messageId}'),
              AppSpace.xs,
              () => TopicLinkLine(entry: e, onOpen: () => _openConversation(e.topic.conversationId)),
              fresh: fresh,
              inputs: e,
            ),
          );
        case final CallRecapEntry e:
          // Keyed by the call, so its live card becomes the finished one in place (call card plan).
          botSide('call-${e.key}');
          rows.add(
            _Row(
              ValueKey('call-${e.key}'),
              AppSpace.sm,
              () => CallCard(
                key: Key('callCard-${e.key}'),
                entry: e,
                botId: widget.botId,
                botName: name,
                conversationId: chat.conversationId,
                onOpenRun: (runId) => context.pushOnce('/bots/${widget.botId}/runs/$runId'),
                onOpenPath: (path) => context.pushOnce(path),
                onStep: (call, step, {dismiss = false}) =>
                    ref.read(chatControllerProvider(widget.botId).notifier).callStep(call, step, dismiss: dismiss),
                onDelete: (call) => ref.read(chatControllerProvider(widget.botId).notifier).deleteCall(call),
                onCallBack: () => _callBack(chat.conversationId),
              ),
              fresh: fresh,
              inputs: (e, name, chat.conversationId),
            ),
          );
        case final DeviceAccessEntry d:
          botSide('device-${d.kind.value}-$i');
          rows.add(_Row(ValueKey('device-${d.kind.value}-$i'), AppSpace.sm, () => DeviceAccessPrompt(entry: d, botName: name), fresh: fresh, inputs: (d, name)));
        case final CanvasPreviewEntry c:
          // A bot's canvas on the person's widgets (bot widgets §8.5).
          final key = 'canvas-${c.preview.canvasId}-$i';
          botSide(key);
          rows.add(_Row(ValueKey(key), AppSpace.sm, () => CanvasPreviewCard(preview: c.preview), fresh: fresh, inputs: c));
        case final PermissionsEntry p:
          // System permissions on a device (D-376); Continue answers as the person.
          final key = 'perms-${p.request.deviceRef}-${p.request.permissions.join(',')}-$i';
          botSide(key);
          rows.add(
            _Row(
              ValueKey(key),
              AppSpace.sm,
              () => PermissionsCard(request: p.request, onContinue: (text) => ref.read(chatControllerProvider(widget.botId).notifier).send(text)),
              fresh: fresh,
              inputs: p,
            ),
          );
        case final GalleryCardEntry g:
          botSide('gallery-${g.messageId}-${g.part.key}');
          rows.add(
            _Row(
              ValueKey('gallery-${g.messageId}-${g.part.key}'),
              AppSpace.sm,
              () => GalleryChatCard(part: g.part, conversationId: chat.conversationId),
              fresh: fresh,
              inputs: (g, chat.conversationId),
            ),
          );
        case final UiEntry u:
          botSide(u.surfaceId);
          rows.add(
            _Row(
              ValueKey('ui-${u.surfaceId}'),
              AppSpace.sm,
              () => BotUiCard(host: _botUi, surfaceId: u.surfaceId, messages: u.messages, answered: chat.answeredUi.contains(u.surfaceId)),
              fresh: fresh,
              inputs: (u, chat.answeredUi.contains(u.surfaceId)),
            ),
          );
        case final NoticeEntry n:
          final last = i == entries.length - 1;
          // Skills, checkpoints and model switches are details of how it works.
          if (!showSteps && (n.kind == NoticeKind.skill || n.kind == NoticeKind.checkpoint || n.kind == NoticeKind.modelFallback)) continue;
          // "Remembered something" says the same thing each time: one line for a run of them, not a
          // stack of identical chips under a reply.
          final prev = i > 0 ? entries[i - 1] : null;
          if (n.kind == NoticeKind.memory && prev is NoticeEntry && prev.kind == NoticeKind.memory) continue;
          // A routine's run starts a new stretch of the chat, often hours after the last message.
          if (n.kind == NoticeKind.routine) timeBreak(n.at?.toLocal(), 'notice-$i');
          // A computer notice is about the computer it names: a bot may work on two (its own and
          // the person's, computer places), and Restart and the wording belong to that one.
          final about = n.kind == NoticeKind.computer && n.refId != null
              ? ((ref.read(computersProvider).value ?? const <Computer>[]).where((c) => c.id == n.refId).firstOrNull ?? computer)
              : computer;
          // Don't flash a stale "Computer error" pill once that computer is already booting or up.
          if (n.kind == NoticeKind.computer &&
              n.text == 'error' &&
              about != null &&
              const {
                ComputerState.running,
                ComputerState.idle,
                ComputerState.starting,
              }.contains(about.state)) {
            continue;
          }
          rows.add(
            _Row(ValueKey('notice-$i'), AppSpace.sm, () {
              final line = NoticeLine(
                plain: !showSteps,
                entry: n,
                // "Remembered something" opens what was remembered, to check, fix or delete it; a
                // run of several opens the whole list.
                onOpenMemory: n.kind != NoticeKind.memory
                    ? null
                    : () {
                        final next = i + 1 < entries.length ? entries[i + 1] : null;
                        final many = next is NoticeEntry && next.kind == NoticeKind.memory;
                        final id = n.refId;
                        context.pushOnce('/bots/${n.botId ?? widget.botId}/memory${many || id == null ? '' : '?focus=$id'}');
                      },
                onRestore: computer == null ? null : (cp) => confirmRestore(context, ref, computer.id, cp),
                // A broken computer (D-240): restart it from the chat, or open its fixes.
                personalComputer: about != null && isPersonalComputer(about),
                onRestartComputer: about == null || n.kind != NoticeKind.computer
                    ? null
                    : () async {
                        final l10n = context.l10n;
                        Haptic.press();
                        final done = await runGuarded(context, () => ref.read(backendProvider).restartComputer(about.id));
                        if (done != null && context.mounted) {
                          ref.invalidate(computersProvider);
                          showSuccess(context, l10n.computerRestarted);
                        }
                      },
                onFixComputer: about == null || n.kind != NoticeKind.computer ? null : () => context.pushOnce(isPersonalComputer(about) ? '/computer?c=${about.id}' : '/computer?c=${about.id}&tab=manage'),
                onUndo: (factId) async {
                  final l10n = context.l10n;
                  final ok = await runGuarded(context, () async {
                    await ref.read(backendProvider).deleteUserFact(factId);
                    return true;
                  });
                  if (ok == true && context.mounted) showSuccess(context, l10n.removedFromProfile);
                },
                onDetails: () => showErrorDetails(context, entry: n, botId: widget.botId),
              );
              if (i == heldNotice) {
                final c = n.refId!;
                return Column(children: [line, ScreenHeldActions(computerId: c, onOpenLive: () => openLive(c))]);
              }
              if (!(last && n.kind == NoticeKind.failed && !chat.running)) return line;
              final fix = errorFix(context, ref, n, widget.botId);
              final canRetry = chat.canRetry;
              // Out of steps, time or the run's budget (D-505, build 117): Continue starts a new run
              // that picks the task up from where this one stopped; Try Again becomes Start Over.
              final keepGoing = continueReasons.contains(n.errorCode);
              if (n.kind == NoticeKind.failed &&
                  n.errorCode != null &&
                  limitCardCodes.contains(n.errorCode)) {
                return LimitCard(
                  entry: n,
                  canKeepGoing: keepGoing,
                  onKeepGoing: keepGoing
                      ? () {
                          Analytics.log('keep_going_tapped', {'reason': n.errorCode});
                          final text = context.l10n.keepGoingMessage;
                          runGuarded(
                            context,
                            () => ref.read(chatControllerProvider(widget.botId).notifier).send(text),
                          );
                        }
                      : null,
                  canRetry: canRetry,
                  onRetry: canRetry ? _retryRun : null,
                );
              }
              if (fix == null && !canRetry && !keepGoing) return line;
              return Column(
                children: [
                  line,
                  const SizedBox(height: AppSpace.xs),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: AppSpace.xs,
                    children: [
                      if (fix != null)
                        FilledButton.tonalIcon(
                          key: const Key('noticeFix'),
                          onPressed: () {
                            // Out of credits: packs for a paying workspace, the paywall for a free
                            // one (D-248); the paywall funnel's start (F6).
                            if (fix.route == '/settings/billing') {
                              openOutOfCredits(context);
                              return;
                            }
                            if (fix.route == '/settings/plans') {
                              openPaywall(
                                context,
                                reason: n.text,
                                source: 'limit_offer',
                                tier: 'plus',
                              );
                              return;
                            }
                            if (n.errorCode == 'own_provider_required') {
                              Analytics.log('own_provider_required_shown', {'surface': 'chat', 'outcome': 'add_key'});
                            }
                            context.pushOnce(fix.route);
                          },
                          icon: Icon(fix.route.startsWith('/settings/billing') || fix.route == '/settings/plans' ? LucideIcons.gem : LucideIcons.keyRound, size: 18),
                          label: Text(fix.label),
                        ),
                      if (upsellsAllowed && n.errorCode == 'own_provider_required')
                        TextButton.icon(
                          key: const Key('noticeUpgrade'),
                          onPressed: () {
                            Analytics.log('own_provider_required_shown', {'surface': 'chat', 'outcome': 'upgrade'});
                            openPaywall(context, source: 'own_provider_required');
                          },
                          icon: const Icon(LucideIcons.gem, size: 18),
                          label: Text(context.l10n.seePlans),
                        ),
                      if (keepGoing)
                        Tooltip(
                          message: context.l10n.continueRunHint,
                          child: FilledButton.icon(
                            key: const Key('noticeKeepGoing'),
                            onPressed: () {
                              Analytics.log('keep_going_tapped', {'reason': n.errorCode});
                              final text = context.l10n.keepGoingMessage;
                              runGuarded(context, () => ref.read(chatControllerProvider(widget.botId).notifier).send(text));
                            },
                            icon: const Icon(LucideIcons.play, size: 18),
                            label: Text(context.l10n.keepGoing),
                          ),
                        ),
                      if (upsellsAllowed &&
                          n.errorCode == 'max_steps' &&
                          ref.watch(billingProvider).value?.planCode == 'free')
                        FilledButton.tonalIcon(
                          key: const Key('noticeMaxStepsUpgrade'),
                          onPressed: () => openPaywall(
                            context,
                            reason: n.text,
                            source: 'limit_offer',
                            tier: 'plus',
                          ),
                          icon: const Icon(LucideIcons.sparkles, size: 18),
                          label: Text(context.l10n.seePlans),
                        ),
                      if (canRetry)
                        TextButton.icon(
                          key: const Key('noticeRetry'),
                          onPressed: _retryRun,
                          icon: const Icon(LucideIcons.rotateCw, size: 18),
                          label: Text(keepGoing ? context.l10n.startOver : context.l10n.retry),
                        ),
                    ],
                  ),
                ],
              );
            }),
          );
      }
    }

    // Under the newest finished reply: a share moment or Share a Replay (SHARE-GROWTH-PLAN #4, #5).
    // The row follows its own state, so it is built once and keeps no gap while empty.
    if (!chat.running && entries.isNotEmpty) {
      rows.add(_Row(const ValueKey('share-row'), 0, () => ChatShareRow(chatId: widget.botId), inputs: widget.botId));
    }

    // Thinking between steps, or before the first word of the reply.
    final last = entries.lastOrNull;
    // Waiting on a person (an approval or a takeover): no "thinking" shimmer.
    final waitingOnPerson = (last is ApprovalEntry && last.decision == null) ||
        (last is TakeoverEntry && last.outcome == null) ||
        (last is SecretEntry && last.outcome == null) ||
        (last is McpQuestionEntry && last.outcome == null) ||
        (last is BrowserChoiceEntry && last.outcome == null) ||
        (last is NoticeEntry && last.kind == NoticeKind.browserWait && last.errorCode == null) ||
        (last is UiEntry && !chat.answeredUi.contains(last.surfaceId));
    final replying = last is MessageEntry && last.role == 'assistant' && last.streaming;
    final toolRunning = last is ToolEntry && last.status == ToolStatus.running;
    // With the steps hidden, the working line also shows while a step runs.
    // A group chat waits to know which bot took the turn, so the line never shows a stand-in name
    // and face that then change (D-118).
    final speakerKnown = !widget.group || chat.activeBotId != null;
    // The running run's reply has finished (message.completed): what is left is its wrap-up
    // (usage, memory), so Thinking never comes back under the answer (F7). A new step or reply
    // brings it back; Stop stays with the run.
    final runReplied = last is MessageEntry && last.role == 'assistant' && !last.streaming && last.runId != null && last.runId == chat.activeRunId;
    if ((chat.running || chat.sending) && speakerKnown && !waitingOnPerson && !replying && !runReplied && (!toolRunning || !showSteps)) {
      botSide('working', chat.activeBotId);
      final (who, face) = workingBot();
      final status = workingStatus() ?? (chat.rechecking ? context.l10n.checkingItsWork : context.l10n.thinking);
      final waiting = chat.running && workingStatus() == null && !chat.rechecking ? chat.waitingSince : null;
      // Right after a finished reply the run usually just wraps up (usage, memory): wait a moment
      // before saying Thinking, so it doesn't flash under the answer and vanish.
      final afterReply = last is MessageEntry && last.role == 'assistant' && !last.streaming;
      final gap = rows.last.header ? 0.0 : AppSpace.md;
      rows.add(
        _Row(
          const ValueKey('working'),
          // While it waits, not even its gap shows, so the reply above doesn't move.
          afterReply ? 0 : gap,
          () => ShowAfter(
            delay: afterReply ? const Duration(milliseconds: 1200) : Duration.zero,
            child: Padding(
              padding: EdgeInsets.only(top: afterReply ? gap : 0),
              // Waiting for the screen: tapping the line hands it back, like the button on the notice.
              child: status == context.l10n.activityWaitingForScreen && heldNotice >= 0
                  ? GestureDetector(
                      key: const Key('workingHandBack'),
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        final c = (entries[heldNotice] as NoticeEntry).refId!;
                        handBackScreen(context, ref, c, onOpenLive: () => openLive(c));
                      },
                      child: WorkingIndicator(status: status, botName: who, botAvatar: face, showIcon: !widget.group),
                    )
                  : waiting != null
                  // Nothing from the run yet: after a while say it's slow, then that chats are
                  // delayed, with the status page a tap away (CHAT-RESILIENCE-PLAN §6).
                  ? ChatDelayWatch(
                      since: waiting,
                      builder: (context, stage) {
                        final line = WorkingIndicator(
                          status: switch (stage) {
                            0 => status,
                            1 => context.l10n.chatTakingLonger,
                            _ => context.l10n.chatDelayed,
                          },
                          botName: who,
                          botAvatar: face,
                          showIcon: !widget.group,
                        );
                        return stage < 2
                            ? line
                            : GestureDetector(
                                key: const Key('chatDelayStatus'),
                                behavior: HitTestBehavior.opaque,
                                onTap: () => openChatStatus('chat'),
                                child: line,
                              );
                      },
                    )
                  : WorkingIndicator(status: status, botName: who, botAvatar: face, showIcon: !widget.group),
            ),
          ),
          inputs: (status, who, face, afterReply, heldNotice, waiting),
        ),
      );
    }
    // The bot whose turn is running wiggles its avatar while it thinks.
    if (widget.group && chat.running && lastSide.startsWith('bot') && lastHeader >= 0) {
      final h = rows[lastHeader];
      final (who, face) = h.inputs! as (String, String?);
      rows[lastHeader] = _Row(h.key, h.gap, () => BotTurnHeader(name: who, avatar: face, working: true), header: true, inputs: (who, face, true));
    }
    return rows;
  }

  /// Opens General or a topic (D-253) in this chat screen.
  void _openConversation(String id) {
    ref.invalidate(conversationsProvider(widget.botId));
    // The address can already name this conversation while the screen shows another one: New
    // topic and a new chat's first message don't change the address. Going to the same address
    // does nothing, so the person was stuck in the new topic (D-413); open it here instead.
    if (widget.conversationId == id && ref.read(chatControllerProvider(widget.botId)).conversationId != id) {
      final gen = _leaveDraft();
      _rowCache.clear();
      _stickToBottom = true;
      _pinLatestQuestion = false;
      _rowAlias.clear();
      _holdFollow = false;
      setState(() => _opening = true);
      Future.microtask(() async {
        final c = ref.read(chatControllerProvider(widget.botId).notifier)..group = widget.group;
        try {
          await c.open(id);
        } finally {
          if (mounted && _opening && gen == _chatGen) setState(() => _opening = false);
          if (mounted && gen == _chatGen) unawaited(_bindDraft(ref.read(chatControllerProvider(widget.botId)).conversationId));
        }
      });
      return;
    }
    context.go('/bots/${widget.botId}/chat?c=$id');
  }

  /// The bots in this group chat, the lead first; one opens its profile.
  Future<void> _showMembers(BuildContext context) async {
    final g = ref.read(groupChatsProvider).value?.where((c) => c.id == widget.conversationId).firstOrNull;
    final bots = ref.read(botsProvider).value ?? const <Bot>[];
    final members = [for (final id in g?.botIds ?? const <String>[]) ?bots.where((b) => b.id == id).firstOrNull];
    await showAdaptiveSheet<void>(
      context: context,
      contentPadsBottom: true,
      builder: (sheetContext) {
        final l10n = sheetContext.l10n;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SheetTitle(l10n.groupMembers, subtitle: l10n.groupMembersHelp),
            for (final (i, b) in members.indexed)
              ListTile(
                key: Key('groupMember-${b.id}'),
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSpace.lg),
                leading: BotAvatar(name: b.name, avatar: b.avatarUrl, size: 36),
                title: Text(b.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: i == 0 ? Text(l10n.groupLead) : null,
                trailing: const Icon(LucideIcons.chevronRightDir, size: 18),
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context.pushOnce('/bots/${b.id}/settings');
                },
              ),
            const SizedBox(height: AppSpace.sm),
          ],
        );
      },
    );
  }

  Future<void> _showConversations(
    BuildContext context,
    String? currentId, {
    bool fromHeader = false,
  }) async {
    ref.invalidate(conversationsProvider(widget.botId));
    if (fromHeader) {
      unawaited(
        Analytics.capture(
          'topic_switcher_opened',
          properties: {'source': 'header'},
        ),
      );
    }
    var switched = false;
    await showAdaptiveSheet<void>(
      context: context,
      heightFactor: 0.7,
      contentPadsBottom: true,
      builder: (sheetContext) => _ConversationsSheet(
        botId: widget.botId,
        currentId: currentId,
        onNew: () {
          switched = true;
          if (fromHeader) {
            unawaited(
              Analytics.capture(
                'topic_switched',
                properties: {'source': 'header'},
              ),
            );
          }
          Navigator.of(sheetContext).pop();
          ref.read(chatControllerProvider(widget.botId).notifier).newChat();
        },
        onOpen: (id) {
          switched = true;
          if (fromHeader) {
            unawaited(
              Analytics.capture(
                'topic_switched',
                properties: {'source': 'header'},
              ),
            );
          }
          Navigator.of(sheetContext).pop();
          _openConversation(id);
        },
        onDelete: (c) async {
          final name = ref.read(botProvider(widget.botId))?.name ?? '';
          final deleted = await confirmDeleteChat(sheetContext, ref, conversationId: c.id, botId: widget.botId, botName: name);
          // The open chat was the one deleted: start fresh behind the sheet.
          if (deleted && c.id == ref.read(chatControllerProvider(widget.botId)).conversationId) {
            ref.read(chatControllerProvider(widget.botId).notifier).newChat();
          }
        },
      ),
    );
    if (fromHeader && !switched) {
      unawaited(
        Analytics.capture(
          'topic_switcher_dismissed',
          properties: {'source': 'header'},
        ),
      );
    }
  }
}

/// A file chosen for the next message: uploading to `/v1/media` until [ref] is set.
class _Pending {
  _Pending({required this.name, required this.bytes, required this.mime, required this.orgId});
  String name;
  Uint8List bytes;
  String mime;
  final String orgId;

  /// Set once the upload finished (`path: "media:<id>"`).
  AttachmentRef? ref;
  var failed = false;

  /// Why the last upload failed, for the person.
  String? error;

  /// The current upload: true when it is stored in `/v1/media`.
  Future<bool>? upload;
  var attempt = 0;

  bool get isEditablePhoto => mime.startsWith('image/') && mime != 'image/heic' && mime != 'image/gif' && mime != 'image/svg+xml';
}

class _PendingChip extends StatelessWidget {
  const _PendingChip({required this.item, required this.onRemove, this.onEdit, this.onRetry});
  final _Pending item;
  final VoidCallback onRemove;

  /// Opens the photo editor (photos only).
  final VoidCallback? onEdit;

  /// Uploads a failed file again.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final image = item.mime.startsWith('image/') && item.mime != 'image/heic';
    final uploading = item.ref == null && !item.failed;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          key: Key('pending-${item.name}'),
          width: image ? 64 : 180,
          height: 64,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppRadius.row),
            border: Border.all(color: item.failed ? scheme.error : context.appColors.hairline),
          ),
          clipBehavior: Clip.antiAlias,
          child: image
              ? GestureDetector(
                  onTap: onEdit,
                  child: Image(image: CoverMemoryImage.sized(item.bytes, const Size.square(64), MediaQuery.devicePixelRatioOf(context)), fit: BoxFit.cover, gaplessPlayback: true),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Icon(fileIconFor(item.name), color: scheme.primary, size: 22),
                      const SizedBox(width: AppSpace.xs),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Text(formatBytes(item.bytes.length, context.l10n.localeName), style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        // Uploading shows as a small ring in the corner, not a veil: the photo can still be
        // edited and the message sent meanwhile.
        if (uploading)
          const PositionedDirectional(
            start: 6,
            top: 6,
            child: SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, strokeCap: StrokeCap.round)),
          ),
        if (onRetry != null)
          Positioned.fill(
            child: Material(
              color: scheme.surface.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(AppRadius.row),
              child: InkWell(
                key: Key('retry-${item.name}'),
                borderRadius: BorderRadius.circular(AppRadius.row),
                onTap: onRetry,
                child: Tooltip(
                  message: item.error == null ? context.l10n.retryUpload : '${context.l10n.retryUpload}: ${item.error}',
                  child: Icon(LucideIcons.rotateCw, size: 20, color: scheme.error),
                ),
              ),
            ),
          )
        else if (onEdit != null)
          PositionedDirectional(
            end: 4,
            bottom: 4,
            child: Material(
              color: Colors.black.withValues(alpha: 0.55),
              shape: const CircleBorder(),
              child: InkWell(
                key: Key('edit-${item.name}'),
                customBorder: const CircleBorder(),
                onTap: onEdit,
                child: Tooltip(
                  message: context.l10n.editPhoto,
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(LucideIcons.pencil, size: 12, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        PositionedDirectional(
          top: -6,
          end: -6,
          child: Material(
            color: scheme.onSurface,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onRemove,
              child: Tooltip(
                message: context.l10n.removeAttachment,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Icon(LucideIcons.x, size: 14, color: scheme.surface),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "+" in the composer: files everywhere, the photo library and camera where the device has them,
/// and quick access to Apps for this chat.
class _AttachButton extends StatelessWidget {
  const _AttachButton({
    required this.onFiles,
    required this.onPhotos,
    required this.onCamera,
    this.onScan,
    this.onApps,
  });
  final VoidCallback onFiles;
  final VoidCallback onPhotos;
  final VoidCallback onCamera;
  final VoidCallback? onScan;
  final VoidCallback? onApps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isIos = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final mobile = !kIsWeb && (defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.android);
    final photos = mobile || (!kIsWeb && defaultTargetPlatform == TargetPlatform.macOS);
    MenuItemButton item(Key key, IconData icon, String label, VoidCallback onPressed) => MenuItemButton(
      key: key,
      leadingIcon: Icon(icon, size: 20),
      onPressed: onPressed,
      child: Padding(padding: const EdgeInsetsDirectional.only(end: 16), child: Text(label)),
    );
    return MenuAnchor(
      alignmentOffset: const Offset(0, -8),
      menuChildren: [
        if (photos) item(const Key('attachPhotos'), LucideIcons.images, l10n.attachPhotos, onPhotos),
        if (mobile) item(const Key('attachCamera'), LucideIcons.camera, l10n.attachCamera, onCamera),
        if (isIos && onScan != null)
          item(const Key('attachScan'), LucideIcons.scanLine, l10n.attachScan, onScan!),
        item(const Key('attachFiles'), LucideIcons.paperclip, l10n.attachFiles, onFiles),
        if (onApps != null) ...[
          const Divider(height: 1),
          item(const Key('attachApps'), LucideIcons.puzzle, l10n.mentionSectionApps, onApps!),
        ],
      ],
      builder: (context, controller, _) => LabeledIconButton(
        key: const Key('attachButton'),
        label: l10n.attach,
        onPressed: () => controller.isOpen ? controller.close() : controller.open(),
        icon: LucideIcons.plus,
        iconSize: 24,
        iconColor: context.colorScheme.onSurfaceVariant,
        style: IconButton.styleFrom(fixedSize: const Size.square(40), minimumSize: const Size.square(40), padding: EdgeInsets.zero),
      ),
    );
  }
}

/// The parts of [ChatState] the chat screen shows outside the thread (a record: equal by value).
/// The last speaker the group's "… will answer" line names (L7): it holds while bots are working,
/// so it doesn't switch with every bot that posts, and moves when they're done or the chat changes.
@visibleForTesting
({String? conversationId, String? id}) holdSpeaker({
  required ({String? conversationId, String? id})? held,
  required String? conversationId,
  required String? lastSpeakerId,
  required bool running,
}) {
  if (held != null && running && held.conversationId == conversationId && held.id != null) return held;
  return (conversationId: conversationId, id: lastSpeakerId);
}

typedef _ChatFrame = ({bool loading, bool loadFailed, bool offline, bool running, bool empty, String? conversationId, String? lastSpeakerId});

_ChatFrame _chatFrame(ChatState c, {required bool group}) => (
  loading: c.loading,
  loadFailed: c.loadFailed && c.entries.isEmpty,
  offline: c.offline,
  running: c.running,
  empty: c.entries.isEmpty,
  conversationId: c.conversationId,
  // Group chats suggest @-mentions starting with whoever spoke last.
  lastSpeakerId: group ? c.entries.whereType<MessageEntry>().where((m) => m.role == 'assistant' && m.botId != null).lastOrNull?.botId : null,
);

class _Row {
  _Row(this.key, this.gap, this.build, {this.fresh = false, this.header = false, this.inputs});
  final Key key;
  final double gap;
  final Widget Function() build;

  /// Everything [build] reads, compared with `==` (entries by identity, since an entry that
  /// changes is replaced). A row whose inputs are unchanged gets back the widget built last time,
  /// which Flutter skips entirely; null means always build.
  final Object? inputs;

  /// The bot's name above its turn; the first row after it needs no gap.
  final bool header;

  /// Animates in (the newest entries while a run streams).
  final bool fresh;
}

/// A list compared by its elements' identity: a tool card's steps.
class _Same {
  const _Same(this.items);
  final List<Object> items;

  @override
  bool operator ==(Object other) {
    if (other is! _Same || other.items.length != items.length) return false;
    for (var i = 0; i < items.length; i++) {
      if (!identical(other.items[i], items[i])) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(items.map(identityHashCode));
}

/// The first open: the bot's mark and one line of what it can do, centered above starter requests
/// parked by the composer.
class _EmptyThread extends ConsumerStatefulWidget {
  const _EmptyThread({required this.botId, required this.name, this.avatar, required this.side, required this.width, required this.onAsk});
  final String botId;
  final String name;
  final String? avatar;
  final double side;

  /// The chat pane's width; less [side] on both edges it is what the app tiles get.
  final double width;
  final ValueChanged<String> onAsk;

  @override
  ConsumerState<_EmptyThread> createState() => _EmptyThreadState();
}

class _EmptyThreadState extends ConsumerState<_EmptyThread> {
  var _sendingStarter = false;
  Timer? _sendReset;
  WelcomeBackState? _welcomeBack;
  var _culturalDismissed = false;
  var _langOfferDismissed = false;
  ValueMilestoneId? _milestone;
  var _warmthLoaded = false;
  var _culturalLogged = false;
  var _langOfferLogged = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadWarmth());
  }

  Future<void> _loadWarmth() async {
    if (_warmthLoaded) return;
    _warmthLoaded = true;
    final userId = ref.read(backendProvider).userId;
    final isFirstRun = ref.read(heardFromFirstRunProvider);
    final now = DateTime.now();
    final countryCode = CountryWarmthCatalog.resolveCountry(
      storefrontCountry: ref.read(storefrontProvider).value,
      serverCountry: ref.read(planCatalogProvider).value?.country,
    );
    final moment = culturalMomentFor(now, countryCode: countryCode);
    final wb = isFirstRun ? null : await UserWarmthStore.checkAndTouchActive(userId, now: now);
    final milestone = isFirstRun
        ? null
        : await UserWarmthStore.recordCompletedTask(userId, now: now);
    final langDismissed = await UserWarmthStore.isLanguageOfferDismissed(userId);
    final cultDismissed = moment == null
        ? true
        : await UserWarmthStore.isCulturalGreetingDismissed(userId, moment.id, now.year);
    if (!mounted) return;
    setState(() {
      _welcomeBack = wb;
      _milestone = milestone;
      _langOfferDismissed = langDismissed;
      _culturalDismissed = cultDismissed;
    });
    if (wb != null) {
      Analytics.log('welcome_back_banner_action', {
        'days_away_bucket': wb.bucket,
        'action': 'shown',
      });
    }
    if (milestone != null) {
      Analytics.log('value_milestone_shown', {'milestone_id': milestone.id});
    }
  }

  @override
  void didUpdateWidget(covariant _EmptyThread oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.botId != widget.botId) {
      _sendReset?.cancel();
      _sendingStarter = false;
    }
  }

  @override
  void dispose() {
    _sendReset?.cancel();
    super.dispose();
  }

  void _tapStarter(String source, int index, String? goalId, String prompt) {
    if (_sendingStarter) return;
    setState(() => _sendingStarter = true);
    // If creating the first conversation fails offline, allow retrying after a brief beat.
    _sendReset?.cancel();
    _sendReset = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _sendingStarter = false);
    });
    Analytics.log('starter_tapped', {'source': source, 'position': index});
    Analytics.log('starter_card_tapped', {
      'card_id': '$source:$index',
      if (goalId != null && goalId.isNotEmpty) 'goal_id': goalId,
    });
    widget.onAsk(prompt);
  }

  @override
  Widget build(BuildContext context) {
    final botId = widget.botId;
    final name = widget.name;
    final avatar = widget.avatar;
    final side = widget.side;
    final width = widget.width;
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    // Written for this person by the server (D-338); the app's own while it first loads (hidden, so
    // nothing jumps) or when the server can't give them.
    final goalId = ref.watch(onboardingGoalProvider);
    final connectedAppIds = watchBotConnectedAppIds(ref, botId);
    final warmthOn = remoteFlag(ref, 'user_warmth_enabled', fallback: true);
    final countryCode = CountryWarmthCatalog.resolveCountry(
      storefrontCountry: ref.watch(storefrontProvider).value,
      serverCountry: ref.watch(planCatalogProvider).value?.country,
    );
    final countryWarmth = warmthOn ? CountryWarmthCatalog.lookup(countryCode) : null;
    final goalCards = goalStartersFor(
      goalId,
      connectedAppIds: connectedAppIds,
      countryCode: warmthOn ? countryCode : null,
    );
    final personal = ref.watch(botStartersProvider(botId));
    final served = personal.value;
    // Apply connection-aware goal starters on first run, or when the bot has no custom starters
    // (specialized Gallery bots keep their own server-written starters).
    final useGoalStarters =
        goalCards.isNotEmpty &&
        (ref.watch(heardFromFirstRunProvider) ||
            (!personal.isLoading && (served == null || served.items.isEmpty)));
    String? capabilityLabel(String key) => switch (key) {
      'daily_routine' => l10n.starterCapDailyRoutine,
      'connects_gmail' => l10n.starterCapConnectsGmail,
      'google_calendar' => l10n.starterCapGoogleCalendar,
      'live_browser' => l10n.starterCapLiveBrowser,
      'price_watch' => l10n.starterCapPriceWatch,
      'deep_research' => l10n.starterCapDeepResearch,
      'live_website' => l10n.starterCapLiveWebsite,
      'slides_pdf' => l10n.starterCapSlidesPdf,
      'connects_github' => l10n.starterCapConnectsGithub,
      'smart_reminders' => l10n.starterCapSmartReminders,
      _ => null,
    };
    final waiting = !useGoalStarters && served == null && personal.isLoading;
    final suggestions = useGoalStarters
        ? [for (final s in goalCards) (s.emoji, s.prompt)]
        : served != null && served.items.isNotEmpty
        ? [for (final s in served.items) (s.emoji, s.text)]
        : _suggestions(context);
    final source = useGoalStarters
        ? 'goal_${goalId ?? 'connected'}'
        : served == null || served.items.isEmpty
        ? 'app'
        : served.source_.value;
    final billing = ref.watch(billingProvider).value;
    final keys = ref.watch(credentialsProvider).value ?? const <Credential>[];
    final runsChat = ref.watch(backendProvider).keyProviders.runsChat;
    final hasOwnChatKey = keys.any((k) => k.id != casamaCloudCredentialId && runsChat.contains(k.provider));
    final needsOwnProvider = billing?.casamaModels == BillingSummaryCasamaModelsEnum.off && !hasOwnChatKey;
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          // Same bottom room as the message list, so the last starter clears the composer.
          padding: EdgeInsets.fromLTRB(side, AppSpace.lg, side, AppSpace.xl),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (needsOwnProvider) ...[
                  AppCard(
                    key: const Key('ownProviderRequiredCard'),
                    padding: const EdgeInsets.all(AppSpace.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpace.sm,
                      children: [
                        Row(
                          children: [
                            Icon(LucideIcons.keyRound, size: 20, color: scheme.primary),
                            const SizedBox(width: AppSpace.xs),
                            Expanded(
                              child: Text(
                                l10n.ownProviderRequiredTitle,
                                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          (billing?.casamaModelsNote?.trim().isNotEmpty ?? false)
                              ? billing!.casamaModelsNote!
                              : l10n.ownProviderRequiredBody,
                          style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        Wrap(
                          spacing: AppSpace.xs,
                          runSpacing: AppSpace.xs,
                          children: [
                            FilledButton.tonalIcon(
                              key: const Key('ownProviderAddKey'),
                              onPressed: () {
                                Analytics.log('own_provider_required_shown', {'surface': 'empty_chat', 'outcome': 'add_key'});
                                context.pushOnce('/settings/keys');
                              },
                              icon: const Icon(LucideIcons.keyRound, size: 16),
                              label: Text(l10n.addKey),
                            ),
                            if (upsellsAllowed)
                            TextButton(
                              key: const Key('ownProviderSeePlans'),
                              onPressed: () {
                                Analytics.log('own_provider_required_shown', {'surface': 'empty_chat', 'outcome': 'upgrade'});
                                openPaywall(context, source: 'own_provider_required');
                              },
                              child: Text(l10n.seePlans),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpace.md),
                ],
                const Spacer(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (warmthOn) ...[
                      Builder(
                        builder: (context) {
                          final now = DateTime.now();
                          final moment = _culturalDismissed
                              ? null
                              : culturalMomentFor(now, countryCode: countryCode);
                          if (moment != null && !_culturalLogged) {
                            _culturalLogged = true;
                            Analytics.log('cultural_greeting_shown', {
                              'holiday_id': moment.id,
                              'country_code': countryCode ?? 'GLOBAL',
                            });
                          }
                          if (moment == null) return const SizedBox.shrink();
                          return Padding(
                            padding: const EdgeInsets.only(bottom: AppSpace.sm),
                            child: CulturalGreetingPill(
                              moment: moment,
                              onDismiss: () {
                                setState(() => _culturalDismissed = true);
                                unawaited(
                                  UserWarmthStore.dismissCulturalGreeting(
                                    ref.read(backendProvider).userId,
                                    moment.id,
                                    now.year,
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ],
                    _HeroMark(name: name, avatar: avatar).appCardEntrance(),
                    const SizedBox(height: AppSpace.md),
                    Builder(
                      builder: (context) {
                        final isFirstRun = ref.watch(heardFromFirstRunProvider);
                        final headline = warmthOn
                            ? rhythmGreeting(
                                now: DateTime.now(),
                                country: countryWarmth,
                                preferLocalGreeting: isFirstRun,
                              )
                            : l10n.emptyChat(name);
                        final subline = (warmthOn ? goalMirrorSubline(goalId) : null) ??
                            l10n.chatEmptySubtitle(name);
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              headline,
                              textAlign: TextAlign.center,
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ).appCardEntrance(delay: const Duration(milliseconds: 60)),
                            const SizedBox(height: AppSpace.xs),
                            Text(
                              subline,
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ).appCardEntrance(delay: const Duration(milliseconds: 100)),
                          ],
                        );
                      },
                    ),
                    if (warmthOn &&
                        !_langOfferDismissed &&
                        countryWarmth != null &&
                        countryWarmth.codeSwitchOffer != null) ...[
                      const SizedBox(height: AppSpace.sm),
                      Builder(
                        builder: (context) {
                          if (!_langOfferLogged) {
                            _langOfferLogged = true;
                            Analytics.log('onboarding_language_offer_action', {
                              'country_code': countryWarmth.code,
                              'action': 'shown',
                            });
                          }
                          return LanguageCodeSwitchChip(
                            country: countryWarmth,
                            onAccept: () {
                              setState(() => _langOfferDismissed = true);
                              Analytics.log('onboarding_language_offer_action', {
                                'country_code': countryWarmth.code,
                                'action': 'accepted',
                              });
                              unawaited(
                                UserWarmthStore.dismissLanguageOffer(
                                  ref.read(backendProvider).userId,
                                ),
                              );
                              widget.onAsk(
                                'Feel free to reply in ${countryWarmth.codeSwitchOffer} whenever it feels natural.',
                              );
                            },
                            onDismiss: () {
                              setState(() => _langOfferDismissed = true);
                              Analytics.log('onboarding_language_offer_action', {
                                'country_code': countryWarmth.code,
                                'action': 'dismissed',
                              });
                              unawaited(
                                UserWarmthStore.dismissLanguageOffer(
                                  ref.read(backendProvider).userId,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                    if (warmthOn && _welcomeBack != null) ...[
                      const SizedBox(height: AppSpace.md),
                      WelcomeBackBanner(
                        firstName: null,
                        onResume: () {
                          final wb = _welcomeBack!;
                          setState(() => _welcomeBack = null);
                          Analytics.log('welcome_back_banner_action', {
                            'days_away_bucket': wb.bucket,
                            'action': 'resume',
                          });
                          unawaited(
                            UserWarmthStore.dismissWelcomeBack(ref.read(backendProvider).userId),
                          );
                          widget.onAsk('Catch me up on where we left off.');
                        },
                        onStartFresh: () {
                          final wb = _welcomeBack!;
                          setState(() => _welcomeBack = null);
                          Analytics.log('welcome_back_banner_action', {
                            'days_away_bucket': wb.bucket,
                            'action': 'fresh',
                          });
                          unawaited(
                            UserWarmthStore.dismissWelcomeBack(ref.read(backendProvider).userId),
                          );
                        },
                        onDismiss: () {
                          final wb = _welcomeBack!;
                          setState(() => _welcomeBack = null);
                          Analytics.log('welcome_back_banner_action', {
                            'days_away_bucket': wb.bucket,
                            'action': 'dismiss',
                          });
                          unawaited(
                            UserWarmthStore.dismissWelcomeBack(ref.read(backendProvider).userId),
                          );
                        },
                      ),
                    ],
                    if (warmthOn && _milestone != null) ...[
                      const SizedBox(height: AppSpace.md),
                      ValueMilestoneCard(
                        milestone: _milestone!,
                        onDismiss: () => setState(() => _milestone = null),
                      ),
                    ],
                    // Connection-aware app strip: goal-tailored connect pill when 0 apps, 1-tap
                    // attach chips when workspace already has apps, or connected status pill.
                    ConnectAppTiles(
                      botId: botId,
                      botName: name,
                      width: width - 2 * side,
                      goalId: goalId,
                    ),
                  ],
                ),
                const Spacer(),
                const SizedBox(height: AppSpace.lg),
                // The intro film, for someone new (one row; it goes once watched or closed).
                IntroVideoTile(botId: botId),
                // One offer of an email address for a bot without one (BOT-EMAIL-PLAN §4.5).
                if (remoteFlag(ref, 'bot_email', fallback: false)) EmailOfferTile(botId: botId, botName: name),
                // Three proven pre-conversion first-screen jobs (CONVERSION-V2-PLAN Phase 4, D-702).
                HomeActionTiles(
                  onAsk: widget.onAsk,
                  enabled: !waiting && !_sendingStarter,
                ),
                AnimatedOpacity(
                  opacity: waiting ? 0 : 1,
                  duration: AppMotion.duration,
                  child: AnimatedSwitcher(
                    duration: AppMotion.duration,
                    // A new list (the personal one arriving) fades over the old one.
                    child: Column(
                      key: ValueKey(suggestions.map((s) => s.$2).join('|')),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < suggestions.length; i++)
                          Padding(
                            padding: EdgeInsets.only(top: i == 0 ? 0 : AppSpace.xs),
                            child: AppCard(
                              key: Key('suggestion-$i'),
                              onTap: (waiting || _sendingStarter)
                                  ? null
                                  : () => _tapStarter(source, i, goalId, suggestions[i].$2),
                              borderColor: context.appColors.hairline,
                              radius: AppRadius.tile,
                              padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
                              child: Row(
                                children: [
                                  ExcludeSemantics(
                                    child: Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: scheme.primary.withValues(alpha: context.isDark ? 0.14 : 0.08),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      alignment: Alignment.center,
                                      child: useGoalStarters && i < goalCards.length
                                          ? Icon(goalCards[i].icon, size: 18, color: scheme.primary)
                                          : Text(
                                              suggestions[i].$1,
                                              style: const TextStyle(fontSize: 17, height: 1),
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpace.sm),
                                  Expanded(
                                    child: useGoalStarters && i < goalCards.length
                                        ? Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      goalCards[i].title(context.l10n),
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: context.textTheme.titleSmall?.copyWith(
                                                        fontWeight: FontWeight.w700,
                                                        height: 1.25,
                                                      ),
                                                    ),
                                                  ),
                                                  if (capabilityLabel(goalCards[i].capabilityKey) case final cap?) ...[
                                                    const SizedBox(width: 6),
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1.5),
                                                      decoration: BoxDecoration(
                                                        color: scheme.primary.withValues(
                                                          alpha: context.isDark ? 0.16 : 0.09,
                                                        ),
                                                        borderRadius: BorderRadius.circular(AppRadius.pill),
                                                      ),
                                                      child: Text(
                                                        cap,
                                                        style: context.textTheme.labelSmall?.copyWith(
                                                          color: scheme.primary,
                                                          fontWeight: FontWeight.w700,
                                                          fontSize: 10.5,
                                                          height: 1.2,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                goalCards[i].subtitle(context.l10n),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: context.textTheme.bodySmall?.copyWith(
                                                  color: scheme.onSurfaceVariant,
                                                  height: 1.35,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            suggestions[i].$2,
                                            style: context.textTheme.bodyMedium?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              height: 1.35,
                                            ),
                                          ),
                                  ),
                                  const SizedBox(width: AppSpace.sm),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      color: scheme.surfaceContainerHighest.withValues(
                                        alpha: context.isDark ? 0.65 : 0.85,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Icon(
                                      LucideIcons.arrowUp,
                                      size: 15,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ).appListItemEntrance(i + 2),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroMark extends StatelessWidget {
  const _HeroMark({required this.name, this.avatar});
  final String name;
  final String? avatar;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    const size = 88.0;
    return SizedBox(
      width: size + 14,
      height: size + 10,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          BotAvatar(name: name.isEmpty ? '?' : name, avatar: avatar, size: size),
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
                border: Border.all(color: context.colorScheme.surface, width: 3),
              ),
              alignment: Alignment.center,
              child: Icon(LucideIcons.sparkles, size: 17, color: scheme.onPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// The chat's … menu: its conversations, the computer (phones and tablets) and the bot's profile,
/// where its memory, routines and apps live (and its activity, under Advanced).
class _MoreMenu extends ConsumerWidget {
  const _MoreMenu({required this.botId, required this.showComputer, required this.onConversations, this.madeHereIn, this.projectId, this.onMakeProject, this.onFind, this.onDelete, this.onMembers});
  final String botId;

  /// Phones: Made Here is in this menu with its count (the header keeps room for the name). The
  /// chat it's opened from ('' before the chat has one); null leaves it out.
  final String? madeHereIn;

  /// Group chats (D-118): the bots in it, each opening its own profile, in place of one bot's.
  final VoidCallback? onMembers;
  final bool showComputer;
  final VoidCallback? onConversations;

  /// The project this chat belongs to (D-295), when it has one.
  final String? projectId;

  /// Set in a topic of the person's own that isn't a project yet.
  final VoidCallback? onMakeProject;

  /// Find in this chat (Add 11); null while the chat is empty.
  final VoidCallback? onFind;

  /// Set when this chat may be deleted now (it exists, it's yours or you manage the bot, and the
  /// bot isn't working in it).
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    MenuItemButton item(IconData icon, String label, VoidCallback onPressed, {Key? key}) => MenuItemButton(
      key: key,
      leadingIcon: Icon(icon, size: 20),
      onPressed: onPressed,
      child: Padding(padding: const EdgeInsetsDirectional.only(end: 24), child: Text(label)),
    );
    // A fixed width lets the menu's right edge line up with the button: 42 wide with its padding,
    // 36 inside the phone header's capsule.
    const menuWidth = 260.0;
    final buttonWidth = HeaderButtonGroup.isInside(context) ? 36.0 : 42.0;
    return MenuAnchor(
      alignmentOffset: Offset(-(menuWidth - buttonWidth), 6),
      style: const MenuStyle(minimumSize: WidgetStatePropertyAll(Size(menuWidth, 0)), maximumSize: WidgetStatePropertyAll(Size(menuWidth, double.infinity))),
      menuChildren: [
        // The panel sizes itself to its widest item (about 170 wide) whatever the style says, which
        // put the menu toward the middle of a phone instead of under this button: this holds it at
        // menuWidth so the offset above lines its right edge up with the button.
        const SizedBox(width: menuWidth),
        if (onConversations != null) item(LucideIcons.messagesSquare, l10n.topics, onConversations!, key: const Key('openConversations')),
        if (madeHereIn case final conv?)
          if (ref.watch(madeHereProvider((botId: botId, conversationId: conv.isEmpty ? null : conv))).value case final made? when made.count > 0)
            MenuItemButton(
              key: const Key('openMadeHere'),
              leadingIcon: const Icon(LucideIcons.library, size: 20),
              trailingIcon: Text(
                made.more ? '${made.count}+' : '${made.count}',
                key: const Key('madeHereMenuCount'),
                style: TextStyle(color: context.colorScheme.onSurfaceVariant, fontFeatures: AppText.tabular),
              ),
              onPressed: () {
                Analytics.log('chat_header_action', {'action': 'made_here', 'placement': 'menu'});
                showMadeHereSheet(context, botId: botId, conversationId: conv.isEmpty ? null : conv);
              },
              child: Padding(padding: const EdgeInsetsDirectional.only(end: 12), child: Text(l10n.madeHere)),
            ),
        if (onFind != null) item(LucideIcons.textSearch, l10n.findInChat, onFind!, key: const Key('findInChat')),
        if (projectId != null)
          item(LucideIcons.folderKanban, l10n.openProject, () => context.pushOnce('/projects/$projectId'), key: const Key('openProject'))
        else if (onMakeProject != null)
          item(LucideIcons.folderPlus, l10n.makeProject, onMakeProject!, key: const Key('makeProject')),
        if (showComputer) item(LucideIcons.monitor, l10n.navComputer, () => context.pushOnce('/computer?bot=$botId'), key: const Key('openComputer')),
        if (ref.watch(appBrowserReadyProvider))
          item(LucideIcons.globe, appBrowserTitleFor(l10n), () {
            Analytics.log('chat_header_action', {'action': 'app_browser', 'placement': 'menu'});
            openAppBrowserByHand(context, ref);
          }, key: const Key('openAppBrowser')),
        const Divider(),
        if (onMembers != null)
          item(LucideIcons.users, l10n.groupMembers, onMembers!, key: const Key('openGroupMembers'))
        else
          item(LucideIcons.circleUser, l10n.botProfile, () => context.pushOnce('/bots/$botId/settings'), key: const Key('openBotProfile')),
        if (onDelete != null) ...[
          const Divider(),
          MenuItemButton(
            key: const Key('deleteChat'),
            leadingIcon: Icon(LucideIcons.trash2, size: 20, color: context.colorScheme.error),
            onPressed: onDelete,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: 24),
              child: Text(l10n.deleteChat, style: TextStyle(color: context.colorScheme.error)),
            ),
          ),
        ],
      ],
      builder: (context, controller, _) => HeaderIconButton(
        key: const Key('chatMoreMenu'),
        icon: LucideIcons.ellipsis,
        tooltip: l10n.moreActions,
        onPressed: () => controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}

/// A small green dot that gently pulses on a header button while the bot works on its computer
/// (still when the system asks to reduce motion).
class _LiveDot extends StatelessWidget {
  const _LiveDot({required this.live, required this.child});
  final bool live;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (live)
          PositionedDirectional(
            top: 2,
            end: 5,
            child: IgnorePointer(
              child: Pulse(
                key: const Key('chatComputerLive'),
                from: 0.8,
                to: 1.1,
                fadeFrom: 0.55,
                duration: const Duration(milliseconds: 1100),
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: context.appColors.positive,
                    shape: BoxShape.circle,
                    border: Border.all(color: context.colorScheme.surface, width: 1.5),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Whether the run in progress has used the bot's computer since the person's last message: a
/// computer step (terminal, desktop, browser, files) or the computer waking, unless it went back
/// to sleep after.
bool _computerInUse(ChatState c) {
  if (!c.running) return false;
  for (var i = c.entries.length - 1; i >= 0; i--) {
    final e = c.entries[i];
    if (e is MessageEntry && e.role == 'user') return false;
    // A page opened in the person's own browser or in-app browser isn't the bot's computer.
    if (e is ToolEntry && e.tool.startsWith('browser') && const ['app', 'phone', 'mine'].contains(e.args['where'])) continue;
    if (e is ToolEntry && const ['shell', 'desktop', 'computer', 'checkpoint', 'browser', 'files'].any(e.tool.startsWith)) return true;
    if (e is NoticeEntry && e.kind == NoticeKind.computer) return !const {'sleeping', 'stopped', 'error'}.contains(e.text);
  }
  return false;
}

/// The chats list while it loads: rows shaped like its chat tiles (icon, title, time), with the
/// list's insets and gaps. Doesn't scroll; what runs past the sheet is clipped.
class _ConversationsSkeleton extends StatelessWidget {
  const _ConversationsSkeleton();

  @override
  Widget build(BuildContext context) {
    final title = context.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500);
    return SkeletonScope(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.sm),
        children: [
          for (final (i, w) in const [0.52, 0.4, 0.6, 0.34, 0.48, 0.44].indexed) ...[
            if (i > 0) const SizedBox(height: 2),
            SizedBox(
              // A one-line ListTile.
              height: 56,
              child: SkeletonRow(
                leadingSize: 20,
                trailing: SkeletonTrailing.meta,
                subtitle: false,
                padding: const EdgeInsetsDirectional.only(start: 16, end: 24),
                gap: 16,
                titleStyle: title,
                titleWidth: w,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ConversationsSheet extends ConsumerWidget {
  const _ConversationsSheet({required this.botId, required this.currentId, required this.onNew, required this.onOpen, required this.onDelete});
  final String botId;
  final String? currentId;
  final VoidCallback onNew;
  final ValueChanged<String> onOpen;

  /// Deletes a chat after asking (rows the person may delete: theirs, or all if they manage the bot).
  final ValueChanged<Conversation> onDelete;

  /// Renames a topic (Improve app 2); an empty name goes back to the automatic one.
  Future<void> _rename(BuildContext context, WidgetRef ref, Conversation c) async {
    final title = await showAdaptiveSheet<String>(context: context, builder: (_) => _RenameTopicSheet(initial: c.title ?? ''));
    if (title == null || !context.mounted) return;
    await runGuarded(context, () => ref.read(backendProvider).updateConversation(c.id, title: title.trim()));
    ref.invalidate(conversationsProvider(botId));
  }

  /// Pins a topic so it stays near the top of the list and among the chips (Improve app 2).
  Future<void> _pin(BuildContext context, WidgetRef ref, Conversation c) async {
    await runGuarded(context, () => ref.read(backendProvider).updateConversation(c.id, pinned: c.pinned != true));
    ref.invalidate(conversationsProvider(botId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final convos = ref.watch(conversationsProvider(botId));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitle(
          l10n.topics,
          trailing: FilledButton.tonalIcon(onPressed: onNew, icon: const Icon(LucideIcons.squarePen, size: 18), label: Text(l10n.newTopic)),
        ),
        Expanded(
          child: AsyncView(
            value: convos,
            onRetry: () => ref.invalidate(conversationsProvider(botId)),
            loading: const _ConversationsSkeleton(),
            data: (all) {
              // General first, then live topics, then those idle a week under Older (D-253).
              final split = splitTopics(all);
              final items = [...split.active, ...split.older];
              return items.isEmpty
                ? EmptyState(icon: LucideIcons.messagesSquare, message: l10n.noConversations)
                : ListView.separated(
                    padding: EdgeInsets.fromLTRB(AppSpace.sm, 0, AppSpace.sm, BottomPadding.of(context, minimum: AppSpace.md)),
                    itemCount: items.length,
                    separatorBuilder: (_, i) => split.older.isNotEmpty && i == split.active.length - 1
                        ? Padding(
                            key: const Key('olderTopics'),
                            padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.md, AppSpace.md, AppSpace.xs),
                            child: Text(l10n.olderTopics, style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant, fontWeight: FontWeight.w700)),
                          )
                        : const SizedBox(height: 2),
                    itemBuilder: (context, i) {
                      final c = items[i];
                      final current = c.id == currentId;
                      return ListTile(
                        key: Key('topicRow-${c.id}'),
                        selected: current,
                        leading: Icon(
                          c.isMain == true
                              ? LucideIcons.house
                              : c.status == ConversationStatusEnum.needsYou
                              ? LucideIcons.circleAlert
                              : c.pinned == true
                              ? LucideIcons.pin
                              : LucideIcons.messagesSquare,
                          size: 20,
                        ),
                        title: Text(
                          c.isMain == true ? l10n.generalChat : c.title.orPlaceholder(l10n.untitledChat),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.bodyLarge?.copyWith(fontWeight: current ? FontWeight.w700 : FontWeight.w500),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              relativeTime(c.lastMessageAt ?? c.createdAt, context),
                              style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            if (c.canDelete == true)
                              MenuAnchor(
                                alignmentOffset: const Offset(-140, 0),
                                menuChildren: [
                                  if (c.isMain != true) ...[
                                    MenuItemButton(
                                      key: Key('renameConversation-${c.id}'),
                                      leadingIcon: const Icon(LucideIcons.pencil, size: 20),
                                      onPressed: () => _rename(context, ref, c),
                                      child: Text(l10n.renameTopic),
                                    ),
                                    MenuItemButton(
                                      key: Key('pinConversation-${c.id}'),
                                      leadingIcon: Icon(c.pinned == true ? LucideIcons.pinOff : LucideIcons.pin, size: 20),
                                      onPressed: () => _pin(context, ref, c),
                                      child: Text(c.pinned == true ? l10n.unpinTopic : l10n.pinTopic),
                                    ),
                                  ],
                                  MenuItemButton(
                                    key: Key('deleteConversation-${c.id}'),
                                    leadingIcon: Icon(LucideIcons.trash2, size: 20, color: scheme.error),
                                    onPressed: () => onDelete(c),
                                    child: Text(l10n.deleteChat, style: TextStyle(color: scheme.error)),
                                  ),
                                ],
                                builder: (context, controller, _) => LabeledIconButton(
                                  key: Key('topicMenu-${c.id}'),
                                  label: l10n.moreActions,
                                  visualDensity: VisualDensity.compact,
                                  icon: LucideIcons.ellipsis,
                                  iconSize: 18,
                                  iconColor: scheme.onSurfaceVariant,
                                  onPressed: () => controller.isOpen ? controller.close() : controller.open(),
                                ),
                              ),
                          ],
                        ),
                        onTap: () => onOpen(c.id),
                        onLongPress: c.canDelete == true ? () => onDelete(c) : null,
                      );
                    },
                  );
            },
          ),
        ),
      ],
    );
  }
}

/// The / picker (D-104): typing / lists the bot's skills; picking one attaches it to the next
/// message so the run loads it up front. Picked skills show as chips above the composer.
class _SkillPicker extends ConsumerWidget {
  const _SkillPicker({required this.botId, required this.input, required this.picked, required this.onPick, required this.onRemove});
  final String botId;
  final TextEditingController input;
  final List<String> picked;
  final ValueChanged<String> onPick;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: input,
      builder: (context, value, _) {
        final m = RegExp(r'^/([a-z0-9_-]*)$').firstMatch(value.text);
        final skills = m == null
            ? const <SkillView>[]
            : (ref.watch(skillsProvider).value ?? const <SkillView>[])
                .where((s) => s.enabled && (s.botId == null || s.botId == botId) && s.name.startsWith(m.group(1)!))
                .take(8)
                .toList();
        if (skills.isEmpty && picked.isEmpty) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpace.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (skills.isNotEmpty)
                Material(
                  key: const Key('skillPicker'),
                  color: scheme.surfaceContainerHigh,
                  borderRadius: AppRadius.cardAll,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.sm, AppSpace.md, 0),
                        child: Align(alignment: AlignmentDirectional.centerStart, child: Text(l10n.attachSkill, style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant))),
                      ),
                      for (final s in skills)
                        ListTile(
                          key: Key('pickSkill-${s.name}'),
                          dense: true,
                          leading: const Icon(LucideIcons.bookOpen, size: 18),
                          title: Text('/${s.name}'),
                          subtitle: Text(s.description, maxLines: 1, overflow: TextOverflow.ellipsis),
                          onTap: () => onPick(s.name),
                        ),
                    ],
                  ),
                ),
              if (picked.isNotEmpty)
                Wrap(
                  spacing: AppSpace.xs,
                  children: [
                    for (final name in picked)
                      InputChip(
                        key: Key('pickedSkill-$name'),
                        avatar: const Icon(LucideIcons.bookOpen, size: 16),
                        label: Text('/$name'),
                        onDeleted: () => onRemove(name),
                      ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Find in this chat (Add 11): matches the messages loaded so far, newest first; the arrows step
/// through them and each one scrolls into view, highlighted. Enter goes to the next older match,
/// Shift+Enter back, Esc closes.
class _FindBar extends ConsumerStatefulWidget {
  const _FindBar({super.key, required this.botId, required this.onJump, required this.onClose});
  final String botId;
  final ValueChanged<String> onJump;
  final VoidCallback onClose;

  @override
  ConsumerState<_FindBar> createState() => _FindBarState();
}

/// The ids of messages in [entries] containing every word of [query], newest first.
List<String> findInEntries(List<ChatEntry> entries, String query) {
  final words = query.toLowerCase().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return const [];
  return [
    for (final e in entries.reversed)
      if (e is MessageEntry && !e.streaming && words.every(e.text.toLowerCase().contains)) e.id,
  ];
}

class _FindBarState extends ConsumerState<_FindBar> {
  final _text = TextEditingController();
  final _focus = FocusNode();
  var _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  List<String> get _matches => findInEntries(ref.read(chatControllerProvider(widget.botId)).entries, _text.text);

  void _go(int index) {
    final matches = _matches;
    if (matches.isEmpty) return setState(() => _index = 0);
    final i = index % matches.length;
    setState(() => _index = i < 0 ? i + matches.length : i);
    widget.onJump(matches[_index]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    ref.watch(chatControllerProvider(widget.botId).select((c) => c.entries.length));
    final matches = _matches;
    final query = _text.text.trim();
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.md, AppSpace.xs, AppSpace.md, 0),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Material(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppRadius.tile),
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.escape): widget.onClose,
                const SingleActivator(LogicalKeyboardKey.enter, shift: true): () => _go(_index - 1),
              },
              child: Row(
                children: [
                  const SizedBox(width: AppSpace.sm),
                  Icon(LucideIcons.search, size: 18, color: scheme.onSurfaceVariant),
                  Expanded(
                    child: TextField(
                      key: const Key('findInChatField'),
                      controller: _text,
                      focusNode: _focus,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: l10n.findInChatHint,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpace.sm, vertical: AppSpace.sm),
                      ),
                      onChanged: (_) => _go(0),
                      onSubmitted: (_) {
                        _go(_index + 1);
                        _focus.requestFocus();
                      },
                    ),
                  ),
                  if (query.isNotEmpty)
                    Text(
                      matches.isEmpty ? l10n.findInChatNone : l10n.findInChatCount(_index + 1, matches.length),
                      key: const Key('findCount'),
                      style: context.textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant, fontFeatures: AppText.tabular),
                    ),
                  LabeledIconButton(
                    key: const Key('findOlder'),
                    label: l10n.findPrevious,
                    visualDensity: VisualDensity.compact,
                    icon: LucideIcons.chevronUp,
                    iconSize: 18,
                    onPressed: matches.length < 2 ? null : () => _go(_index + 1),
                  ),
                  LabeledIconButton(
                    key: const Key('findNewer'),
                    label: l10n.findNext,
                    visualDensity: VisualDensity.compact,
                    icon: LucideIcons.chevronDown,
                    iconSize: 18,
                    onPressed: matches.length < 2 ? null : () => _go(_index - 1),
                  ),
                  LabeledIconButton(
                    key: const Key('closeFind'),
                    label: l10n.closeFind,
                    visualDensity: VisualDensity.compact,
                    icon: LucideIcons.x,
                    iconSize: 18,
                    onPressed: widget.onClose,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RenameTopicSheet extends StatefulWidget {
  const _RenameTopicSheet({required this.initial});
  final String initial;

  @override
  State<_RenameTopicSheet> createState() => _RenameTopicSheetState();
}

class _RenameTopicSheetState extends State<_RenameTopicSheet> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.pencil,
      title: l10n.renameTopic,
      submitLabel: l10n.save,
      submitKey: const Key('saveTopicName'),
      onSubmit: () => Navigator.pop(context, _text.text),
      children: [
        TextField(
          key: const Key('topicNameField'),
          controller: _text,
          autofocus: true,
          maxLength: 200,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: l10n.routineName, hintText: l10n.untitledChat),
          onSubmitted: (v) => Navigator.pop(context, v),
        ),
      ],
    );
  }
}

class _EditSheet extends StatefulWidget {
  const _EditSheet({required this.initial});
  final String initial;

  @override
  State<_EditSheet> createState() => _EditSheetState();
}

class _EditSheetState extends State<_EditSheet> {
  late final _text = TextEditingController(text: widget.initial)..addListener(_changed);

  // Send stays off until the text really changes: sending it unchanged did nothing, which looked
  // like a broken button.
  bool get _canSend {
    final t = _text.text.trim();
    return t.isNotEmpty && t != widget.initial.trim();
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormSheet(
      icon: LucideIcons.pencil,
      title: l10n.editMessage,
      subtitle: l10n.editMessageHelp,
      submitLabel: l10n.send,
      submitKey: const Key('sendEdit'),
      onSubmit: _canSend ? () => Navigator.pop(context, _text.text) : null,
      children: [
        TextField(
          key: const Key('editField'),
          controller: _text,
          autofocus: true,
          minLines: 2,
          maxLines: 10,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
        ),
      ],
    );
  }
}


/// General and topics (D-253): General first, then pinned topics and topics with something going
/// on or a message in the last week (needs you, then pinned, then working, then newest), then the rest as Older. Chats that aren't
/// topics (a chat app's thread, a ticket, a watcher) are only listed under Older.
({List<Conversation> active, List<Conversation> older}) splitTopics(List<Conversation> all, {DateTime? now}) {
  final cutoff = (now ?? DateTime.now()).subtract(const Duration(days: 7));
  int rank(Conversation c) => c.isMain == true
      ? 0
      : c.status == ConversationStatusEnum.needsYou
      ? 1
      : c.pinned == true
      ? 2
      : c.status == ConversationStatusEnum.working
      ? 3
      : 4;
  // Pinned chats (Improve app 2) never move to Older.
  bool live(Conversation c) =>
      c.isMain == true ||
      c.pinned == true ||
      (c.parentConversationId != null && (c.status != null || (c.lastMessageAt ?? c.createdAt).isAfter(cutoff)));
  final active = all.where(live).toList()
    ..sort((a, b) {
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : (b.lastMessageAt ?? b.createdAt).compareTo(a.lastMessageAt ?? a.createdAt);
    });
  return (active: active, older: all.where((c) => !live(c)).toList());
}
