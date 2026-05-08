import 'package:flutter/material.dart';
import '../models/session.dart';
import '../services/data_store.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';
import 'session_detail_screen.dart';

class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final sessions = DataStore().sessions;

    if (sessions.isEmpty) return _emptyState(ax, t);

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
            child: Row(
              children: [
                Text(
                  '${sessions.length} ${t.sessions.toLowerCase()}',
                  style: TextStyle(
                    color: ax.textSecondary,
                    fontSize: 13,
                    letterSpacing: 0.5,
                  ),
                ),
                const Spacer(),
                Text(
                  _totalTime(sessions, t),
                  style: const TextStyle(
                    color: AxiomTheme.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
              itemCount: sessions.length,
              itemBuilder: (context, index) {
                final session = sessions[index];
                final showDateHeader = index == 0 ||
                    !_sameDay(
                        session.startedAt, sessions[index - 1].startedAt);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showDateHeader)
                      Padding(
                        padding: EdgeInsets.only(
                          top: index == 0 ? 8 : 20,
                          bottom: 8,
                          left: 4,
                        ),
                        child: Text(
                          _formatDateHeader(session.startedAt, t),
                          style: TextStyle(
                            color: ax.textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    _sessionTile(context, ax, session),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState(AxiomColors ax, dynamic t) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.timeline_outlined,
                size: 48,
                color: ax.textSecondary,
              ),
              const SizedBox(height: 20),
              Text(
                t.noSessionsYet,
                style: TextStyle(
                  color: ax.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                t.noSessionsDesc,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sessionTile(
      BuildContext context, AxiomColors ax, DeepSession session) {
    final summary = <String>[
      if (session.workedOn.isNotEmpty) session.workedOn,
      if (session.output.isNotEmpty) session.output,
    ].join(' \u2014 ');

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
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: ax.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: ax.border, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    session.projectName,
                    style: TextStyle(
                      color: ax.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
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
            if (summary.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: ax.textSecondary,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _formatDateHeader(DateTime date, dynamic t) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    final diff = today.difference(dateOnly).inDays;

    if (diff == 0) return t.today;
    if (diff == 1) return t.yesterday;

    const monthsByLang = {
      'EN': ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'],
      'PT': ['JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN', 'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ'],
      'ES': ['ENE', 'FEB', 'MAR', 'ABR', 'MAY', 'JUN', 'JUL', 'AGO', 'SEP', 'OCT', 'NOV', 'DIC'],
      'IT': ['GEN', 'FEB', 'MAR', 'APR', 'MAG', 'GIU', 'LUG', 'AGO', 'SET', 'OTT', 'NOV', 'DIC'],
    };
    final langCode = t.currentLanguage.code;
    final months = monthsByLang[langCode] ?? monthsByLang['EN']!;
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _totalTime(List<DeepSession> sessions, dynamic t) {
    final totalMin =
        sessions.fold<int>(0, (sum, s) => sum + s.durationSeconds) ~/ 60;
    if (totalMin >= 60) {
      return '${totalMin ~/ 60}h ${totalMin % 60}m ${t.total}';
    }
    return '${totalMin}m ${t.total}';
  }
}
