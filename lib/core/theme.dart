import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Core surfaces
  static const Color background = Color(0xFF050C0A);
  static const Color surfaceElevated = Color(0xFF0B1814);
  static const Color cardColor = Color(0xFF10201B);
  static const Color cardColorLight = Color(0xFF172D27);

  // Accents
  static const Color goldAccent = Color(0xFFE8C58E);
  static const Color goldBright = Color(0xFFF6DFB6);
  static const Color emeraldGlow = Color(0xFF1A4D3E);

  // Typography & Borders
  static const Color textPrimary = Color(0xFFF7F9F8);
  static const Color textSecondary = Color(0xFF8FA39E);
  static const Color borderSubtle = Color(0x14FFFFFF);
  static const Color goldBorder = Color(0x38E8C58E);

  static const LinearGradient goldGradient = LinearGradient(
    colors: [goldBright, goldAccent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [Color(0xFF142923), Color(0xFF0C1A16)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: goldAccent,
      colorScheme: const ColorScheme.dark(
        primary: goldAccent,
        onPrimary: background,
        secondary: emeraldGlow,
        surface: cardColor,
        onSurface: textPrimary,
      ),
      textTheme: baseTextTheme.copyWith(
        bodyLarge: GoogleFonts.outfit(color: textPrimary, fontSize: 16),
        bodyMedium: GoogleFonts.outfit(color: textPrimary, fontSize: 14),
        bodySmall: GoogleFonts.outfit(color: textSecondary, fontSize: 12),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: goldAccent,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: IconThemeData(color: textPrimary),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cardColorLight,
        contentTextStyle: GoogleFonts.outfit(color: textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
