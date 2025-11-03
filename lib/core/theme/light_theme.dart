import 'package:flutter/material.dart';

/// 🧭 MARTIFY THEME SYSTEM
/// ------------------------------------------------------------
/// Ye file poore app ke liye color, typography aur theme define karti hai.
/// Har ek color aur style ke saath likha hai — kahaan use karna hai.
/// ------------------------------------------------------------
///
/// Example use:
/// color: AppColors.primary
/// style: AppTextStyles.headline
///
/// Author: Rudhra + GPT-5 Team 🧠
/// ------------------------------------------------------------

class AppColors {
  // 🌈 BRAND COLORS (Logo & main highlights)
  static const Color primary = Color(0xFF7F00FF);
  // → Use: Main buttons, selected icons, brand accents

  static const Color secondary = Color(0xFFE100FF);
  // → Use: Gradients, highlights, CTA backgrounds

  static const Color accent = Color(0xFF00B4D8);
  // → Use: Small elements (icons, links, progress bars)

  // ✅ STATUS COLORS
  static const Color success = Color(0xFF00C853);
  // → Use: Success messages, order confirmed, success icons

  static const Color error = Color(0xFFD32F2F);
  // → Use: Error text, invalid input border, delete buttons

  static const Color warning = Color(0xFFFFA000);
  // → Use: Warnings, low stock labels, alerts

  // ⚫ NEUTRAL COLORS (Text & Backgrounds)
  static const Color textDark = Color(0xFF1E1E1E);
  // → Use: Normal black text (light mode)

  static const Color textLight = Colors.white;
  // → Use: Text in dark backgrounds or dark theme

  static const Color bgLight = Color(0xFFF8F9FB);
  // → Use: Default background (light theme)

  static const Color bgDark = Color(0xFF121212);
  // → Use: Default background (dark theme)

  static const Color border = Color(0xFFE0E0E0);
  // → Use: Input fields, card outlines, dividers

  // 🌄 GRADIENT (Brand feel)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF7F00FF),
      Color(0xFFE100FF),
      Color(0xFF00B4D8),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
// → Use: AppBar background, splash screen background, gradient buttons
}

class AppTextStyles {
  // 🏷️ Heading Text (Main screen titles)
  static const TextStyle headline = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w700,
    fontSize: 24,
    color: AppColors.textDark,
  );

  // 📄 Section Titles or Sub-headings
  static const TextStyle subtitle = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w500,
    fontSize: 18,
    color: AppColors.textDark,
  );

  // ✏️ Normal Body Text
  static const TextStyle body = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.textDark,
  );

  // 💬 Small captions (Labels, timestamps)
  static const TextStyle caption = TextStyle(
    fontFamily: 'Inter',
    fontWeight: FontWeight.w300,
    fontSize: 12,
    color: AppColors.textDark,
  );
}

class AppTheme {
  // ☀️ LIGHT THEME
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bgLight,
    fontFamily: 'Inter',
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      background: AppColors.bgLight,
      error: AppColors.error,
    ),

    // 📱 AppBar Style
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textDark),
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: AppColors.textDark,
      ),
    ),

    // 🧾 Text Theme for light mode
    textTheme: const TextTheme(
      headlineLarge: AppTextStyles.headline,
      bodyMedium: AppTextStyles.body,
      titleMedium: AppTextStyles.subtitle,
    ),

    // 🔘 Button Style
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor:
        WidgetStatePropertyAll(AppColors.primary),
        foregroundColor: WidgetStatePropertyAll(AppColors.textLight),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        textStyle: WidgetStatePropertyAll(AppTextStyles.subtitle),
      ),
    ),
  );

  // 🌙 DARK THEME
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.bgDark,
    fontFamily: 'Inter',
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      background: AppColors.bgDark,
      error: AppColors.error,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.bgDark,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.textLight),
      titleTextStyle: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: AppColors.textLight,
      ),
    ),

    textTheme: const TextTheme(
      headlineLarge: AppTextStyles.headline,
      bodyMedium: AppTextStyles.body,
      titleMedium: AppTextStyles.subtitle,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor:
        WidgetStatePropertyAll(AppColors.primary),
        foregroundColor: WidgetStatePropertyAll(AppColors.textLight),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ),
  );
}
