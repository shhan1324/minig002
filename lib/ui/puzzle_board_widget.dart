import 'package:material_ui/material_ui.dart';

import '../game/core/puzzle_board.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

class _PuzzleBoardWidgetState extends State<PuzzleBoardWidget>
    with SingleTickerProviderStateMixin {
  Offset? _dragStart;
  int _startRow = -1;
  int _startCol = -1;

  /// Axis locked by the current drag; null until the slop is exceeded.
  Axis? _dragAxis;

  /// Live visual offset (px) of the dragged row/column along its axis.
  double _liveDelta = 0.0;

  /// True while the release snap animation is playing (gestures ignored).
  bool _snapping = false;

  late final AnimationController _snapController;
  Tween<double>? _snapTween;

  static const double _swipeThreshold = 24.0;
  static const double _axisLockSlop = 8.0;
  static const Duration _snapDuration = Duration(milliseconds: 220);

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: _snapDuration,
    );
    _snapController.addListener(() {
      final tween = _snapTween;
      if (tween == null) return;
      setState(() => _liveDelta = tween.evaluate(_snapController));
    });
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  void _handlePanStart(DragStartDetails details) {
    if (_snapping) return;
    final cell = _cellAt(details.localPosition);
    _dragStart = details.localPosition;
    _startRow = cell.$1;
    _startCol = cell.$2;
    _dragAxis = null;
    _liveDelta = 0.0;
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    if (_dragStart == null || _snapping) return;
    final dx = details.localPosition.dx - _dragStart!.dx;
    final dy = details.localPosition.dy - _dragStart!.dy;
    setState(() {
      // Lock the axis once the drag exceeds the slop.
      if (_dragAxis == null &&
          (dx.abs() >= _axisLockSlop || dy.abs() >= _axisLockSlop)) {
        _dragAxis = (dx.abs() >= dy.abs()) ? Axis.horizontal : Axis.vertical;
      }
      if (_dragAxis != null) {
        final raw = _dragAxis == Axis.horizontal ? dx : dy;
        _liveDelta = raw.clamp(-widget.tileSize, widget.tileSize);
      }
    });
  }

  void _handlePanEnd(DragEndDetails details) {
    if (_dragStart == null || _startRow < 0) return;
    final startRow = _startRow;
    final startCol = _startCol;
    _dragStart = null;

    final axis = _dragAxis;
    if (axis == null) {
      // Never locked to an axis: plain tap, nothing moved.
      _resetDrag();
      return;
    }

    final delta = _liveDelta;
    ShiftDirection? direction;
    if (axis == Axis.horizontal) {
      if (delta > _swipeThreshold) {
        direction = ShiftDirection.right;
      } else if (delta < -_swipeThreshold) {
        direction = ShiftDirection.left;
      }
    } else {
      if (delta > _swipeThreshold) {
        direction = ShiftDirection.down;
      } else if (delta < -_swipeThreshold) {
        direction = ShiftDirection.up;
      }
    }

    // Snap one full tile in the swipe direction, or back to origin.
    final target = direction == null ? 0.0 : delta.sign * widget.tileSize;
    _snapTo(target, () {
      _resetDrag();
      if (direction != null) {
        if (axis == Axis.horizontal) {
          widget.onRowShift(startRow, direction);
        } else {
          widget.onColShift(startCol, direction);
        }
      }
    });
  }

  void _handlePanCancel() {
    if (_dragStart == null || _snapping) return;
    final axis = _dragAxis;
    _dragStart = null;
    if (axis == null) {
      _resetDrag();
      return;
    }
    _snapTo(0.0, _resetDrag);
  }

  void _resetDrag() {
    setState(() {
      _liveDelta = 0.0;
      _startRow = -1;
      _startCol = -1;
      _dragAxis = null;
    });
  }

  /// Animates the live offset from its current value to [target],
  /// then invokes [onDone] (which commits the move or resets).
  void _snapTo(double target, VoidCallback onDone) {
    setState(() => _snapping = true);
    _snapTween = Tween<double>(begin: _liveDelta, end: target);
    _snapController.value = 0.0;
    _snapController.forward().then((_) {
      if (!mounted) return;
      setState(() => _snapping = false);
      onDone();
    });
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
    final size = widget.tileSize;
    final spanX = widget.board.cols * size;
    final spanY = widget.board.rows * size;

    return GestureDetector(
      onPanStart: _handlePanStart,
      onPanUpdate: _handlePanUpdate,
      onPanEnd: _handlePanEnd,
      onPanCancel: _handlePanCancel,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF3EDE4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE8DCC8), width: 2),
        ),
        padding: const EdgeInsets.all(6),
        child: ClipRect(
          child: SizedBox(
            width: spanX,
            height: spanY,
            child: Stack(
              children: [
                for (int r = 0; r < widget.board.rows; r++)
                  for (int c = 0; c < widget.board.cols; c++)
                    ..._tileWithWrap(r, c, size, spanX, spanY),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Places tile (r, c) at its grid position, offset by the live drag when
  /// this row/column is being dragged. Adds a wrapped duplicate copy so the
  /// row/column appears to wrap around while sliding.
  List<Widget> _tileWithWrap(
    int r,
    int c,
    double size,
    double spanX,
    double spanY,
  ) {
    double left = c * size;
    double top = r * size;
    if (_dragAxis == Axis.horizontal && _startRow == r) left += _liveDelta;
    if (_dragAxis == Axis.vertical && _startCol == c) top += _liveDelta;

    Widget tileAt(double x, double y) => Positioned(
          left: x,
          top: y,
          child: _StitchTile(
            color: widget.board.grid[r][c],
            size: size,
          ),
        );

    final tiles = <Widget>[tileAt(left, top)];
    if (left < 0) {
      tiles.add(tileAt(left + spanX, top));
    } else if (left > (widget.board.cols - 1) * size) {
      tiles.add(tileAt(left - spanX, top));
    }
    if (top < 0) {
      tiles.add(tileAt(left, top + spanY));
    } else if (top > (widget.board.rows - 1) * size) {
      tiles.add(tileAt(left, top - spanY));
    }
    return tiles;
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
    final assetPath = getStitchAssetPath(color);

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isEmpty ? const Color(0xFFEAEAEA) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isEmpty
              ? Border.all(
                  color: const Color(0xFFD5CFC5), width: 1.5, style: BorderStyle.solid)
              : null,
        ),
        child: isEmpty
            ? null
            : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: assetPath != null
                    ? SvgPicture.asset(
                        assetPath,
                        fit: BoxFit.cover,
                        placeholderBuilder: (context) => Container(
                          color: getStitchFlutterColor(color),
                        ),
                    )
                    : Container(
                        color: getStitchFlutterColor(color),
                        child: Center(
                          child: Icon(
                            Icons.texture,
                            size: size * 0.4,
                            color: Colors.white70,
                          ),
                        ),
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
                for (int c = 0; c < target.cols; c++) () {
                  final color = target.grid[r][c];
                  final isEmpty = color == StitchColor.empty;
                  final assetPath = getStitchAssetPath(color);
                  return Container(
                    width: tileSize,
                    height: tileSize,
                    margin: const EdgeInsets.all(1.5),
                    decoration: BoxDecoration(
                      color: isEmpty ? const Color(0xFFEAEAEA) : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      border: isEmpty
                          ? Border.all(color: const Color(0xFFD5CFC5), width: 1)
                          : null,
                    ),
                    child: isEmpty
                        ? null
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: assetPath != null
                                ? SvgPicture.asset(
                                    assetPath,
                                    fit: BoxFit.cover,
                                    placeholderBuilder: (context) => Container(
                                      color: getStitchFlutterColor(color),
                                    ),
                                  )
                                : Container(
                                    color: getStitchFlutterColor(color),
                                  ),
                          ),
                  );
                }(),
              ],
            ),
        ],
      ),
    );
  }
}