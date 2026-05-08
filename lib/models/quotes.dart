import 'dart:math';
import '../l10n/strings.dart';

// Each quote is stored as a key referencing localized strings.
class Quote {
  final String textKey;
  final String author;

  const Quote(this.textKey, this.author);

  /// Get the localized text for this quote.
  String text(AppLanguage lang) {
    final s = S.of(lang);
    return s.get(textKey);
  }
}

const List<Quote> quoteBank = [
  // Aristotle
  Quote('quote_0', 'Aristotle'),
  Quote('quote_1', 'Aristotle'),
  Quote('quote_2', 'Aristotle'),
  Quote('quote_3', 'Aristotle'),
  // Euclid
  Quote('quote_4', 'Euclid'),
  // Seneca
  Quote('quote_5', 'Seneca'),
  Quote('quote_6', 'Seneca'),
  Quote('quote_7', 'Seneca'),
  Quote('quote_8', 'Seneca'),
  Quote('quote_9', 'Seneca'),
  // Plato
  Quote('quote_10', 'Plato'),
  Quote('quote_11', 'Plato'),
  Quote('quote_12', 'Plato'),
  // Marcus Aurelius
  Quote('quote_13', 'Marcus Aurelius'),
  Quote('quote_14', 'Marcus Aurelius'),
  Quote('quote_15', 'Marcus Aurelius'),
  Quote('quote_16', 'Marcus Aurelius'),
  // Pascal
  Quote('quote_17', 'Pascal'),
  Quote('quote_18', 'Pascal'),
  // Newton
  Quote('quote_19', 'Newton'),
  Quote('quote_20', 'Newton'),
  // Gauss
  Quote('quote_21', 'Gauss'),
  Quote('quote_22', 'Gauss'),
  // Leonardo da Vinci
  Quote('quote_23', 'Leonardo da Vinci'),
  Quote('quote_24', 'Leonardo da Vinci'),
  Quote('quote_25', 'Leonardo da Vinci'),
  // Archimedes
  Quote('quote_26', 'Archimedes'),
  // Fibonacci
  Quote('quote_27', 'Fibonacci'),
  // St. Josemaria Escriva
  Quote('quote_28', 'St. Josemaria Escriva'),
  Quote('quote_29', 'St. Josemaria Escriva'),
  Quote('quote_30', 'St. Josemaria Escriva'),
  // Augustine
  Quote('quote_31', 'Augustine'),
  Quote('quote_32', 'Augustine'),
  Quote('quote_33', 'Augustine'),
  // Descartes
  Quote('quote_34', 'Descartes'),
  // Epictetus
  Quote('quote_35', 'Epictetus'),
  Quote('quote_36', 'Epictetus'),
  // Thomas Aquinas
  Quote('quote_37', 'Thomas Aquinas'),
  Quote('quote_38', 'Thomas Aquinas'),
  // Pythagoras
  Quote('quote_39', 'Pythagoras'),
  Quote('quote_40', 'Pythagoras'),
  // Leibniz
  Quote('quote_41', 'Leibniz'),
  // Euler
  Quote('quote_42', 'Euler'),
  // Heraclitus
  Quote('quote_43', 'Heraclitus'),
  Quote('quote_44', 'Heraclitus'),
  // Boethius
  Quote('quote_45', 'Boethius'),
  // Cicero
  Quote('quote_46', 'Cicero'),
  Quote('quote_47', 'Cicero'),
];

/// Returns the quote for today.
/// Uses day-of-year combined with year to avoid multi-year repeats,
/// plus a hash-like shuffle so adjacent days feel unrelated.
Quote dailyQuote() {
  final now = DateTime.now();
  final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
  final seed = now.year * 367 + dayOfYear;
  final rng = Random(seed);
  return quoteBank[rng.nextInt(quoteBank.length)];
}
