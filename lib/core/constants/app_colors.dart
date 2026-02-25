import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF6C5CE7);
  static const Color primaryLight = Color(0xFFB8B0F0);
  static const Color primaryLight10 = Color(0x1A6C5CE7);
  static const Color primaryDark = Color(0xFF5A4BD1);

  // Background
  static const Color background = Color(0xFFF0F2F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color inputBackground = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Border
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderFocused = Color(0xFF6C5CE7);

  // Status
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // Social
  static const Color kakao = Color(0xFFFEE500);
  static const Color kakaoText = Color(0xFF191919);
  static const Color naver = Color(0xFF03C75A);
  static const Color google = Color(0xFFFFFFFF);
  static const Color googleText = Color(0xFF757575);
  static const Color apple = Color(0xFF000000);

  // Fortune
  static const Color fortuneGold = Color(0xFFFFD700);
  static const Color fortunePurple = Color(0xFF9B59B6);
  static const Color fortuneBlue = Color(0xFF3498DB);

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C5CE7), Color(0xFF8B7CF0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Onboarding
  static const Color onboardingDotActive = Color(0xFF6C5CE7);
  static const Color onboardingDotInactive = Color(0xFFD1D5DB);
  static const Color onboardingMenuIcon = Color(0xFF6C5CE7);
  static const Color onboardingMenuBg = Color(0xFFF3F0FF);

  // Divider
  static const Color divider = Color(0xFFE5E7EB);

  // Disabled
  static const Color disabled = Color(0xFFD1D5DB);

  // Shadow (5% black — const 호환, 0x0D = 255*0.05)
  static const Color shadow5 = Color(0x0D000000);
}
