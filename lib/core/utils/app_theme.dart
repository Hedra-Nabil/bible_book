import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_constants.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primarySwatch: Colors.brown,
      primaryColor: const Color(0xFF8D6E63),
      scaffoldBackgroundColor: const Color(AppConstants.oldPaperColor),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF6D4C41),
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.amiri(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.amiri(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: const Color(AppConstants.inkColor),
        ),
        displayMedium: GoogleFonts.amiri(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: const Color(AppConstants.inkColor),
        ),
        headlineLarge: GoogleFonts.amiri(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: const Color(AppConstants.inkColor),
        ),
        headlineMedium: GoogleFonts.amiri(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: const Color(AppConstants.inkColor),
        ),
        bodyLarge: GoogleFonts.amiri(
          fontSize: AppConstants.defaultFontSize,
          height: 1.8,
          color: const Color(AppConstants.inkColor),
        ),
        bodyMedium: GoogleFonts.amiri(
          fontSize: 16,
          height: 1.6,
          color: const Color(AppConstants.inkColor),
        ),
      ),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF8D6E63),
        secondary: Color(0xFFD7CCC8),
        surface: Color(AppConstants.oldPaperColor),
        onPrimary: Colors.white,
        onSecondary: Color(AppConstants.inkColor),
        onSurface: Color(AppConstants.inkColor),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primarySwatch: Colors.brown,
      primaryColor: const Color(0xFF8D6E63),
      scaffoldBackgroundColor: const Color(AppConstants.darkPaperColor),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1A1A1A),
        foregroundColor: const Color(AppConstants.darkInkColor),
        elevation: 0,
        titleTextStyle: GoogleFonts.amiri(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: const Color(AppConstants.darkInkColor),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.amiri(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: const Color(AppConstants.darkInkColor),
        ),
        displayMedium: GoogleFonts.amiri(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: const Color(AppConstants.darkInkColor),
        ),
        headlineLarge: GoogleFonts.amiri(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: const Color(AppConstants.darkInkColor),
        ),
        headlineMedium: GoogleFonts.amiri(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: const Color(AppConstants.darkInkColor),
        ),
        bodyLarge: GoogleFonts.amiri(
          fontSize: AppConstants.defaultFontSize,
          height: 1.8,
          color: const Color(AppConstants.darkInkColor),
        ),
        bodyMedium: GoogleFonts.amiri(
          fontSize: 16,
          height: 1.6,
          color: const Color(AppConstants.darkInkColor),
        ),
      ),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF8D6E63),
        secondary: Color(0xFF5D4037),
        surface: Color(AppConstants.darkPaperColor),
        onPrimary: Colors.white,
        onSecondary: Color(AppConstants.darkInkColor),
        onSurface: Color(AppConstants.darkInkColor),
      ),
    );
  }
}
