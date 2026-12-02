import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart' show BuildContext, visibleForTesting;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/display_text.dart';
import 'cost_format.dart';

/// Display currency on the Admin → Costs screen. Always stored/billed in USD on the server;
/// switching to PHP converts every displayed figure using the live USD → PHP rate.
enum CostCurrency {
  usd('USD', r'$'),
  php('PHP', '₱');

  const CostCurrency(this.code, this.symbol);
  final String code;
  final String symbol;
}

/// Fallback USD → PHP rate used only if the live fetch fails and no cached rate exists on device.
const double kFallbackPhpPerUsd = 58.5;

/// A USD → PHP exchange rate reading.
class CostExchangeRate {
  const CostExchangeRate({
    required this.phpPerUsd,
    this.date,
    this.live = true,
  });

  final double phpPerUsd;

  /// Reference date reported by the FX source (YYYY-MM-DD), if known.
  final String? date;

  /// True when fetched live from the FX API; false when served from cache or fallback.
  final bool live;
}

/// Tests inject a deterministic rate here instead of hitting the network.
@visibleForTesting
Future<CostExchangeRate> Function()? debugCostRateFetcher;

/// The admin's chosen display currency, remembered on this device. Defaults to USD.
class CostCurrencyNotifier extends Notifier<CostCurrency> {
  static const _key = 'admin.costs.currency';
  bool _picked = false;

  @override
  CostCurrency build() {
    SharedPreferences.getInstance()
        .then((p) {
          if (_picked || p.getString(_key) != CostCurrency.php.name) return;
          state = CostCurrency.php;
        })
        .catchError((_) {});
    return CostCurrency.usd;
  }

  void set(CostCurrency currency) {
    _picked = true;
    if (currency == state) return;
    state = currency;
    SharedPreferences.getInstance()
        .then((p) => p.setString(_key, currency.name))
        .catchError((_) => false);
  }
}

final costCurrencyProvider = NotifierProvider<CostCurrencyNotifier, CostCurrency>(
  CostCurrencyNotifier.new,
);

const _kCachedRateKey = 'admin.costs.php_rate';
const _kCachedRateDateKey = 'admin.costs.php_rate_date';

Future<CostExchangeRate> _fetchPhpRate() async {
  if (debugCostRateFetcher case final fetcher?) {
    return fetcher();
  }
  try {
    final uri = Uri.parse(
      'https://api.frankfurter.dev/v1/latest?base=USD&symbols=PHP',
    );
    final res = await http.get(uri).timeout(const Duration(seconds: 6));
    if (res.statusCode == 200) {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      final rates = body['rates'] as Map<String, dynamic>?;
      final php = (rates?['PHP'] as num?)?.toDouble();
      final date = body['date'] as String?;
      if (php != null && php.isFinite && php > 0) {
        unawaited(
          SharedPreferences.getInstance()
              .then((p) async {
                await p.setDouble(_kCachedRateKey, php);
                if (date != null) await p.setString(_kCachedRateDateKey, date);
              })
              .catchError((_) {}),
        );
        return CostExchangeRate(phpPerUsd: php, date: date, live: true);
      }
    }
  } catch (_) {
    // Fall through to cached or fallback rate.
  }
  try {
    final p = await SharedPreferences.getInstance();
    final cached = p.getDouble(_kCachedRateKey);
    final date = p.getString(_kCachedRateDateKey);
    if (cached != null && cached.isFinite && cached > 0) {
      return CostExchangeRate(phpPerUsd: cached, date: date, live: false);
    }
  } catch (_) {
    // Ignore storage errors.
  }
  return const CostExchangeRate(phpPerUsd: kFallbackPhpPerUsd, live: false);
}

/// Live USD → PHP exchange rate, cached for the session and refreshed on pull-to-refresh.
final costPhpRateProvider = FutureProvider<CostExchangeRate>((ref) async {
  final link = ref.keepAlive();
  final timer = Timer(const Duration(hours: 1), link.close);
  ref.onDispose(timer.cancel);
  return _fetchPhpRate();
});

/// Active currency formatter for the Costs screen.
class CostMoney {
  const CostMoney({
    this.currency = CostCurrency.usd,
    this.phpPerUsd = kFallbackPhpPerUsd,
    this.rateDate,
    this.rateLive = false,
    this.rateLoading = false,
  });

  final CostCurrency currency;
  final double phpPerUsd;
  final String? rateDate;
  final bool rateLive;
  final bool rateLoading;

  bool get isPhp => currency == CostCurrency.php;

  double convert(num usd) =>
      isPhp ? usd.toDouble() * phpPerUsd : usd.toDouble();

  String format(num? usd, String locale) => costCurrencyAmount(
    usd,
    locale,
    currency: currency,
    phpPerUsd: phpPerUsd,
  );

  String formatOrDash(num? usd, String locale) =>
      usd == null || usd == 0 ? kMissingValue : format(usd, locale);
}

/// Watches the chosen currency and (only when PHP is selected) the live USD → PHP rate.
final costMoneyProvider = Provider<CostMoney>((ref) {
  final currency = ref.watch(costCurrencyProvider);
  if (currency == CostCurrency.usd) {
    return const CostMoney();
  }
  final async = ref.watch(costPhpRateProvider);
  final rate = async.value;
  return CostMoney(
    currency: CostCurrency.php,
    phpPerUsd: rate?.phpPerUsd ?? kFallbackPhpPerUsd,
    rateDate: rate?.date,
    rateLive: rate?.live ?? false,
    rateLoading: async.isLoading && rate == null,
  );
});

/// Reads the current [CostMoney] without listening (widgets that call this are rebuilt by
/// ancestors watching [costMoneyProvider]).
CostMoney costMoneyOf(BuildContext context) =>
    ProviderScope.containerOf(context, listen: false).read(costMoneyProvider);
