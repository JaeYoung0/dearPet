import 'package:flutter/material.dart';

/// DearPet 앱 색상 팔레트
/// React Native의 src/constants/palette.ts에서 마이그레이션
class Palette {
  Palette._();

  // Primary Colors
  static const Color primary = Color(0xFF6B4EFF);
  static const Color primaryLight = Color(0xFF9D8FFF);
  static const Color primaryDark = Color(0xFF4A35B3);

  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color backgroundDark = Color(0xFF1A1A2E);
  static const Color surface = Colors.white;
  static const Color surfaceDark = Color(0xFF16213E);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);
  static const Color textOnPrimary = Colors.white;

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Universe Theme Colors (우주 테마)
  static const Color spaceBlack = Color(0xFF0D0D1A);
  static const Color starYellow = Color(0xFFFFD700);
  static const Color moonWhite = Color(0xFFF5F5F5);
  static const Color nebulaPurple = Color(0xFF9B59B6);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient universeGradient = LinearGradient(
    colors: [spaceBlack, Color(0xFF1A1A2E), nebulaPurple],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
