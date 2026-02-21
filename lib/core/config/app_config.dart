/// 앱 환경 분리 설정
/// --dart-define=APP_ENV=prod 로 빌드 시 환경 구분
enum AppEnvironment { dev, prod }

abstract final class AppConfig {
  // ── 환경 판별 ─────────────────────────────────────────────
  static const String _envRaw =
      String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  static AppEnvironment get environment =>
      _envRaw == 'prod' ? AppEnvironment.prod : AppEnvironment.dev;

  static bool get isDev  => environment == AppEnvironment.dev;
  static bool get isProd => environment == AppEnvironment.prod;

  // ── Cloud Functions 엔드포인트 ────────────────────────────
  // Env 클래스(envied)에서 실제 URL을 가져옴
  // 빌드 전 env.g.dart가 생성되어야 함
  static String get chatStreamEndpoint =>
      '${_functionsBase}/chatStream';

  /// dev: 에뮬레이터, prod: 실제 Functions URL
  static String get _functionsBase => isDev
      ? 'http://localhost:5001/YOUR_PROJECT/asia-northeast3'
      // ignore: invalid_use_of_protected_member — Env.functionsBaseUrl
      : _prodFunctionsBase;

  // prod 값은 env.dart의 Env.functionsBaseUrl 에서 주입
  // (순환 import 방지를 위해 main.dart에서 한 번만 초기화)
  static late final String _prodFunctionsBase;

  /// main.dart 의 Firebase 초기화 직후 호출
  static void init({required String prodFunctionsBaseUrl}) {
    _prodFunctionsBase = prodFunctionsBaseUrl;
  }

  // ── 사용량 제한 ───────────────────────────────────────────
  /// 무료 사용자 월 최대 글자 수
  static const int freeMonthlyCharLimit = 10000;

  /// 구독 사용자 월 최대 글자 수
  static const int paidMonthlyCharLimit = 200000;

  /// 상세 질문 1회 소모 기준 (참고용 — 실제는 서버에서 charCount 반환)
  static const int detailAnswerCharEstimate = 2500;

  /// 꼬리 질문 1회 소모 기준
  static const int followUpAnswerCharEstimate = 700;

  // ── RevenueCat 상품 ID ────────────────────────────────────
  static const String rcMonthlyProductId = 'ido_monthly_13800';
  static const String rcYearlyProductId  = 'ido_yearly_132480'; // 13800*12*0.8

  // ── 타로 덱 설정 ──────────────────────────────────────────
  static const int tarotDeckSize       = 78; // 메이저 22 + 마이너 56
  static const int tarotDrawCountShort = 3;
  static const int tarotDrawCountLong  = 6;

  // ── SSE 재연결 정책 ───────────────────────────────────────
  static const int    sseMaxRetries           = 3;
  static const List<int> sseRetryDelaysSeconds = [1, 2, 4]; // 지수 백오프

  // ── 캡처 요약 ─────────────────────────────────────────────
  static const int summaryMaxChars = 600;

  // ── 무료 체험 ─────────────────────────────────────────────
  static const int trialDays              = 3;
  static const int trialEndNoticeHours    = 24; // 종료 24시간 전 FCM 발송
}
