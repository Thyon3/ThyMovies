import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_online_shopping_uil/utils/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeModeController extends AsyncNotifier<ThemeMode> {
  @override
  Future<ThemeMode> build() async {
    final prefs = await SharedPreferences.getInstance();
    bool dark = prefs.getBool(key) ?? false;
    return dark ? ThemeMode.dark : ThemeMode.light;
  }

  final key = 'isDarkMode';
  bool isDarkMode = false;

  Future<void> toggleTheme() async {
    isDarkMode = !isDarkMode;
    state = AsyncData(isDarkMode ? ThemeMode.dark : ThemeMode.light);

    // save the theme preference of the user
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, isDarkMode);
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    bool dark = prefs.getBool(key) ?? false;
    state = AsyncData(dark ? ThemeMode.dark : ThemeMode.light);
  }
}

final ThemeProvider = AsyncNotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);
