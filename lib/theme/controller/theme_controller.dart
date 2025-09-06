import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends AsyncNotifier<ThemeMode> {
  final String key = 'isDark';
  @override
  FutureOr<ThemeMode> build() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(key) ?? false;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    bool isDarkMode = prefs.getBool(key) ?? false;

    isDarkMode = !isDarkMode;

    state = isDarkMode ? AsyncData(ThemeMode.dark) : AsyncData(ThemeMode.light);
    prefs.setBool(key, isDarkMode);
  }
}

final themeProvider = AsyncNotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);
