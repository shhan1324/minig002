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
  StageInfo(
    id: 6,
    title: '포근한 카디건',
    description: '여섯 번째 편물 프로젝트. 4x4 체크 패턴에 도전하세요.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelGreen],
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 7,
    title: '별빛 무릎담요',
    description: '일곱 번째 편물 프로젝트. 4x4 대칭 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelPurple, StitchColor.pastelOrange, StitchColor.pastelOrange, StitchColor.pastelPurple],
        [StitchColor.pastelOrange, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelOrange],
        [StitchColor.pastelOrange, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelOrange],
        [StitchColor.pastelPurple, StitchColor.pastelOrange, StitchColor.pastelOrange, StitchColor.pastelPurple],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.up),
      MoveAction(1, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 8,
    title: '봄날의 식탁보',
    description: '여덟 번째 편물 프로젝트. 5x4 넓은 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelYellow],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(2, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(2, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 9,
    title: '아늑한 러그',
    description: '아홉 번째 편물 프로젝트. 5x5 정사각 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelYellow],
        [StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelYellow],
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelPurple, StitchColor.pastelGreen, StitchColor.pastelOrange],
        [StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelYellow],
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelYellow],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 10,
    title: '포근한 방석',
    description: '열 번째 편물 프로젝트. 5x5 집중 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPink],
        [StitchColor.pastelBlue, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelGreen, StitchColor.pastelPurple, StitchColor.pastelGreen, StitchColor.pastelPink],
        [StitchColor.pastelBlue, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.left),
      MoveAction(1, ShiftDirection.up),
    ],
  ),

  StageInfo(
    id: 11,
    title: '달콤한 디저트 코스터',
    description: '열한 번째 프로젝트. 3x3 미니 아기자기 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 3,
      cols: 3,
      grid: [
        [StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelOrange],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelOrange],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 12,
    title: '상큼한 레몬 타월',
    description: '열두 번째 프로젝트. 3x4 세로 확장 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 3,
      grid: [
        [StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelYellow],
        [StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen],
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.down),
      MoveAction(1, ShiftDirection.up),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 13,
    title: '구름 위 베개커버',
    description: '열세 번째 프로젝트. 4x4 스카이 블루 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelBlue],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(0, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 14,
    title: '라벤더 향기 주머니',
    description: '열네 번째 프로젝트. 4x5 보라빛 패턴입니다.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 5,
      grid: [
        [StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple],
        [StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink],
        [StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple],
        [StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.right),
      MoveAction(4, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 15,
    title: '오색빛깔 스카프',
    description: '열다섯 번째 프로젝트. 5x5 무지개 그라데이션 도전!',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue],
        [StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPink],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelOrange],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelOrange, StitchColor.pastelYellow],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.right),
      MoveAction(0, ShiftDirection.down),
      MoveAction(2, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 16,
    title: '빈티지 패치워크',
    description: '열여섯 번째 프로젝트. 4x4 빈티지 패턴.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange],
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
      MoveAction(0, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 17,
    title: '북유럽풍 블랭킷',
    description: '열일곱 번째 프로젝트. 5x4 북유럽 감성 패턴.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 5,
      grid: [
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelBlue],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.down),
      MoveAction(1, ShiftDirection.up),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
      MoveAction(4, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 18,
    title: '햇살 가득 커튼',
    description: '열여덟 번째 프로젝트. 5x5 밝은 노랑 패턴.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(2, ShiftDirection.right),
      MoveAction(4, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(3, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 19,
    title: '초록숲 정원 매트',
    description: '열아홉 번째 프로젝트. 5x5 싱그러운 초록 패턴.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelGreen],
        [StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.up),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.down),
      MoveAction(4, ShiftDirection.left),
      MoveAction(0, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 20,
    title: '포근한 겨울 스웨터',
    description: '스무 번째 프로젝트. 5x5 마스터피스 패턴.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelBlue],
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelPurple],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
      MoveAction(4, ShiftDirection.right),
      MoveAction(0, ShiftDirection.down),
      MoveAction(2, ShiftDirection.up),
      MoveAction(4, ShiftDirection.down),
    ],
  ),

  StageInfo(
    id: 21,
    title: '봄의 무궁화 쿠션',
    description: '스물한 번째 프로젝트. 4x4 화사한 핑크 쿠션.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 22,
    title: '오션 블루 러그',
    description: '스물두 번째 프로젝트. 5x4 깊은 바다 러그.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 5,
      grid: [
        [StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen],
        [StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.left),
      MoveAction(4, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 23,
    title: '오렌지빛 석양 담요',
    description: '스물세 번째 프로젝트. 5x5 따스한 석양 패턴.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelOrange, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelOrange],
        [StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelOrange],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelYellow],
        [StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelOrange],
        [StitchColor.pastelOrange, StitchColor.pastelOrange, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelOrange],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.right),
      MoveAction(1, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 24,
    title: '보라빛 밤하늘 커튼',
    description: '스물네 번째 프로젝트. 4x4 나이트 스카이.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.down),
      MoveAction(1, ShiftDirection.up),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
    ],
  ),
  StageInfo(
    id: 25,
    title: '민트초코 마블 블랭킷',
    description: '스물다섯 번째 프로젝트. 5x5 민트초코 감성.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen],
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange],
        [StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen],
        [StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange],
        [StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen, StitchColor.pastelOrange, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.right),
      MoveAction(0, ShiftDirection.up),
      MoveAction(2, ShiftDirection.down),
    ],
  ),


  StageInfo(
    id: 26,
    title: '캔디팝 핸드워머',
    description: '스물여섯 번째 프로젝트. 3x5 알록달록 캔디팝.',
    targetBoard: PuzzleBoard(
      rows: 3,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink],
        [StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow],
        [StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.down),
      MoveAction(0, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 27,
    title: '클래식 아가일 베스트',
    description: '스물일곱 번째 프로젝트. 4x4 아가일 패턴.',
    targetBoard: PuzzleBoard(
      rows: 4,
      cols: 4,
      grid: [
        [StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelBlue],
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelPink],
        [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelBlue, StitchColor.pastelPink],
        [StitchColor.pastelBlue, StitchColor.pastelPink, StitchColor.pastelPink, StitchColor.pastelBlue],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 28,
    title: '오로라 환상 기모노',
    description: '스물여덟 번째 프로젝트. 5x5 오로라 컬러.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelGreen],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelYellow, StitchColor.pastelPink, StitchColor.pastelPurple],
        [StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelGreen, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.down),
      MoveAction(2, ShiftDirection.left),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.right),
      MoveAction(1, ShiftDirection.up),
      MoveAction(3, ShiftDirection.down),
    ],
  ),
  StageInfo(
    id: 29,
    title: '꿈꾸는 유니콘 카페트',
    description: '스물아홉 번째 프로젝트. 5x5 유니콘 무드.',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink],
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelYellow, StitchColor.pastelPurple, StitchColor.pastelPink],
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelPurple],
        [StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelPink],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.left),
      MoveAction(1, ShiftDirection.right),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.left),
      MoveAction(2, ShiftDirection.up),
    ],
  ),
  StageInfo(
    id: 30,
    title: '그랜드 마스터 장인의 뜨개질',
    description: '마지막 서른 번째 프로젝트. 5x5 최고 난이도 마스터피스!',
    targetBoard: PuzzleBoard(
      rows: 5,
      cols: 5,
      grid: [
        [StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelOrange],
        [StitchColor.pastelBlue, StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelPink],
        [StitchColor.pastelGreen, StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelPurple],
        [StitchColor.pastelYellow, StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelBlue],
        [StitchColor.pastelOrange, StitchColor.pastelPink, StitchColor.pastelPurple, StitchColor.pastelBlue, StitchColor.pastelGreen],
      ],
    ),
    scrambleMoves: [
      MoveAction(0, ShiftDirection.right),
      MoveAction(1, ShiftDirection.left),
      MoveAction(2, ShiftDirection.right),
      MoveAction(3, ShiftDirection.left),
      MoveAction(4, ShiftDirection.right),
      MoveAction(0, ShiftDirection.down),
      MoveAction(1, ShiftDirection.up),
      MoveAction(2, ShiftDirection.down),
      MoveAction(3, ShiftDirection.up),
      MoveAction(4, ShiftDirection.down),
    ],
  ),

];