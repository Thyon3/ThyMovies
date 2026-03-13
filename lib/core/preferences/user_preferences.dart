import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Advanced user preferences management system
/// 
/// This service provides comprehensive user preference management
/// with type safety, validation, and persistence
class UserPreferencesService {
  static final UserPreferencesService _instance = UserPreferencesService._internal();
  
  factory UserPreferencesService() => _instance;
  
  UserPreferencesService._internal();

  SharedPreferences? _prefs;

  /// Initialize the preferences service
  Future<void> initialize() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  /// Ensure preferences are initialized
  Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // Theme Preferences
  Future<bool> get isDarkMode async {
    final pref = await prefs;
    return pref.getBool('is_dark_mode') ?? false;
  }

  Future<void> setDarkMode(bool value) async {
    final pref = await prefs;
    await pref.setBool('is_dark_mode', value);
  }

  Future<bool> get useSystemTheme async {
    final pref = await prefs;
    return pref.getBool('use_system_theme') ?? true;
  }

  Future<void> setUseSystemTheme(bool value) async {
    final pref = await prefs;
    await pref.setBool('use_system_theme', value);
  }

  Future<String> get accentColor async {
    final pref = await prefs;
    return pref.getString('accent_color') ?? '#6750A4';
  }

  Future<void> setAccentColor(String value) async {
    final pref = await prefs;
    await pref.setString('accent_color', value);
  }

  // Language Preferences
  Future<String> get language async {
    final pref = await prefs;
    return pref.getString('language') ?? 'en';
  }

  Future<void> setLanguage(String value) async {
    final pref = await prefs;
    await pref.setString('language', value);
  }

  // Notification Preferences
  Future<bool> get pushNotificationsEnabled async {
    final pref = await prefs;
    return pref.getBool('push_notifications_enabled') ?? true;
  }

  Future<void> setPushNotificationsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('push_notifications_enabled', value);
  }

  Future<bool> get emailNotificationsEnabled async {
    final pref = await prefs;
    return pref.getBool('email_notifications_enabled') ?? true;
  }

  Future<void> setEmailNotificationsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('email_notifications_enabled', value);
  }

  Future<bool> get inAppNotificationsEnabled async {
    final pref = await prefs;
    return pref.getBool('in_app_notifications_enabled') ?? true;
  }

  Future<void> setInAppNotificationsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('in_app_notifications_enabled', value);
  }

  // Privacy Preferences
  Future<bool> get analyticsEnabled async {
    final pref = await prefs;
    return pref.getBool('analytics_enabled') ?? true;
  }

  Future<void> setAnalyticsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('analytics_enabled', value);
  }

  Future<bool> get crashReportingEnabled async {
    final pref = await prefs;
    return pref.getBool('crash_reporting_enabled') ?? true;
  }

  Future<void> setCrashReportingEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('crash_reporting_enabled', value);
  }

  Future<bool> get personalizedAdsEnabled async {
    final pref = await prefs;
    return pref.getBool('personalized_ads_enabled') ?? false;
  }

  Future<void> setPersonalizedAdsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('personalized_ads_enabled', value);
  }

  // Performance Preferences
  Future<bool> get hapticFeedbackEnabled async {
    final pref = await prefs;
    return pref.getBool('haptic_feedback_enabled') ?? true;
  }

  Future<void> setHapticFeedbackEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('haptic_feedback_enabled', value);
  }

  Future<bool> get animationsEnabled async {
    final pref = await prefs;
    return pref.getBool('animations_enabled') ?? true;
  }

  Future<void> setAnimationsEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('animations_enabled', value);
  }

  Future<double> get animationSpeed async {
    final pref = await prefs;
    return pref.getDouble('animation_speed') ?? 1.0;
  }

  Future<void> setAnimationSpeed(double value) async {
    final pref = await prefs;
    await pref.setDouble('animation_speed', value);
  }

  // Content Preferences
  Future<int> get itemsPerPage async {
    final pref = await prefs;
    return pref.getInt('items_per_page') ?? 20;
  }

  Future<void> setItemsPerPage(int value) async {
    final pref = await prefs;
    await pref.setInt('items_per_page', value);
  }

  Future<bool> get autoRefreshEnabled async {
    final pref = await prefs;
    return pref.getBool('auto_refresh_enabled') ?? true;
  }

  Future<void> setAutoRefreshEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('auto_refresh_enabled', value);
  }

  Future<int> get refreshInterval async {
    final pref = await prefs;
    return pref.getInt('refresh_interval') ?? 30; // seconds
  }

  Future<void> setRefreshInterval(int value) async {
    final pref = await prefs;
    await pref.setInt('refresh_interval', value);
  }

  // Accessibility Preferences
  Future<double> get fontSize async {
    final pref = await prefs;
    return pref.getDouble('font_size') ?? 1.0;
  }

  Future<void> setFontSize(double value) async {
    final pref = await prefs;
    await pref.setDouble('font_size', value);
  }

  Future<bool> get highContrastEnabled async {
    final pref = await prefs;
    return pref.getBool('high_contrast_enabled') ?? false;
  }

  Future<void> setHighContrastEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('high_contrast_enabled', value);
  }

  Future<bool> get reduceMotionEnabled async {
    final pref = await prefs;
    return pref.getBool('reduce_motion_enabled') ?? false;
  }

  Future<void> setReduceMotionEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('reduce_motion_enabled', value);
  }

  // Cache Preferences
  Future<int> get maxCacheSize async {
    final pref = await prefs;
    return pref.getInt('max_cache_size') ?? 100; // MB
  }

  Future<void> setMaxCacheSize(int value) async {
    final pref = await prefs;
    await pref.setInt('max_cache_size', value);
  }

  Future<int> get cacheExpiryDays async {
    final pref = await prefs;
    return pref.getInt('cache_expiry_days') ?? 7;
  }

  Future<void> setCacheExpiryDays(int value) async {
    final pref = await prefs;
    await pref.setInt('cache_expiry_days', value);
  }

  // Search Preferences
  Future<bool> get searchHistoryEnabled async {
    final pref = await prefs;
    return pref.getBool('search_history_enabled') ?? true;
  }

  Future<void> setSearchHistoryEnabled(bool value) async {
    final pref = await prefs;
    await pref.setBool('search_history_enabled', value);
  }

  Future<List<String>> get searchHistory async {
    final pref = await prefs;
    final historyJson = pref.getString('search_history') ?? '[]';
    return List<String>.from(json.decode(historyJson));
  }

  Future<void> setSearchHistory(List<String> value) async {
    final pref = await prefs;
    await pref.setString('search_history', json.encode(value));
  }

  Future<void> addToSearchHistory(String query) async {
    final history = await searchHistory;
    history.remove(query); // Remove if exists
    history.insert(0, query); // Add to beginning
    if (history.length > 50) {
      history.removeLast(); // Keep only 50 items
    }
    await setSearchHistory(history);
  }

  Future<void> clearSearchHistory() async {
    final pref = await prefs;
    await pref.remove('search_history');
  }

  // Advanced Preferences
  Future<Map<String, dynamic>> get customPreferences async {
    final pref = await prefs;
    final customJson = pref.getString('custom_preferences') ?? '{}';
    return Map<String, dynamic>.from(json.decode(customJson));
  }

  Future<void> setCustomPreference(String key, dynamic value) async {
    final pref = await prefs;
    final custom = await customPreferences;
    custom[key] = value;
    await pref.setString('custom_preferences', json.encode(custom));
  }

  Future<T?> getCustomPreference<T>(String key) async {
    final custom = await customPreferences;
    return custom[key] as T?;
  }

  Future<void> removeCustomPreference(String key) async {
    final pref = await prefs;
    final custom = await customPreferences;
    custom.remove(key);
    await pref.setString('custom_preferences', json.encode(custom));
  }

  // Reset Functions
  Future<void> resetThemePreferences() async {
    final pref = await prefs;
    await pref.remove('is_dark_mode');
    await pref.remove('use_system_theme');
    await pref.remove('accent_color');
  }

  Future<void> resetNotificationPreferences() async {
    final pref = await prefs;
    await pref.remove('push_notifications_enabled');
    await pref.remove('email_notifications_enabled');
    await pref.remove('in_app_notifications_enabled');
  }

  Future<void> resetPrivacyPreferences() async {
    final pref = await prefs;
    await pref.remove('analytics_enabled');
    await pref.remove('crash_reporting_enabled');
    await pref.remove('personalized_ads_enabled');
  }

  Future<void> resetPerformancePreferences() async {
    final pref = await prefs;
    await pref.remove('haptic_feedback_enabled');
    await pref.remove('animations_enabled');
    await pref.remove('animation_speed');
  }

  Future<void> resetAccessibilityPreferences() async {
    final pref = await prefs;
    await pref.remove('font_size');
    await pref.remove('high_contrast_enabled');
    await pref.remove('reduce_motion_enabled');
  }

  Future<void> resetAllPreferences() async {
    final pref = await prefs;
    await pref.clear();
  }

  // Export/Import Functions
  Future<Map<String, dynamic>> exportPreferences() async {
    final pref = await prefs;
    final keys = pref.getKeys();
    final Map<String, dynamic> exported = {};
    
    for (final key in keys) {
      exported[key] = pref.get(key);
    }
    
    return exported;
  }

  Future<void> importPreferences(Map<String, dynamic> preferences) async {
    final pref = await prefs;
    
    for (final entry in preferences.entries) {
      final key = entry.key;
      final value = entry.value;
      
      if (value is String) {
        await pref.setString(key, value);
      } else if (value is int) {
        await pref.setInt(key, value);
      } else if (value is double) {
        await pref.setDouble(key, value);
      } else if (value is bool) {
        await pref.setBool(key, value);
      } else if (value is List<String>) {
        await pref.setStringList(key, value);
      }
    }
  }
}

/// User preferences model
class UserPreferences {
  final bool isDarkMode;
  final bool useSystemTheme;
  final String accentColor;
  final String language;
  final bool pushNotificationsEnabled;
  final bool emailNotificationsEnabled;
  final bool inAppNotificationsEnabled;
  final bool analyticsEnabled;
  final bool crashReportingEnabled;
  final bool personalizedAdsEnabled;
  final bool hapticFeedbackEnabled;
  final bool animationsEnabled;
  final double animationSpeed;
  final int itemsPerPage;
  final bool autoRefreshEnabled;
  final int refreshInterval;
  final double fontSize;
  final bool highContrastEnabled;
  final bool reduceMotionEnabled;
  final int maxCacheSize;
  final int cacheExpiryDays;
  final bool searchHistoryEnabled;
  final List<String> searchHistory;

  const UserPreferences({
    this.isDarkMode = false,
    this.useSystemTheme = true,
    this.accentColor = '#6750A4',
    this.language = 'en',
    this.pushNotificationsEnabled = true,
    this.emailNotificationsEnabled = true,
    this.inAppNotificationsEnabled = true,
    this.analyticsEnabled = true,
    this.crashReportingEnabled = true,
    this.personalizedAdsEnabled = false,
    this.hapticFeedbackEnabled = true,
    this.animationsEnabled = true,
    this.animationSpeed = 1.0,
    this.itemsPerPage = 20,
    this.autoRefreshEnabled = true,
    this.refreshInterval = 30,
    this.fontSize = 1.0,
    this.highContrastEnabled = false,
    this.reduceMotionEnabled = false,
    this.maxCacheSize = 100,
    this.cacheExpiryDays = 7,
    this.searchHistoryEnabled = true,
    this.searchHistory = const [],
  });

  UserPreferences copyWith({
    bool? isDarkMode,
    bool? useSystemTheme,
    String? accentColor,
    String? language,
    bool? pushNotificationsEnabled,
    bool? emailNotificationsEnabled,
    bool? inAppNotificationsEnabled,
    bool? analyticsEnabled,
    bool? crashReportingEnabled,
    bool? personalizedAdsEnabled,
    bool? hapticFeedbackEnabled,
    bool? animationsEnabled,
    double? animationSpeed,
    int? itemsPerPage,
    bool? autoRefreshEnabled,
    int? refreshInterval,
    double? fontSize,
    bool? highContrastEnabled,
    bool? reduceMotionEnabled,
    int? maxCacheSize,
    int? cacheExpiryDays,
    bool? searchHistoryEnabled,
    List<String>? searchHistory,
  }) {
    return UserPreferences(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      useSystemTheme: useSystemTheme ?? this.useSystemTheme,
      accentColor: accentColor ?? this.accentColor,
      language: language ?? this.language,
      pushNotificationsEnabled: pushNotificationsEnabled ?? this.pushNotificationsEnabled,
      emailNotificationsEnabled: emailNotificationsEnabled ?? this.emailNotificationsEnabled,
      inAppNotificationsEnabled: inAppNotificationsEnabled ?? this.inAppNotificationsEnabled,
      analyticsEnabled: analyticsEnabled ?? this.analyticsEnabled,
      crashReportingEnabled: crashReportingEnabled ?? this.crashReportingEnabled,
      personalizedAdsEnabled: personalizedAdsEnabled ?? this.personalizedAdsEnabled,
      hapticFeedbackEnabled: hapticFeedbackEnabled ?? this.hapticFeedbackEnabled,
      animationsEnabled: animationsEnabled ?? this.animationsEnabled,
      animationSpeed: animationSpeed ?? this.animationSpeed,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      autoRefreshEnabled: autoRefreshEnabled ?? this.autoRefreshEnabled,
      refreshInterval: refreshInterval ?? this.refreshInterval,
      fontSize: fontSize ?? this.fontSize,
      highContrastEnabled: highContrastEnabled ?? this.highContrastEnabled,
      reduceMotionEnabled: reduceMotionEnabled ?? this.reduceMotionEnabled,
      maxCacheSize: maxCacheSize ?? this.maxCacheSize,
      cacheExpiryDays: cacheExpiryDays ?? this.cacheExpiryDays,
      searchHistoryEnabled: searchHistoryEnabled ?? this.searchHistoryEnabled,
      searchHistory: searchHistory ?? this.searchHistory,
    );
  }
}

/// Preferences provider for Riverpod
final userPreferencesServiceProvider = Provider<UserPreferencesService>(
  (ref) => UserPreferencesService(),
);

/// Preferences notifier for state management
class UserPreferencesNotifier extends StateNotifier<UserPreferences> {
  final UserPreferencesService _service;

  UserPreferencesNotifier(this._service) : super(const UserPreferences());

  /// Load preferences from storage
  Future<void> loadPreferences() async {
    await _service.initialize();
    
    state = UserPreferences(
      isDarkMode: await _service.isDarkMode,
      useSystemTheme: await _service.useSystemTheme,
      accentColor: await _service.accentColor,
      language: await _service.language,
      pushNotificationsEnabled: await _service.pushNotificationsEnabled,
      emailNotificationsEnabled: await _service.emailNotificationsEnabled,
      inAppNotificationsEnabled: await _service.inAppNotificationsEnabled,
      analyticsEnabled: await _service.analyticsEnabled,
      crashReportingEnabled: await _service.crashReportingEnabled,
      personalizedAdsEnabled: await _service.personalizedAdsEnabled,
      hapticFeedbackEnabled: await _service.hapticFeedbackEnabled,
      animationsEnabled: await _service.animationsEnabled,
      animationSpeed: await _service.animationSpeed,
      itemsPerPage: await _service.itemsPerPage,
      autoRefreshEnabled: await _service.autoRefreshEnabled,
      refreshInterval: await _service.refreshInterval,
      fontSize: await _service.fontSize,
      highContrastEnabled: await _service.highContrastEnabled,
      reduceMotionEnabled: await _service.reduceMotionEnabled,
      maxCacheSize: await _service.maxCacheSize,
      cacheExpiryDays: await _service.cacheExpiryDays,
      searchHistoryEnabled: await _service.searchHistoryEnabled,
      searchHistory: await _service.searchHistory,
    );
  }

  /// Update dark mode preference
  Future<void> setDarkMode(bool value) async {
    await _service.setDarkMode(value);
    state = state.copyWith(isDarkMode: value);
  }

  /// Update language preference
  Future<void> setLanguage(String value) async {
    await _service.setLanguage(value);
    state = state.copyWith(language: value);
  }

  /// Update accent color preference
  Future<void> setAccentColor(String value) async {
    await _service.setAccentColor(value);
    state = state.copyWith(accentColor: value);
  }

  /// Update notifications preference
  Future<void> setPushNotificationsEnabled(bool value) async {
    await _service.setPushNotificationsEnabled(value);
    state = state.copyWith(pushNotificationsEnabled: value);
  }

  /// Update analytics preference
  Future<void> setAnalyticsEnabled(bool value) async {
    await _service.setAnalyticsEnabled(value);
    state = state.copyWith(analyticsEnabled: value);
  }

  /// Update haptic feedback preference
  Future<void> setHapticFeedbackEnabled(bool value) async {
    await _service.setHapticFeedbackEnabled(value);
    state = state.copyWith(hapticFeedbackEnabled: value);
  }

  /// Update animations preference
  Future<void> setAnimationsEnabled(bool value) async {
    await _service.setAnimationsEnabled(value);
    state = state.copyWith(animationsEnabled: value);
  }

  /// Update font size preference
  Future<void> setFontSize(double value) async {
    await _service.setFontSize(value);
    state = state.copyWith(fontSize: value);
  }

  /// Reset all preferences
  Future<void> resetAll() async {
    await _service.resetAllPreferences();
    state = const UserPreferences();
  }
}

/// Provider for preferences notifier
final userPreferencesNotifierProvider = StateNotifierProvider<UserPreferencesNotifier, UserPreferences>(
  (ref) => UserPreferencesNotifier(ref.read(userPreferencesServiceProvider)),
);
