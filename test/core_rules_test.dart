import 'package:flutter_test/flutter_test.dart';
import 'package:minig002/game/core/puzzle_board.dart';

void main() {
  group('PuzzleBoard Core Rules Tests', () {
    test('Row shift right and left wrapping', () {
      var board = PuzzleBoard(
        rows: 2,
        cols: 3,
        grid: [
          [StitchColor.pastelPink, StitchColor.pastelBlue, StitchColor.pastelYellow],
          [StitchColor.pastelGreen, StitchColor.pastelPurple, StitchColor.pastelOrange],
        ],
      );

      // Shift row 0 right
      var shiftedRight = board.shiftRow(0, ShiftDirection.right);
      expect(shiftedRight.grid[0], [
        StitchColor.pastelYellow,
        StitchColor.pastelPink,
        StitchColor.pastelBlue,
      ]);

      // Shift row 0 left
      var shiftedLeft = board.shiftRow(0, ShiftDirection.left);
      expect(shiftedLeft.grid[0], [
        StitchColor.pastelBlue,
        StitchColor.pastelYellow,
        StitchColor.pastelPink,
      ]);
    });

    test('Column shift down and up wrapping', () {
      var board = PuzzleBoard(
        rows: 3,
        cols: 2,
        grid: [
          [StitchColor.pastelPink, StitchColor.pastelBlue],
          [StitchColor.pastelYellow, StitchColor.pastelGreen],
          [StitchColor.pastelPurple, StitchColor.pastelOrange],
        ],
      );

      // Shift col 1 down
      var shiftedDown = board.shiftCol(1, ShiftDirection.down);
      expect(shiftedDown.grid[0][1], StitchColor.pastelOrange);
      expect(shiftedDown.grid[1][1], StitchColor.pastelBlue);
      expect(shiftedDown.grid[2][1], StitchColor.pastelGreen);

      // Shift col 1 up
      var shiftedUp = board.shiftCol(1, ShiftDirection.up);
      expect(shiftedUp.grid[0][1], StitchColor.pastelGreen);
      expect(shiftedUp.grid[1][1], StitchColor.pastelOrange);
      expect(shiftedUp.grid[2][1], StitchColor.pastelBlue);
    });

    test('Board matching verification', () {
      var b1 = PuzzleBoard(
        rows: 1,
        cols: 2,
        grid: [[StitchColor.pastelPink, StitchColor.pastelBlue]],
      );
      var b2 = PuzzleBoard(
        rows: 1,
        cols: 2,
        grid: [[StitchColor.pastelPink, StitchColor.pastelBlue]],
      );
      var b3 = PuzzleBoard(
        rows: 1,
        cols: 2,
        grid: [[StitchColor.pastelBlue, StitchColor.pastelPink]],
      );

      expect(b1.matches(b2), true);
      expect(b1.matches(b3), false);
    });
  });
}
