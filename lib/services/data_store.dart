import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/project.dart';
import '../models/session.dart';

/// Persistent data store backed by SharedPreferences.
/// Extends ChangeNotifier so UI rebuilds automatically when data changes.
class DataStore extends ChangeNotifier {
  static final DataStore _instance = DataStore._();
  factory DataStore() => _instance;
  DataStore._();

  static const _projectsKey = 'axiom_projects';
  static const _sessionsKey = 'axiom_sessions';
  static const _constructionStartKey = 'axiom_construction_start';

  List<Project> _projects = [];
  List<DeepSession> _sessions = [];
  DateTime? _constructionStartDate;
  bool _initialized = false;

  bool get isInitialized => _initialized;

  /// Must be called once at app startup.
  Future<void> init() async {
    if (_initialized) return;
    final prefs = await SharedPreferences.getInstance();

    final projectsJson = prefs.getString(_projectsKey);
    if (projectsJson != null && projectsJson.isNotEmpty) {
      _projects = Project.decodeList(projectsJson);
    }

    final sessionsJson = prefs.getString(_sessionsKey);
    if (sessionsJson != null && sessionsJson.isNotEmpty) {
      _sessions = DeepSession.decodeList(sessionsJson);
    }

    final startDateStr = prefs.getString(_constructionStartKey);
    if (startDateStr != null) {
      _constructionStartDate = DateTime.tryParse(startDateStr);
    }

    // Recalculate streaks from session data.
    for (final project in _projects) {
      _updateStreak(project);
    }

    _initialized = true;
    notifyListeners();
  }

  // --- Projects ---

  List<Project> get projects => List.unmodifiable(_projects);

  Project? getProject(String id) {
    try {
      return _projects.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> addProject(Project project) async {
    _projects.add(project);
    await _saveProjects();
    notifyListeners();
  }

  Future<void> updateProject(Project project) async {
    await _saveProjects();
    notifyListeners();
  }

  Future<void> deleteProject(String id) async {
    _projects.removeWhere((p) => p.id == id);
    _sessions.removeWhere((s) => s.projectId == id);
    await _saveProjects();
    await _saveSessions();
    notifyListeners();
  }

  // --- Sessions ---

  List<DeepSession> get sessions {
    final sorted = List<DeepSession>.from(_sessions);
    sorted.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return sorted;
  }

  Future<void> addSession(DeepSession session) async {
    _sessions.add(session);

    // Update the associated project stats.
    final project = getProject(session.projectId);
    if (project != null) {
      project.totalSessions++;
      project.totalSeconds += session.durationSeconds;
      _updateStreak(project);
    }

    await _saveProjects();
    await _saveSessions();
    notifyListeners();
  }

  List<DeepSession> sessionsForProject(String projectId) {
    return _sessions
        .where((s) => s.projectId == projectId)
        .toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  // --- Aggregate stats ---

  int get totalSessions => _sessions.length;

  Duration get totalFocusedTime {
    final totalSec =
        _sessions.fold<int>(0, (sum, s) => sum + s.durationSeconds);
    return Duration(seconds: totalSec);
  }

  int get completedOutputs {
    return _sessions.where((s) => s.output.trim().isNotEmpty).length;
  }

  /// Best streak across all projects.
  int get bestStreak {
    if (_projects.isEmpty) return 0;
    return _projects.map((p) => p.streak).reduce((a, b) => a > b ? a : b);
  }

  /// Days since the user's construction start date.
  /// Uses a custom start date if set, otherwise the earliest project creation.
  int get daysSinceStart {
    if (_projects.isEmpty && _constructionStartDate == null) return 0;
    final start = _constructionStartDate ??
        _projects.map((p) => p.createdAt).reduce((a, b) => a.isBefore(b) ? a : b);
    return DateTime.now().difference(start).inDays;
  }

  /// Reset construction days and streaks. Keeps projects and sessions.
  Future<void> resetConstruction() async {
    _constructionStartDate = DateTime.now();
    for (final project in _projects) {
      project.streak = 0;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _constructionStartKey, _constructionStartDate!.toIso8601String());
    await _saveProjects();
    notifyListeners();
  }

  // --- Persistence ---

  Future<void> _saveProjects() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_projectsKey, Project.encodeList(_projects));
  }

  Future<void> _saveSessions() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionsKey, DeepSession.encodeList(_sessions));
  }

  // --- Streak calculation ---

  void _updateStreak(Project project) {
    final projectSessions = _sessions
        .where((s) => s.projectId == project.id)
        .toList();

    if (projectSessions.isEmpty) {
      project.streak = 0;
      return;
    }

    // Collect unique calendar dates with sessions, sorted newest first.
    final dates = projectSessions
        .map((s) => DateTime(
              s.startedAt.year,
              s.startedAt.month,
              s.startedAt.day,
            ))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    // Streak only counts if the most recent session was today or yesterday.
    final daysSinceLastSession =
        todayDate.difference(dates.first).inDays;
    if (daysSinceLastSession > 1) {
      project.streak = 0;
      return;
    }

    int streak = 1;
    for (int i = 1; i < dates.length; i++) {
      if (dates[i - 1].difference(dates[i]).inDays == 1) {
        streak++;
      } else {
        break;
      }
    }
    project.streak = streak;
  }
}
