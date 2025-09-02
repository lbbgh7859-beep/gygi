import 'package:flutter/material.dart';

class AppColors {
  // Kwai's exact color scheme
  static const Color primary = Color(0xFFFF6B35); // Kwai orange
  static const Color secondary = Color(0xFFFF8C42);
  static const Color accent = Color(0xFFFFA726);
  
  static const Color background = Color(0xFF000000);
  static const Color surface = Color(0xFF1A1A1A);
  static const Color cardBackground = Color(0xFF2A2A2A);
  
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textHint = Color(0xFF666666);
  
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFC107);
  
  static const Color iconActive = Color(0xFFFFFFFF);
  static const Color iconInactive = Color(0xFF666666);
  
  static const Color divider = Color(0xFF333333);
  static const Color shadow = Color(0x40000000);
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF1A1A1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}