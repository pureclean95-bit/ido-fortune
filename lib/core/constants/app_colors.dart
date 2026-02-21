import 'package:flutter/material.dart';

/// 앱 전역 컬러 상수
/// 메인: #3E7CB1 / 배경: #FFFFFF
abstract final class AppColors {
  // ── Brand ──────────────────────────────────────────────────
  static const Color primary      = Color(0xFF3E7CB1); // 메인 블루
  static const Color primaryLight = Color(0xFF6FA3D1); // 밝은 블루
  static const Color primaryDark  = Color(0xFF2A5A8A); // 어두운 블루

  // ── Background ─────────────────────────────────────────────
  static const Color background   = Color(0xFFFFFFFF); // 앱 전체 배경
  static const Color surfaceGrey  = Color(0xFFF5F7FA); // 카드 뒷배경용

  // ── Glass ──────────────────────────────────────────────────
  /// 글래스 카드 기본 배경 (흰색 반투명)
  static const Color glassFill    = Color(0xB3FFFFFF); // 70% 흰색
  /// 글래스 테두리
  static const Color glassBorder  = Color(0x66FFFFFF); // 40% 흰색
  /// 글래스 그림자
  static const Color glassShadow  = Color(0x1A3E7CB1); // 10% 메인블루

  // ── Text ───────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFF1A2B3C); // 본문 진한 네이비
  static const Color textSecondary = Color(0xFF5C7A96); // 보조 텍스트
  static const Color textHint      = Color(0xFFAABDCC); // 플레이스홀더
  static const Color textOnPrimary = Color(0xFFFFFFFF); // 주요 버튼 위 텍스트

  // ── Status ─────────────────────────────────────────────────
  static const Color success = Color(0xFF4CAF7D);
  static const Color warning = Color(0xFFF5A623);
  static const Color error   = Color(0xFFE05C5C);
  static const Color info    = Color(0xFF5BA4CF);

  // ── Chat Bubble ────────────────────────────────────────────
  static const Color bubbleUser      = Color(0xFF3E7CB1); // 사용자 말풍선
  static const Color bubbleAssistant = Color(0xFFFFFFFF); // AI 말풍선
  static const Color bubbleUserText  = Color(0xFFFFFFFF);
  static const Color bubbleAIText    = Color(0xFF1A2B3C);

  // ── Divider / Border ───────────────────────────────────────
  static const Color divider = Color(0xFFE8EEF4);
  static const Color border  = Color(0xFFD0DDE8);

  // ── Gradient ───────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3E7CB1), Color(0xFF2A5A8A)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFF0F5FA)],
  );

  // 타로 카드 뒷면 그라디언트
  static const LinearGradient tarotCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2A5A8A), Color(0xFF1A3A5C)],
  );
}
