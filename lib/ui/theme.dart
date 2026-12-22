import 'package:material_ui/material_ui.dart';

import '../game/core/puzzle_board.dart';

Color getStitchFlutterColor(StitchColor color) {
  switch (color) {
    case StitchColor.pastelPink:
    case StitchColor.pink:
      return const Color(0xFFFFB7B2);
    case StitchColor.pastelBlue:
    case StitchColor.lightBlue:
    case StitchColor.blue:
    case StitchColor.darkBlue:
      return const Color(0xFFBAE1FF);
    case StitchColor.pastelYellow:
    case StitchColor.yellow:
      return const Color(0xFFFFDFBA);
    case StitchColor.pastelGreen:
    case StitchColor.lightGreen:
    case StitchColor.green:
      return const Color(0xFFBAFFC9);
    case StitchColor.pastelPurple:
    case StitchColor.purple:
      return const Color(0xFFE2BBFF);
    case StitchColor.pastelOrange:
    case StitchColor.orange:
    case StitchColor.red:
    case StitchColor.brown:
      return const Color(0xFFFFCC99);
    case StitchColor.empty:
      return const Color(0xFFEAEAEA);
  }
}

String? getStitchAssetPath(StitchColor color) {
  switch (color) {
    case StitchColor.red:
      return 'assets/sprites/yarn/yarn_red.svg';
    case StitchColor.orange:
    case StitchColor.pastelOrange:
      return 'assets/sprites/yarn/yarn_orange.svg';
    case StitchColor.yellow:
    case StitchColor.pastelYellow:
      return 'assets/sprites/yarn/yarn_yellow.svg';
    case StitchColor.lightGreen:
    case StitchColor.pastelGreen:
      return 'assets/sprites/yarn/yarn_light_green.svg';
    case StitchColor.green:
      return 'assets/sprites/yarn/yarn_green.svg';
    case StitchColor.lightBlue:
    case StitchColor.pastelBlue:
      return 'assets/sprites/yarn/yarn_light_blue.svg';
    case StitchColor.blue:
      return 'assets/sprites/yarn/yarn_blue.svg';
    case StitchColor.darkBlue:
      return 'assets/sprites/yarn/yarn_dark_blue.svg';
    case StitchColor.purple:
    case StitchColor.pastelPurple:
      return 'assets/sprites/yarn/yarn_purple.svg';
    case StitchColor.pink:
    case StitchColor.pastelPink:
      return 'assets/sprites/yarn/yarn_pink.svg';
    case StitchColor.brown:
      return 'assets/sprites/yarn/yarn_brown.svg';
    case StitchColor.empty:
      return null;
  }
}
