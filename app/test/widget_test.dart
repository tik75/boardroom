import 'package:boardroom/main.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Backgammon opens its placeholder and can return', (
    tester,
  ) async {
    await tester.pumpWidget(const BoardroomApp());

    final backgammon = find.widgetWithText(FilledButton, 'Backgammon');
    await tester.tap(backgammon);
    await tester.pumpAndSettle();

    expect(find.text('Backgammon placeholder'), findsOneWidget);
    expect(backgammon, findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(backgammon, findsOneWidget);
    expect(find.text('Backgammon placeholder'), findsNothing);
  });

  testWidgets('Each planned game has a status and exposes no tap action', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    try {
      await tester.pumpWidget(const BoardroomApp());

      for (final game in ["Nine Men's Morris", 'Checkers', 'Chess', 'Go']) {
        final title = find.text(game);
        final tile = find.ancestor(
          of: title,
          matching: find.byType(MergeSemantics),
        );
        expect(
          find.descendant(of: tile, matching: find.text('Planned')),
          findsOneWidget,
        );
        final node = tester.getSemantics(tile);
        expect(node.label, contains(game));
        expect(node.label, contains('Planned'));
        expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);

        await tester.tap(title);
        await tester.pumpAndSettle();
        expect(find.text('Choose a game'), findsOneWidget);
      }
    } finally {
      semantics.dispose();
    }
  });

  testWidgets('Compact landscape can scroll with large text', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(520, 280);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const BoardroomApp());
    await tester.ensureVisible(find.text('Go'));
    await tester.pumpAndSettle();

    expect(find.text('Go').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
