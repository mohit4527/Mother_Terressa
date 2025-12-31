import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Medical/Healthcare theme
  static const Color primary = Color(0xFF00A896); // Teal
  static const Color primaryDark = Color(0xFF028174);
  static const Color primaryLight = Color(0xFF02C3BD);

  // Secondary Colors
  static const Color secondary = Color(0xFFFF6B6B); // Warm red
  static const Color secondaryDark = Color(0xFFEE5A52);
  static const Color secondaryLight = Color(0xFFFF8E8E);

  // Accent Colors
  static const Color accent = Color(0xFFFFA500); // Orange
  static const Color accentLight = Color(0xFFFFBD4A);

  // Background Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color cardBackground = Colors.white;
  static const Color darkBackground = Color(0xFF1A1A2E);

  // Text Colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);
  static const Color textLight = Color(0xFFB2BEC3);
  static const Color textWhite = Colors.white;

  // Status Colors
  static const Color success = Color(0xFF00D084);
  static const Color error = Color(0xFFFF6B6B);
  static const Color warning = Color(0xFFFFA500);
  static const Color info = Color(0xFF0984E3);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadow
  static BoxShadow cardShadow = BoxShadow(
    color: Colors.black.withValues(alpha: 0.08),
    blurRadius: 10,
    offset: const Offset(0, 4),
  );

  static BoxShadow buttonShadow = BoxShadow(
    color: primary.withValues(alpha: 0.3),
    blurRadius: 15,
    offset: const Offset(0, 5),
  );
}
