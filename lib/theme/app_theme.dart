import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static const Color _background = Color(0xFFFAF7F4);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _accent = Color(0xFFD4567A);
  static const Color _accentSoft = Color(0xFFF8E8EE);
  static const Color _textPrimary = Color(0xFF1C1917);
  static const Color _textSecondary = Color(0xFF78716C);

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _background,
      colorScheme: const ColorScheme.light(
        primary: _accent,
        onPrimary: Colors.white,
        secondary: Color(0xFF8B6F5C),
        onSecondary: Colors.white,
        surface: _surface,
        onSurface: _textPrimary,
        outline: Color(0xFFE7E5E4),
        outlineVariant: Color(0xFFF0EBE6),
      ),
    );

    final textTheme = GoogleFonts.notoSansKrTextTheme(base.textTheme).copyWith(
      headlineSmall: GoogleFonts.notoSansKr(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: _textPrimary,
        height: 1.2,
      ),
      titleMedium: GoogleFonts.notoSansKr(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: _textPrimary,
      ),
      bodyMedium: GoogleFonts.notoSansKr(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: _textSecondary,
        height: 1.45,
      ),
      labelLarge: GoogleFonts.notoSansKr(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      labelSmall: GoogleFonts.notoSansKr(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: _textSecondary,
        letterSpacing: 0.1,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: _background,
        foregroundColor: _textPrimary,
        titleTextStyle: textTheme.headlineSmall,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _textPrimary,
        contentTextStyle: GoogleFonts.notoSansKr(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerColor: const Color(0xFFF0EBE6),
    );
  }

  static BoxDecoration stickerCardDecoration({required bool isPressed}) {
    return BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFF0EBE6)),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: isPressed ? 0.04 : 0.06),
          blurRadius: isPressed ? 8 : 16,
          offset: Offset(0, isPressed ? 2 : 6),
        ),
      ],
    );
  }

  static BoxDecoration categoryChipDecoration({required bool isSelected}) {
    return BoxDecoration(
      color: isSelected ? _accent : _surface,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(
        color: isSelected ? _accent : const Color(0xFFE7E5E4),
      ),
      boxShadow: isSelected
          ? [
              BoxShadow(
                color: _accent.withValues(alpha: 0.22),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ]
          : null,
    );
  }

  static Color get accentSoft => _accentSoft;
}
