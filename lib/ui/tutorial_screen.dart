import 'package:material_ui/material_ui.dart';

import '../game/core/tutorial_prefs.dart';
import 'stage_select_screen.dart';

/// First-launch tutorial: a short swipeable intro shown only once.
/// After finishing (or skipping), the flag is persisted and the player
/// goes straight to the stage select screen on future launches.
class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  static const List<_TutorialPageData> _pages = [
    _TutorialPageData(
      icon: Icons.favorite,
      title: '알록실록에 오신 것을 환영해요! 🧶',
      description:
          '아주 포근한 니트 퍼즐 게임이에요.\n'
          '알록달록 예쁜 편물을 완성해 보세요.',
    ),
    _TutorialPageData(
      icon: Icons.swipe,
      title: '줄을 밀어서 이동하세요',
      description:
          '보드의 각 줄(행/열)을 밀어서 실을 움직일 수 있어요.\n'
          '왼쪽/오른쪽 또는 위/아래로 쓸어보세요.',
    ),
    _TutorialPageData(
      icon: Icons.check_circle_outline,
      title: '목표 패턴을 완성하세요!',
      description:
          '상단에 보이는 목표 패턴과 현재 보드가 일치하면 스테이지를 클리어해요.\n'
          '적은 이동 횟수로 클리어할수록 실력이 늘어요!',
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishTutorial() async {
    await TutorialPrefs().markTutorialSeen();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const StageSelectScreen()),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _finishTutorial();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return _TutorialPageView(page: page);
                },
              ),
            ),
            const SizedBox(height: 24),
            // Page indicator dots.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < _pages.length; i++) ...[
                  _Dot(isActive: i == _currentPage),
                  if (i < _pages.length - 1) const SizedBox(width: 8),
                ],
              ],
            ),
            const SizedBox(height: 24),
            // Bottom action row.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: _finishTutorial,
                    child: const Text(
                      '건너뛰기',
                      style: TextStyle(color: Color(0xFF8A7B6C)),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB7B2),
                      foregroundColor: const Color(0xFF5D534A),
                    ),
                    child: Text(
                      _currentPage == _pages.length - 1 ? '시작하기!' : '다음',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _TutorialPageData {
  final IconData icon;
  final String title;
  final String description;

  const _TutorialPageData({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _TutorialPageView extends StatelessWidget {
  final _TutorialPageData page;

  const _TutorialPageView({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(page.icon, size: 96, color: const Color(0xFFFFB7B2)),
          const SizedBox(height: 32),
          Text(
            page.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D534A),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            page.description,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Color(0xFF8A7B6C),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final bool isActive;

  const _Dot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isActive ? 12 : 8,
      height: isActive ? 12 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFFB7B2) : const Color(0xFFE8DCC8),
        shape: BoxShape.circle,
      ),
    );
  }
}
