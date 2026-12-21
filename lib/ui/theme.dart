import 'package:material_ui/material_ui.dart';

import '../game/core/puzzle_board.dart';

Color getStitchFlutterColor(StitchColor color) {
  switch (color) {
    case StitchColor.pastelPink:
      return const Color(0xFFFFB7B2);
    case StitchColor.pastelBlue:
      return const Color(0xFFBAE1FF);
    case StitchColor.pastelYellow:
      return const Color(0xFFFFDFBA);
    case StitchColor.pastelGreen:
      return const Color(0xFFBAFFC9);
    case StitchColor.pastelPurple:
      return const Color(0xFFE2BBFF);
    case StitchColor.pastelOrange:
      return const Color(0xFFFFCC99);
    case StitchColor.empty:
      return const Color(0xFFEAEAEA);
  }
}
