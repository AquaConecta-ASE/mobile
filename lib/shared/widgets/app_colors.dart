import 'package:flutter/material.dart';

/// Application-wide color palette
///
/// This class defines all colors used throughout the application
/// to maintain a consistent visual design system.
class AppColors {
  // Primary colors
  static const Color primaryBlue = Color(0xFF2196F3);
  static const Color darkBlue = Color(0xFF1565C0);
  static const Color lightBlue = Color(0xFF64B5F6);

  // Status colors
  static const Color green = Color(0xFF4CAF50);
  static const Color orange = Color(0xFFFF9800);
  static const Color red = Color(0xFFF44336);

  // Neutral colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color mediumGray = Color(0xFF9E9E9E);
  static const Color darkGray = Color(0xFF616161);
  static const Color customGray = Color(0xFFE0E0E0);

  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);

  // Background colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF303030);

  // Accent colors
  static const Color accent = Color(0xFF03A9F4);
  static const Color accentLight = Color(0xFF4FC3F7);

  // Utility colors
  static const Color success = green;
  static const Color warning = orange;
  static const Color error = red;
  static const Color info = primaryBlue;

  // Border colors
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFFBDBDBD);

  // Shadow color
  static const Color shadow = Color(0x1A000000);

  // Disabled state
  static const Color disabled = Color(0xFFBDBDBD);

  // Transparent
  static const Color transparent = Colors.transparent;
}

