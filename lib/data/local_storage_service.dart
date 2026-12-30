import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/favorite.dart';
import '../models/note.dart';
import '../models/user_profile.dart';

/// Single gateway for all on-device persistence via SharedPreferences.
class LocalStorageService {
  static const String _keyFavorites = 'kulineria_favorites';
  static const String _keyNotes = 'kulineria_notes';
  static const String _keyProfile = 'kulineria_profile';
  static const String _keyPassword = 'kulineria_password';
  static const String _keyLoggedIn = 'kulineria_logged_in';
  static const String _keyRememberMe = 'kulineria_remember_me';
  static const String _keyDarkTheme = 'kulineria_dark_theme';
  static const String _keyProfileImagePath = 'profile_image_path';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  // Favorites
  Future<List<Favorite>> loadFavorites() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyFavorites);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => Favorite.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<Favorite> favorites) async {
    final prefs = await _prefs;
    final encoded = jsonEncode(favorites.map((e) => e.toJson()).toList());
    await prefs.setString(_keyFavorites, encoded);
  }

  // Notes
  Future<List<Note>> loadNotes() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyNotes);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => Note.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    final prefs = await _prefs;
    final encoded = jsonEncode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(_keyNotes, encoded);
  }

  // Auth & Profile
  Future<UserProfile?> loadProfile() async {
    final prefs = await _prefs;
    final raw = prefs.getString(_keyProfile);
    if (raw == null || raw.isEmpty) return null;
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await _prefs;
    await prefs.setString(_keyProfile, jsonEncode(profile.toJson()));
  }

  static const String _keyProfileImagePath = 'profile_image_path';

Future<String?> loadProfileImagePath() async {
  final prefs = await _prefs;
  return prefs.getString(_keyProfileImagePath);
}

Future<void> saveProfileImagePath(String path) async {
  final prefs = await _prefs;
  await prefs.setString(_keyProfileImagePath, path);
}

  Future<String?> loadPassword() async {
    final prefs = await _prefs;
    return prefs.getString(_keyPassword);
  }

  Future<void> savePassword(String password) async {
    final prefs = await _prefs;
    await prefs.setString(_keyPassword, password);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyLoggedIn, value);
  }

  Future<bool> isRememberMe() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyRememberMe) ?? true;
  }

  Future<void> setRememberMe(bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyRememberMe, value);
  }

  Future<String?> loadProfileImagePath() async {
    final prefs = await _prefs;
    return prefs.getString(_keyProfileImagePath);
  }

  Future<void> saveProfileImagePath(String path) async {
    final prefs = await _prefs;
    await prefs.setString(_keyProfileImagePath, path);
  }

  Future<void> clearAccountData() async {
    final prefs = await _prefs;
    await prefs.remove(_keyProfile);
    await prefs.remove(_keyPassword);
    await prefs.remove(_keyLoggedIn);
    await prefs.remove(_keyRememberMe);
    await prefs.remove(_keyFavorites);
    await prefs.remove(_keyNotes);
    await prefs.remove(_keyProfileImagePath);
  }

  // Theme
  Future<bool> isDarkTheme() async {
    final prefs = await _prefs;
    return prefs.getBool(_keyDarkTheme) ?? false;
  }

  Future<void> setDarkTheme(bool isDark) async {
    final prefs = await _prefs;
    await prefs.setBool(_keyDarkTheme, isDark);
  }
}
