/// GoRouter 라우트 이름 상수
/// context.goNamed(RouteNames.xxx) 형태로 사용
abstract final class RouteNames {
  // ── 인증 ──────────────────────────────────────────────────
  static const String login        = 'login';
  static const String register     = 'register';
  static const String profileSetup = 'profileSetup';

  // ── 온보딩 ────────────────────────────────────────────────
  static const String notice       = 'notice';

  // ── 홈 ────────────────────────────────────────────────────
  static const String home         = 'home';

  // ── 상담 유형 선택 ─────────────────────────────────────────
  static const String fortuneType  = 'fortuneType';
  static const String sajuInput    = 'sajuInput';
  static const String tarotDraw    = 'tarotDraw';

  // ── 채팅 ──────────────────────────────────────────────────
  static const String chat         = 'chat';

  // ── 캡처 / 공유 ───────────────────────────────────────────
  static const String capturePreview = 'capturePreview';

  // ── 구독 ──────────────────────────────────────────────────
  static const String subscription = 'subscription';

  // ── 프로필 ────────────────────────────────────────────────
  static const String profile      = 'profile';
}

/// GoRouter 경로(path) 상수
abstract final class RoutePaths {
  static const String login        = '/login';
  static const String register     = '/register';
  static const String profileSetup = '/profile-setup';
  static const String notice       = '/notice';
  static const String home         = '/';
  static const String fortuneType  = '/fortune-type';
  static const String sajuInput    = '/saju-input';
  static const String tarotDraw    = '/tarot-draw';
  static const String chat         = '/chat/:sessionId';
  static const String capturePreview = '/capture-preview';
  static const String subscription = '/subscription';
  static const String profile      = '/profile';
}
