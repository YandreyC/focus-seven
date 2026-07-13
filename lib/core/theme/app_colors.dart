import 'package:flutter/material.dart';

/// [AppColors] defines the color palette for the Focus7 application.
/// 
/// Modern, vibrant colors for a premium productivity experience.
class AppColors {
  // Brand Colors - Modern Indigo/Violet
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color accent = Color(0xFF818CF8);
  
  // Light Mode Colors
  static const Color background = Color(0xFFF1F5F9); // Lighter blue-grey
  static const Color surface = Colors.white;
  static const Color onBackground = Color(0xFF0F172A); // Dark Slate
  static const Color onSurface = Color(0xFF1E293B);
  
  // Dark Mode Colors
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color onBackgroundDark = Color(0xFFF1F5F9);
  static const Color onSurfaceDark = Color(0xFFE2E8F0);
  
  // Modern Priority Colors (Vibrant)
  static const Color priorityHigh = Color(0xFFEF4444);   // Rose/Red
  static const Color priorityMedium = Color(0xFFF59E0B); // Amber
  static const Color priorityLow = Color(0xFF10B981);    // Emerald Green

  // Priority Background Tints (for modern card look)
  static Color priorityHighTint(bool isDark) => 
      isDark ? const Color(0xFFEF4444).withOpacity(0.15) : const Color(0xFFEF4444).withOpacity(0.08);
  static Color priorityMediumTint(bool isDark) => 
      isDark ? const Color(0xFFF59E0B).withOpacity(0.15) : const Color(0xFFF59E0B).withOpacity(0.08);
  static Color priorityLowTint(bool isDark) => 
      isDark ? const Color(0xFF10B981).withOpacity(0.15) : const Color(0xFF10B981).withOpacity(0.08);
  
  // Task States
  static const Color taskCompleted = Color(0xFF94A3B8);
}
