import 'package:flutter/material.dart';
import '../models/project.dart';
import '../models/session.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';
import 'session_detail_screen.dart';

class ProjectDetailScreen extends StatelessWidget {
  final Project project;

  const ProjectDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final sessions = DataStore().sessionsForProject(project.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(project.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 20),
            color: ax.textSecondary,
            onPressed: () => _confirmDelete(context, ax, t),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _badge(ax, project.category),
                  const SizedBox(width: 8),
                  _badge(ax, project.difficulty.label),
                ],
              ),

              if (project.goal.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  t.goal,
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  project.goal,
                  style: TextStyle(
                    color: ax.textPrimary,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],

              const SizedBox(height: 28),

              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: project.progress,
                  backgroundColor: ax.surfaceLight,
                  color: AxiomTheme.accent,
                  minHeight: 3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${(project.progress * 100).toInt()}% ${t.towardMilestone}',
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [
                  _statColumn(ax, t.streak, '${project.streak}d'),
                  _statColumn(ax, t.sessions, '${project.totalSessions}'),
                  _statColumn(ax, t.hours, project.totalTimeFormatted),
                ],
              ),

              const SizedBox(height: 32),

              Row(
                children: [
                  Text(
                    t.sessionHistory,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${sessions.length}',
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (sessions.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    t.noSessionsForProject,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                )
              else
                ...sessions.map((s) => _sessionItem(context, ax, s)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(AxiomColors ax, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: ax.surfaceLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: ax.border, width: 0.5),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: ax.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _statColumn(AxiomColors ax, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: ax.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label.toUpperCase(),
              style: TextStyle(
                color: ax.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sessionItem(
      BuildContext context, AxiomColors ax, DeepSession session) {
    final date = session.startedAt;
    final dateStr =
        '${date.month}/${date.day} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SessionDetailScreen(session: session),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateStr,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  if (session.workedOn.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      session.workedOn,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ax.textPrimary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Text(
              session.durationFormatted,
              style: const TextStyle(
                color: AxiomTheme.accent,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AxiomColors ax, dynamic t) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ax.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: ax.border, width: 0.5),
        ),
        title: Text(
          t.deleteProject,
          style: TextStyle(color: ax.textPrimary, fontSize: 18),
        ),
        content: Text(
          t.deleteProjectConfirm,
          style: TextStyle(
            color: ax.textSecondary,
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              t.cancel,
              style: TextStyle(color: ax.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              DataStore().deleteProject(project.id);
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(
              t.delete,
              style: const TextStyle(color: AxiomTheme.error),
            ),
          ),
        ],
      ),
    );
  }
}
