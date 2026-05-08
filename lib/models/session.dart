import 'dart:convert';

/// A completed deep work session.
class DeepSession {
  final String id;
  final String projectId;
  final String projectName;
  final DateTime startedAt;
  final int durationSeconds;
  final String workedOn;
  final String understood;
  final String output;

  DeepSession({
    required this.id,
    required this.projectId,
    required this.projectName,
    required this.startedAt,
    required this.durationSeconds,
    required this.workedOn,
    required this.understood,
    required this.output,
  });

  Duration get duration => Duration(seconds: durationSeconds);

  String get durationFormatted {
    final m = duration.inMinutes;
    final s = duration.inSeconds % 60;
    if (m >= 60) return '${m ~/ 60}h ${m % 60}m';
    if (m > 0) return '${m}m ${s}s';
    if (s > 0) return '${s}s';
    return '0s';
  }

  // --- Serialization ---

  Map<String, dynamic> toJson() => {
        'id': id,
        'projectId': projectId,
        'projectName': projectName,
        'startedAt': startedAt.toIso8601String(),
        'durationSeconds': durationSeconds,
        'workedOn': workedOn,
        'understood': understood,
        'output': output,
      };

  factory DeepSession.fromJson(Map<String, dynamic> json) => DeepSession(
        id: json['id'] as String,
        projectId: json['projectId'] as String,
        projectName: json['projectName'] as String,
        startedAt: DateTime.parse(json['startedAt'] as String),
        durationSeconds: json['durationSeconds'] as int? ?? 0,
        workedOn: json['workedOn'] as String? ?? '',
        understood: json['understood'] as String? ?? '',
        output: json['output'] as String? ?? '',
      );

  static String encodeList(List<DeepSession> list) =>
      jsonEncode(list.map((s) => s.toJson()).toList());

  static List<DeepSession> decodeList(String source) {
    final list = jsonDecode(source) as List;
    return list
        .map((e) => DeepSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
