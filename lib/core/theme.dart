import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors extends ThemeExtension<AppColors> {
  final Color background;
  final Color surfaceElevated;
  final Color cardColor;
  final Color cardColorLight;
  final Color goldAccent;
  final Color goldBright;
  final Color emeraldGlow;
  final Color emeraldAccent;
  final Color textPrimary;
  final Color textSecondary;
  final Color borderSubtle;
  final Color cardBorderHighlight;
  final Color goldBorder;
  final Color shadowColor;
  final LinearGradient goldGradient;
  final LinearGradient surfaceGradient;

  const AppColors({
    required this.background,
    required this.surfaceElevated,
    required this.cardColor,
    required this.cardColorLight,
    required this.goldAccent,
    required this.goldBright,
    required this.emeraldGlow,
    required this.emeraldAccent,
    required this.textPrimary,
    required this.textSecondary,
    required this.borderSubtle,
    required this.cardBorderHighlight,
    required this.goldBorder,
    required this.shadowColor,
    required this.goldGradient,
    required this.surfaceGradient,
  });

  static const AppColors dark = AppColors(
    background: Color(0xFF070B0A),
    surfaceElevated: Color(0xFF0E1714),
    cardColor: Color(0xFF121E1A),
    cardColorLight: Color(0xFF192923),
    goldAccent: Color(0xFFE8C58E),
    goldBright: Color(0xFFF7E2BC),
    emeraldGlow: Color(0xFF1A4D3E),
    emeraldAccent: Color(0xFF34D399),
    textPrimary: Color(0xFFF8FAF9),
    textSecondary: Color(0xFF8FA69F),
    borderSubtle: Color(0x1AFFFFFF),
    cardBorderHighlight: Color(0x28FFFFFF),
    goldBorder: Color(0x45E8C58E),
    shadowColor: Color(0x80000000),
    goldGradient: LinearGradient(
      colors: [Color(0xFFF7E2BC), Color(0xFFE2B97B)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    surfaceGradient: LinearGradient(
      colors: [Color(0xFF15241F), Color(0xFF0F1A17)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF7F8F7),
    surfaceElevated: Color(0xFFFFFFFF),
    cardColor: Color(0xFFFFFFFF),
    cardColorLight: Color(0xFFF0F2F0),
    goldAccent: Color(0xFFC08A38),
    goldBright: Color(0xFFD9A654),
    emeraldGlow: Color(0xFF1B5E4A),
    emeraldAccent: Color(0xFF0F8A62),
    textPrimary: Color(0xFF0F1F1A),
    textSecondary: Color(0xFF64746E),
    borderSubtle: Color(0x140F1F1A),
    cardBorderHighlight: Color(0xFFFFFFFF),
    goldBorder: Color(0x4DC08A38),
    shadowColor: Color(0x0D0F1F1A),
    goldGradient: LinearGradient(
      colors: [Color(0xFFD8A656), Color(0xFFB57F2E)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    surfaceGradient: LinearGradient(
      colors: [Color(0xFFFFFFFF), Color(0xFFFCFCFB)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surfaceElevated,
    Color? cardColor,
    Color? cardColorLight,
    Color? goldAccent,
    Color? goldBright,
    Color? emeraldGlow,
    Color? emeraldAccent,
    Color? textPrimary,
    Color? textSecondary,
    Color? borderSubtle,
    Color? cardBorderHighlight,
    Color? goldBorder,
    Color? shadowColor,
    LinearGradient? goldGradient,
    LinearGradient? surfaceGradient,
  }) {
    return AppColors(
      background: background ?? this.background,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      cardColor: cardColor ?? this.cardColor,
      cardColorLight: cardColorLight ?? this.cardColorLight,
      goldAccent: goldAccent ?? this.goldAccent,
      goldBright: goldBright ?? this.goldBright,
      emeraldGlow: emeraldGlow ?? this.emeraldGlow,
      emeraldAccent: emeraldAccent ?? this.emeraldAccent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      cardBorderHighlight: cardBorderHighlight ?? this.cardBorderHighlight,
      goldBorder: goldBorder ?? this.goldBorder,
      shadowColor: shadowColor ?? this.shadowColor,
      goldGradient: goldGradient ?? this.goldGradient,
      surfaceGradient: surfaceGradient ?? this.surfaceGradient,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      cardColorLight: Color.lerp(cardColorLight, other.cardColorLight, t)!,
      goldAccent: Color.lerp(goldAccent, other.goldAccent, t)!,
      goldBright: Color.lerp(goldBright, other.goldBright, t)!,
      emeraldGlow: Color.lerp(emeraldGlow, other.emeraldGlow, t)!,
      emeraldAccent: Color.lerp(emeraldAccent, other.emeraldAccent, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      cardBorderHighlight:
          Color.lerp(cardBorderHighlight, other.cardBorderHighlight, t)!,
      goldBorder: Color.lerp(goldBorder, other.goldBorder, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      goldGradient: LinearGradient.lerp(goldGradient, other.goldGradient, t)!,
      surfaceGradient:
          LinearGradient.lerp(surfaceGradient, other.surfaceGradient, t)!,
    );
  }
}

class AppTheme {
  static AppColors of(BuildContext context) {
    return Theme.of(context).extension<AppColors>() ?? AppColors.dark;
  }

  static ThemeData get darkTheme => _buildTheme(Brightness.dark, AppColors.dark);
  static ThemeData get lightTheme =>
      _buildTheme(Brightness.light, AppColors.light);

  static ThemeData _buildTheme(Brightness brightness, AppColors colors) {
    final isDark = brightness == Brightness.dark;
    final baseTextTheme = GoogleFonts.outfitTextTheme(
      isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      primaryColor: colors.goldAccent,
      extensions: [colors],
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.goldAccent,
        onPrimary: colors.background,
        secondary: colors.emeraldGlow,
        onSecondary: colors.textPrimary,
        error: const Color(0xFFCF6679),
        onError: Colors.white,
        surface: colors.cardColor,
        onSurface: colors.textPrimary,
      ),
      textTheme: baseTextTheme.copyWith(
        bodyLarge: GoogleFonts.outfit(color: colors.textPrimary, fontSize: 16),
        bodyMedium: GoogleFonts.outfit(color: colors.textPrimary, fontSize: 14),
        bodySmall: GoogleFonts.outfit(color: colors.textSecondary, fontSize: 12),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: colors.goldAccent,
        unselectedItemColor: colors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle:
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
        iconTheme: IconThemeData(color: colors.textPrimary),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: colors.borderSubtle),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.cardColorLight,
        contentTextStyle: GoogleFonts.outfit(color: colors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

extension AppThemeContext on BuildContext {
  AppColors get appColors => AppTheme.of(this);
}
