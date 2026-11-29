import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Canvas & Surfaces (Linear / Attio inspired deep obsidian)
  static const Color darkCanvas = Color(0xFF090A0F); // Deep obsidian background
  static const Color darkSurface = Color(0xFF13151F); // Clean elevated primary surface
  static const Color darkSurfaceElevated = Color(0xFF1A1D2B); // Card & panel surface
  static const Color darkSurfaceHighlight = Color(0xFF222738); // Active/Hover surface
  static const Color darkBorder = Color(0xFF1E2333); // Subtle hairline
  static const Color darkBorderSubtle = Color(0xFF161924);

  // Light Canvas & Surfaces
  static const Color lightCanvas = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightSurfaceElevated = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFE2E8F0);

  // Brand Accents
  static const Color primaryBlue = Color(0xFF2563EB); // Crisp primary blue
  static const Color primaryIndigo = Color(0xFF4F46E5);
  static const Color accentCyan = Color(0xFF06B6D4);
  static const Color accentViolet = Color(0xFF8B5CF6);

  // Semantic Status Colors
  static const Color emeraldHot = Color(0xFF10B981);
  static const Color amberFollowUp = Color(0xFFF59E0B);
  static const Color rosePriority = Color(0xFFF43F5E);
  static const Color purpleOutreach = Color(0xFF8B5CF6);
  static const Color slateMuted = Color(0xFF64748B);

  // Primary Gradient Presets
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF4F46E5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Avatar Monogram Gradients based on string hash
  static LinearGradient getAvatarGradient(String name) {
    final int hash = name.codeUnits.fold(0, (prev, elem) => prev + elem);
    final List<List<Color>> palettes = [
      [const Color(0xFF2563EB), const Color(0xFF1D4ED8)], // Blue
      [const Color(0xFF4F46E5), const Color(0xFF3730A3)], // Indigo
      [const Color(0xFF7C3AED), const Color(0xFF5B21B6)], // Violet
      [const Color(0xFF0284C7), const Color(0xFF0369A1)], // Sky
      [const Color(0xFF059669), const Color(0xFF047857)], // Emerald
      [const Color(0xFFD97706), const Color(0xFFB45309)], // Amber
      [const Color(0xFFE11D48), const Color(0xFF9F1239)], // Rose
    ];
    final selected = palettes[hash % palettes.length];
    return LinearGradient(
      colors: selected,
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  // Dark Theme Definition
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkCanvas,
    colorScheme: const ColorScheme.dark(
      primary: primaryBlue,
      secondary: primaryIndigo,
      surface: darkSurface,
      surfaceContainerHighest: darkSurfaceElevated,
      error: rosePriority,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Color(0xFFF8FAFC),
    ),
    cardTheme: CardThemeData(
      color: darkSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: darkCanvas,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: -0.3,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: darkBorderSubtle,
      thickness: 1,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        letterSpacing: -1.0,
      ),
      headlineMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      titleLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
      ),
      titleMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      ),
      bodyLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
      bodyMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
    ),
  );

  // Light Theme Definition
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightCanvas,
    colorScheme: const ColorScheme.light(
      primary: primaryBlue,
      secondary: primaryIndigo,
      surface: lightSurface,
      surfaceContainerHighest: lightSurfaceElevated,
      error: rosePriority,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Color(0xFF0F172A),
    ),
    cardTheme: CardThemeData(
      color: lightSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: lightCanvas,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Color(0xFF0F172A),
        letterSpacing: -0.3,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: Color(0xFFE2E8F0),
      thickness: 1,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme).copyWith(
      displayLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        letterSpacing: -1.0,
      ),
      headlineMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
      titleLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
      ),
      titleMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      ),
      bodyLarge: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
      bodyMedium: GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        height: 1.45,
      ),
    ),
  );

  // Pipeline Status Semantic Colors
  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'interested':
        return emeraldHot; // #10B981
      case 'demo':
        return accentViolet; // #8B5CF6
      case 'deal':
        return const Color(0xFF059669); // #059669
      case 'outreach':
        return primaryBlue; // #2563EB
      case 'junk':
        return slateMuted; // #64748B
      case 'lost':
        return const Color(0xFFEF4444); // #EF4444
      default:
        return primaryBlue;
    }
  }

  // Priority Semantic Colors
  static Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return const Color(0xFFEF4444);
      case 'medium':
        return const Color(0xFFF59E0B);
      case 'low':
        return const Color(0xFF64748B);
      default:
        return const Color(0xFF64748B);
    }
  }
}
