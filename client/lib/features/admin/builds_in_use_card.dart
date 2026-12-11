import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/providers.dart';
import '../../theme/app_tokens.dart';
import '../../ui/app_card.dart';

/// Which builds installs ran in the last 7 days (docs/UPDATE-PROMPTS-PLAN.md §5). Null on a server
/// without the endpoint.
final adminBuildsInUseProvider = FutureProvider<BuildsInUse?>((ref) async {
  try {
    return await ref.watch(backendProvider).adminBuildsInUse();
  } catch (_) {
    return null;
  }
});

/// The highest minimum build each platform can take without stranding anyone (D13): for every
/// store of the platform, the newest build real installs have taken up (at least two installs and
/// a tenth of that store's week), then the lowest of those. TestFlight is left out: testers run
/// builds the stores don't have yet. A store with only a couple of installs counts only when no
/// store has more.
Map<String, int> newestBuildsByPlatform(BuildsInUse? data) {
  int? adopted(BuildsInUsePlatform p, {required int floor}) {
    final need = (p.active7d / 10).ceil().clamp(floor, 1 << 30);
    int? best;
    for (final b in p.builds) {
      if (b.installs >= need && (best == null || b.build > best)) {
        best = b.build;
      }
    }
    return best;
  }

  final byPlatform = <String, List<BuildsInUsePlatform>>{};
  for (final p in data?.platforms ?? const <BuildsInUsePlatform>[]) {
    if (p.distribution == 'testflight' || p.active7d <= 0) continue;
    byPlatform.putIfAbsent(p.platform, () => []).add(p);
  }
  final out = <String, int>{};
  byPlatform.forEach((platform, stores) {
    final big = stores.where((p) => p.active7d >= 3).toList();
    final counted = big.isNotEmpty ? big : stores;
    int? safe;
    for (final p in counted) {
      final b = adopted(p, floor: big.isNotEmpty ? 2 : 1);
      if (b == null) continue;
      if (safe == null || b < safe) safe = b;
    }
    if (safe != null) out[platform] = safe;
  });
  return out;
}

/// Admin → Overview: per platform and install kind, how many installs ran in the last week, the
/// share on the newest build and the share below the minimum.
class BuildsInUseCard extends ConsumerWidget {
  const BuildsInUseCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(adminBuildsInUseProvider).value;
    final rows = [...?data?.platforms.where((p) => p.active7d > 0)]
      ..sort((a, b) => b.active7d.compareTo(a.active7d));
    if (rows.isEmpty) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    String pct(int part, int all) =>
        all == 0 ? '–' : '${(part * 100 / all).round()}%';
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.md),
      child: AppCard(
        key: const Key('buildsInUseCard'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(LucideIcons.layers, size: 18, color: scheme.primary),
                const SizedBox(width: AppSpace.sm),
                // l10n-ok: owner-only admin console, English like the rest of its numbers
                Text(
                  'Builds in use, last 7 days',
                  style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: AppSpace.sm),
            for (final p in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpace.xxs),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        p.distribution == null || p.distribution!.isEmpty
                            ? p.platform
                            : '${p.platform} · ${p.distribution}',
                        style: text.bodyMedium,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '${p.active7d}',
                        style: text.bodyMedium?.copyWith(
                          fontFeatures: AppText.tabular,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        // l10n-ok: admin console
                        '${pct(p.onNewest, p.active7d)} on ${p.newestBuild ?? '–'}',
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        // l10n-ok: admin console
                        p.minBuild == null
                            ? 'no minimum'
                            : '${pct(p.belowMin, p.active7d)} below ${p.minBuild}',
                        style: text.bodySmall?.copyWith(
                          color: p.belowMin > 0
                              ? scheme.error
                              : scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
