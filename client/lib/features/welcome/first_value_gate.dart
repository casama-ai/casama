import 'dart:async';

import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/attribution.dart';
import '../../core/billing.dart';
import '../../core/providers.dart';
import '../../core/router.dart';
import '../billing/paywall.dart';
import 'heard_from_step.dart';

/// Shared live UI state for first-run covers and post-value prompt arbitration
/// (docs/ONBOARDING-UX-PLAN.md D11/D12).
///
/// Read by post-reply prompts, [PasskeySuggestion], and [FirstRunPaywallLauncher] so dialogs never
/// pop up underneath/over onboarding covers, interrupt active typing/runs, or stack two modals on
/// the same turn.
class FirstRunOverlayState {
  FirstRunOverlayState._();

  static var covered = false;
  static var composerFocused = false;
  static var activeRunInFlight = false;
  static var promptShownThisTurn = false;

  /// Resets per-turn arbitration when a new user message starts.
  static void resetTurn() {
    promptShownThisTurn = false;
  }

  /// Resets all static flags between tests.
  static void resetAll() {
    covered = false;
    composerFocused = false;
    activeRunInFlight = false;
    promptShownThisTurn = false;
  }
}

/// Whether this session has finished at least one person-asked reply (docs/CONVERSION-FUNNEL-PLAN.md §3).
///
/// On a brand-new account's first run (`heardFromFirstRunProvider == true`), secondary onboarding
/// overlays (`HeardFromStep`, `NotificationsPrimer`) wait until this flips to `true` so the person
/// reaches the chat composer and gets a real reply first.
class FirstValueReached extends Notifier<bool> {
  @override
  bool build() {
    ref.watch(signedInProvider);
    return false;
  }

  void mark() {
    if (!state) state = true;
  }

  void reset() {
    if (state) state = false;
  }
}

final firstValueReachedProvider = NotifierProvider<FirstValueReached, bool>(
  FirstValueReached.new,
);

/// True while secondary first-run overlays should stay out of the way so the user can send their
/// first message unobstructed.
final deferSecondaryOnboardingProvider = Provider.autoDispose<bool>((ref) {
  return ref.watch(heardFromFirstRunProvider) &&
      !ref.watch(firstValueReachedProvider);
});

/// Per-user onboarding/retention milestones persisted in [SharedPreferences]
/// (docs/ONBOARDING-UX-PLAN.md Phase 3).
class OnboardingMilestonesState {
  const OnboardingMilestonesState({
    this.completedReplies = 0,
    this.sessionCount = 1,
    this.notifyTrigger,
    this.loaded = false,
  });

  final int completedReplies;
  final int sessionCount;

  /// Contextual notifications trigger earned in this session (`routine_created`, `long_run`,
  /// `after_reply_2`), or null when none has fired yet.
  final String? notifyTrigger;
  final bool loaded;

  OnboardingMilestonesState copyWith({
    int? completedReplies,
    int? sessionCount,
    String? notifyTrigger,
    bool clearNotifyTrigger = false,
    bool? loaded,
  }) => OnboardingMilestonesState(
    completedReplies: completedReplies ?? this.completedReplies,
    sessionCount: sessionCount ?? this.sessionCount,
    notifyTrigger: clearNotifyTrigger
        ? null
        : (notifyTrigger ?? this.notifyTrigger),
    loaded: loaded ?? this.loaded,
  );
}

String _repliesKey(String userId) => 'casama.completed_replies_v1_$userId';
String _sessionsKey(String userId) => 'casama.session_count_v1_$userId';
String _lastSessionMsKey(String userId) => 'casama.last_session_ms_v1_$userId';

String? _safeMilestoneUserId(Ref ref) {
  try {
    return ref.read(backendProvider).userId;
  } catch (_) {
    return null;
  }
}

class OnboardingMilestonesNotifier extends Notifier<OnboardingMilestonesState> {
  static const _sessionGapMs = 30 * 60 * 1000; // 30 minutes between sessions

  @override
  OnboardingMilestonesState build() {
    if (ref.watch(signedInProvider).value != true) {
      return const OnboardingMilestonesState(loaded: true);
    }
    final userId = _safeMilestoneUserId(ref);
    if (userId == null) return const OnboardingMilestonesState(loaded: true);
    unawaited(_loadAndRecordSession(userId));
    return const OnboardingMilestonesState();
  }

  Future<void> _loadAndRecordSession(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!ref.mounted || _safeMilestoneUserId(ref) != userId) return;
      final replies = prefs.getInt(_repliesKey(userId)) ?? 0;
      var sessions = prefs.getInt(_sessionsKey(userId)) ?? 0;
      final lastMs = prefs.getInt(_lastSessionMsKey(userId)) ?? 0;
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      if (sessions == 0 || nowMs - lastMs >= _sessionGapMs) {
        sessions += 1;
        await prefs.setInt(_sessionsKey(userId), sessions);
        await prefs.setInt(_lastSessionMsKey(userId), nowMs);
      }
      if (!ref.mounted || _safeMilestoneUserId(ref) != userId) return;
      state = state.copyWith(
        completedReplies: replies,
        sessionCount: sessions < 1 ? 1 : sessions,
        loaded: true,
      );
    } catch (_) {
      if (ref.mounted && _safeMilestoneUserId(ref) == userId) {
        state = state.copyWith(loaded: true);
      }
    }
  }

  /// Called when a person-asked bot reply completes (`RunCompletedItem`).
  Future<void> recordCompletedReply({bool longRun = false}) async {
    ref.read(firstValueReachedProvider.notifier).mark();
    unawaited(ref.read(heardFromFirstRunProvider.notifier).clearPersistedActive());
    final nextReplies = state.completedReplies + 1;
    final nextTrigger =
        state.notifyTrigger ??
        (longRun
            ? 'long_run'
            : (nextReplies >= 2 ? 'after_reply_2' : null));
    state = state.copyWith(
      completedReplies: nextReplies,
      notifyTrigger: nextTrigger,
      loaded: true,
    );
    final userId = _safeMilestoneUserId(ref);
    if (userId == null) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_repliesKey(userId), nextReplies);
    } catch (_) {}
  }

  /// Called when the user creates a routine or watcher so NotificationsPrimer can ask right away
  /// with contextual copy.
  void recordRoutineCreated() {
    if (state.notifyTrigger == 'routine_created') return;
    state = state.copyWith(notifyTrigger: 'routine_created');
  }

  /// Clears local onboarding milestones and intro-video state for debug onboarding replay.
  Future<void> resetForDebug() async {
    ref.read(firstValueReachedProvider.notifier).reset();
    FirstRunOverlayState.resetAll();
    state = const OnboardingMilestonesState(loaded: true);
    final userId = _safeMilestoneUserId(ref);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('introVideo.done');
      if (userId != null) {
        await prefs.remove(_repliesKey(userId));
        await prefs.remove(_sessionsKey(userId));
        await prefs.remove(_lastSessionMsKey(userId));
      }
    } catch (_) {}
  }
}

final onboardingMilestonesProvider =
    NotifierProvider<OnboardingMilestonesNotifier, OnboardingMilestonesState>(
      OnboardingMilestonesNotifier.new,
    );

/// Returns the reason [NotificationsPrimer] is eligible to show now, or `null` while it must stay
/// deferred (docs/ONBOARDING-UX-PLAN.md D7).
///
/// - On a brand-new account's first run: never before Reply #1 (`firstValueReachedProvider`);
///   unlocks on `routine_created`, `long_run`, or `after_reply_2`.
/// - On returning accounts (`!heardFromFirstRunProvider`): unlocks as `'returning'` once loaded.
final notificationsPrimerTriggerProvider = Provider.autoDispose<String?>((ref) {
  final firstRun = ref.watch(heardFromFirstRunProvider);
  final milestones = ref.watch(onboardingMilestonesProvider);
  if (!firstRun) {
    if (!ref.watch(firstRunKnownProvider) || !milestones.loaded) return null;
    return milestones.notifyTrigger ?? 'returning';
  }
  if (!ref.watch(firstValueReachedProvider)) return null;
  if (milestones.notifyTrigger != null) return milestones.notifyTrigger;
  if (milestones.completedReplies >= 2) return 'after_reply_2';
  return null;
});

/// Returns the trigger (`session_2` or `session_3`) when the earned Passkey suggestion may show,
/// or `null` when it must stay deferred (docs/ONBOARDING-UX-PLAN.md D10).
///
/// - Never during a brand-new account's first-run session (`heardFromFirstRunProvider == true`).
/// - Email / password accounts: `sessionCount >= 2 && completedReplies >= 3` → `'session_2'`.
/// - OAuth (Google / Apple) accounts: `sessionCount >= 3 && completedReplies >= 5` → `'session_3'`.
final passkeyPromptTriggerProvider = Provider.autoDispose<String?>((ref) {
  if (!ref.watch(signInFinishedProvider)) return null;
  if (ref.watch(heardFromFirstRunProvider)) return null;
  final milestones = ref.watch(onboardingMilestonesProvider);
  if (!milestones.loaded) return null;
  String? provider;
  try {
    provider = ref.read(backendProvider).signInProvider;
  } catch (_) {
    provider = null;
  }
  final isOAuth = provider == 'google' || provider == 'apple';
  if (isOAuth) {
    if (milestones.sessionCount >= 3 && milestones.completedReplies >= 5) {
      return 'session_3';
    }
    return null;
  }
  if (milestones.sessionCount >= 2 && milestones.completedReplies >= 3) {
    return 'session_2';
  }
  return null;
});

/// Handles `?plan=plus|pro|max` handoffs from `casama.ai/pricing` once sign-in and consent are clear.
class PricingHandoff {
  PricingHandoff(this._ref);

  final Ref _ref;

  /// Opens the paywall on a tier clicked on `casama.ai/pricing` (`?plan=plus|pro|max`), once.
  Future<bool> openPendingPricingPlan() async {
    final tier = Attribution.takePendingPlan();
    if (tier == null) return false;
    final ctx = _ref.read(routerProvider).routerDelegate.navigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return false;
    final billing = _ref.read(billingProvider).value;
    if (billing != null && (!billing.enabled || billing.planCode != 'free')) {
      return false;
    }
    final org = _ref.read(currentOrgProvider);
    if (org != null && org.role == OrgRole.member) return false;
    await openPaywall(ctx, source: 'pricing_link', tier: tier);
    return true;
  }
}

final pricingHandoffProvider = Provider<PricingHandoff>((ref) => PricingHandoff(ref));
