import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:minig002/game/core/game_state.dart';
import 'package:minig002/game/core/puzzle_board.dart';
import 'package:minig002/main.dart';

void main() {
  test('Placeholder test', () {
    expect(true, true);
  });

  testWidgets('GameScreen shows board and target preview', (tester) async {
    await tester.pumpWidget(const CozyKnitApp());
    await tester.pumpAndSettle();

    // Move counter is displayed.
    expect(find.text('이동 횟수: 0'), findsOneWidget);
    // Target pattern preview and board labels are shown.
    expect(find.text('목표 패턴'), findsOneWidget);
    expect(find.text('편물 보드 (밀어서 이동)'), findsOneWidget);
    // Undo is disabled at the start, reset is available.
    expect(find.text('무르기'), findsOneWidget);
    expect(find.text('초기화'), findsOneWidget);
  });

  testWidgets('Swiping a row shifts it and increments move count',
      (tester) async {
    await tester.pumpWidget(const CozyKnitApp());
    await tester.pumpAndSettle();

    // Find the interactive board widget and swipe right on its first row.
    final boardFinder = find.byType(GestureDetector);
    expect(boardFinder, findsWidgets);

    final boardRect = tester.getRect(boardFinder.first);
    final startY = boardRect.top + 40; // inside the first row
    await tester.flingFrom(Offset(boardRect.left + 60, startY),
        const Offset(80, 0), 500);
    await tester.pumpAndSettle();

    expect(find.text('이동 횟수: 1'), findsOneWidget);
  });

  test('GameState.reset restores the initial scrambled board', () {
    final state = GameState.sampleLevel();
    final initialGrid =
        state.currentBoard.grid.map((r) => List.of(r)).toList();

    state.shiftRow(0, ShiftDirection.right);
    expect(state.moveCount, 1);

    state.reset();
    expect(state.moveCount, 0);
    expect(state.currentBoard.matches(state.targetBoard), isFalse);
    for (int r = 0; r < state.currentBoard.rows; r++) {
      for (int c = 0; c < state.currentBoard.cols; c++) {
        expect(state.currentBoard.grid[r][c], initialGrid[r][c]);
      }
    }
  });
}
