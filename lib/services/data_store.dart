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

    // ── DEMO DATA (remove before release) ──
    _projects.clear();
    _sessions.clear();
    _loadDemoData();

    _initialized = true;
    notifyListeners();
  }

  void _loadDemoData() {
    final now = DateTime.now();

    // Projects
    final p1 = Project(
      id: 'demo_1',
      name: 'An\u00e1lise Real \u2014 Rudin',
      category: 'Mathematics',
      goal: 'Completar cap\u00edtulos 1-8 com todos os exerc\u00edcios',
      difficulty: Difficulty.hard,
      createdAt: now.subtract(const Duration(days: 47)),
      totalSessions: 18,
      totalSeconds: 64800, // 18h
      streak: 5,
    );
    final p2 = Project(
      id: 'demo_2',
      name: 'Arquitetura de Apps Flutter',
      category: 'Programming',
      goal: 'Construir app com arquitetura limpa para produ\u00e7\u00e3o',
      difficulty: Difficulty.medium,
      createdAt: now.subtract(const Duration(days: 32)),
      totalSessions: 12,
      totalSeconds: 39600, // 11h
      streak: 3,
    );
    final p3 = Project(
      id: 'demo_3',
      name: 'Medita\u00e7\u00f5es \u2014 Marco Aur\u00e9lio',
      category: 'Philosophy',
      goal: 'Ler e anotar todos os 12 livros',
      difficulty: Difficulty.easy,
      createdAt: now.subtract(const Duration(days: 21)),
      totalSessions: 7,
      totalSeconds: 15120, // 4.2h
      streak: 2,
    );

    _projects = [p1, p2, p3];

    // Sessions spread across several days
    _sessions = [
      // Today
      DeepSession(id: 'd01', projectId: 'demo_1', projectName: p1.name, startedAt: now.subtract(const Duration(hours: 2)), durationSeconds: 5400, workedOn: 'Cap\u00edtulo 6: Sequ\u00eancias e S\u00e9ries de Fun\u00e7\u00f5es', understood: 'Converg\u00eancia uniforme vs converg\u00eancia pontual', output: 'Exerc\u00edcios 6.1-6.5 resolvidos'),
      DeepSession(id: 'd02', projectId: 'demo_2', projectName: p2.name, startedAt: now.subtract(const Duration(hours: 5)), durationSeconds: 3600, workedOn: 'Refatora\u00e7\u00e3o do gerenciamento de estado', understood: 'Tradeoffs do padr\u00e3o singleton com ChangeNotifier', output: 'Implementa\u00e7\u00e3o do FocusGuardProvider'),
      // Ontem
      DeepSession(id: 'd03', projectId: 'demo_1', projectName: p1.name, startedAt: now.subtract(const Duration(days: 1, hours: 3)), durationSeconds: 4200, workedOn: 'Cap\u00edtulo 5: Diferencia\u00e7\u00e3o', understood: 'Demonstra\u00e7\u00e3o do teorema do valor m\u00e9dio', output: 'Exerc\u00edcios 5.10-5.15 completados'),
      DeepSession(id: 'd04', projectId: 'demo_3', projectName: p3.name, startedAt: now.subtract(const Duration(days: 1, hours: 6)), durationSeconds: 2400, workedOn: 'Livro VII \u2014 Medita\u00e7\u00f5es', understood: 'A disciplina do assentimento', output: 'Anota\u00e7\u00f5es dos cap\u00edtulos 7.1-7.22'),
      // 2 dias atr\u00e1s
      DeepSession(id: 'd05', projectId: 'demo_1', projectName: p1.name, startedAt: now.subtract(const Duration(days: 2, hours: 4)), durationSeconds: 3600, workedOn: 'Cap\u00edtulo 5: Diferencia\u00e7\u00e3o', understood: 'Deriva\u00e7\u00e3o da regra de L\'H\u00f4pital', output: 'Exerc\u00edcios 5.1-5.9'),
      DeepSession(id: 'd06', projectId: 'demo_2', projectName: p2.name, startedAt: now.subtract(const Duration(days: 2, hours: 7)), durationSeconds: 4800, workedOn: 'Sistema de temas e modo escuro', understood: 'Padr\u00e3o ThemeExtension no Material 3', output: 'Implementa\u00e7\u00e3o completa do AxiomTheme'),
      // 3 dias atr\u00e1s
      DeepSession(id: 'd07', projectId: 'demo_2', projectName: p2.name, startedAt: now.subtract(const Duration(days: 3, hours: 2)), durationSeconds: 3000, workedOn: 'Arquitetura de navega\u00e7\u00e3o', understood: 'IndexedStack vs Navigator 2.0', output: 'AppShell com navbar de vidro'),
      DeepSession(id: 'd08', projectId: 'demo_3', projectName: p3.name, startedAt: now.subtract(const Duration(days: 3, hours: 5)), durationSeconds: 1800, workedOn: 'Livro VI \u2014 Medita\u00e7\u00f5es', understood: 'A imperman\u00eancia de todas as coisas', output: 'Passagens-chave destacadas'),
      // 5 dias atr\u00e1s
      DeepSession(id: 'd09', projectId: 'demo_1', projectName: p1.name, startedAt: now.subtract(const Duration(days: 5, hours: 3)), durationSeconds: 5400, workedOn: 'Cap\u00edtulo 4: Continuidade', understood: 'Rela\u00e7\u00e3o entre compacidade e continuidade', output: 'Todos os exerc\u00edcios do cap\u00edtulo feitos'),
      // 7 dias atr\u00e1s
      DeepSession(id: 'd10', projectId: 'demo_1', projectName: p1.name, startedAt: now.subtract(const Duration(days: 7, hours: 4)), durationSeconds: 3600, workedOn: 'Cap\u00edtulo 3: Sequ\u00eancias Num\u00e9ricas', understood: 'Sequ\u00eancias de Cauchy em espa\u00e7os m\u00e9tricos', output: 'Notas e exerc\u00edcios 3.1-3.12'),
      // 10 dias atr\u00e1s
      DeepSession(id: 'd11', projectId: 'demo_2', projectName: p2.name, startedAt: now.subtract(const Duration(days: 10, hours: 2)), durationSeconds: 4200, workedOn: 'Camada de persist\u00eancia de dados', understood: 'SharedPreferences para armazenamento leve', output: 'DataStore singleton com serializa\u00e7\u00e3o JSON'),
      // 14 dias atr\u00e1s
      DeepSession(id: 'd12', projectId: 'demo_3', projectName: p3.name, startedAt: now.subtract(const Duration(days: 14, hours: 6)), durationSeconds: 2100, workedOn: 'Livro III \u2014 Medita\u00e7\u00f5es', understood: 'O conceito da cidadela interior', output: 'Reflex\u00f5es pessoais escritas'),
    ];

    // Recalculate streaks
    for (final project in _projects) {
      _updateStreak(project);
    }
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
