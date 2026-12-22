import 'package:material_ui/material_ui.dart';

import '../game/core/game_progress.dart';
import '../game/core/stage_data.dart';
import 'game_screen.dart';

/// Main screen: shows all stages and the player's current progress.
class StageSelectScreen extends StatefulWidget {
  const StageSelectScreen({super.key});

  @override
  State<StageSelectScreen> createState() => _StageSelectScreenState();
}

class _StageSelectScreenState extends State<StageSelectScreen> {
  final GameProgress _progress = GameProgress();
  Map<int, int> _bestMoves = const {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final best = await _progress.loadBestMoves();
    if (!mounted) return;
    setState(() {
      _bestMoves = best;
      _loading = false;
    });
  }

  void _openStage(StageInfo stage) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => GameScreen(stage: stage)))
        .then((_) => _loadProgress());
  }

  @override
  Widget build(BuildContext context) {
    final clearedCount = _bestMoves.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('알록실록 목록'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFDFBA),
        elevation: 0,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _ProgressHeader(
                    clearedCount: clearedCount,
                    totalCount: kStages.length,
                  ),
                  const SizedBox(height: 16),
                  for (final stage in kStages) ...[
                    _StageCard(
                      stage: stage,
                      bestMoves: _bestMoves[stage.id],
                      unlocked: _progress.isStageUnlocked(stage.id, _bestMoves),
                      onTap: () => _openStage(stage),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
    );
  }
}

/// Shows overall progress: cleared stages / total stages with a bar.
class _ProgressHeader extends StatelessWidget {
  final int clearedCount;
  final int totalCount;

  const _ProgressHeader({required this.clearedCount, required this.totalCount});

  @override
  Widget build(BuildContext context) {
    final fraction = totalCount == 0 ? 0.0 : clearedCount / totalCount;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF3EDE4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8DCC8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '진행 단계: $clearedCount / $totalCount 스테이지 완료',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D534A),
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: fraction,
              minHeight: 10,
              backgroundColor: const Color(0xFFE8DCC8),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFFFB7B2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single stage entry on the main screen.
class _StageCard extends StatelessWidget {
  final StageInfo stage;
  final int? bestMoves;
  final bool unlocked;
  final VoidCallback onTap;

  const _StageCard({
    required this.stage,
    required this.bestMoves,
    required this.unlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cleared = bestMoves != null;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: unlocked ? const Color(0xFFE8DCC8) : const Color(0xFFEDEAE4),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: unlocked
              ? (cleared ? const Color(0xFFB7E4C7) : const Color(0xFFFFDFBA))
              : const Color(0xFFEDEAE4),
          child: unlocked
              ? Text(
                  '${stage.id}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D534A),
                  ),
                )
              : const Icon(Icons.lock, color: Color(0xFFB8AFA3)),
        ),
        title: Text(
          '스테이지 ${stage.id}. ${stage.title}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: unlocked ? const Color(0xFF5D534A) : const Color(0xFFB8AFA3),
          ),
        ),
        subtitle: Text(
          stage.description,
          style: TextStyle(
            fontSize: 12,
            color: unlocked ? const Color(0xFF8A7B6C) : const Color(0xFFC9C1B5),
          ),
        ),
        trailing: cleared
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Color(0xFF74C69D)),
                  Text(
                    '최고 $bestMoves 수',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8A7B6C),
                    ),
                  ),
                ],
              )
            : (unlocked
                  ? const Icon(Icons.chevron_right, color: Color(0xFF8A7B6C))
                  : null),
        onTap: unlocked ? onTap : null,
      ),
    );
  }
}
