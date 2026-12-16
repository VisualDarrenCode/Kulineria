import 'package:material_ui/material_ui.dart';

import '../data/local_storage_service.dart';

/// Manages light/dark theme mode with local persistence.
class ThemeProvider extends ChangeNotifier {
  ThemeProvider(this._storage);

  final LocalStorageService _storage;
  bool _isDark = false;

  bool get isDark => _isDark;
  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  Future<void> init() async {
    _isDark = await _storage.isDarkTheme();
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    notifyListeners();
    await _storage.setDarkTheme(_isDark);
  }
}
