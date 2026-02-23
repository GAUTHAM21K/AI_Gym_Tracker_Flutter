import 'package:flutter/material.dart';

class AppTheme {
  static const String fontFamily = 'Satoshi';

  // --- Theme Palettes (No pure white backgrounds for dark themes) ---

  // Midnight Workout - Based on image_0b4684.png
  static const midnight = {
    'primary': Color(0xFFD7FF00), // Vibrant Neon Lime accent
    'background': Color(0xFF0D0D0D), // Deep obsidian background
    'text': Color(0xFFFFFFFF), // Pure white for primary headers
    'textLight': Color(0xFF8E8E93), // Muted grey for locations/tags
    'card': Color(0xFF1C1C1E), // Dark grey for buddy cards
    'border': Color(0xFF2C2C2E), // Subtle divider color
  };
  // Volt Stock - Based on image_0b43e0.png
  static const volt = {
    'primary': Color(0xFFD7FF00), // Vibrant neon green
    'background': Color(0xFFF9FBF7),
    'text': Color(0xFF000000),
    'textLight': Color(0xFF8E8E93),
    'card': Color(0xFFFFFFFF),
    'border': Color(0xFFE5E5EA),
  };

  // Oasis Tracker - Based on image_0b4324.png
  static const oasis = {
    'primary': Color(0xFF9CCC65),
    'background': Color(0xFFF9FBF7),
    'text': Color(0xFF2D3436),
    'textLight': Color(0xFF7B8D8E),
    'card': Color(0xFFFFFFFF),
    'border': Color(0xFFE0EAD9),
  };

  // Dribbble Splash - Based on image_0b42e6.png
  static const dribbble = {
    'primary': Color(0xFFEA4C89),
    'background': Color(0xFF0F0F0F),
    'text': Color(0xFFFFFFFF),
    'textLight': Color(0xFF9E9E9E),
    'card': Color(0xFF1A1A1A),
    'border': Color(0xFF2C2C2C),
  };

  static const coffee = {
    'primary': Color(0xFF8B593E),
    'background': Color(0xFF1A1714),
    'text': Color(0xFFF5EFE6),
    'textLight': Color(0xFF9A8478),
    'card': Color(0xFF25211E),
    'border': Color(0xFF3E362E),
  };

  // --- Dynamic Theme Generator ---

  static ThemeData getTheme(Map<String, Color> colors) {
    // Check luminance to set proper brightness (Fixes error in image_0b47a2.png)
    final bool isDark = colors['background']!.computeLuminance() < 0.5;
    final Brightness brightness = isDark ? Brightness.dark : Brightness.light;

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      brightness: brightness, // Matches the ColorScheme brightness below

      colorScheme: ColorScheme.fromSeed(
        seedColor: colors['primary']!,
        brightness: brightness, // Fixed: Explicitly match the theme brightness
        primary: colors['primary'],
        surface: colors['background']!,
        onSurface: colors['text']!,
        outline: colors['border'],
        surfaceContainer: colors['card'],
      ),

      scaffoldBackgroundColor: colors['background'],
      cardColor: colors['card'],
      hintColor: colors['textLight'],

      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: colors['textLight'], fontSize: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['border']!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['primary']!, width: 1.5),
        ),
      ),

      textTheme: TextTheme(
        headlineLarge: TextStyle(
          color: colors['text'],
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: colors['text'],
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(color: colors['text'], fontSize: 16),
        bodyMedium: TextStyle(color: colors['text'], fontSize: 14),
        // All size mapping for harmonious vibe
        bodySmall: TextStyle(color: colors['textLight'], fontSize: 12),
        labelSmall: TextStyle(color: colors['textLight'], letterSpacing: 0.5),
      ),
    );
  }
}
