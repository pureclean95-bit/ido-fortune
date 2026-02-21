/// 개인정보 마스킹 유틸
/// 캡처/공유 요약 생성 전 AI 응답에서 개인식별정보를 제거
abstract final class PrivacyMasker {
  // ── 한국 전화번호 패턴 ─────────────────────────────────────
  static final _phoneRegex = RegExp(
    r'01[016789]-?\d{3,4}-?\d{4}',
  );

  // ── 이메일 패턴 ────────────────────────────────────────────
  static final _emailRegex = RegExp(
    r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}',
  );

  // ── 주민등록번호 (앞 6자리-뒷 7자리) ──────────────────────
  static final _rrnRegex = RegExp(
    r'\d{6}-[1-4]\d{6}',
  );

  // ── 생년월일 (YYYY년 MM월 DD일) ───────────────────────────
  static final _birthDateRegex = RegExp(
    r'\d{4}년\s?\d{1,2}월\s?\d{1,2}일',
  );

  // ── 구체적 주소 (시/도 + 구/군 + 동/읍/면 패턴) ───────────
  static final _addressRegex = RegExp(
    r'[가-힣]+(특별시|광역시|특별자치시|도|특별자치도)\s[가-힣]+(시|군|구)\s[가-힣]+(동|읍|면|로|길)',
  );

  /// 텍스트에서 개인정보 패턴을 마스킹
  static String mask(String text) {
    String result = text;
    result = result.replaceAll(_phoneRegex,   '***-****-****');
    result = result.replaceAll(_emailRegex,   '***@***.***');
    result = result.replaceAll(_rrnRegex,     '******-*******');
    result = result.replaceAll(_birthDateRegex, '****년 **월 **일');
    result = result.replaceAll(_addressRegex, '[주소 생략]');
    return result;
  }

  /// 600자 초과 시 잘라내기 + 마스킹
  static String maskAndTruncate(String text, {int maxLength = 600}) {
    final masked = mask(text);
    if (masked.length <= maxLength) return masked;
    return '${masked.substring(0, maxLength)}...';
  }
}
