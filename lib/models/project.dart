import 'dart:convert';

/// Available intellectual categories.
const List<String> projectCategories = [
  'Mathematics',
  'Programming',
  'Writing',
  'Philosophy',
  'Reading',
  'Music',
  'Exam Preparation',
  'Research',
  'Other',
];

enum Difficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  final String label;
  const Difficulty(this.label);

  static Difficulty fromString(String s) {
    return Difficulty.values.firstWhere(
      (d) => d.name == s,
      orElse: () => Difficulty.medium,
    );
  }
}

/// Represents an intellectual project the user is building.
class Project {
  final String id;
  String name;
  String category;
  String goal;
  Difficulty difficulty;
  final DateTime createdAt;
  int totalSessions;
  int totalSeconds;
  int streak;

  Project({
    required this.id,
    required this.name,
    required this.category,
    required this.goal,
    required this.difficulty,
    required this.createdAt,
    this.totalSessions = 0,
    this.totalSeconds = 0,
    this.streak = 0,
  });

  Duration get totalTime => Duration(seconds: totalSeconds);

  String get totalTimeFormatted {
    final h = totalTime.inHours;
    final m = totalTime.inMinutes % 60;
    if (h > 0) return '${h}h ${m}m';
    if (m > 0) return '${m}m';
    return '0m';
  }

  /// Progress 0.0–1.0 based on sessions toward a baseline target.
  double get progress {
    const target = 30;
    return (totalSessions / target).clamp(0.0, 1.0);
  }

  // --- Serialization ---

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'goal': goal,
        'difficulty': difficulty.name,
        'createdAt': createdAt.toIso8601String(),
        'totalSessions': totalSessions,
        'totalSeconds': totalSeconds,
        'streak': streak,
      };

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String,
        goal: json['goal'] as String? ?? '',
        difficulty: Difficulty.fromString(json['difficulty'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
        totalSessions: json['totalSessions'] as int? ?? 0,
        totalSeconds: json['totalSeconds'] as int? ?? 0,
        streak: json['streak'] as int? ?? 0,
      );

  static String encodeList(List<Project> list) =>
      jsonEncode(list.map((p) => p.toJson()).toList());

  static List<Project> decodeList(String source) {
    final list = jsonDecode(source) as List;
    return list
        .map((e) => Project.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
