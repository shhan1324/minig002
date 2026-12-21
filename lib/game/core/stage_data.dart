import 'puzzle_board.dart';

/// Static definition of a single puzzle stage.
class StageInfo {
  final int id;
  final String title;
  final String description;
  final PuzzleBoard targetBoard;

  /// Deterministic scramble moves applied to [targetBoard] to create the
  /// starting (scrambled) board. Guarantees every stage is solvable.
  final List<MoveAction> scrambleMoves;

  const StageInfo({
    required this.id,
    required this.title,
    required this.description,
    required this.targetBoard,
    required this.scrambleMoves,
  });

  /// Builds the scrambled starting board by replaying [scrambleMoves].
  PuzzleBoard buildInitialBoard() {
    var board = targetBoard.clone();
    for (final move in scrambleMoves) {
      if (move.direction == ShiftDirection.left ||
          move.direction == ShiftDirection.right) {
        board = board.shiftRow(move.index, move.direction);
      } else {
        board = board.shiftCol(move.index, move.direction);
      }
    }
    return board;
  }
}

/// All playable stages, ordered by progression.
final List<StageInfo> kStages = [
  StageInfo(
    id: 1,
    title: '포근한 목도리',
    description: '첫 번째 편물 프로젝트. 3x3 기본 패턴을 맞춰 보세요.',
    targetBoard: PuzzleBoard(
      rows: 3,
      cols: 3,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelYellow],
        [StitchColor.pastelGreen, StitchColor.pastelPurple, StitchColor.pastelOrange],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelBlue],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 2,
    title: '알록달록 담요',
    description: '두 번째 편물 프로젝트. 줄무늬 패턴에 집중하세요.',
    targetBoard: PuzzleBoard(
      rows: 3,
      cols: 3,
      grid: [
        [StitchColor.pastelOrange, StitchColor.pastelOrange, StitchColor.pastelOrange],
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelPurple],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(2, ShiftDirection.left),
      MoveAction(1, ShiftDirection.down),
      MoveAction(0, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 3,
    title: '따뜻한 모자',
    description: '세 번째 편물 프로젝트. 4x4 보드가 등장합니다!',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelGreen],
        [StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelOrange, StitchColor.pastelOrange],
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(0, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 4,
    title: '아지랑이 이불',
    description: '네 번째 편물 프로젝트. 대각무늬 4x4 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelPurple, StitchColor.pastelOrange],
        [StitchColor.pastelYellow, StitchColor.pastelPurple, StitchColor.pastelOrange, StitchColor.pastelGreen],
        [StitchColor.pastelPurple, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelYellow],
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelPurple],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.left),
      MoveAction(0, ShiftDirection.down),
      MoveAction(2, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 5,
    title: '무지개 양말',
    description: '다섯 번째 편물 프로젝트. 3x5 무지개 패턴에 도전하세요.',
    targetBoard: PuzzleBoard(
      rows: 3,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelOrange, StitchColor.pastelYellow],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.right),
      MoveAction(4, ShiftDirection.down),
      MoveAction(0, ShiftDirection.up),
      MoveAction(3, ShiftDirection.down),
    ],
  ),
];