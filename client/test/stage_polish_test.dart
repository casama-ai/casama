// Build 134/138 QA (Matthew Williams, 2026-12-04), Track 3: the plain-words pieces of the desktop
// stage. Live View names steps in everyday words (Linux U10), a .zip gets an archive glyph in Made
// Here (Mac Section 5) and a missing snapshot file isn't shown as a raw ENOENT path.
import 'package:casama/features/chat/chat_controller.dart';
import 'package:casama/features/computer/computer_screen.dart'
    show friendlyComputerError;
import 'package:casama/features/library/creation_tile.dart' show creationIcon;
import 'package:casama/features/live/live_activity_tray.dart'
    show describeLiveToolStep;
import 'package:casama/l10n/generated/app_localizations_en.dart';
import 'package:casama_sdk/casama_sdk.dart' show CreationKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  final l10n = AppLocalizationsEn();

  ToolEntry running(String tool, [Map<String, dynamic> args = const {}]) =>
      ToolEntry(
        callId: 't1',
        tool: tool,
        args: args,
        status: ToolStatus.running,
      );

  test('Live View never shows a raw dotted tool name', () {
    for (final tool in [
      'computer.request_takeover',
      'computer.screenshot',
      'shell.run',
      'files.write',
    ]) {
      final words = describeLiveToolStep(l10n, running(tool));
      expect(words, isNot(contains('.')), reason: tool);
      expect(words, isNot(contains('_')), reason: tool);
    }
    expect(
      describeLiveToolStep(l10n, running('computer.request_takeover')),
      l10n.activityWaitingForScreen,
    );
  });

  test('a .zip shows the archive glyph whatever kind the server gave it', () {
    expect(
      creationIcon(CreationKind.file, title: 'site.zip'),
      LucideIcons.fileArchive,
    );
    expect(
      creationIcon(CreationKind.document, mime: 'application/zip'),
      LucideIcons.fileArchive,
    );
    expect(
      creationIcon(CreationKind.file, title: 'notes.txt'),
      LucideIcons.file,
    );
  });

  test(
    'a missing snapshot reads as plain words, other errors pass through',
    () {
      expect(
        friendlyComputerError(
          l10n,
          "ENOENT: no such file or directory, open '/data/snapshots/abc.tar'",
        ),
        l10n.computerErrorSnapshotMissing,
      );
      expect(
        friendlyComputerError(l10n, 'ENOENT: /var/lib/thing'),
        l10n.computerErrorFileMissing,
      );
      expect(
        friendlyComputerError(l10n, 'Out of computer hours'),
        'Out of computer hours',
      );
    },
  );
}
