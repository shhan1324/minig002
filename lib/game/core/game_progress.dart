import 'package:shared_preferences/shared_preferences.dart';

import 'stage_data.dart';

/// Persists per-stage completion progress (best move counts) using
/// SharedPreferences. A stage is considered cleared when a best-move
/// record exists for it.
class GameProgress {
  static const String _bestMovesPrefix = 'stage_best_moves_';

  String _key(int stageId) => '$_bestMovesPrefix$stageId';

  /// Loads the best move counts for all known stages.
  Future<Map<int, int>> loadBestMoves() async {
    final prefs = await SharedPreferences.getInstance();
    final result = <int, int>{};
    for (final stage in kStages) {
      final best = prefs.getInt(_key(stage.id));
      if (best != null) result[stage.id] = best;
    }
    return result;
  }

  /// Records a completion for [stageId], keeping the lowest move count.
  Future<void> recordCompletion(int stageId, int moves) async {
    final prefs = await SharedPreferences.getInstance();
    final key = _key(stageId);
    final previous = prefs.getInt(key);
    if (previous == null || moves < previous) {
      await prefs.setInt(key, moves);
    }
  }

  /// Whether the stage immediately following [stageId] should be unlocked.
  bool isStageUnlocked(int stageId, Map<int, int> bestMoves) {
    if (stageId == kStages.first.id) return true;
    // Unlocked when the previous stage (id - 1) has been cleared.
    return bestMoves.containsKey(stageId - 1);
  }
}