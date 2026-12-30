import 'dart:io';
import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/local_storage_service.dart';
import '../models/user_profile.dart';

/// Manages local-only authentication and user profile state.
class AuthProvider extends ChangeNotifier {
  AuthProvider(this._storage);

  final LocalStorageService _storage;

  UserProfile? _profile;
  bool _isLoggedIn = false;
  bool _rememberMe = true;
  bool _isInitialized = false;
  String? _profileImagePath;
  String? _errorMessage;
  String? _profileImagePath;

  UserProfile? get profile => _profile;
  bool get isLoggedIn => _isLoggedIn;
  bool get rememberMe => _rememberMe;
  bool get isInitialized => _isInitialized;
  String? get profileImagePath => _profileImagePath;
  String? get errorMessage => _errorMessage;
  String? get profileImagePath => _profileImagePath;
  String? get rememberedEmail => _rememberMe ? _profile?.email : null;

  Future<void> init() async {
    _profile = await _storage.loadProfile();
    _isLoggedIn = await _storage.isLoggedIn();
    _rememberMe = await _storage.isRememberMe();
    _profileImagePath = await _storage.loadProfileImagePath();
    _isInitialized = true;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    _errorMessage = null;
    final savedProfile = await _storage.loadProfile();
    final savedPassword = await _storage.loadPassword();

    if (savedProfile == null || savedPassword == null) {
      _errorMessage = AppStrings.errorAccountNotFound;
      notifyListeners();
      return false;
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (savedProfile.email.toLowerCase() != normalizedEmail ||
        savedPassword != password) {
      _errorMessage = AppStrings.errorWrongCredentials;
      notifyListeners();
      return false;
    }

    _profile = savedProfile;
    _isLoggedIn = true;
    _rememberMe = rememberMe;
    await _storage.setLoggedIn(true);
    await _storage.setRememberMe(rememberMe);
    notifyListeners();
    return true;
  }

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _errorMessage = null;
    final newProfile = UserProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      domicile: '',
    );
    await _storage.saveProfile(newProfile);
    await _storage.savePassword(password);
    await _storage.setLoggedIn(true);
    await _storage.setRememberMe(true);

    _profile = newProfile;
    _isLoggedIn = true;
    _rememberMe = true;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String fullName,
    required String email,
    required String domicile,
  }) async {
    final updated = UserProfile(
      fullName: fullName.trim(),
      email: email.trim(),
      domicile: domicile.trim(),
    );
    _profile = updated;
    await _storage.saveProfile(updated);
    notifyListeners();
  }

  Future<void> updateProfileImage(String newPath) async {
    final oldPath = _profileImagePath;
    _profileImagePath = newPath;
    await _storage.saveProfileImagePath(newPath);
    notifyListeners();
    if (oldPath != null && oldPath != newPath) _deleteFileQuietly(oldPath);
  }

  void _deleteFileQuietly(String path) {
    if (kIsWeb) return;
    try {
      final file = File(path);
      if (file.existsSync()) file.deleteSync();
    } catch (_) {}
  }

  Future<bool> verifyEmailRegistered(String email) async {
    _errorMessage = null;
    final savedProfile = await _storage.loadProfile();
    final savedPassword = await _storage.loadPassword();

    if (savedProfile == null || savedPassword == null) {
      _errorMessage = AppStrings.errorAccountNotFound;
      notifyListeners();
      return false;
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (savedProfile.email.toLowerCase() != normalizedEmail) {
      _errorMessage = AppStrings.errorEmailNotRegistered;
      notifyListeners();
      return false;
    }

    return true;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    _errorMessage = null;
    final savedProfile = await _storage.loadProfile();
    final savedPassword = await _storage.loadPassword();

    if (savedProfile == null || savedPassword == null) {
      _errorMessage = AppStrings.errorAccountNotFound;
      notifyListeners();
      return false;
    }

    final normalizedEmail = email.trim().toLowerCase();
    if (savedProfile.email.toLowerCase() != normalizedEmail) {
      _errorMessage = AppStrings.errorEmailNotRegistered;
      notifyListeners();
      return false;
    }

    await _storage.savePassword(newPassword);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    await _storage.setLoggedIn(false);
    notifyListeners();
  }

  Future<void> deleteAccount() async {
    final oldPath = _profileImagePath;
    if (oldPath != null) _deleteFileQuietly(oldPath);
    _profileImagePath = null;
    await _storage.clearAccountData();
    _profile = null;
    _isLoggedIn = false;
    _rememberMe = true;
    _errorMessage = null;
    notifyListeners();
  }
}
