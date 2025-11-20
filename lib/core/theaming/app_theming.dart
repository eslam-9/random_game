import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._(); // private constructor

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    // Dark color scheme only
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF4A90E2),
      secondary: Color(0xFF50E3C2),
      surface: Color(0xFF1E1E1E),
      background: Color(0xFF121212),
      surfaceContainerHighest: Color(0xFF2A2A2A),
      error: Color(0xFFFF6B6B),
      outline: Color(0xFF3E3E3E),
      onPrimary: Colors.white,
      onSecondary: Colors.black,
      onSurface: Colors.white,
      onError: Colors.white,
    ),

    // Text styling only
    textTheme: const TextTheme(
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
      bodySmall: TextStyle(fontSize: 12, color: Colors.white60),

      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleSmall: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
    ),

    scaffoldBackgroundColor: const Color(0xFF121212),

    useMaterial3: true,
  );
}
