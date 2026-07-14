import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette
  static const Color primary = Color(0xFF0057FF);
  static const Color cyanAccent = Color(0xFF00E0FF);
  
  // Neutral Scale
  static const Color darkSlate = Color(0xFF1E293B);      // Headings & Dark Bg
  static const Color mediumDarkSlate = Color(0xFF64748B); // Secondary Text
  static const Color mediumLightSlate = Color(0xFF94A3B8); // Borders & Icons
  static const Color lightSlate = Color(0xFFE2E8F0);      // Divider & Unselected
  static const Color background = Color(0xFFF8FAFC);      // App Background

  // Semantic Status
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  
  // Helper accessors
  static const Color textPrimary = darkSlate;
  static const Color textSecondary = mediumDarkSlate;
}
