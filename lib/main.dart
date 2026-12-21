import 'package:material_ui/material_ui.dart';

import 'ui/stage_select_screen.dart';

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
      home: const StageSelectScreen(),
    );
  }
}
