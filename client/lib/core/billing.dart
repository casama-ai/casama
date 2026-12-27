import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;
import 'package:casama_sdk/casama_sdk.dart';

import 'providers.dart';
import 'ads_attribution.dart';
import 'selfhost_api.dart' show isCasamaCloud;
import 'distribution.dart';
import 'haptics.dart';
import 'telemetry.dart';
import 'analytics.dart';
import 'review_prompt.dart';
import '../l10n/generated/app_localizations.dart';

/// Where a purchase can happen (D-070).
enum PurchaseChannel { web, appStore, googlePlay, amazon }

/// Store rules (SPEC "Monetization"): digital subscriptions bought in the iOS app use Apple in-app
/// purchase, and a link to web checkout is shown only on the US storefront. Google Play Android
/// builds use Google Play billing; direct APK and Galaxy Store Android builds, web, and desktop
/// use Dodo checkout. The Amazon Appstore build (Fire tablets) buys only through Amazon's own
/// in-app purchasing, never web checkout (Amazon's policy), and sells nothing until its SKUs and
/// key exist (docs/AMAZON-APPSTORE-PLAN.md). Re-check store rules every quarter.
List<PurchaseChannel> purchaseChannels({
  required TargetPlatform platform,
  required bool isWeb,
  String? storefront,
  @visibleForTesting String? distribution,
}) {
  if (isWeb) return const [PurchaseChannel.web];
  // Setapp members pay Setapp: no purchase channel at all (docs/SETAPP-PLAN.md).
  if (platform == TargetPlatform.macOS && isSetappBuild) return const [];
  switch (platform) {
    case TargetPlatform.iOS:
      final us = storefront == 'USA' || storefront == 'US';
      return us ? const [PurchaseChannel.appStore, PurchaseChannel.web] : const [PurchaseChannel.appStore];
    // No web checkout link on Google Play Android, not even in the US: that needs Google's external
    // content links program (its fee, reporting and API), which we decided against on 2026-11-14.
    // Non-Play Android distributions (`apk`, `galaxy`, `foss`) use Dodo web checkout directly.
    case TargetPlatform.android:
      final dist = androidDistribution(distribution ?? kDistribution);
      if (dist == 'amazon') return const [PurchaseChannel.amazon];
      if (androidUsesWebBilling(dist)) return const [PurchaseChannel.web];
      return const [PurchaseChannel.googlePlay];
    // The Mac App Store build buys through StoreKit, with the same storefront rule as iOS.
    case TargetPlatform.macOS when isMacAppStoreBuild:
      final us = storefront == 'USA' || storefront == 'US';
      return us ? const [PurchaseChannel.appStore, PurchaseChannel.web] : const [PurchaseChannel.appStore];
    default:
      return const [PurchaseChannel.web];
  }
}

/// Gift codes for free plans (docs/COMP-PLANS-PLAN.md) unlock a paid plan, which App Store
/// guideline 3.1.1 and Google Play's payments policy don't allow inside a store app (not even with
/// the US storefront's web links). Only the web app, direct-download desktop builds, and non-Play
/// Android builds that use web checkout take them; Play and App Store apps never show a code field
/// or mention codes. A plan granted by email works everywhere, since nothing is unlocked in the app.
bool giftCodesAllowed({
  required TargetPlatform platform,
  required bool isWeb,
  @visibleForTesting String? distribution,
}) {
  if (isWeb) return true;
  return switch (platform) {
    TargetPlatform.macOS => !isMacAppStoreBuild && !isSetappBuild,
    TargetPlatform.android => androidUsesWebBilling(distribution ?? kDistribution),
    TargetPlatform.windows || TargetPlatform.linux => true,
    _ => false,
  };
}

/// RevenueCat's public SDK keys (D-297). They are meant to ship inside the apps; a build can point
/// at another RevenueCat project with these defines.
const kRevenueCatAppleKey = String.fromEnvironment('CASAMA_REVENUECAT_APPLE_KEY', defaultValue: 'appl_latZWsuTtiUgUXjNfDEIIXcRpwm');
const kRevenueCatGoogleKey = String.fromEnvironment('CASAMA_REVENUECAT_GOOGLE_KEY', defaultValue: 'goog_wnpnuPIbuxupCqOPgzEAQhWbUBa');

/// RevenueCat's Amazon Appstore SDK key. Empty until the Amazon IAP items and the RevenueCat Amazon
/// app exist (docs/AMAZON-APPSTORE-PLAN.md §5): the Amazon build then starts no store and sells
/// nothing, so the paywall shows no plans to buy. Pass `--dart-define=CASAMA_REVENUECAT_AMAZON_KEY=amzn_…`
/// once the server also accepts the `amazon` source.
const kRevenueCatAmazonKey = String.fromEnvironment('CASAMA_REVENUECAT_AMAZON_KEY');

/// Where a store purchase stands.
enum PurchaseStatus { pending, purchased, restored, error, canceled }

/// A product as the store shows it (localized price).
class StoreProduct {
  const StoreProduct({required this.id, required this.price, this.amount, this.currencyCode, this.raw});

  /// The id the server knows: App Store product id, or Google `product:basePlan`.
  final String id;
  final String price;

  /// The price as a number, in [currencyCode]; null when the store didn't give one.
  final double? amount;
  final String? currencyCode;
  final Object? raw;
}

/// A purchase or restored purchase the server must verify before it counts.
class StorePurchase {
  const StorePurchase({
    required this.source,
    required this.productId,
    this.transactionId,
    this.purchaseToken,
    this.restored = false,
    this.status = PurchaseStatus.purchased,
    this.error,
    this.raw,
    this.orgId,
  });
  final String source; // app_store | google_play | amazon (the server doesn't accept amazon yet)
  final String productId;
  final String? transactionId;
  final String? purchaseToken;
  final bool restored;
  final PurchaseStatus status;
  final Object? error;
  final Object? raw;

  /// The workspace the purchase was made for (the RevenueCat customer at the time). A Casama Cloud
  /// models purchase on a self-hosted server carries the Cloud workspace's id, so the verifier for
  /// the workspace open in the app leaves it to the Cloud models flow (SELFHOST-CLOUD-MODELS-PLAN
  /// §7.4). Null from stores that don't say.
  final String? orgId;
}

/// Extracts a safe, PII-free error code from a store/RevenueCat exception for analytics.
String? storeErrorCode(Object? error) {
  if (error == null) return null;
  String raw;
  if (error is PlatformException) {
    final rcCode = rc.PurchasesErrorHelper.getErrorCode(error);
    raw = rcCode != rc.PurchasesErrorCode.unknownError ? rcCode.name : error.code;
  } else {
    raw = error.runtimeType.toString();
  }
  final clean = raw.replaceAll(RegExp(r'[^a-zA-Z0-9_.-]'), '');
  if (clean.isEmpty) return null;
  return clean.length > 64 ? clean.substring(0, 64) : clean;
}

/// A store that can stop being a named customer: after a Casama Cloud models purchase or restore
/// for a Cloud workspace, RevenueCat logs out to an anonymous customer, so nothing later is
/// attributed to that workspace by accident (SELFHOST-CLOUD-MODELS-PLAN §7.4).
abstract interface class StoreCustomerRelease {
  Future<void> release();
}

/// App Store and Google Play through RevenueCat (D-297); a fake in tests.
abstract class StorePurchases {
  /// app_store, google_play, or null where there is no store (web, desktop).
  String? get source;
  Future<String?> storefront();
  Future<List<StoreProduct>> products(Set<String> ids);

  /// Free-trial days the store has confirmed this person gets on each of [ids] (product id to
  /// days). A product with no trial, an unknown or ineligible answer is left out, so the paywall
  /// never promises a trial it can't confirm (App Store 3.1.2).
  Future<Map<String, int>> freeTrialDays(Set<String> ids);

  /// [consumable] is for credit packs, which can be bought again and again (D-244).
  Future<void> buy(StoreProduct product, {required String orgId, bool consumable = false});
  Future<void> restore({required String orgId});
  Stream<StorePurchase> get purchases;
  Future<void> complete(StorePurchase purchase);

  /// Fires when the store learns something new about what this customer owns while the app is
  /// open: a renewal, an Ask to Buy or pending purchase approved later, an offer code redeemed in
  /// the store. The server stays the authority; this only says it's worth asking it again.
  Stream<void> get changes;

  /// Starts watching for [changes] (sets the store up if it isn't yet). Never prompts the person
  /// and never restores purchases: Restore Purchases stays a button they press.
  Future<void> watchChanges();
}

class NoStore implements StorePurchases {
  const NoStore();
  @override
  String? get source => null;
  @override
  Future<String?> storefront() async => null;
  @override
  Future<List<StoreProduct>> products(Set<String> ids) async => const [];
  @override
  Future<Map<String, int>> freeTrialDays(Set<String> ids) async => const {};
  @override
  Future<void> buy(StoreProduct product, {required String orgId, bool consumable = false}) async {}
  @override
  Future<void> restore({required String orgId}) async {}
  @override
  Stream<StorePurchase> get purchases => const Stream.empty();
  @override
  Future<void> complete(StorePurchase purchase) async {}
  @override
  Stream<void> get changes => const Stream.empty();
  @override
  Future<void> watchChanges() async {}
}

/// The App Store (iOS and the Mac App Store build) and Google Play through RevenueCat (D-297).
/// The workspace is the RevenueCat customer (its id is the app user id), so a purchase belongs to
/// the workspace it was made in and the server finds it there. RevenueCat finishes transactions
/// and consumes credit packs; the server reads what was bought from RevenueCat.
class RevenueCatStore implements StorePurchases, StoreCustomerRelease {
  RevenueCatStore(this.source, this._apiKey, this._currentOrg);
  @override
  final String source;
  final String _apiKey;

  /// The workspace open now, so RevenueCat starts out as that customer rather than an anonymous one.
  final String? Function() _currentOrg;
  final _purchases = StreamController<StorePurchase>.broadcast();
  final _changes = StreamController<void>.broadcast();
  Future<void>? _configured;
  String? _user;

  /// What the customer owned at the last update, so an update that changes nothing (RevenueCat
  /// sends one on every launch and refresh) doesn't count. Null until the first one.
  String? _owned;

  bool get _android => source == 'google_play';

  /// Sets RevenueCat up once, then switches it to [orgId] when given.
  Future<void> _ready([String? orgId]) async {
    _configured ??= () async {
      _user = orgId ?? _currentOrg();
      final config = source == 'amazon' ? rc.AmazonConfiguration(_apiKey) : rc.PurchasesConfiguration(_apiKey);
      await rc.Purchases.configure(config..appUserID = _user);
      rc.Purchases.addCustomerInfoUpdateListener(_onCustomerInfo);
    }();
    await _configured;
    if (orgId != null && orgId != _user) {
      await rc.Purchases.logIn(orgId);
      _user = orgId;
    }
  }

  @override
  Future<String?> storefront() async {
    try {
      await _ready();
      return (await rc.Purchases.storefront)?.countryCode;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<StoreProduct>> products(Set<String> ids) async {
    try {
      await _ready();
      // Google asks for subscriptions and one-time products separately; Apple answers both at once.
      final found = <rc.StoreProduct>[
        ...await rc.Purchases.getProducts(ids.toList()),
        if (_android) ...await rc.Purchases.getProducts(ids.toList(), productCategory: rc.ProductCategory.nonSubscription),
      ];
      final out = <String, StoreProduct>{};
      for (final p in found) {
        if (!ids.contains(p.identifier)) continue;
        out[p.identifier] = StoreProduct(id: p.identifier, price: p.priceString, amount: p.price, currencyCode: p.currencyCode, raw: p);
      }
      return out.values.toList();
    } catch (e) {
      debugPrint('store products unavailable: $e');
      return const [];
    }
  }

  /// A free trial in whole days (7 days, or 1 week), or null for anything else.
  static int? _trialDays(rc.PeriodUnit unit, int count) => switch (unit) {
    rc.PeriodUnit.day => count > 0 ? count : null,
    rc.PeriodUnit.week => count > 0 ? count * 7 : null,
    _ => null,
  };

  /// Apple: the product has a free introductory offer and the person is eligible for it.
  /// Google Play never reports eligibility, so the subscription option the store would start
  /// (its default one, which already accounts for who qualifies) must open with a free phase.
  @override
  Future<Map<String, int>> freeTrialDays(Set<String> ids) async {
    try {
      await _ready();
      final found = (await rc.Purchases.getProducts(ids.toList())).where((p) => ids.contains(p.identifier)).toList();
      final out = <String, int>{};
      if (_android) {
        for (final p in found) {
          final phase = p.defaultOption?.freePhase;
          final period = phase?.billingPeriod;
          final days = period == null ? null : _trialDays(period.unit, period.value);
          if (days != null) out[p.identifier] = days;
        }
        return out;
      }
      final intro = found.where((p) => (p.introductoryPrice?.price ?? 1) == 0).toList();
      if (intro.isEmpty) return out;
      final eligibility = await rc.Purchases.checkTrialOrIntroductoryPriceEligibility([for (final p in intro) p.identifier]);
      for (final p in intro) {
        if (eligibility[p.identifier]?.status != rc.IntroEligibilityStatus.introEligibilityStatusEligible) continue;
        final i = p.introductoryPrice!;
        final days = _trialDays(i.periodUnit, i.periodNumberOfUnits * (i.cycles > 0 ? i.cycles : 1));
        if (days != null) out[p.identifier] = days;
      }
      return out;
    } catch (e) {
      debugPrint('store trials unavailable: $e');
      return const {};
    }
  }

  @override
  Future<void> buy(StoreProduct product, {required String orgId, bool consumable = false}) async {
    // Who pressed Buy, for ads attribution (docs/ADS-ATTRIBUTION-PLAN.md §6.4). Never waits.
    unawaited(AdsAttribution.checkoutIntent(orgId: orgId, productId: product.id));
    try {
      await _ready(orgId);
      // Google Play: a subscriber choosing another plan (or the other period) replaces the
      // subscription they have instead of starting a second one (D-248). Apple does this by itself,
      // because every plan is in one subscription group. Credit packs never replace anything.
      rc.StoreProductChangeInfo? change;
      if (_android && !consumable && !product.id.contains('1time')) {
        final old = playSubscriptionToReplace(await rc.Purchases.getCustomerInfo(), product.id);
        if (old != null) change = rc.StoreProductChangeInfo(old, replacementMode: rc.StoreReplacementMode.withTimeProration);
      }
      final r = await rc.Purchases.purchase(
        rc.PurchaseParams.storeProduct(product.raw! as rc.StoreProduct, productChangeInfo: change),
      );
      _purchases.add(StorePurchase(
        source: source,
        productId: product.id,
        transactionId: r.storeTransaction.transactionIdentifier,
        orgId: orgId,
      ));
    } on PlatformException catch (e) {
      final code = rc.PurchasesErrorHelper.getErrorCode(e);
      _purchases.add(StorePurchase(
        source: source,
        productId: product.id,
        status: switch (code) {
          rc.PurchasesErrorCode.purchaseCancelledError => PurchaseStatus.canceled,
          rc.PurchasesErrorCode.paymentPendingError => PurchaseStatus.pending,
          _ => PurchaseStatus.error,
        },
        error: e,
        orgId: orgId,
      ));
    }
  }

  /// Restores into [orgId]: each active subscription is checked with the server, which finds it
  /// under the workspace it was bought for (a purchase never moves to another workspace).
  @override
  Future<void> restore({required String orgId}) async {
    await _ready(orgId);
    final info = await rc.Purchases.restorePurchases();
    for (final id in info.activeSubscriptions) {
      _purchases.add(StorePurchase(source: source, productId: id, restored: true, status: PurchaseStatus.restored, orgId: orgId));
    }
  }

  /// Logs RevenueCat out to an anonymous customer (it refuses when already anonymous).
  @override
  Future<void> release() async {
    if (_configured == null) return;
    await _configured;
    try {
      if (!await rc.Purchases.isAnonymous) await rc.Purchases.logOut();
    } catch (e) {
      debugPrint('store log out failed: $e');
    }
    _user = null;
  }

  @override
  Stream<StorePurchase> get purchases => _purchases.stream;

  /// RevenueCat finishes transactions itself.
  @override
  Future<void> complete(StorePurchase purchase) async {}

  /// RevenueCat's reserved source attributes (`$mediaSource`, `$campaign`, `$adGroup`, `$ad`) on
  /// [orgId]'s customer, from the server's frozen acquisition (docs/ADS-ATTRIBUTION-PLAN.md §6.8).
  /// Set once per workspace: they can't be changed later. Never `$fbAnonId`.
  Future<void> setSourceFields(String orgId, Map<String, String> fields) async {
    await _ready(orgId);
    if (fields[r'$mediaSource'] case final v?) await rc.Purchases.setMediaSource(v);
    if (fields[r'$campaign'] case final v?) await rc.Purchases.setCampaign(v);
    if (fields[r'$adGroup'] case final v?) await rc.Purchases.setAdGroup(v);
    if (fields[r'$ad'] case final v?) await rc.Purchases.setAd(v);
  }

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<void> watchChanges() async {
    try {
      await _ready();
    } catch (e) {
      debugPrint('store updates unavailable: $e');
    }
  }

  void _onCustomerInfo(rc.CustomerInfo info) {
    final owned = ownedSignature(
      entitlements: info.entitlements.active.keys,
      subscriptions: info.activeSubscriptions,
      purchases: [for (final t in info.nonSubscriptionTransactions) t.transactionIdentifier],
      latestExpiration: info.latestExpirationDate,
    );
    final before = _owned;
    _owned = owned;
    // The first update is where things stand when the app starts, which the server already knows.
    if (before != null && before != owned) _changes.add(null);
  }
}

/// What a store customer owns, as one string to compare: active entitlements and subscriptions,
/// one-time purchases, and the latest expiry (so a renewal counts too).
@visibleForTesting
String ownedSignature({
  required Iterable<String> entitlements,
  required Iterable<String> subscriptions,
  required Iterable<String> purchases,
  String? latestExpiration,
}) =>
    [
      (entitlements.toList()..sort()).join(','),
      (subscriptions.toList()..sort()).join(','),
      (purchases.toList()..sort()).join(','),
      latestExpiration ?? '',
    ].join('|');

StorePurchases defaultStore(
  String? Function() currentOrg, {
  @visibleForTesting TargetPlatform? platform,
  @visibleForTesting bool? isWeb,
  @visibleForTesting String? distribution,
  @visibleForTesting String? amazonKey,
}) {
  if (isWeb ?? kIsWeb) return const NoStore();
  final target = platform ?? defaultTargetPlatform;
  final dist = distribution ?? kDistribution;
  return switch (target) {
    TargetPlatform.iOS => RevenueCatStore('app_store', kRevenueCatAppleKey, currentOrg),
    TargetPlatform.android when androidDistribution(dist) == 'play' =>
      RevenueCatStore('google_play', kRevenueCatGoogleKey, currentOrg),
    // Amazon: no store at all until its key exists, so RevenueCat never starts on a Fire tablet.
    TargetPlatform.android when androidDistribution(dist) == 'amazon' && (amazonKey ?? kRevenueCatAmazonKey).isNotEmpty =>
      RevenueCatStore('amazon', amazonKey ?? kRevenueCatAmazonKey, currentOrg),
    TargetPlatform.macOS when dist == 'appstore' =>
      RevenueCatStore('app_store', kRevenueCatAppleKey, currentOrg),
    _ => const NoStore(),
  };
}

/// The RevenueCat customer starts as the workspace open in the app only where the app's server
/// sells plans (Casama Cloud, or any server whose billing is on). On a self-hosted server it starts
/// anonymous: a self-hosted workspace id must never reach RevenueCat, since Cloud's webhook would
/// get purchases for a workspace it doesn't know (SELFHOST-CLOUD-MODELS-PLAN §7.4).
final storeProvider = Provider<StorePurchases>((ref) => defaultStore(() => storeCustomerFor(ref)));

/// The workspace id RevenueCat may use as its customer now, or null for anonymous.
@visibleForTesting
String? storeCustomerFor(Ref ref) {
  final org = ref.read(currentOrgProvider);
  if (org == null) return null;
  if (isCasamaCloud(ref.read(backendProvider).apiUrl)) return org.id;
  // Another server that sells plans (a dev stack) says so in its billing. Read while billing is
  // itself loading (the verifier starts from inside it), it isn't known yet: anonymous until a
  // purchase logs in as the workspace it is for.
  try {
    return ref.read(billingProvider).value?.enabled == true ? org.id : null;
  } catch (_) {
    return null;
  }
}

/// The current workspace's billing; `enabled` is false on self-hosted servers.
///
/// Safety net after a purchase (2026-11-22): for [PurchaseVerifier.trustVerifiedFor] after the
/// server verified a purchase, a reload that fails or still says Free shows the plan the server's
/// verify answer gave instead, so a bought plan never looks missing until Restore Purchases.
final billingProvider = FutureProvider<BillingSummary?>((ref) async {
  final org = ref.watch(currentOrgProvider);
  if (org == null) return null;
  final verified = ref.read(purchaseVerifierProvider).recentlyVerified(org.id);
  try {
    final fetched = await ref.watch(backendProvider).billing(org.id);
    return preferVerifiedBilling(fetched, verified);
  } catch (_) {
    if (verified != null) return verified;
    rethrow;
  }
});

/// The billing to show: [fetched], unless it says Free while a purchase the server just verified
/// says otherwise (a reload that raced the purchase).
@visibleForTesting
BillingSummary preferVerifiedBilling(BillingSummary fetched, BillingSummary? verified) =>
    verified != null && fetched.planCode == 'free' && verified.planCode != 'free' ? verified : fetched;

/// The Google Play subscription a Play purchase of [newProductId] should replace, as its Play
/// subscription id (`casama_plus`, no base plan), or null when there is none.
///
/// RevenueCat's customer is the workspace, so its active subscriptions include ones bought on the
/// App Store or the web. Only a Play subscription can be replaced through Play: handing Play an App
/// Store product id makes every purchase fail. Changing only the period of the same Play
/// subscription (`casama_plus:monthly` to `casama_plus:yearly`) still replaces it.
@visibleForTesting
String? playSubscriptionToReplace(rc.CustomerInfo info, String newProductId) {
  for (final MapEntry(key: id, value: sub) in info.subscriptionsByProductIdentifier.entries) {
    if (!sub.isActive || sub.store != rc.Store.playStore) continue;
    final plan = sub.productPlanIdentifier;
    final full = id.contains(':') || plan == null ? id : '$id:$plan';
    if (full == newProductId) continue;
    return full.split(':').first;
  }
  return null;
}

/// Reads the month's spend, plan, credits and computer hours again, for a screen that shows them
/// as it opens. They load once a session otherwise: the customer's build 108 Mac showed the
/// computer hours of the day before (13.1 h, down from 13.4), and Windows showed $18.99 in
/// Settings beside $19.41 on Usage.
void refreshSpend(WidgetRef ref) {
  ref.invalidate(billingProvider);
  ref.invalidate(usageMonthProvider);
  ref.invalidate(billingUsageProvider);
}

/// This month's billed usage and the latest credit changes for the current workspace.
final billingUsageProvider = FutureProvider<BillingUsage?>((ref) async {
  final org = ref.watch(currentOrgProvider);
  return org == null ? null : ref.watch(backendProvider).billingUsage(org.id);
});

/// Verifies store purchases with the server as they arrive (purchases and Restore Purchases).
class PurchaseVerifier {
  PurchaseVerifier(this.ref);
  final Ref ref;
  StreamSubscription<StorePurchase>? _sub;
  StreamSubscription<void>? _changesSub;
  Timer? _recheck;
  final _afterPurchase = <Timer>[];
  ({String orgId, BillingSummary summary, DateTime at})? _verified;

  /// How long a verified purchase's billing is trusted over a reload that says Free.
  static const trustVerifiedFor = Duration(minutes: 2);

  /// Extra billing reloads after a purchase, in case the first one raced it.
  static const reloadsAfterPurchase = [Duration(seconds: 3), Duration(seconds: 10), Duration(seconds: 30)];

  /// The billing the server answered a purchase or restore with in [orgId], while still trusted.
  BillingSummary? recentlyVerified(String orgId, {DateTime? now}) {
    final v = _verified;
    if (v == null || v.orgId != orgId) return null;
    return (now ?? DateTime.now()).difference(v.at) < trustVerifiedFor ? v.summary : null;
  }
  final _outcomes = StreamController<PurchaseOutcome>.broadcast();

  /// What happened to each purchase, for the screen that started it to say so (D-248).
  Stream<PurchaseOutcome> get outcomes => _outcomes.stream;

  void _tell(PurchaseOutcome o) {
    if (!_outcomes.isClosed) _outcomes.add(o);
  }

  /// Purchase analytics carry what was bought (D-248).
  static String _kind(StorePurchase p) => p.productId.contains('credits') ? 'credit_pack' : 'subscription';

  /// How long after a store update to ask the server once more, in case RevenueCat's webhook
  /// reached the server after the app heard about the change.
  static const recheckAfter = Duration(seconds: 10);

  void start() {
    final store = ref.read(storeProvider);
    _sub ??= store.purchases.listen(_verify);
    _changesSub ??= store.changes.listen((_) => _storeChanged());
    // Watch only once a workspace is open, so the store never starts as an anonymous customer.
    ref.listen(currentOrgProvider, (_, org) {
      if (org != null) unawaited(store.watchChanges());
    }, fireImmediately: true);
  }

  /// Something changed in the store (a renewal, an approved purchase): read billing again from
  /// the server now and once more a little later. Nothing is restored and nothing is shown.
  void _storeChanged() {
    ref.invalidate(billingProvider);
    _recheck?.cancel();
    _recheck = Timer(recheckAfter, () => ref.invalidate(billingProvider));
  }

  Future<void> _verify(StorePurchase p) async {
    final org = ref.read(currentOrgProvider);
    if (org == null) return;
    // Bought for another workspace (a Casama Cloud workspace paying for Cloud models on a
    // self-hosted server): the Cloud models flow verifies it with Cloud (§7.4).
    if (p.orgId != null && p.orgId != org.id) return;

    if (p.status == PurchaseStatus.canceled) {
      // Finished so a cancelled transaction never stays in the store's queue.
      await ref.read(storeProvider).complete(p).catchError((_) {});
      await Analytics.capture('purchase_completed', properties: {
        'outcome': 'cancelled',
        'store': p.source,
        'product_id': p.productId,
        'kind': _kind(p),
      });
      return;
    }

    if (p.status == PurchaseStatus.error) {
      await ref.read(storeProvider).complete(p).catchError((_) {});
      final code = storeErrorCode(p.error);
      final notAllowed = code == 'purchaseNotAllowedError';
      _tell(notAllowed ? PurchaseOutcome.notAllowed : PurchaseOutcome.failed);
      await Analytics.capture('purchase_completed', properties: {
        'outcome': 'failed',
        'reason': notAllowed ? 'purchase_not_allowed' : 'store_error',
        'error_code': ?code,
        'fallback_shown': notAllowed,
        'store': p.source,
        'product_id': p.productId,
        'kind': _kind(p),
      });
      return;
    }

    if (p.status == PurchaseStatus.pending) {
      _tell(PurchaseOutcome.pending);
      await Analytics.capture('purchase_completed', properties: {
        'outcome': 'pending',
        'store': p.source,
        'product_id': p.productId,
        'kind': _kind(p),
      });
      return;
    }

    if (p.status != PurchaseStatus.purchased && p.status != PurchaseStatus.restored) {
      return;
    }

    try {
      final summary = await ref.read(backendProvider).verifyPurchase(org.id,
          source: p.source, productId: p.productId, transactionId: p.transactionId, purchaseToken: p.purchaseToken);
      _verified = (orgId: org.id, summary: summary, at: DateTime.now());
      await ref.read(storeProvider).complete(p);
      ref.invalidate(billingProvider);
      for (final t in _afterPurchase) {
        t.cancel();
      }
      _afterPurchase
        ..clear()
        ..addAll([for (final d in reloadsAfterPurchase) Timer(d, () => ref.invalidate(billingProvider))]);
      // A new purchase went through (Restore Purchases replays old ones, quietly).
      if (!p.restored) {
        Haptic.celebrate();
        _tell(PurchaseOutcome.purchased);
        // A good moment for the store's rating prompt (D-305); the store shows it over the celebration.
        unawaited(ref.read(reviewPromptProvider).moment(ReviewMoment.purchase));
        await Analytics.capture('purchase_completed', properties: {
          'outcome': 'purchased',
          'store': p.source,
          'product_id': p.productId,
          'kind': _kind(p),
        });
      } else {
        Haptic.confirm();
        _tell(PurchaseOutcome.restored);
        Analytics.log('restore_purchases', {'outcome': 'restored', 'store': p.source});
      }
    } catch (e, st) {
      // Left uncompleted: the store redelivers it, and Restore Purchases retries.
      debugPrint('purchase verification failed: $e');
      Telemetry.captureException(e, st, context: {
        'source': p.source,
        'product_id': p.productId,
        'restored': p.restored,
      }, warning: true);
      _tell(PurchaseOutcome.verifyFailed);
      await Analytics.capture('purchase_completed', properties: {
        'outcome': 'failed',
        'reason': 'verification_failed',
        'store': p.source,
        'product_id': p.productId,
        'kind': _kind(p),
      });
    }
  }

  void dispose() {
    _sub?.cancel();
    _changesSub?.cancel();
    _recheck?.cancel();
    for (final t in _afterPurchase) {
      t.cancel();
    }
    _outcomes.close();
  }
}

/// What became of a store purchase or restore (D-248, D-702).
enum PurchaseOutcome { purchased, restored, pending, failed, notAllowed, verifyFailed }

/// Each purchase outcome as it happens; screens that sell listen and say what happened.
final purchaseOutcomeProvider = StreamProvider<PurchaseOutcome>(
  (ref) => ref.watch(purchaseVerifierProvider).outcomes,
);

/// The words for a purchase outcome, or null when there's nothing to add (a purchase that went
/// through celebrates on its own).
String? purchaseOutcomeText(AppLocalizations l10n, PurchaseOutcome o) => switch (o) {
  PurchaseOutcome.purchased => null,
  PurchaseOutcome.restored => l10n.purchasesRestored,
  PurchaseOutcome.pending => l10n.purchasePending,
  PurchaseOutcome.failed => l10n.purchaseFailed,
  PurchaseOutcome.notAllowed =>
      'Purchases are restricted on this store account or region. Check your store billing settings, or connect your own model key in Settings → Model keys.',
  PurchaseOutcome.verifyFailed => l10n.purchaseVerifyFailed,
};

final purchaseVerifierProvider = Provider<PurchaseVerifier>((ref) {
  final v = PurchaseVerifier(ref)..start();
  ref.onDispose(v.dispose);
  return v;
});
