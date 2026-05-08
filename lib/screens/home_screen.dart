import 'package:flutter/material.dart';
import '../models/milestone.dart';
import '../models/project.dart';
import '../models/quote_repository.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';
import 'project_detail_screen.dart';
import 'records_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onStartSession;
  final VoidCallback onCreateProject;
  final VoidCallback onViewAllProjects;

  const HomeScreen({
    super.key,
    required this.onStartSession,
    required this.onCreateProject,
    required this.onViewAllProjects,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late QuoteItem _currentQuote;

  @override
  void initState() {
    super.initState();
    _currentQuote = dailyQuote();
  }

  void _changeQuote() {
    setState(() {
      _currentQuote = randomQuote(exclude: _currentQuote);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = LanguageProvider().s;
    final lang = LanguageProvider().language;
    final store = DataStore();
    final bottomPad = MediaQuery.of(context).padding.bottom;

    final hours = store.totalFocusedTime.inMinutes / 60;
    final bestStreak = store.projects.isEmpty ? 0 : store.bestStreak;

    final topProjects = List.of(store.projects)
      ..sort((a, b) => b.totalSeconds.compareTo(a.totalSeconds));
    final topProject = topProjects.isNotEmpty ? topProjects.first : null;

    final nextAch = getNextAchievement(store);
    final latestAch = getLatestUnlocked(store);
    final unlockedCount = getUnlockedAchievements(store).length;
    final displayAch = latestAch ?? nextAch;
    final displayIsUnlocked = latestAch != null;

    // Glass navbar: 56px height + 28px bottom margin = 84px total.
    final navBarTotal = 84.0 + bottomPad;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 12, 24, navBarTotal + 8),
        child: Column(
          children: [
            // ── 1. Header ──
            Text(
              'AXIOM',
              style: TextStyle(
                color: ax.textSecondary.withValues(alpha: 0.5),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 8,
              ),
            ),

            const SizedBox(height: 16),

            // ── 2. Day counter with ring ──
            _DayCounter(
              ax: ax,
              isDark: isDark,
              days: store.daysSinceStart,
              subtitle: t.daysInConstruction,
            ),

            const SizedBox(height: 16),

            // ── 3. Stats row ──
            _StatsRow(
              ax: ax,
              isDark: isDark,
              sessions: store.totalSessions,
              hours: hours,
              outputs: store.completedOutputs,
              streak: bestStreak,
              t: t,
            ),

            const SizedBox(height: 10),

            // ── 4. Current project card (clickable) ──
            if (topProject != null)
              _CurrentProjectCard(
                ax: ax,
                isDark: isDark,
                project: topProject,
                t: t,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ProjectDetailScreen(project: topProject),
                    ),
                  );
                },
              ),

            if (topProject != null) const SizedBox(height: 8),

            // ── 5. Records card ──
            if (displayAch != null)
              _RecordPreviewCard(
                ax: ax,
                isDark: isDark,
                achievement: displayAch,
                isUnlocked: displayIsUnlocked,
                unlockedCount: unlockedCount,
                store: store,
                t: t,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const RecordsScreen()),
                ),
              ),

            // ── Flexible spacer to push quote + buttons down ──
            const Spacer(),

            // ── 6. Quote (tap to change) ──
            _QuoteText(
              ax: ax,
              quote: _currentQuote,
              lang: lang,
              onTap: _changeQuote,
            ),

            const SizedBox(height: 16),

            // ── 7. Action buttons ──
            _HomeActionButtons(
              ax: ax,
              isDark: isDark,
              hasProjects: store.projects.isNotEmpty,
              onStartSession: widget.onStartSession,
              onCreateProject: widget.onCreateProject,
              t: t,
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 2. DAY COUNTER — large number with subtle ring
// =============================================================================
class _DayCounter extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final int days;
  final String subtitle;

  const _DayCounter({
    required this.ax,
    required this.isDark,
    required this.days,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Subtle outer ring
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AxiomTheme.accent
                        .withValues(alpha: isDark ? 0.18 : 0.14),
                    width: 1,
                  ),
                ),
              ),
              // Inner ring
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ax.border.withValues(alpha: 0.25),
                    width: 0.5,
                  ),
                ),
              ),
              // Number
              Text(
                '$days',
                style: TextStyle(
                  color: ax.textPrimary,
                  fontSize: 40,
                  fontWeight: FontWeight.w100,
                  letterSpacing: -1,
                  height: 1,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyle(
            color: ax.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 2.5,
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// 3. STATS ROW — 4 compact tiles
// =============================================================================
class _StatsRow extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final int sessions;
  final double hours;
  final int outputs;
  final int streak;
  final dynamic t;

  const _StatsRow({
    required this.ax,
    required this.isDark,
    required this.sessions,
    required this.hours,
    required this.outputs,
    required this.streak,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatTile(ax: ax, isDark: isDark, icon: Icons.layers_outlined, value: '$sessions', label: t.sessions),
        const SizedBox(width: 8),
        _StatTile(ax: ax, isDark: isDark, icon: Icons.schedule_outlined, value: hours.toStringAsFixed(1), label: t.hours),
        const SizedBox(width: 8),
        _StatTile(ax: ax, isDark: isDark, icon: Icons.edit_note_outlined, value: '$outputs', label: t.outputs),
        const SizedBox(width: 8),
        _StatTile(ax: ax, isDark: isDark, icon: Icons.local_fire_department_outlined, value: '${streak}d', label: t.streak),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final IconData icon;
  final String value;
  final String label;

  const _StatTile({
    required this.ax,
    required this.isDark,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.03) : ax.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : ax.border,
            width: 0.5,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 13, color: AxiomTheme.accent.withValues(alpha: 0.6)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: ax.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w300,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: ax.textSecondary.withValues(alpha: 0.5),
                fontSize: 7,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 4. CURRENT PROJECT CARD — compact, clickable
// =============================================================================
class _CurrentProjectCard extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final Project project;
  final dynamic t;
  final VoidCallback onTap;

  const _CurrentProjectCard({
    required this.ax,
    required this.isDark,
    required this.project,
    required this.t,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hrs = (project.totalSeconds / 3600).toStringAsFixed(1);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.03) : ax.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : ax.border,
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  t.currentFocus,
                  style: TextStyle(
                    color: ax.textSecondary.withValues(alpha: 0.5),
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                  ),
                ),
                const Spacer(),
                Text(
                  '${hrs}h',
                  style: TextStyle(
                    color: AxiomTheme.accent.withValues(alpha: 0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right,
                  size: 14,
                  color: ax.textSecondary.withValues(alpha: 0.3),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              project.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ax.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: project.progress,
                backgroundColor: isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : ax.surfaceLight,
                color: AxiomTheme.accent.withValues(alpha: 0.5),
                minHeight: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 5. RECORD PREVIEW CARD — compact achievement preview
// =============================================================================
class _RecordPreviewCard extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final Achievement achievement;
  final bool isUnlocked;
  final int unlockedCount;
  final DataStore store;
  final dynamic t;
  final VoidCallback onTap;

  const _RecordPreviewCard({
    required this.ax,
    required this.isDark,
    required this.achievement,
    required this.isUnlocked,
    required this.unlockedCount,
    required this.store,
    required this.t,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withValues(alpha: 0.03) : ax.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : ax.border,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: isUnlocked
                    ? AxiomTheme.accent.withValues(alpha: 0.1)
                    : isDark
                        ? Colors.white.withValues(alpha: 0.04)
                        : ax.surfaceLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  achievement.icon,
                  style: TextStyle(
                    fontSize: 14,
                    color: isUnlocked
                        ? AxiomTheme.accent
                        : ax.textSecondary.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Title + label
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.records.toUpperCase(),
                    style: TextStyle(
                      color: ax.textSecondary.withValues(alpha: 0.4),
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    t.get(achievement.titleKey),
                    style: TextStyle(
                      color: ax.textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            // Progress count + arrow
            Text(
              '$unlockedCount/${allAchievements.length}',
              style: TextStyle(
                color: ax.textSecondary.withValues(alpha: 0.4),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right,
              size: 14,
              color: ax.textSecondary.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 6. QUOTE TEXT — subtle, compact, tappable
// =============================================================================
class _QuoteText extends StatelessWidget {
  final AxiomColors ax;
  final QuoteItem quote;
  final dynamic lang;
  final VoidCallback onTap;

  const _QuoteText({
    required this.ax,
    required this.quote,
    required this.lang,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            Text(
              '\u201c${quote.text(lang)}\u201d',
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: ax.textSecondary.withValues(alpha: 0.6),
                fontSize: 12,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '\u2014 ${quote.author}',
                  style: TextStyle(
                    color: ax.textSecondary.withValues(alpha: 0.35),
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.refresh_rounded,
                  size: 10,
                  color: ax.textSecondary.withValues(alpha: 0.25),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// 7. ACTION BUTTONS — primary + secondary
// =============================================================================
class _HomeActionButtons extends StatelessWidget {
  final AxiomColors ax;
  final bool isDark;
  final bool hasProjects;
  final VoidCallback onStartSession;
  final VoidCallback onCreateProject;
  final dynamic t;

  const _HomeActionButtons({
    required this.ax,
    required this.isDark,
    required this.hasProjects,
    required this.onStartSession,
    required this.onCreateProject,
    required this.t,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Primary button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: GestureDetector(
            onTap: hasProjects ? onStartSession : onCreateProject,
            child: Container(
              decoration: BoxDecoration(
                color: AxiomTheme.accent.withValues(alpha: isDark ? 0.18 : 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AxiomTheme.accent.withValues(alpha: isDark ? 0.3 : 0.2),
                  width: 0.5,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    hasProjects ? Icons.play_arrow_rounded : Icons.add_rounded,
                    size: 18,
                    color: isDark ? AxiomTheme.accentLight : AxiomTheme.accent,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    hasProjects ? t.startDeepSession : t.createProject,
                    style: TextStyle(
                      color: isDark ? AxiomTheme.accentLight : AxiomTheme.accent,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Secondary button only when projects exist
        if (hasProjects) ...[
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: GestureDetector(
              onTap: onCreateProject,
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.03)
                      : ax.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.06)
                        : ax.border,
                    width: 0.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_rounded,
                      size: 16,
                      color: ax.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      t.createProject,
                      style: TextStyle(
                        color: ax.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
