import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/display_text.dart';
import '../../../core/haptics.dart';
import '../../../core/widgets.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_tokens.dart';
import '../../../ui/app_card.dart';
import '../../../ui/form_sheet.dart';
import '../admin_nav.dart';
import '../ui/admin_ui.dart';
import '../vendors_tab.dart';
import 'cost_controls.dart';
import 'cost_currency.dart';
import 'cost_tiles.dart';

/// Fixed Costs tab inside Admin → Costs: displays recurring subscriptions and renewals by their
/// actual billing cycle (monthly, yearly, or N-month period), separate from daily consumables.
class FixedCostsView extends ConsumerWidget {
  const FixedCostsView({
    super.key,
    required this.wide,
    required this.across,
    required this.side,
    required this.onRefresh,
  });

  final bool wide;
  final int across;
  final double side;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final money = ref.watch(costMoneyProvider);
    final async = ref.watch(adminVendorsProvider);
    final vendors = async.value;
    final error = async.hasError && !async.isLoading ? async.error : null;

    Widget pad(Widget child) =>
        Padding(padding: EdgeInsets.symmetric(horizontal: side), child: child);

    final items = _fixedVendors(vendors ?? const []);
    final priced = items
        .where((v) => v.renewalUsd != null && v.renewalUsd! > 0)
        .toList();
    final unpricedCount = items.length - priced.length;

    final monthlyTotalUsd = priced.fold<double>(
      0,
      (sum, v) => sum + v.renewalUsd!.toDouble() / _monthsOf(v),
    );
    final yearlyTotalUsd = monthlyTotalUsd * 12;

    final nextRenewal = _soonestRenewal(items);

    return RefreshIndicator(
      onRefresh: hapticRefresh(() async {
        onRefresh();
        await ref
            .read(adminVendorsProvider.future)
            .then<void>((_) {}, onError: (_) {});
      }),
      child: ListView(
        key: const Key('fixedCostsList'),
        padding: EdgeInsets.only(
          top: AppSpace.xs,
          bottom: AppSpace.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          pad(
            wide
                ? AdminSectionHeader(
                    section: AdminSection.costs,
                    summary: l10n.costFixedSummary,
                    onRefresh: onRefresh,
                  )
                : Semantics(
                    header: true,
                    child: Text(
                      l10n.costTabFixed,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: AppSpace.xs),
          pad(
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpace.sm,
              runSpacing: AppSpace.xs,
              children: [
                SizedBox(
                  width: wide ? 260 : double.infinity,
                  child: const CostSectionControl(),
                ),
                SizedBox(
                  width: wide ? 132 : double.infinity,
                  child: const CostCurrencyControl(),
                ),
              ],
            ),
          ),
          pad(
            SizedBox(
              height: AppSpace.sm,
              child: Center(
                child: async.isLoading
                    ? LinearProgressIndicator(
                        key: const Key('fixedCostsLoading'),
                        minHeight: 3,
                        borderRadius: BorderRadius.circular(3),
                      )
                    : null,
              ),
            ),
          ),
          if (error != null && vendors == null)
            pad(
              AppCard(
                key: const Key('fixedCostsError'),
                borderColor: context.colorScheme.error.withValues(alpha: 0.5),
                child: InlineError(error: error, onRetry: onRefresh),
              ),
            )
          else if (vendors == null)
            pad(
              const SkeletonScope(
                child: Column(
                  spacing: AppSpace.sm,
                  children: [
                    SkeletonCard(height: 100),
                    SkeletonCard(height: 180),
                  ],
                ),
              ),
            )
          else ...[
            pad(
              _FixedTiles(
                across: across,
                monthlyTotal: money.format(monthlyTotalUsd, locale),
                yearlyTotal: money.format(yearlyTotalUsd, locale),
                count: items.length,
                unpricedCount: unpricedCount,
                nextRenewal: nextRenewal,
              ),
            ),
            const SizedBox(height: AppSpace.md),
            if (items.isEmpty)
              pad(
                AppCard(
                  key: const Key('fixedCostsEmpty'),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: AppSpace.lg),
                    child: Column(
                      children: [
                        Icon(
                          LucideIcons.receipt,
                          size: 28,
                          color: context.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.7),
                        ),
                        const SizedBox(height: AppSpace.xs),
                        Text(
                          l10n.costFixedEmpty,
                          textAlign: TextAlign.center,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              pad(
                _FixedTable(
                  items: items,
                  wide: wide,
                  money: money,
                ),
              ),
            const SizedBox(height: AppSpace.md),
            pad(FormNote(l10n.costFixedNote, icon: LucideIcons.receipt)),
            if (money.isPhp)
              pad(
                const Padding(
                  padding: EdgeInsets.only(top: AppSpace.xs),
                  child: CostFxRateNote(),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

int _monthsOf(AdminVendor v) => (v.renewalMonths ?? 1).clamp(1, 120);

List<AdminVendor> _fixedVendors(List<AdminVendor> all) {
  final out = all
      .where(
        (v) =>
            v.enabled &&
            ((v.renewalUsd != null && v.renewalUsd! > 0) ||
                v.kind.value == 'renewal'),
      )
      .toList();
  out.sort((a, b) {
    final aPrice = a.renewalUsd;
    final bPrice = b.renewalUsd;
    if (aPrice == null && bPrice == null) return a.label.compareTo(b.label);
    if (aPrice == null) return 1;
    if (bPrice == null) return -1;
    final aAnnual = aPrice.toDouble() * 12 / _monthsOf(a);
    final bAnnual = bPrice.toDouble() * 12 / _monthsOf(b);
    final cmp = bAnnual.compareTo(aAnnual);
    return cmp != 0 ? cmp : a.label.compareTo(b.label);
  });
  return out;
}

({AdminVendor vendor, DateTime date})? _soonestRenewal(
  List<AdminVendor> items,
) {
  final now = DateTime.now().toUtc();
  ({AdminVendor vendor, DateTime date})? best;
  for (final v in items) {
    final d = v.expiresAt?.toUtc();
    if (d == null) continue;
    if (d.isBefore(now.subtract(const Duration(days: 1)))) continue;
    if (best == null || d.isBefore(best.date)) {
      best = (vendor: v, date: d);
    }
  }
  return best;
}

String _cycleLabel(AppLocalizations l10n, int months) => switch (months) {
  1 => l10n.costFixedCycleMonthly,
  3 => l10n.costFixedCycleQuarterly,
  12 => l10n.costFixedCycleYearly,
  _ => l10n.costFixedCycleMonths(months),
};

String _amountWithPeriod(
  AppLocalizations l10n,
  String formatted,
  int months,
) => switch (months) {
  1 => l10n.costFixedPerMonth(formatted),
  12 => l10n.costFixedPerYear(formatted),
  _ => l10n.costFixedPerPeriod(formatted, months),
};

class _FixedTiles extends StatelessWidget {
  const _FixedTiles({
    required this.across,
    required this.monthlyTotal,
    required this.yearlyTotal,
    required this.count,
    required this.unpricedCount,
    required this.nextRenewal,
  });

  final int across;
  final String monthlyTotal;
  final String yearlyTotal;
  final int count;
  final int unpricedCount;
  final ({AdminVendor vendor, DateTime date})? nextRenewal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final tiles = [
      CostTile(
        key: const Key('fixedTile-monthly'),
        label: l10n.costFixedMonthlyTotal,
        value: monthlyTotal,
        headline: true,
      ),
      CostTile(
        key: const Key('fixedTile-yearly'),
        label: l10n.costFixedYearlyTotal,
        value: yearlyTotal,
      ),
      CostTile(
        key: const Key('fixedTile-count'),
        label: l10n.costFixedSubscriptions,
        value: '$count',
        caption: unpricedCount > 0
            ? l10n.costFixedUnpricedCount(unpricedCount)
            : null,
      ),
      CostTile(
        key: const Key('fixedTile-next'),
        label: l10n.costFixedNextRenewal,
        value: nextRenewal == null
            ? kMissingValue
            : DateFormat.MMMd(locale).format(nextRenewal!.date),
        caption: nextRenewal?.vendor.label,
      ),
    ];
    return Column(
      spacing: AppSpace.sm,
      children: [
        for (var r = 0; r < tiles.length; r += across)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpace.sm,
              children: [
                for (var c = r; c < r + across; c++) Expanded(child: tiles[c]),
              ],
            ),
          ),
      ],
    );
  }
}

class _FixedTable extends StatelessWidget {
  const _FixedTable({
    required this.items,
    required this.wide,
    required this.money,
  });

  final List<AdminVendor> items;
  final bool wide;
  final CostMoney money;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = l10n.localeName;
    final text = context.textTheme;
    final scheme = context.colorScheme;
    final muted = scheme.onSurfaceVariant;
    final headerStyle = text.labelMedium?.copyWith(
      color: muted,
      fontWeight: FontWeight.w600,
    );

    return AppCard(
      key: const Key('fixedCostsTable'),
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (wide) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpace.md,
                vertical: AppSpace.xs + 2,
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(l10n.costFixedColService, style: headerStyle),
                  ),
                  SizedBox(
                    width: 130,
                    child: Text(l10n.costFixedColPeriod, style: headerStyle),
                  ),
                  SizedBox(
                    width: 140,
                    child: Text(l10n.costFixedColRenews, style: headerStyle),
                  ),
                  SizedBox(
                    width: 170,
                    child: Text(
                      l10n.costFixedColAmount,
                      textAlign: TextAlign.end,
                      style: headerStyle,
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
            Divider(height: 1, thickness: 1, color: context.appColors.hairline),
          ],
          for (final (i, v) in items.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                indent: AppSpace.md,
                endIndent: AppSpace.md,
                color: context.appColors.hairline.withValues(alpha: 0.6),
              ),
            _FixedRow(vendor: v, wide: wide, money: money, locale: locale),
          ],
        ],
      ),
    );
  }
}

class _FixedRow extends StatelessWidget {
  const _FixedRow({
    required this.vendor,
    required this.wide,
    required this.money,
    required this.locale,
  });

  final AdminVendor vendor;
  final bool wide;
  final CostMoney money;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = context.textTheme;
    final scheme = context.colorScheme;
    final muted = scheme.onSurfaceVariant;
    final months = _monthsOf(vendor);
    final cycle = _cycleLabel(l10n, months);
    final price = vendor.renewalUsd;
    final hasPrice = price != null && price > 0;
    final amountText = hasPrice
        ? _amountWithPeriod(l10n, money.format(price, locale), months)
        : l10n.costFixedNoPrice;
    final monthlyEq = hasPrice && months != 1
        ? l10n.costFixedPerMonth(money.format(price / months, locale))
        : null;
    final expires = vendor.expiresAt?.toUtc();
    final renewsText = expires == null
        ? kMissingValue
        : DateFormat.yMMMd(locale).format(expires);
    final url = vendor.billingUrl;

    Future<void> openBilling() async {
      if (!url.isUsable) return;
      final uri = Uri.tryParse(url!);
      if (uri != null && uri.scheme == 'https') {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }

    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        cycle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: text.labelSmall?.copyWith(
          color: muted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    if (wide) {
      return Padding(
        key: Key('fixedRow-${vendor.vendor}'),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.md,
          vertical: 12,
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                vendor.label.isUsable ? vendor.label : vendor.vendor,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            SizedBox(
              width: 130,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: pill,
              ),
            ),
            SizedBox(
              width: 140,
              child: Text(
                renewsText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium?.copyWith(
                  color: muted,
                  fontFeatures: AppText.tabular,
                ),
              ),
            ),
            SizedBox(
              width: 170,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    amountText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyMedium?.copyWith(
                      fontWeight: hasPrice ? FontWeight.w700 : FontWeight.w500,
                      color: hasPrice ? null : muted,
                      fontFeatures: AppText.tabular,
                    ),
                  ),
                  if (monthlyEq != null)
                    Text(
                      monthlyEq,
                      maxLines: 1,
                      style: text.labelSmall?.copyWith(
                        color: muted,
                        fontFeatures: AppText.tabular,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              width: 40,
              child: url.isUsable
                  ? IconButton(
                      tooltip: l10n.costOpenBilling,
                      onPressed: openBilling,
                      icon: Icon(
                        LucideIcons.externalLink,
                        size: 16,
                        color: muted,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      );
    }

    return Padding(
      key: Key('fixedRow-${vendor.vendor}'),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpace.md,
        vertical: AppSpace.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  vendor.label.isUsable ? vendor.label : vendor.vendor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: AppSpace.sm),
              Text(
                amountText,
                maxLines: 1,
                style: text.bodyLarge?.copyWith(
                  fontWeight: hasPrice ? FontWeight.w700 : FontWeight.w500,
                  color: hasPrice ? null : muted,
                  fontFeatures: AppText.tabular,
                ),
              ),
            ],
          ),
          Row(
            children: [
              pill,
              const SizedBox(width: AppSpace.xs),
              Expanded(
                child: Text(
                  expires == null
                      ? ''
                      : l10n.costFixedRenewsOn(renewsText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall?.copyWith(color: muted),
                ),
              ),
              if (monthlyEq != null)
                Text(
                  monthlyEq,
                  maxLines: 1,
                  style: text.bodySmall?.copyWith(
                    color: muted,
                    fontFeatures: AppText.tabular,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
