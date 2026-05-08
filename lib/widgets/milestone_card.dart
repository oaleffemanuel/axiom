import 'package:flutter/material.dart';
import '../models/milestone.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';

/// Displays a single achievement in a mature, premium card style.
class AchievementCard extends StatelessWidget {
  final Achievement achievement;
  final bool unlocked;

  const AchievementCard({
    super.key,
    required this.achievement,
    required this.unlocked,
  });

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final store = DataStore();
    final progress = achievement.progressPercent(store);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ax.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: unlocked
              ? AxiomTheme.accent.withValues(alpha: 0.35)
              : ax.border,
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          // Icon marker
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: unlocked
                  ? AxiomTheme.accent.withValues(alpha: 0.12)
                  : ax.surfaceLight,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: unlocked
                    ? AxiomTheme.accent.withValues(alpha: 0.3)
                    : ax.border,
                width: 0.5,
              ),
            ),
            child: Center(
              child: Text(
                achievement.icon,
                style: TextStyle(
                  fontSize: 14,
                  color: unlocked
                      ? AxiomTheme.accent
                      : ax.textSecondary.withValues(alpha: 0.4),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.get(achievement.titleKey),
                  style: TextStyle(
                    color: unlocked ? ax.textPrimary : ax.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  t.get(achievement.descriptionKey),
                  style: TextStyle(
                    color: ax.textSecondary.withValues(
                        alpha: unlocked ? 1.0 : 0.5),
                    fontSize: 11,
                  ),
                ),
                if (!unlocked) ...[
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(1.5),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: ax.surfaceLight,
                      color: AxiomTheme.accent.withValues(alpha: 0.5),
                      minHeight: 3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (unlocked)
            Icon(
              Icons.check_circle,
              size: 16,
              color: AxiomTheme.accent,
            )
          else
            Text(
              '${(progress * 100).toInt()}%',
              style: TextStyle(
                color: ax.textSecondary.withValues(alpha: 0.5),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }
}
