import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/app_check.dart';
import '../../core/install_tracker.dart';
import '../../core/selfhost_api.dart' show casamaCloudApi;
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../chat/widgets/chat_markdown.dart';

/// Holds any guest preview turns completed before sign-in so `linkGuestClaim` can bind the
/// device claim right after authentication (zero double-dipping; CONVERSION-V2-PLAN D-702).
class GuestPreviewState {
  GuestPreviewState._();

  static var completedGuestTurn = false;
  static final history = <({String role, String text})>[];

  static void reset() {
    completedGuestTurn = false;
    history.clear();
  }
}

/// Opens the hardened mobile deferred-login preview sheet (max 2 fast-model turns, mandatory
/// Firebase App Check in production release builds, atomic server-side spend cap).
Future<bool> showGuestPreviewSheet(BuildContext context) async {
  final wantsSignIn = await showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _GuestPreviewSheet(),
  );
  return wantsSignIn == true;
}

class _GuestPreviewSheet extends ConsumerStatefulWidget {
  const _GuestPreviewSheet();

  @override
  ConsumerState<_GuestPreviewSheet> createState() => _GuestPreviewSheetState();
}

class _GuestPreviewSheetState extends ConsumerState<_GuestPreviewSheet> {
  final _ctrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  var _busy = false;
  var _requiresSignIn = false;
  int? _turnsRemaining;
  String? _error;

  static const _quickPrompts = <(String, String)>[
    ('Plan my day', 'Help me turn 3 messy priorities into a calm, realistic schedule for today.'),
    ('Rewrite a message', 'Give me 3 clear, polite ways to follow up on an unanswered email.'),
    ('Compare options', 'What are the 3 best questions to ask before picking a new productivity tool?'),
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send(String prompt, {String kind = 'quick_ask'}) async {
    final text = prompt.trim();
    if (text.isEmpty || _busy || _requiresSignIn) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final claimId = InstallTracker.deviceClaimId;
      if (claimId == null || claimId.length < 16) {
        setState(() {
          _error = 'Sign in to start chatting with Casama.';
          _requiresSignIn = true;
        });
        return;
      }
      final proof = await AppCheckProof.proof(
        serverTakes: true,
        use: AppCheckUse.guestTurn,
      );
      final appCheckToken = proof?['token'] as String?;
      final dio = Dio(
        BaseOptions(
          baseUrl: casamaCloudApi,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );
      final res = await dio.post<Map<String, dynamic>>(
        '/v1/guest/turn',
        data: {
          'text': text,
          'kind': kind,
          'device_claim_id': claimId,
          'app_check_token': ?appCheckToken,
          'history': [
            for (final h in GuestPreviewState.history) {'role': h.role, 'text': h.text},
          ],
        },
        options: Options(
          headers: {
            'x-casama-device-claim-id': claimId,
            'x-firebase-appcheck': ?appCheckToken,
          },
        ),
      );
      final data = res.data ?? const <String, dynamic>{};
      final reply = (data['reply'] as String?)?.trim() ?? '';
      if (reply.isNotEmpty) {
        GuestPreviewState.completedGuestTurn = true;
        GuestPreviewState.history.add((role: 'user', text: text));
        GuestPreviewState.history.add((role: 'assistant', text: reply));
      }
      _ctrl.clear();
      setState(() {
        _turnsRemaining = (data['turns_remaining'] as num?)?.toInt();
        _requiresSignIn = data['requires_sign_in'] == true;
      });
      _scrollToBottom();
    } on DioException catch (e) {
      final body = e.response?.data;
      final code = body is Map ? body['code'] as String? : null;
      final detail = body is Map ? (body['detail'] ?? body['message']) as String? : null;
      setState(() {
        if (code == 'guest_limit_reached' ||
            code == 'guest_attestation_required' ||
            code == 'guest_rate_limited') {
          _requiresSignIn = true;
        }
        _error = detail ?? 'Sign in to keep chatting with Casama.';
      });
    } catch (_) {
      setState(() {
        _error = 'Could not reach Casama right now. Try signing in to continue.';
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final mq = MediaQuery.of(context);
    final bottomInset = mq.viewInsets.bottom;
    final availableHeight =
        mq.size.height - mq.padding.top - mq.padding.bottom - bottomInset;
    final listMaxHeight = (availableHeight - 260).clamp(140.0, 420.0);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(AppSpace.md, 0, AppSpace.md, AppSpace.md + bottomInset),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(LucideIcons.sparkles, size: 20, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Try Casama right now',
                    style: context.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                if (_turnsRemaining != null)
                  Text(
                    '$_turnsRemaining left',
                    style: context.textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Ask anything before creating an account. Sign in anytime to save chats, edit photos, and connect apps.',
              style: context.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpace.sm),
            if (GuestPreviewState.history.isEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final chip in _quickPrompts)
                    ActionChip(
                      label: Text(chip.$1),
                      onPressed: _busy ? null : () => _send(chip.$2),
                    ),
                ],
              )
            else
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: listMaxHeight),
                  child: SelectionArea(
                    child: ListView.separated(
                      controller: _scrollCtrl,
                      shrinkWrap: true,
                      itemCount: GuestPreviewState.history.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        final m = GuestPreviewState.history[i];
                        final isUser = m.role == 'user';
                        if (isUser) {
                          return Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: scheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                m.text,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onPrimaryContainer,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          );
                        }
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ChatMarkdown(
                            data: m.text,
                            selectable: false,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            if (_error != null) ...[
              const SizedBox(height: AppSpace.xs),
              Text(
                _error!,
                style: context.textTheme.bodySmall?.copyWith(color: scheme.error),
              ),
            ],
            const SizedBox(height: AppSpace.sm),
            if (!_requiresSignIn)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const Key('guestPromptInput'),
                      controller: _ctrl,
                      enabled: !_busy,
                      maxLength: 1200,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (v) => _send(v),
                      decoration: const InputDecoration(
                        hintText: 'Ask Casama anything…',
                        counterText: '',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    key: const Key('guestPromptSend'),
                    onPressed: _busy ? null : () => _send(_ctrl.text),
                    icon: _busy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(LucideIcons.arrowUp, size: 18),
                  ),
                ],
              ),
            const SizedBox(height: AppSpace.xs),
            FilledButton.icon(
              key: const Key('guestContinueToSignIn'),
              onPressed: () => Navigator.of(context).pop(true),
              icon: const Icon(LucideIcons.logIn, size: 16),
              label: Text(
                GuestPreviewState.completedGuestTurn
                    ? 'Sign in to save & unlock daily free credits'
                    : 'Sign in or create account',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Whether this device should offer the mobile deferred-login preview button on SignInScreen.
bool guestPreviewAvailable({required bool flagEnabled, required bool signUpsOpen}) =>
    !kIsWeb &&
    signUpsOpen &&
    flagEnabled &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
