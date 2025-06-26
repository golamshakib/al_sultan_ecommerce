// ignore_for_file: file_names

import 'dart:developer';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../routes/app_routes.dart';

class AuthService {
  // Keys for SharedPreferences
  static const String _tokenKey = 'token';
  static const String _roleKey = 'user_role';
  static const String _uidKey = "userID";

  // Singleton instance for SharedPreferences
  static late SharedPreferences _preferences;

  // Private variables to hold auth state
  static String? _token;
  static String? _uid;
  static String? _role;

  // Initialize SharedPreferences (call this during app startup)
  static Future<void> init() async {
    try {
      _preferences = await SharedPreferences.getInstance();
      _token = _preferences.getString(_tokenKey);
      _uid = _preferences.getString(_uidKey);
      _role = _preferences.getString(_roleKey);
      log("AuthService initialized | Token: $_token, UID: $_uid, Role: $_role");
    } catch (e) {
      log('Error initializing AuthService: $e', level: 1000, error: e);
    }
  }

  // Check if a token exists
  static bool hasToken() {
    return _preferences.containsKey(_tokenKey);
  }

  // Check if a role exists
  static bool hasRole() {
    return _preferences.containsKey(_roleKey);
  }

  // Save UID to local storage
  static Future<void> saveUID(String uid) async {
    try {
      await _preferences.setString(_uidKey, uid);
      _uid = uid;
      log("Saved UID: $uid");
    } catch (e) {
      log('Error saving UID: $e', level: 1000, error: e);
    }
  }

  // Save token and role to local storage
  static Future<void> saveToken(String token, String role) async {
    try {
      await _preferences.setString(_tokenKey, token);
      await _preferences.setString(_roleKey, role);
      _token = token;
      _role = role;
      log("Saved Token & Role | Token: $token, Role: $role");
    } catch (e) {
      log('Error saving token: $e', level: 1000, error: e);
    }
  }

  // Get the stored token
  static String? get token => _token;

  // Get the stored UID
  static String? get userID => _uid;

  // Get the stored role
  static String? get role => _role;

  // Get token from SharedPreferences (async)
  static Future<String?> getToken() async {
    try {
      return _preferences.getString(_tokenKey);
    } catch (e) {
      log('Error getting token: $e', level: 1000, error: e);
      return null;
    }
  }

  // Get role from SharedPreferences (async)
  static Future<String?> getRole() async {
    try {
      return _preferences.getString(_roleKey);
    } catch (e) {
      log('Error getting role: $e', level: 1000, error: e);
      return null;
    }
  }

  // Clear authentication data (logout)
  static Future<void> logoutUser() async {
    try {
      await _preferences.remove(_tokenKey);
      await _preferences.remove(_roleKey);
      await _preferences.remove(_uidKey);
      _token = null;
      _uid = null;
      _role = null;
      log("User logged out | All auth data cleared");
      await goToLogin();
    } catch (e) {
      log('Error during logout: $e', level: 1000, error: e);
    }
  }

  // Navigate to login screen
  static Future<void> goToLogin() async {
    try {
      log("Redirecting to login screen...");
      Get.offAllNamed(AppRoute.onboardingScreen);
    } catch (e) {
      log('Error navigating to login: $e', level: 1000, error: e);
    }
  }
}
