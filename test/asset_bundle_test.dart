import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Verifies every yarn sprite SVG is declared in pubspec.yaml and can be
/// loaded from the asset bundle at runtime.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const yarnSprites = [
    'yarn_blue',
    'yarn_brown',
    'yarn_dark_blue',
    'yarn_green',
    'yarn_light_blue',
    'yarn_light_green',
    'yarn_orange',
    'yarn_pink',
    'yarn_purple',
    'yarn_red',
    'yarn_yellow',
  ];

  test('all yarn sprite assets are bundled and load as valid SVG', () async {
    for (final name in yarnSprites) {
      final data = await rootBundle.loadString('assets/sprites/yarn/$name.svg');
      expect(data.trim(), startsWith('<svg'), reason: '$name.svg is not SVG markup');
      expect(data, contains('</svg>'), reason: '$name.svg is truncated');
    }
  });
}