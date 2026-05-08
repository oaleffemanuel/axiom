import 'package:flutter/material.dart';
import '../models/quotes.dart';
import '../services/language_provider.dart';
import '../theme/axiom_theme.dart';

/// Displays a subtle daily intellectual quote, localized.
class QuoteCard extends StatelessWidget {
  final Quote quote;

  const QuoteCard({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    final ax = Theme.of(context).extension<AxiomColors>()!;
    final lang = LanguageProvider().language;
    final text = quote.text(lang);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Text(
            '\u201c$text\u201d',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ax.textSecondary,
              fontSize: 12,
              fontStyle: FontStyle.italic,
              height: 1.5,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\u2014 ${quote.author}',
            style: TextStyle(
              color: ax.textSecondary.withValues(alpha: 0.7),
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
