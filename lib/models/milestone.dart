import '../services/data_store.dart';

/// Achievement category for grouping records.
enum AchievementCategory {
  focusTime,
  streak,
  project,
  output,
  categorySpecific,
}

/// A record/achievement the user can unlock through intellectual work.
class Achievement {
  final String id;
  final String titleKey;
  final String descriptionKey;
  final String icon;
  final AchievementCategory category;
  final double Function(DataStore store) progressValue;
  final double threshold;
  final bool Function(DataStore store) isUnlocked;

  const Achievement({
    required this.id,
    required this.titleKey,
    required this.descriptionKey,
    required this.icon,
    required this.category,
    required this.progressValue,
    required this.threshold,
    required this.isUnlocked,
  });

  double progressPercent(DataStore store) {
    if (threshold <= 0) return isUnlocked(store) ? 1.0 : 0.0;
    return (progressValue(store) / threshold).clamp(0.0, 1.0);
  }
}

// ---------------------------------------------------------------------------
// Focus Time Records
// ---------------------------------------------------------------------------
final List<Achievement> _focusTimeAchievements = [
  Achievement(
    id: 'focus_1h',
    titleKey: 'ach_focus_1h',
    descriptionKey: 'ach_focus_1h_desc',
    icon: '\u269B', // atom
    category: AchievementCategory.focusTime,
    threshold: 60,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 60,
  ),
  Achievement(
    id: 'focus_10h',
    titleKey: 'ach_focus_10h',
    descriptionKey: 'ach_focus_10h_desc',
    icon: '\u0192', // function symbol
    category: AchievementCategory.focusTime,
    threshold: 600,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 600,
  ),
  Achievement(
    id: 'focus_50h',
    titleKey: 'ach_focus_50h',
    descriptionKey: 'ach_focus_50h_desc',
    icon: '\u03A3', // sigma
    category: AchievementCategory.focusTime,
    threshold: 3000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 3000,
  ),
  Achievement(
    id: 'focus_100h',
    titleKey: 'ach_focus_100h',
    descriptionKey: 'ach_focus_100h_desc',
    icon: '\u2234', // therefore
    category: AchievementCategory.focusTime,
    threshold: 6000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 6000,
  ),
  Achievement(
    id: 'focus_250h',
    titleKey: 'ach_focus_250h',
    descriptionKey: 'ach_focus_250h_desc',
    icon: '\u2300', // diameter / architecture
    category: AchievementCategory.focusTime,
    threshold: 15000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 15000,
  ),
  Achievement(
    id: 'focus_500h',
    titleKey: 'ach_focus_500h',
    descriptionKey: 'ach_focus_500h_desc',
    icon: '\u2318', // command / place of interest
    category: AchievementCategory.focusTime,
    threshold: 30000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 30000,
  ),
  Achievement(
    id: 'focus_1000h',
    titleKey: 'ach_focus_1000h',
    descriptionKey: 'ach_focus_1000h_desc',
    icon: '\u2261', // triple bar / identity
    category: AchievementCategory.focusTime,
    threshold: 60000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 60000,
  ),
  Achievement(
    id: 'focus_2500h',
    titleKey: 'ach_focus_2500h',
    descriptionKey: 'ach_focus_2500h_desc',
    icon: '\u221E', // infinity
    category: AchievementCategory.focusTime,
    threshold: 150000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 150000,
  ),
  Achievement(
    id: 'focus_5000h',
    titleKey: 'ach_focus_5000h',
    descriptionKey: 'ach_focus_5000h_desc',
    icon: '\u2605', // star
    category: AchievementCategory.focusTime,
    threshold: 300000,
    progressValue: (s) => s.totalFocusedTime.inMinutes.toDouble(),
    isUnlocked: (s) => s.totalFocusedTime.inMinutes >= 300000,
  ),
];

// ---------------------------------------------------------------------------
// Streak Records
// ---------------------------------------------------------------------------
final List<Achievement> _streakAchievements = [
  Achievement(
    id: 'streak_3',
    titleKey: 'ach_streak_3',
    descriptionKey: 'ach_streak_3_desc',
    icon: '\u25B3', // triangle
    category: AchievementCategory.streak,
    threshold: 3,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 3,
  ),
  Achievement(
    id: 'streak_7',
    titleKey: 'ach_streak_7',
    descriptionKey: 'ach_streak_7_desc',
    icon: '\u25C7', // diamond outline
    category: AchievementCategory.streak,
    threshold: 7,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 7,
  ),
  Achievement(
    id: 'streak_14',
    titleKey: 'ach_streak_14',
    descriptionKey: 'ach_streak_14_desc',
    icon: '\u2394', // software function
    category: AchievementCategory.streak,
    threshold: 14,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 14,
  ),
  Achievement(
    id: 'streak_30',
    titleKey: 'ach_streak_30',
    descriptionKey: 'ach_streak_30_desc',
    icon: '\u2316', // position indicator
    category: AchievementCategory.streak,
    threshold: 30,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 30,
  ),
  Achievement(
    id: 'streak_100',
    titleKey: 'ach_streak_100',
    descriptionKey: 'ach_streak_100_desc',
    icon: '\u2328', // keyboard
    category: AchievementCategory.streak,
    threshold: 100,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 100,
  ),
  Achievement(
    id: 'streak_365',
    titleKey: 'ach_streak_365',
    descriptionKey: 'ach_streak_365_desc',
    icon: '\u2609', // sun
    category: AchievementCategory.streak,
    threshold: 365,
    progressValue: (s) => s.bestStreak.toDouble(),
    isUnlocked: (s) => s.bestStreak >= 365,
  ),
];

// ---------------------------------------------------------------------------
// Project Records
// ---------------------------------------------------------------------------
final List<Achievement> _projectAchievements = [
  Achievement(
    id: 'proj_1',
    titleKey: 'ach_proj_1',
    descriptionKey: 'ach_proj_1_desc',
    icon: '\u2302', // house / foundation
    category: AchievementCategory.project,
    threshold: 1,
    progressValue: (s) => s.projects.length.toDouble(),
    isUnlocked: (s) => s.projects.isNotEmpty,
  ),
  Achievement(
    id: 'proj_3',
    titleKey: 'ach_proj_3',
    descriptionKey: 'ach_proj_3_desc',
    icon: '\u2229', // intersection
    category: AchievementCategory.project,
    threshold: 3,
    progressValue: (s) => s.projects.length.toDouble(),
    isUnlocked: (s) => s.projects.length >= 3,
  ),
  Achievement(
    id: 'proj_complete_1',
    titleKey: 'ach_proj_complete_1',
    descriptionKey: 'ach_proj_complete_1_desc',
    icon: '\u2713', // check mark
    category: AchievementCategory.project,
    threshold: 1,
    progressValue: (s) =>
        s.projects.where((p) => p.progress >= 1.0).length.toDouble(),
    isUnlocked: (s) => s.projects.any((p) => p.progress >= 1.0),
  ),
  Achievement(
    id: 'proj_complete_5',
    titleKey: 'ach_proj_complete_5',
    descriptionKey: 'ach_proj_complete_5_desc',
    icon: '\u2227', // logical and
    category: AchievementCategory.project,
    threshold: 5,
    progressValue: (s) =>
        s.projects.where((p) => p.progress >= 1.0).length.toDouble(),
    isUnlocked: (s) =>
        s.projects.where((p) => p.progress >= 1.0).length >= 5,
  ),
  Achievement(
    id: 'proj_complete_10',
    titleKey: 'ach_proj_complete_10',
    descriptionKey: 'ach_proj_complete_10_desc',
    icon: '\u2200', // for all
    category: AchievementCategory.project,
    threshold: 10,
    progressValue: (s) =>
        s.projects.where((p) => p.progress >= 1.0).length.toDouble(),
    isUnlocked: (s) =>
        s.projects.where((p) => p.progress >= 1.0).length >= 10,
  ),
];

// ---------------------------------------------------------------------------
// Output Records
// ---------------------------------------------------------------------------
final List<Achievement> _outputAchievements = [
  Achievement(
    id: 'output_1',
    titleKey: 'ach_output_1',
    descriptionKey: 'ach_output_1_desc',
    icon: '\u270E', // pencil
    category: AchievementCategory.output,
    threshold: 1,
    progressValue: (s) => s.completedOutputs.toDouble(),
    isUnlocked: (s) => s.completedOutputs >= 1,
  ),
  Achievement(
    id: 'output_10',
    titleKey: 'ach_output_10',
    descriptionKey: 'ach_output_10_desc',
    icon: '\u2211', // summation
    category: AchievementCategory.output,
    threshold: 10,
    progressValue: (s) => s.completedOutputs.toDouble(),
    isUnlocked: (s) => s.completedOutputs >= 10,
  ),
  Achievement(
    id: 'output_50',
    titleKey: 'ach_output_50',
    descriptionKey: 'ach_output_50_desc',
    icon: '\u222B', // integral
    category: AchievementCategory.output,
    threshold: 50,
    progressValue: (s) => s.completedOutputs.toDouble(),
    isUnlocked: (s) => s.completedOutputs >= 50,
  ),
  Achievement(
    id: 'output_100',
    titleKey: 'ach_output_100',
    descriptionKey: 'ach_output_100_desc',
    icon: '\u2203', // there exists
    category: AchievementCategory.output,
    threshold: 100,
    progressValue: (s) => s.completedOutputs.toDouble(),
    isUnlocked: (s) => s.completedOutputs >= 100,
  ),
];

// ---------------------------------------------------------------------------
// Category-Specific Records (per project category, 100h/500h/1000h)
// ---------------------------------------------------------------------------
double _categoryHours(DataStore s, String category) {
  final totalSec = s.projects
      .where((p) => p.category == category)
      .fold<int>(0, (sum, p) => sum + p.totalSeconds);
  return totalSec / 3600.0;
}

final List<Achievement> _categorySpecificAchievements = [
  // Mathematics
  Achievement(
    id: 'cat_math_100',
    titleKey: 'ach_cat_math_100',
    descriptionKey: 'ach_cat_math_100_desc',
    icon: '\u2220', // angle
    category: AchievementCategory.categorySpecific,
    threshold: 100,
    progressValue: (s) => _categoryHours(s, 'Mathematics'),
    isUnlocked: (s) => _categoryHours(s, 'Mathematics') >= 100,
  ),
  Achievement(
    id: 'cat_math_500',
    titleKey: 'ach_cat_math_500',
    descriptionKey: 'ach_cat_math_500_desc',
    icon: '\u03C0', // pi
    category: AchievementCategory.categorySpecific,
    threshold: 500,
    progressValue: (s) => _categoryHours(s, 'Mathematics'),
    isUnlocked: (s) => _categoryHours(s, 'Mathematics') >= 500,
  ),
  Achievement(
    id: 'cat_math_1000',
    titleKey: 'ach_cat_math_1000',
    descriptionKey: 'ach_cat_math_1000_desc',
    icon: '\u2261', // triple bar
    category: AchievementCategory.categorySpecific,
    threshold: 1000,
    progressValue: (s) => _categoryHours(s, 'Mathematics'),
    isUnlocked: (s) => _categoryHours(s, 'Mathematics') >= 1000,
  ),
  // Programming
  Achievement(
    id: 'cat_prog_100',
    titleKey: 'ach_cat_prog_100',
    descriptionKey: 'ach_cat_prog_100_desc',
    icon: '\u2318', // command
    category: AchievementCategory.categorySpecific,
    threshold: 100,
    progressValue: (s) => _categoryHours(s, 'Programming'),
    isUnlocked: (s) => _categoryHours(s, 'Programming') >= 100,
  ),
  Achievement(
    id: 'cat_prog_500',
    titleKey: 'ach_cat_prog_500',
    descriptionKey: 'ach_cat_prog_500_desc',
    icon: '\u2325', // option key
    category: AchievementCategory.categorySpecific,
    threshold: 500,
    progressValue: (s) => _categoryHours(s, 'Programming'),
    isUnlocked: (s) => _categoryHours(s, 'Programming') >= 500,
  ),
  Achievement(
    id: 'cat_prog_1000',
    titleKey: 'ach_cat_prog_1000',
    descriptionKey: 'ach_cat_prog_1000_desc',
    icon: '\u2328', // keyboard
    category: AchievementCategory.categorySpecific,
    threshold: 1000,
    progressValue: (s) => _categoryHours(s, 'Programming'),
    isUnlocked: (s) => _categoryHours(s, 'Programming') >= 1000,
  ),
  // Writing
  Achievement(
    id: 'cat_write_100',
    titleKey: 'ach_cat_write_100',
    descriptionKey: 'ach_cat_write_100_desc',
    icon: '\u270E', // pencil
    category: AchievementCategory.categorySpecific,
    threshold: 100,
    progressValue: (s) => _categoryHours(s, 'Writing'),
    isUnlocked: (s) => _categoryHours(s, 'Writing') >= 100,
  ),
  Achievement(
    id: 'cat_write_500',
    titleKey: 'ach_cat_write_500',
    descriptionKey: 'ach_cat_write_500_desc',
    icon: '\u2710', // upper-right pencil
    category: AchievementCategory.categorySpecific,
    threshold: 500,
    progressValue: (s) => _categoryHours(s, 'Writing'),
    isUnlocked: (s) => _categoryHours(s, 'Writing') >= 500,
  ),
  Achievement(
    id: 'cat_write_1000',
    titleKey: 'ach_cat_write_1000',
    descriptionKey: 'ach_cat_write_1000_desc',
    icon: '\u2712', // black nib
    category: AchievementCategory.categorySpecific,
    threshold: 1000,
    progressValue: (s) => _categoryHours(s, 'Writing'),
    isUnlocked: (s) => _categoryHours(s, 'Writing') >= 1000,
  ),
  // Philosophy
  Achievement(
    id: 'cat_phil_100',
    titleKey: 'ach_cat_phil_100',
    descriptionKey: 'ach_cat_phil_100_desc',
    icon: '\u2641', // earth
    category: AchievementCategory.categorySpecific,
    threshold: 100,
    progressValue: (s) => _categoryHours(s, 'Philosophy'),
    isUnlocked: (s) => _categoryHours(s, 'Philosophy') >= 100,
  ),
  Achievement(
    id: 'cat_phil_500',
    titleKey: 'ach_cat_phil_500',
    descriptionKey: 'ach_cat_phil_500_desc',
    icon: '\u2642', // mars
    category: AchievementCategory.categorySpecific,
    threshold: 500,
    progressValue: (s) => _categoryHours(s, 'Philosophy'),
    isUnlocked: (s) => _categoryHours(s, 'Philosophy') >= 500,
  ),
  Achievement(
    id: 'cat_phil_1000',
    titleKey: 'ach_cat_phil_1000',
    descriptionKey: 'ach_cat_phil_1000_desc',
    icon: '\u2644', // saturn
    category: AchievementCategory.categorySpecific,
    threshold: 1000,
    progressValue: (s) => _categoryHours(s, 'Philosophy'),
    isUnlocked: (s) => _categoryHours(s, 'Philosophy') >= 1000,
  ),
  // Reading
  Achievement(
    id: 'cat_read_100',
    titleKey: 'ach_cat_read_100',
    descriptionKey: 'ach_cat_read_100_desc',
    icon: '\u2689', // circled dot bold
    category: AchievementCategory.categorySpecific,
    threshold: 100,
    progressValue: (s) => _categoryHours(s, 'Reading'),
    isUnlocked: (s) => _categoryHours(s, 'Reading') >= 100,
  ),
  Achievement(
    id: 'cat_read_500',
    titleKey: 'ach_cat_read_500',
    descriptionKey: 'ach_cat_read_500_desc',
    icon: '\u268A', // monogram yin
    category: AchievementCategory.categorySpecific,
    threshold: 500,
    progressValue: (s) => _categoryHours(s, 'Reading'),
    isUnlocked: (s) => _categoryHours(s, 'Reading') >= 500,
  ),
  Achievement(
    id: 'cat_read_1000',
    titleKey: 'ach_cat_read_1000',
    descriptionKey: 'ach_cat_read_1000_desc',
    icon: '\u2638', // wheel of dharma
    category: AchievementCategory.categorySpecific,
    threshold: 1000,
    progressValue: (s) => _categoryHours(s, 'Reading'),
    isUnlocked: (s) => _categoryHours(s, 'Reading') >= 1000,
  ),
];

// ---------------------------------------------------------------------------
// Public API
// ---------------------------------------------------------------------------

/// All achievements, ordered by category then progression.
final List<Achievement> allAchievements = [
  ..._focusTimeAchievements,
  ..._streakAchievements,
  ..._projectAchievements,
  ..._outputAchievements,
  ..._categorySpecificAchievements,
];

/// Achievements filtered by category.
List<Achievement> achievementsByCategory(AchievementCategory cat) {
  return allAchievements.where((a) => a.category == cat).toList();
}

/// All unlocked achievements.
List<Achievement> getUnlockedAchievements(DataStore store) {
  return allAchievements.where((a) => a.isUnlocked(store)).toList();
}

/// Next achievement to unlock (first locked one in order).
Achievement? getNextAchievement(DataStore store) {
  for (final a in allAchievements) {
    if (!a.isUnlocked(store)) return a;
  }
  return null;
}

/// Latest unlocked achievement (last one that is unlocked in order).
Achievement? getLatestUnlocked(DataStore store) {
  Achievement? latest;
  for (final a in allAchievements) {
    if (a.isUnlocked(store)) latest = a;
  }
  return latest;
}
