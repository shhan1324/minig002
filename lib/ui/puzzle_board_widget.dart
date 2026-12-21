import 'package:material_ui/material_ui.dart';

import '../game/core/puzzle_board.dart';
import 'theme.dart';

/// Interactive knit puzzle board.
///
/// Horizontal swipe on any tile shifts its row (wrap-around),
/// vertical swipe shifts its column (wrap-around).
class PuzzleBoardWidget extends StatefulWidget {
  final PuzzleBoard board;
  final void Function(int rowIndex, ShiftDirection direction) onRowShift;
  final void Function(int colIndex, ShiftDirection direction) onColShift;
  final double tileSize;

  const PuzzleBoardWidget({
    super.key,
    required this.board,
    required this.onRowShift,
    required this.onColShift,
    this.tileSize = 72,
  });

  @override
  State<PuzzleBoardWidget> createState() => _PuzzleBoardWidgetState();
}

class _PuzzleBoardWidgetState extends State<PuzzleBoardWidget> {
  Offset? _dragStart;
  int _startRow = -1;
  int _startCol = -1;

  static const double _swipeThreshold = 24.0;

  void _handlePanStart(DragStartDetails details) {
    final cell = _cellAt(details.localPosition);
    _dragStart = details.localPosition;
    _startRow = cell.$1;
    _startCol = cell.$2;
  }

  void _handlePanEnd(DragEndDetails details) {
    if (_dragStart == null || _startRow < 0) return;
    final dx = details.localPosition.dx - _dragStart!.dx;
    final dy = details.localPosition.dy - _dragStart!.dy;
    _dragStart = null;

    ShiftDirection? direction;
    if (dx.abs() >= dy.abs()) {
      if (dx > _swipeThreshold) {
        direction = ShiftDirection.right;
      } else if (dx < -_swipeThreshold) {
        direction = ShiftDirection.left;
      }
      if (direction != null) widget.onRowShift(_startRow, direction);
    } else {
      if (dy > _swipeThreshold) {
        direction = ShiftDirection.down;
      } else if (dy < -_swipeThreshold) {
        direction = ShiftDirection.up;
      }
      if (direction != null) widget.onColShift(_startCol, direction);
    }
    _startRow = -1;
    _startCol = -1;
  }

  void _handlePanCancel() {
    _dragStart = null;
    _startRow = -1;
    _startCol = -1;
  }

  (int, int) _cellAt(Offset local) {
    final row =
        (local.dy / widget.tileSize).floor().clamp(0, widget.board.rows - 1);
    final col =
        (local.dx / widget.tileSize).floor().clamp(0, widget.board.cols - 1);
    return (row, col);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: _handlePanStart,
      onPanEnd: _handlePanEnd,
      onPanCancel: _handlePanCancel,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF3EDE4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE8DCC8), width: 2),
        ),
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int r = 0; r < widget.board.rows; r++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int c = 0; c < widget.board.cols; c++)
                    _StitchTile(
                      color: widget.board.grid[r][c],
                      size: widget.tileSize,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// A single knit stitch tile.
class _StitchTile extends StatelessWidget {
  final StitchColor color;
  final double size;

  const _StitchTile({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    final isEmpty = color == StitchColor.empty;
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: getStitchFlutterColor(color),
          borderRadius: BorderRadius.circular(10),
          border: isEmpty
              ? Border.all(
                  color: const Color(0xFFD5CFC5), width: 1.5, style: BorderStyle.solid)
              : null,
        ),
        child: isEmpty
            ? null
            : Center(
                child: Icon(
                  Icons.texture,
                  size: size * 0.4,
                  color: Colors.black26,
                ),
              ),
      ),
    );
  }
}

/// Small non-interactive preview of the target pattern.
class TargetPatternPreview extends StatelessWidget {
  final PuzzleBoard target;
  final double tileSize;

  const TargetPatternPreview({
    super.key,
    required this.target,
    this.tileSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3EDE4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8DCC8)),
      ),
      padding: const EdgeInsets.all(4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int r = 0; r < target.rows; r++)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int c = 0; c < target.cols; c++)
                  Container(
                    width: tileSize,
                    height: tileSize,
                    margin: const EdgeInsets.all(1.5),
                    decoration: BoxDecoration(
                      color: getStitchFlutterColor(target.grid[r][c]),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}