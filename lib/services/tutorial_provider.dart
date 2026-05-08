import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages tutorial state, focus alert preference, and inactivity tracking.
class TutorialProvider extends ChangeNotifier {
  static final TutorialProvider _instance = TutorialProvider._();
  factory TutorialProvider() => _instance;
  TutorialProvider._();

  static const _tutorialSeenKey = 'axiom_tutorial_seen';
  static const _focusAlertKey = 'axiom_focus_alert';
  static const _lastOpenedKey = 'axiom_last_opened';
  static const _inactivityAlertKey = 'axiom_inactivity_alert';

  bool _tutorialSeen = false;
  bool _focusAlertEnabled = true;
  bool _inactivityAlertEnabled = true;
  bool _initialized = false;
  Duration _inactiveDuration = Duration.zero;

  bool get tutorialSeen => _tutorialSeen;
  bool get focusAlertEnabled => _focusAlertEnabled;
  bool get inactivityAlertEnabled => _inactivityAlertEnabled;
  bool get isInitialized => _initialized;
  Duration get inactiveDuration => _inactiveDuration;

  /// Whether the tutorial should auto-show (first launch).
  bool get shouldShowTutorial => _initialized && !_tutorialSeen;

  /// Whether the user has been inactive for more than 24 hours.
  bool get shouldShowInactivityAlert =>
      _inactivityAlertEnabled && _inactiveDuration.inHours >= 24;

  Future<void> init() async {
    if (_initialized) return;
    final prefs = await SharedPreferences.getInstance();
    _tutorialSeen = prefs.getBool(_tutorialSeenKey) ?? false;
    _focusAlertEnabled = prefs.getBool(_focusAlertKey) ?? true;
    _inactivityAlertEnabled = prefs.getBool(_inactivityAlertKey) ?? true;

    // Calculate inactivity duration from last opened timestamp.
    final lastOpenedStr = prefs.getString(_lastOpenedKey);
    if (lastOpenedStr != null) {
      final lastOpened = DateTime.tryParse(lastOpenedStr);
      if (lastOpened != null) {
        _inactiveDuration = DateTime.now().difference(lastOpened);
      }
    }

    // Update last opened to now.
    await prefs.setString(_lastOpenedKey, DateTime.now().toIso8601String());

    _initialized = true;
    notifyListeners();
  }

  /// Update the last opened timestamp (call on app resume).
  Future<void> recordAppOpened() async {
    _inactiveDuration = Duration.zero;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastOpenedKey, DateTime.now().toIso8601String());
  }

  Future<void> markTutorialSeen() async {
    _tutorialSeen = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_tutorialSeenKey, true);
    notifyListeners();
  }

  /// Reset so tutorial shows again.
  Future<void> resetTutorial() async {
    _tutorialSeen = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_tutorialSeenKey, false);
    notifyListeners();
  }

  Future<void> setFocusAlert(bool enabled) async {
    _focusAlertEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_focusAlertKey, enabled);
    notifyListeners();
  }

  Future<void> setInactivityAlert(bool enabled) async {
    _inactivityAlertEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_inactivityAlertKey, enabled);
    notifyListeners();
  }
}
