import 'package:material_ui/material_ui.dart';

import 'game/core/game_state.dart';
import 'ui/puzzle_board_widget.dart';

void main() {
  runApp(const CozyKnitApp());
}

class CozyKnitApp extends StatelessWidget {
  const CozyKnitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Little Loom: Cozy Knit Puzzle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB7B2),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFDFBF7),
        useMaterial3: true,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameState _gameState;
  bool _completionShown = false;

  @override
  void initState() {
    super.initState();
    _gameState = GameState.sampleLevel();
    _gameState.addListener(_onGameStateChanged);
  }

  @override
  void dispose() {
    _gameState.removeListener(_onGameStateChanged);
    super.dispose();
  }

  void _onGameStateChanged() {
    setState(() {});
    if (_gameState.isCompleted && !_completionShown) {
      _completionShown = true;
      _showCompletionDialog();
    }
  }

  void _newGame() {
    _gameState.removeListener(_onGameStateChanged);
    _gameState = GameState.sampleLevel();
    _gameState.addListener(_onGameStateChanged);
    setState(() {
      _completionShown = false;
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('🧶 편물 완성!'),
        content: Text(
          '축하합니다! ${_gameState.moveCount}번 만에 패턴을 완성하여 동물 친구에게 선물했습니다.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _newGame();
            },
            child: const Text('다시 하기'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Little Loom: Cozy Knit Puzzle'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFDFBA),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '이동 횟수: ${_gameState.moveCount}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D534A),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '목표 패턴',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8A7B6C),
                          ),
                        ),
                        const SizedBox(height: 6),
                        TargetPatternPreview(target: _gameState.targetBoard),
                      ],
                    ),
                    const SizedBox(width: 32),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '편물 보드 (밀어서 이동)',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8A7B6C),
                          ),
                        ),
                        const SizedBox(height: 6),
                        PuzzleBoardWidget(
                          board: _gameState.currentBoard,
                          onRowShift: (rowIndex, direction) {
                            _gameState.shiftRow(rowIndex, direction);
                          },
                          onColShift: (colIndex, direction) {
                            _gameState.shiftCol(colIndex, direction);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _gameState.moveCount > 0 && !_gameState.isCompleted
                          ? () => _gameState.undo()
                          : null,
                      icon: const Icon(Icons.undo),
                      label: const Text('무르기'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: _newGame,
                      icon: const Icon(Icons.refresh),
                      label: const Text('초기화'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
