import 'package:flutter/material.dart';
import '../models/session.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';

class SessionDetailScreen extends StatelessWidget {
  final DeepSession session;

  const SessionDetailScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final t = LanguageProvider().s;
    final date = session.startedAt;
    final dateStr = '${_monthName(date.month, t.currentLanguage.code)} ${date.day}, ${date.year}';
    final timeStr =
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: Text(t.session)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                session.projectName,
                style: TextStyle(
                  color: ax.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    '$dateStr at $timeStr',
                    style: TextStyle(
                      color: ax.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AxiomTheme.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      session.durationFormatted,
                      style: const TextStyle(
                        color: AxiomTheme.accent,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              if (session.workedOn.isNotEmpty)
                _section(ax, t.whatWasWorkedOn, session.workedOn),
              if (session.understood.isNotEmpty)
                _section(ax, t.whatWasUnderstood, session.understood),
              if (session.output.isNotEmpty)
                _section(ax, t.concreteOutput, session.output),

              if (session.workedOn.isEmpty &&
                  session.understood.isEmpty &&
                  session.output.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: Text(
                      t.noReflection,
                      style: TextStyle(
                        color: ax.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(AxiomColors ax, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: ax.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: ax.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ax.border, width: 0.5),
            ),
            child: Text(
              content,
              style: TextStyle(
                color: ax.textPrimary,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _monthName(int month, String langCode) {
    const monthsByLang = {
      'EN': ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
      'PT': ['Janeiro', 'Fevereiro', 'Mar\u00e7o', 'Abril', 'Maio', 'Junho', 'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'],
      'ES': ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio', 'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'],
      'IT': ['Gennaio', 'Febbraio', 'Marzo', 'Aprile', 'Maggio', 'Giugno', 'Luglio', 'Agosto', 'Settembre', 'Ottobre', 'Novembre', 'Dicembre'],
    };
    final months = monthsByLang[langCode] ?? monthsByLang['EN']!;
    return months[month - 1];
  }
}
