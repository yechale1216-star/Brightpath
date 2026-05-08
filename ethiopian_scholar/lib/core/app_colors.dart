import 'package:flutter/material.dart';

class AppColors {
  static const Color surface = Color(0xFFF8F9FF);
  static const Color primary = Color(0xFF004AC6);
  static const Color onPrimary = Colors.white;
  static const Color primaryContainer = Color(0xFF2563EB);
  static const Color secondary = Color(0xFF006C49);
  static const Color secondaryContainer = Color(0xFF6CF8BB);
  static const Color tertiary = Color(0xFF784B00);
  static const Color tertiaryContainer = Color(0xFF996100);
  static const Color error = Color(0xFFBA1A1A);
  static const Color background = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color outline = Color(0xFF737686);
  static const Color modernBorder = Color(0xFFE2E8F0);
  static const Color darkSurface = Color(0xFF0F172A);
  static const Color onSecondaryContainer = Color(0xFF002114);
  
  // Custom Gradients (from DESIGN.md)
  static const LinearGradient achievementGradient = LinearGradient(
    colors: [Color(0xFFFFB95F), Color(0xFF784B00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
