import 'package:flutter/material.dart';
import '../models/milestone.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';
import '../widgets/milestone_card.dart';

/// Full-screen view of all achievements grouped by category.
class RecordsScreen extends StatelessWidget {
  const RecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final store = DataStore();
    final unlocked = getUnlockedAchievements(store);
    final unlockedIds = unlocked.map((a) => a.id).toSet();

    final categories = [
      (AchievementCategory.focusTime, t.catFocusTime),
      (AchievementCategory.streak, t.catStreak),
      (AchievementCategory.project, t.catProject),
      (AchievementCategory.output, t.catOutput),
      (AchievementCategory.categorySpecific, t.catCategorySpecific),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(t.records)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
          children: [
            // Summary
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                '${unlocked.length} / ${allAchievements.length}',
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 13,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            // Grouped by category
            for (final (cat, label) in categories) ...[
              _categoryHeader(ax, label),
              ...achievementsByCategory(cat).map((a) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: AchievementCard(
                    achievement: a,
                    unlocked: unlockedIds.contains(a.id),
                  ),
                );
              }),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _categoryHeader(AxiomColors ax, String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 10, left: 4),
      child: Text(
        label,
        style: TextStyle(
          color: ax.textSecondary,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
