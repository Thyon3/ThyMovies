import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: Color(0xFFff5722),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.black),
    ),
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.light,
      surface: Colors.white,
    ),

    // cardTheme: CardTheme(color: Colors.white),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFFff5572),
      unselectedItemColor: Colors.grey,
    ),
  );
  static final ThemeData darkTheme = ThemeData(
    primaryColor: Color(0xFFff5722),
    scaffoldBackgroundColor: Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.dark,
      surface: Color(0xFf121212),
    ),

    // cardTheme: CardThemeData(color: Color(0xFF121212)),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF121212),
      selectedItemColor: Color(0xFFff5572),
      unselectedItemColor: Colors.grey,
    ),
  );
}
