import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: const ColorScheme.light(
      primary: Color(0xFF1E3A8A),
      secondary: Color(0xFFF97316),
      surface: Colors.white,
      onSurface: Color(0xFF0F172A),
    ),

    scaffoldBackgroundColor: const Color(0xFFF8FAFC),

    dividerColor: const Color(0xFFE2E8F0),

    fontFamily: 'Inter',

    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.6,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        color: Color(0xFF64748B),
      ),
    ),
  );
}
