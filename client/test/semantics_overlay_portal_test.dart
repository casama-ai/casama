// Regression tests for Flutter 3.50's OverlayPortal/Tooltip traversal grafting:
// when two OverlayPortals (including Tooltips) share a SemanticsNode or an OverlayPortal
// contains another OverlayPortal without a Semantics(container: true) boundary, the inner
// portal's traversalParentIdentifier is dropped during SemanticsConfiguration.absorb(),
// leaving its overlay child orphaned and triggering macOS accessibility_bridge.cc(114):
// "Failed to update ui::AXTree, error: <id> will not be in the tree and is not the new root".
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:casama/features/chat/widgets/message_actions.dart';
import 'package:casama/ui/side_strip.dart';

import 'app_test.dart' show harness;
import 'fake_backend.dart';

/// Walks the full semantics tree and asserts that every node with a
/// [SemanticsData.traversalChildIdentifier] has a matching
/// [SemanticsData.traversalParentIdentifier] somewhere in the tree.
void expectNoOrphanTraversalChildren(WidgetTester tester, {required String label}) {
  SemanticsNode? root;
  tester.binding.rootPipelineOwner.visitChildren((owner) {
    root ??= owner.semanticsOwner?.rootSemanticsNode;
  });
  expect(root, isNotNull);

  final parents = <Object>{};
  final children = <(int, Object, int?)>[];

  void walk(SemanticsNode node) {
    final data = node.getSemanticsData();
    if (data.traversalParentIdentifier case final id?) {
      parents.add(id);
    }
    if (data.traversalChildIdentifier case final id?) {
      children.add((node.id, id, node.traversalParent?.id));
    }
    node.visitChildren((child) {
      walk(child);
      return true;
    });
  }

  walk(root!);

  final orphans = [
    for (final (nodeId, id, parentId) in children)
      if (!parents.contains(id) || parentId == null)
        'SemanticsNode#$nodeId ($id, traversalParent=$parentId)',
  ];
  expect(
    orphans,
    isEmpty,
    reason: '[$label] Found orphaned OverlayPortal/Tooltip semantics nodes',
  );
}

void main() {
  testWidgets('MessageActions with inner Tooltip + hover bar tooltips produces no orphan semantics nodes', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        harness(
          FakeBackend(),
          Scaffold(
            body: Center(
              child: MessageActions(
                text: 'Hello world',
                sentAt: DateTime(2026, 12, 2, 9, 30),
                onEdit: () {},
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Tooltip(
                    message: 'Inner tooltip',
                    child: Text('Hello world', key: Key('bubble')),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      // Hover the inner Tooltip inside MessageActions (opens both _bar and inner Tooltip).
      await mouse.moveTo(tester.getCenter(find.byKey(const Key('bubble'))));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after hover bubble with inner tooltip');

      // Hover the Edit IconButton tooltip inside the OverlayPortal hover bar.
      await mouse.moveTo(tester.getCenter(find.byKey(const Key('hoverEdit'))));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after hover hoverEdit');

      // Hover the timestamp Tooltip inside the OverlayPortal hover bar.
      await mouse.moveTo(tester.getCenter(find.byKey(const Key('hoverSentAt'))));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after hover hoverSentAt');

      // Move mouse away so _bar.hide() fires cleanly.
      await mouse.moveTo(Offset.zero);
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after mouse exit');
    } finally {
      handle.dispose();
    }
  });

  testWidgets('StripButtons OverlayPortal with inner Tooltip produces no orphan semantics nodes', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        harness(
          FakeBackend(),
          Scaffold(
            body: Center(
              child: StripButtons(
                rect: const Rect.fromLTWH(0, 0, 56, 200),
                buttons: [
                  Tooltip(
                    message: 'Strip action',
                    child: IconButton(
                      key: const Key('stripAction'),
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                    ),
                  ),
                ],
                child: const Tooltip(
                  message: 'Header title tooltip',
                  child: Text('Header', key: Key('stripHeader')),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      await mouse.moveTo(tester.getCenter(find.byKey(const Key('stripHeader'))));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after hover stripHeader tooltip');

      await mouse.moveTo(tester.getCenter(find.byKey(const Key('stripAction'))));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expectNoOrphanTraversalChildren(tester, label: 'after hover stripAction tooltip');
    } finally {
      handle.dispose();
    }
  });
}
