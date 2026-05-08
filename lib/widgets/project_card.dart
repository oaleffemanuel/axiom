import 'package:flutter/material.dart';
import '../models/project.dart';
import '../theme/axiom_theme.dart';

/// Card displaying a project's summary in the projects list.
class ProjectCard extends StatelessWidget {
  final Project project;
  final VoidCallback? onTap;

  const ProjectCard({super.key, required this.project, this.onTap});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    project.name,
                    style: TextStyle(
                      color: ax.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: ax.surfaceLight,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: ax.border, width: 0.5),
                  ),
                  child: Text(
                    project.category,
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: project.progress,
                backgroundColor: ax.surfaceLight,
                color: AxiomTheme.accent,
                minHeight: 3,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _miniStat(ax, Icons.local_fire_department_outlined,
                    '${project.streak}d streak'),
                const SizedBox(width: 20),
                _miniStat(ax, Icons.play_circle_outline,
                    '${project.totalSessions} sessions'),
                const Spacer(),
                Text(
                  '${(project.progress * 100).toInt()}%',
                  style: const TextStyle(
                    color: AxiomTheme.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniStat(AxiomColors ax, IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: ax.textSecondary),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: ax.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
