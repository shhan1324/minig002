import 'package:flutter/foundation.dart';
import 'puzzle_board.dart';
import 'stage_data.dart';

class GameState extends ChangeNotifier {
  PuzzleBoard currentBoard;
  final PuzzleBoard targetBoard;

  /// The original scrambled board, used to restore the level on reset.
  late final PuzzleBoard initialBoard;

  int moveCount = 0;
  bool isCompleted = false;

  final List<PuzzleBoard> _history = [];

  GameState({
    required this.currentBoard,
    required this.targetBoard,
  }) : initialBoard = currentBoard.clone();

  factory GameState.sampleLevel() {
    final target = PuzzleBoard(
      rows: 3,
      cols: 3,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelYellow],
        [StitchColor.pastelGreen, StitchColor.pastelPurple, StitchColor.pastelOrange],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelBlue],
      ],
    );

    final current = target.clone()
        .shiftRow(0, ShiftDirection.right)
        .shiftCol(1, ShiftDirection.down);

    return GameState(currentBoard: current, targetBoard: target);
  }

  /// Creates a game state for the given stage by replaying its scramble moves.
  factory GameState.fromStage(StageInfo stage) {
    return GameState(
      currentBoard: stage.buildInitialBoard(),
      targetBoard: stage.targetBoard,
    );
  }

  void shiftRow(int rowIndex, ShiftDirection direction) {
    if (isCompleted) return;
    _history.add(currentBoard.clone());
    currentBoard = currentBoard.shiftRow(rowIndex, direction);
    moveCount++;
    _checkCompletion();
    notifyListeners();
  }

  void shiftCol(int colIndex, ShiftDirection direction) {
    if (isCompleted) return;
    _history.add(currentBoard.clone());
    currentBoard = currentBoard.shiftCol(colIndex, direction);
    moveCount++;
    _checkCompletion();
    notifyListeners();
  }

  void undo() {
    if (_history.isNotEmpty && !isCompleted) {
      currentBoard = _history.removeLast();
      moveCount = moveCount > 0 ? moveCount - 1 : 0;
      notifyListeners();
    }
  }

  void reset() {
    currentBoard = initialBoard.clone();
    _history.clear();
    moveCount = 0;
    isCompleted = false;
    notifyListeners();
  }

  void _checkCompletion() {
    isCompleted = currentBoard.matches(targetBoard);
  }
}
