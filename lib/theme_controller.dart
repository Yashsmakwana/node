import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier {
  // Singleton instance
  static final ThemeController _instance = ThemeController._internal();
  factory ThemeController() => _instance;
  ThemeController._internal();

  ThemeMode _themeMode = ThemeMode.system;
  bool _isAmoled = false;
  Color _seedColor = const Color(0xFF6750A4);

  ThemeMode get themeMode => _themeMode;
  bool get isAmoled => _isAmoled;
  Color get seedColor => _seedColor;

  void toggleThemeMode(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void toggleAmoled(bool value) {
    _isAmoled = value;
    if (_isAmoled) {
      _themeMode = ThemeMode.dark; // Force dark mode if AMOLED is on
    }
    notifyListeners();
  }

  void updateColorSeed(Color color) {
    _seedColor = color;
    notifyListeners();
  }

  ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
            color: Colors.black, fontSize: 22, fontWeight: FontWeight.w600),
        iconTheme: IconThemeData(color: Colors.black),
      ),
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seedColor,
        brightness: Brightness.dark,
        surface: _isAmoled ? Colors.black : null,
      ),
      scaffoldBackgroundColor: _isAmoled ? Colors.black : const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        titleTextStyle: TextStyle(
            color: Colors.white, fontSize: 22, fontWeight: FontWeight.w600),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      // Removed cardTheme to resolve the type mismatch error.
      // Card appearance is now handled dynamically in the widgets themselves 
      // (see feed_screen.dart and marketplace_screen.dart).
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _isAmoled ? const Color(0xFF1A1A1A) : const Color(0xFF2C2C2C),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
