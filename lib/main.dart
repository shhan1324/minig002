import 'package:flutter/material.dart';
import 'package:minig002/game/core/tutorial_prefs.dart';
import 'package:minig002/ui/stage_select_screen.dart';
import 'package:minig002/ui/tutorial_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final tutorialPrefs = TutorialPrefs();
  final isTutorialCompleted = await tutorialPrefs.isTutorialSeen();
  runApp(CozyKnitApp(isTutorialCompleted: isTutorialCompleted));
}

class CozyKnitApp extends StatelessWidget {
  const CozyKnitApp({super.key, this.isTutorialCompleted});

  final bool? isTutorialCompleted;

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
      home: FutureBuilder<bool>(
        future: isTutorialCompleted != null
            ? Future.value(isTutorialCompleted!)
            : TutorialPrefs().isTutorialSeen(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          final completed = snapshot.data ?? false;
          return completed ? const StageSelectScreen() : const TutorialScreen();
        },
      ),
    );
  }
}







