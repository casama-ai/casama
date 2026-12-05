import 'package:casama_sdk/casama_sdk.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/haptics.dart';
import '../../core/media_cache.dart';
import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../ui/decode_size.dart';

/// The glyph for a kind of creation.
IconData creationIcon(CreationKind kind, {String? label, String? mime, String? title}) {
  final lowerMime = (mime ?? '').toLowerCase();
  final lowerTitle = (title ?? '').toLowerCase();
  if (lowerMime == 'application/zip' ||
      lowerMime == 'application/x-zip-compressed' ||
      lowerMime == 'application/gzip' ||
      lowerMime == 'application/x-tar' ||
      lowerTitle.endsWith('.zip') ||
      lowerTitle.endsWith('.tar.gz') ||
      lowerTitle.endsWith('.tgz')) {
    return LucideIcons.fileArchive;
  }
  return switch (kind) {
    CreationKind.page =>
      (label ?? '').toLowerCase() == 'game'
          ? LucideIcons.gamepad2
          : LucideIcons.globe,
    CreationKind.image => LucideIcons.image,
    CreationKind.video => LucideIcons.film,
    CreationKind.audio => LucideIcons.audioLines,
    CreationKind.document => LucideIcons.fileText,
    CreationKind.file => LucideIcons.file,
  };
}

/// The word on a tile's pill: the bot's own label (Site, Game, Report…) or the kind.
String creationKindLabel(AppLocalizations l10n, Creation c) {
  final label = c.label?.trim();
  if (label != null && label.isNotEmpty) return label;
  return creationKindName(l10n, c.kind);
}

String creationKindName(AppLocalizations l10n, CreationKind kind) =>
    switch (kind) {
      CreationKind.page => l10n.creationKindPage,
      CreationKind.image => l10n.creationKindImage,
      CreationKind.video => l10n.creationKindVideo,
      CreationKind.audio => l10n.creationKindAudio,
      CreationKind.document => l10n.creationKindDocument,
      CreationKind.file => l10n.creationKindFile,
    };

/// The chip that filters to a kind.
String creationFilterName(AppLocalizations l10n, CreationKind kind) =>
    switch (kind) {
      CreationKind.page => l10n.libraryFilterPages,
      CreationKind.image => l10n.libraryFilterImages,
      CreationKind.video => l10n.libraryFilterVideos,
      CreationKind.audio => l10n.libraryFilterAudio,
      CreationKind.document => l10n.libraryFilterDocuments,
      CreationKind.file => l10n.libraryFilterFiles,
    };

/// A creation's picture: its cover from the server when it has one (a picture is its own cover, a
/// video a frame), else a drawn one. A cover that fails to load falls back to the drawn one.
class CreationCover extends ConsumerWidget {
  const CreationCover({super.key, required this.creation, this.big = false});
  final Creation creation;

  /// The detail view's preview: a larger glyph and title.
  final bool big;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final drawn = DrawnCover(creation: creation, big: big);
    if (!creation.hasCover) return drawn;
    final backend = ref.watch(backendProvider);
    // The version in the address, so a changed creation doesn't show a stale cover.
    final url =
        '${backend.creationCoverUrl(creation.id)}?v=${creation.version}';
    return LayoutBuilder(
      builder: (context, box) => Image(
        key: Key('creationCoverImage-${creation.id}'),
        image: coverDecode(
          context,
          cachedNetworkImage(url, headers: backend.authHeaders),
          width: box.maxWidth,
          height: box.maxHeight,
        ),
        fit: BoxFit.cover,
        gaplessPlayback: true,
        frameBuilder: (context, child, frame, sync) =>
            sync || frame != null ? child : drawn,
        errorBuilder: (_, _, _) => drawn,
      ),
    );
  }
}

/// A neutral placeholder for anything without a picture yet (CALM-UI-PLAN §6): `surfaceContainerHigh`
/// with the item type's icon in `onSurfaceVariant` (title shows once under the tile, never twice).
class DrawnCover extends StatelessWidget {
  const DrawnCover({super.key, required this.creation, this.big = false});
  final Creation creation;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DecoratedBox(
      key: Key('drawnCover-${creation.id}'),
      decoration: BoxDecoration(color: scheme.surfaceContainerHigh),
      child: Center(
        child: Icon(
          creationIcon(
            creation.kind,
            label: creation.label,
            mime: creation.mime,
            title: creation.title,
          ),
          size: big ? 48 : 36,
          color: scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// One thing in the Library grid: a 4:3 cover, the title, the bot and when, and a kind pill.
class CreationTile extends StatefulWidget {
  const CreationTile({
    super.key,
    required this.creation,
    required this.onTap,
    this.selected = false,
    this.onPick,
    this.picked = false,
    this.selecting = false,
  });
  final Creation creation;
  final VoidCallback onTap;
  final bool selected;

  /// Select several (Library Phase 4): picks or unpicks this tile. A long-press does it on touch,
  /// and a checkbox shows on hover with a mouse. Null where picking isn't offered.
  final VoidCallback? onPick;
  final bool picked;

  /// Something is picked: every tile shows its checkbox, and a tap picks.
  final bool selecting;

  @override
  State<CreationTile> createState() => _CreationTileState();
}

class _CreationTileState extends State<CreationTile> {
  var _hover = false;

  @override
  Widget build(BuildContext context) {
    final creation = widget.creation;
    final selected = widget.selected || widget.picked;
    final onPick = widget.onPick;
    final showCheck = onPick != null && (widget.selecting || _hover);
    final l10n = context.l10n;
    final scheme = context.colorScheme;
    final c = creation;
    final duration = c.durationS == null
        ? null
        : Duration(milliseconds: (c.durationS! * 1000).round());
    String clock(Duration d) =>
        '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
    return MouseRegion(
      onEnter: onPick == null ? null : (_) => setState(() => _hover = true),
      onExit: onPick == null ? null : (_) => setState(() => _hover = false),
      child: Semantics(
      button: true,
      selected: widget.picked,
      label: '${creationKindLabel(l10n, c)}, ${c.title}',
      child: Material(
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(
            color: selected ? scheme.primary : context.appColors.hairline,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('creation-${c.id}'),
          onTap: widget.selecting && onPick != null ? onPick : widget.onTap,
          onLongPress: onPick == null
              ? null
              : () {
                  Haptic.threshold();
                  onPick();
                },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 4 / 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CreationCover(creation: c),
                    PositionedDirectional(
                      start: 8,
                      top: 8,
                      child: _Pill(
                        icon: creationIcon(
                          c.kind,
                          label: c.label,
                          mime: c.mime,
                          title: c.title,
                        ),
                        text: duration == null
                            ? creationKindLabel(l10n, c)
                            : '${creationKindLabel(l10n, c)} · ${clock(duration)}',
                      ),
                    ),
                    if (c.pinned && !showCheck)
                      const PositionedDirectional(
                        end: 8,
                        top: 8,
                        child: _Pill(icon: LucideIcons.pin),
                      ),
                    if (showCheck)
                      PositionedDirectional(
                        end: 4,
                        top: 4,
                        child: Material(
                          color: Colors.black.withValues(alpha: 0.35),
                          shape: const CircleBorder(),
                          child: Checkbox(
                            key: Key('pickCreation-${c.id}'),
                            value: widget.picked,
                            shape: const CircleBorder(),
                            side: const BorderSide(color: Colors.white, width: 2),
                            onChanged: (_) => onPick(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.sm,
                  AppSpace.xs,
                  AppSpace.sm,
                  AppSpace.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tooltip(
                      message: c.title,
                      child: Text(
                        c.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if ((c.botName ?? '').isNotEmpty) c.botName!,
                        relativeTime(c.createdAt, context),
                      ].join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, this.text});
  final IconData icon;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: text == null ? 6 : 8,
          vertical: 4,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: Colors.white),
            if (text != null) ...[
              const SizedBox(width: 4),
              Text(
                text!,
                style: context.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
