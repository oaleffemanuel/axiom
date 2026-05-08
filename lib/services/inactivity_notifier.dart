import 'dart:math';
import '../l10n/strings.dart';

/// Pool of inactivity notification messages.
/// Returns a random localized message for re-engagement.
class InactivityNotifier {
  static const _messageKeys = [
    'inactivity_0',
    'inactivity_1',
    'inactivity_2',
    'inactivity_3',
    'inactivity_4',
    'inactivity_5',
    'inactivity_6',
    'inactivity_7',
  ];

  /// Get a random inactivity message for the given language.
  static String randomMessage(AppLanguage lang) {
    final s = S.of(lang);
    final key = _messageKeys[Random().nextInt(_messageKeys.length)];
    return s.get(key);
  }
}
