import 'package:shared_preferences/shared_preferences.dart';

/// Tracks whether the first-launch tutorial has been seen, using
/// SharedPreferences so it only ever shows once per install.
class TutorialPrefs {
  static const String _seenKey = 'tutorial_seen';

  /// Whether the player has already completed (or skipped) the tutorial.
  Future<bool> isTutorialSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_seenKey) ?? false;
  }

  /// Marks the tutorial as seen so it never shows again.
  Future<void> markTutorialSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_seenKey, true);
  }
}