enum StitchColor {
  empty,
  pastelPink,
  pastelBlue,
  pastelYellow,
  pastelGreen,
  pastelPurple,
  pastelOrange,
  red,
  orange,
  yellow,
  lightGreen,
  green,
  lightBlue,
  blue,
  darkBlue,
  purple,
  pink,
  brown,
}

enum ShiftDirection {
  left,
  right,
  up,
  down,
}

class MoveAction {
  final int index; // row or column index
  final ShiftDirection direction;

  const MoveAction(this.index, this.direction);
}

class PuzzleBoard {
  final int rows;
  final int cols;
  final List<List<StitchColor>> grid;

  PuzzleBoard({
    required this.rows,
    required this.cols,
    required this.grid,
  });

  factory PuzzleBoard.empty(int rows, int cols) {
    return PuzzleBoard(
      rows: rows,
      cols: cols,
      grid: List.generate(
        rows,
        (_) => List.filled(cols, StitchColor.empty),
      ),
    );
  }

  PuzzleBoard clone() {
    return PuzzleBoard(
      rows: rows,
      cols: cols,
      grid: grid.map((row) => List<StitchColor>.from(row)).toList(),
    );
  }

  // Shift row horizontally (wrap around)
  PuzzleBoard shiftRow(int rowIndex, ShiftDirection direction) {
    if (rowIndex < 0 || rowIndex >= rows) return this;
    final newGrid = clone().grid;
    final row = newGrid[rowIndex];

    if (direction == ShiftDirection.right) {
      final last = row.removeLast();
      row.insert(0, last);
    } else if (direction == ShiftDirection.left) {
      final first = row.removeAt(0);
      row.add(first);
    }

    return PuzzleBoard(rows: rows, cols: cols, grid: newGrid);
  }

  // Shift column vertically (wrap around)
  PuzzleBoard shiftCol(int colIndex, ShiftDirection direction) {
    if (colIndex < 0 || colIndex >= cols) return this;
    final newGrid = clone().grid;

    if (direction == ShiftDirection.down) {
      final lastVal = newGrid[rows - 1][colIndex];
      for (int r = rows - 1; r > 0; r--) {
        newGrid[r][colIndex] = newGrid[r - 1][colIndex];
      }
      newGrid[0][colIndex] = lastVal;
    } else if (direction == ShiftDirection.up) {
      final firstVal = newGrid[0][colIndex];
      for (int r = 0; r < rows - 1; r++) {
        newGrid[r][colIndex] = newGrid[r + 1][colIndex];
      }
      newGrid[rows - 1][colIndex] = firstVal;
    }

    return PuzzleBoard(rows: rows, cols: cols, grid: newGrid);
  }

  bool matches(PuzzleBoard target) {
    if (rows != target.rows || cols != target.cols) return false;
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (grid[r][c] != target.grid[r][c]) return false;
      }
    }
    return true;
  }
}
