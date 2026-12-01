import 'package:flutter/material.dart';

/// Traditional Japanese colour palette used across the app.
class AppColors {
  static const beni = Color(0xFFC1272D); // 紅 crimson (torii red)
  static const beniDark = Color(0xFF8E1B20);
  static const sumi = Color(0xFF1F1A24); // 墨 ink
  static const ai = Color(0xFF2E3A59); // 藍 indigo
  static const sakura = Color(0xFFF6C1CC); // 桜 cherry blossom
  static const sakuraLight = Color(0xFFFDEDF1);
  static const washi = Color(0xFFFBF6EE); // 和紙 paper
  static const kin = Color(0xFFC9A227); // 金 gold
  static const matcha = Color(0xFF6B8E4E); // 抹茶 green
  static const muted = Color(0xFF7A7280);
  static const line = Color(0xFFEAE1D4);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.beni,
    primary: AppColors.beni,
    secondary: AppColors.ai,
    surface: Colors.white,
  );

  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: c, width: w),
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.washi,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.washi,
      foregroundColor: AppColors.sumi,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        color: AppColors.sumi,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      prefixIconColor: AppColors.muted,
      suffixIconColor: AppColors.muted,
      labelStyle: const TextStyle(color: AppColors.muted),
      border: border(AppColors.line),
      enabledBorder: border(AppColors.line),
      focusedBorder: border(AppColors.beni, 1.6),
      errorBorder: border(Colors.red.shade300),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.beni,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size.fromHeight(54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.sumi,
        side: const BorderSide(color: AppColors.line),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.beni,
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.line),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      side: const BorderSide(color: AppColors.muted, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.beni : null,
      ),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? AppColors.beni : AppColors.muted,
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.beni,
      inactiveTrackColor: AppColors.sakura,
      thumbColor: AppColors.beni,
      overlayColor: AppColors.beni.withValues(alpha: 0.12),
      valueIndicatorColor: AppColors.sumi,
      activeTickMarkColor: Colors.white70,
      inactiveTickMarkColor: AppColors.beni.withValues(alpha: 0.3),
    ),
    datePickerTheme: DatePickerThemeData(
      backgroundColor: AppColors.washi,
      headerBackgroundColor: AppColors.beni,
      headerForegroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      todayBorder: const BorderSide(color: AppColors.beni),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.beni,
      unselectedItemColor: AppColors.muted,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w700),
    ),
  );
}
