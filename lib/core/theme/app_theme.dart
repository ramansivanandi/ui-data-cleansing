import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF002D74);
  static const Color accent = Color(0xFF4197CB);
  static const Color accentTint = Color(0x1A4197CB);
  static const Color background = Color(0xFFF4F6FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cream = Color(0xFFF7F9FC);
  static const Color ink = Color(0xFF222222);
  static const Color muted = Color(0xFF5A6172);
  static const Color subtle = Color(0xFF9099A8);
  static const Color line = Color(0xFFE7EAF1);
  static const Color line2 = Color(0xFFF1F3F8);
  static const Color success = Color(0xFF1FA967);
  static const Color successDark = Color(0xFF167A4B);
  static const Color successLight = Color(0xFF5BB58A);
  static const Color error = Color(0xFFFF7272);
  static const Color gradient1 = Color(0xFF0E1461);
  static const Color gradient2 = Color(0xFF185F8B);
  static const Color gradient3 = Color(0xFF6DB86A);
  static const Color gold = Color(0xFFBC8B3C);
  static const Color darkBg = Color(0xFF1A1816);
  static const Color keypadBg = Color(0xFFD1D5DB);
  static const Color disabledBg = Color(0xFFE1E6EF);
  static const Color disabledFg = Color(0xFF9099A8);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: AppColors.ink,
      displayColor: AppColors.ink,
    ),
  );
  return base.copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
      iconTheme: const IconThemeData(color: AppColors.ink),
    ),
  );
}
