import 'package:shared_preferences/shared_preferences.dart';
import 'package:stacked/stacked_annotations.dart';

class LocalStorageService implements InitializableDependency {
  static SharedPreferences? _preferences;

  // Key Constants
  static const String _themeColorKey = 'theme_color';
  static const String _isDarkModeKey = 'is_dark_mode';
  static const String _languageKey = 'language';
  static const String _sharedTokenKey = 'shared_token';

  /// Initializes SharedPreferences before the app starts.
  @override
  Future<void> init() async {
    _preferences ??= await SharedPreferences.getInstance();
  }

  // --- Getters and Setters ---

  /// Retrieves the selected theme color value (ARGB int representation).
  int? get themeColor => _getFromDisk(_themeColorKey);

  /// Saves the selected theme color value.
  set themeColor(int? val) => _saveToDisk(_themeColorKey, val);

  /// Retrieves whether dark mode is enabled.
  bool get isDarkMode => _getFromDisk(_isDarkModeKey) ?? true;

  /// Saves whether dark mode is enabled.
  set isDarkMode(bool val) => _saveToDisk(_isDarkModeKey, val);

  /// Retrieves the selected language locale code (e.g. 'en' or 'ms').
  String get language => _getFromDisk(_languageKey) ?? 'en';

  /// Saves the selected language locale code.
  set language(String val) => _saveToDisk(_languageKey, val);

  /// Retrieves the shared authentication token.
  String? get sharedToken => _getFromDisk(_sharedTokenKey);

  /// Saves the shared authentication token.
  set sharedToken(String? val) => _saveToDisk(_sharedTokenKey, val);

  // --- Helpers ---

  dynamic _getFromDisk(String key) {
    return _preferences?.get(key);
  }

  void _saveToDisk(String key, dynamic content) {
    if (content == null) {
      _preferences?.remove(key);
      return;
    }

    if (content is String) {
      _preferences?.setString(key, content);
    } else if (content is bool) {
      _preferences?.setBool(key, content);
    } else if (content is int) {
      _preferences?.setInt(key, content);
    } else if (content is double) {
      _preferences?.setDouble(key, content);
    } else if (content is List<String>) {
      _preferences?.setStringList(key, content);
    }
  }

  /// Clears all stored local keys.
  Future<void> clearAll() async {
    await _preferences?.clear();
  }
}
