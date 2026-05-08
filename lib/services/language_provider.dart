import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/strings.dart';

/// Manages app language selection. Persists to SharedPreferences.
class LanguageProvider extends ChangeNotifier {
  static final LanguageProvider _instance = LanguageProvider._();
  factory LanguageProvider() => _instance;
  LanguageProvider._();

  static const _key = 'axiom_language';

  AppLanguage _language = AppLanguage.en;
  AppLanguage get language => _language;

  /// Shortcut to get the current string accessor.
  S get s => S.of(_language);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    if (saved != null) {
      _language = AppLanguage.fromCode(saved);
    }
  }

  Future<void> setLanguage(AppLanguage lang) async {
    if (_language == lang) return;
    _language = lang;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, lang.code);
  }
}
