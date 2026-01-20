import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../config/constants/app_constants.dart';

/// Local key-value storage backed by SharedPreferences.
/// Used for auth flags, user profile, pregnancy, circle of support,
/// notification prefs, and checklist state (offline-first).
class LocalStorage {
  static SharedPreferences? _prefs;
  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;
    _prefs = await SharedPreferences.getInstance();
    _initialized = true;
  }

  static SharedPreferences get _p {
    if (_prefs == null) throw StateError('LocalStorage not initialized. Call LocalStorage.init() in main().');
    return _prefs!;
  }

  // --- Auth ---
  static bool get isLoggedIn => _p.getBool(AppConstants.storageKeyIsLoggedIn) ?? false;
  static Future<void> setLoggedIn(bool value) => _p.setBool(AppConstants.storageKeyIsLoggedIn, value);

  static bool get isGuest => _p.getBool(AppConstants.storageKeyIsGuest) ?? false;
  static Future<void> setGuest(bool value) => _p.setBool(AppConstants.storageKeyIsGuest, value);

  static bool get hasCompletedOnboarding => _p.getBool(AppConstants.storageKeyOnboardingComplete) ?? false;
  static Future<void> setOnboardingComplete(bool value) =>
      _p.setBool(AppConstants.storageKeyOnboardingComplete, value);

  // --- User profile (JSON) ---
  static String? get userJson => _p.getString(AppConstants.storageKeyProfile);
  static Future<void> setUserJson(String? value) =>
      value == null ? _p.remove(AppConstants.storageKeyProfile) : _p.setString(AppConstants.storageKeyProfile, value);

  // --- Pregnancy (JSON) ---
  static String? get pregnancyJson => _p.getString(AppConstants.storageKeyPregnancy);
  static Future<void> setPregnancyJson(String? value) =>
      value == null ? _p.remove(AppConstants.storageKeyPregnancy) : _p.setString(AppConstants.storageKeyPregnancy, value);

  // --- Circle of support (JSON array) ---
  static String? get circleOfSupportJson => _p.getString(AppConstants.storageKeyCircleOfSupport);
  static Future<void> setCircleOfSupportJson(String? value) =>
      value == null ? _p.remove(AppConstants.storageKeyCircleOfSupport) : _p.setString(AppConstants.storageKeyCircleOfSupport, value);

  // --- Notification preferences (JSON) ---
  static String? get notificationPrefsJson => _p.getString(AppConstants.storageKeyNotifications);
  static Future<void> setNotificationPrefsJson(String? value) =>
      value == null ? _p.remove(AppConstants.storageKeyNotifications) : _p.setString(AppConstants.storageKeyNotifications, value);

  // --- Birth checklist: map of itemId -> { "checked": bool, "notes": string } ---
  static String? get checklistJson => _p.getString(AppConstants.storageKeyChecklist);
  static Future<void> setChecklistJson(String? value) =>
      value == null ? _p.remove(AppConstants.storageKeyChecklist) : _p.setString(AppConstants.storageKeyChecklist, value);

  // --- Community posts (JSON array); not cleared on logout ---
  static String get communityPostsJson => _p.getString(AppConstants.storageKeyCommunityPosts) ?? '[]';
  static Future<void> setCommunityPostsJson(String value) =>
      _p.setString(AppConstants.storageKeyCommunityPosts, value);

  // --- Helpers for Map<String,dynamic> ---
  static Map<String, dynamic>? getJsonMap(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as Map<String, dynamic>?;
    } catch (_) {
      return null;
    }
  }

  static List<dynamic>? getJsonList(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return jsonDecode(raw) as List<dynamic>?;
    } catch (_) {
      return null;
    }
  }

  /// Clear all app data (e.g. on logout). Keeps nothing.
  static Future<void> clearAll() async {
    await _p.remove(AppConstants.storageKeyIsLoggedIn);
    await _p.remove(AppConstants.storageKeyIsGuest);
    await _p.remove(AppConstants.storageKeyOnboardingComplete);
    await _p.remove(AppConstants.storageKeyProfile);
    await _p.remove(AppConstants.storageKeyPregnancy);
    await _p.remove(AppConstants.storageKeyCircleOfSupport);
    await _p.remove(AppConstants.storageKeyNotifications);
    await _p.remove(AppConstants.storageKeyChecklist);
    await _p.remove(AppConstants.storageKeyAuth);
  }
}
