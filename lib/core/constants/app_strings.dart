/// 앱 전역 한국어 문자열 상수
/// UI에 직접 리터럴 문자열 사용 금지 — 이 파일에서만 관리
abstract final class AppStrings {
  // ── 앱 공통 ───────────────────────────────────────────────
  static const String appName        = '이도AI점술';
  static const String appTagline     = 'AI와 함께하는 나만의 운세 상담';
  static const String confirm        = '확인';
  static const String cancel         = '취소';
  static const String close          = '닫기';
  static const String next           = '다음';
  static const String complete       = '완료';
  static const String retry          = '다시 시도';
  static const String loading        = '잠시만요...';
  static const String save           = '저장';
  static const String delete         = '삭제';
  static const String edit           = '수정';
  static const String share          = '공유하기';

  // ── 에러 공통 ─────────────────────────────────────────────
  static const String errorGeneric       = '오류가 발생했습니다. 다시 시도해 주세요.';
  static const String errorNetwork       = '네트워크 연결을 확인해 주세요.';
  static const String errorServer        = '서버 오류가 발생했습니다. 잠시 후 다시 시도해 주세요.';
  static const String errorUnauthorized  = '로그인이 필요합니다.';
  static const String errorTimeout       = '요청 시간이 초과되었습니다.';

  // ── 인증 ──────────────────────────────────────────────────
  static const String login              = '로그인';
  static const String logout             = '로그아웃';
  static const String register           = '회원가입';
  static const String loginWithKakao     = '카카오로 로그인';
  static const String loginWithNaver     = '네이버로 로그인';
  static const String loginWithGoogle    = '구글로 로그인';
  static const String loginWithApple     = 'Apple로 로그인';
  static const String loginWithEmail     = '이메일로 로그인';
  static const String registerWithEmail  = '이메일로 회원가입';
  static const String emailHint          = '이메일 주소를 입력해 주세요';
  static const String passwordHint       = '비밀번호를 입력해 주세요 (6자 이상)';
  static const String passwordConfirmHint= '비밀번호를 한 번 더 입력해 주세요';
  static const String forgotPassword     = '비밀번호를 잊으셨나요?';
  static const String alreadyHaveAccount = '이미 계정이 있으신가요?';
  static const String noAccount          = '아직 계정이 없으신가요?';

  // 만 17세 미만 가입 불가 안내
  static const String ageLimitTitle   = '가입 불가';
  static const String ageLimitMessage = '이도AI점술은 만 17세 이상만 이용하실 수 있습니다.';

  // ── 프로필 설정 (회원가입 2단계) ──────────────────────────
  static const String profileSetupTitle   = '기본 정보 입력';
  static const String profileSetupSubtitle= '정확한 운세 상담을 위해\n아래 정보를 입력해 주세요.';
  static const String nameLabel           = '성명';
  static const String nameHint            = '실명을 입력해 주세요';
  static const String birthDateLabel      = '생년월일';
  static const String birthDateHint       = '예) 1990년 01월 01일';
  static const String birthTimeLabel      = '태어난 시간';
  static const String birthTimeUnknown    = '모름';
  static const String birthPlaceLabel     = '출생지';
  static const String birthPlaceHint      = '예) 서울특별시 강남구';
  static const String genderLabel         = '성별';
  static const String genderMale          = '남';
  static const String genderFemale        = '여';

  // ── 홈 ────────────────────────────────────────────────────
  static const String homeTitle          = '상담 목록';
  static const String newConsultation    = '새 상담 시작';
  static const String noSessions         = '아직 상담 내역이 없어요.\n새 상담을 시작해 보세요.';
  static const String pinSession         = '상단 고정';
  static const String unpinSession       = '고정 해제';
  static const String renameSession      = '이름 변경';
  static const String deleteSession      = '상담 삭제';
  static const String deleteSessionConfirm = '이 상담 내역을 삭제할까요?\n삭제한 내역은 복구할 수 없습니다.';
  static const String sessionNameHint    = '상담 이름을 입력해 주세요';

  // 크레딧 / 사용량
  static const String creditLabel        = '크레딧';
  static const String charUsage          = '이번 달 사용량';
  static const String charRemaining      = '잔여 글자';
  static const String upgrade            = '업그레이드';

  // ── 비로그인 차단 모달 ─────────────────────────────────────
  static const String loginRequiredTitle   = '로그인이 필요해요';
  static const String loginRequiredMessage = '상담 서비스는 로그인 후 이용하실 수 있어요.\n지금 로그인하시겠어요?';
  static const String goToLogin            = '로그인하러 가기';

  // ── 상담 유형 선택 ─────────────────────────────────────────
  static const String fortuneTypeTitle    = '상담 유형 선택';
  static const String fortuneTypeSaju     = '사주 상담';
  static const String fortuneTypeTarot    = '타로 상담';
  static const String fortuneTypeCombined = '종합 상담';
  static const String fortuneTypeSajuDesc    = '사주팔자로 나의 운명을 살펴봐요';
  static const String fortuneTypeTarotDesc   = '타로 카드로 현재의 흐름을 읽어봐요';
  static const String fortuneTypeCombinedDesc= '사주와 타로를 함께 활용한 심층 상담';

  // 사주 입력
  static const String sajuTitle         = '사주 정보 입력';
  static const String sajuMySelf        = '내 사주 보기';
  static const String sajuOther         = '다른 사람 사주 보기';
  static const String sajuRelationLabel = '관계 (작계 선택)';
  static const String sajuTitleLabel    = '호칭';
  static const String sajuTitleHint     = '예) 어머니, 남자친구, 친구';
  static const String sajuRelations     = '본인,부모님,자녀,배우자,연인,형제자매,친구,직장동료,기타';

  // 타로 뽑기
  static const String tarotTitle        = '타로 카드 선택';
  static const String tarotDraw3        = '3장 뽑기';
  static const String tarotDraw6        = '6장 뽑기';
  static const String tarotDraw3Desc    = '과거 · 현재 · 미래';
  static const String tarotDraw6Desc    = '더 깊은 심층 해석';
  static const String tarotShuffling    = '카드를 섞고 있어요...';
  static const String tarotSelectGuide  = '마음을 집중하고 끌리는 카드를 선택해 주세요.';
  static const String tarotSelected     = '장 선택됨';
  static const String tarotStartChat    = '이 카드로 상담 시작';

  // 주의사항
  static const String noticeTitle       = '이용 전 확인해 주세요';
  static const String noticeAgree       = '내용을 확인했습니다';

  // ── 채팅 ──────────────────────────────────────────────────
  static const String chatInputHint     = '내담자님의 고민을 편하게 말씀해 주세요';
  static const String chatCopyAll       = '전체 복사';
  static const String chatTTS           = '음성으로 듣기';
  static const String chatTTSStop       = '음성 중지';
  static const String chatCapture       = '요약 캡처';
  static const String chatCopied        = '복사되었습니다.';
  static const String chatStreaming     = '답변을 생성하고 있어요...';

  // 사용량 초과
  static const String usageLimitTitle   = '이번 달 상담 한도를 모두 사용했어요';
  static const String usageLimitMessage = '무료 플랜은 월 10,000자까지 이용하실 수 있어요.\n구독하시면 월 200,000자를 이용하실 수 있습니다.';
  static const String usageLimitCta     = '지금 구독하기';

  // ── 구독 ──────────────────────────────────────────────────
  static const String subscriptionTitle     = '구독 플랜';
  static const String planMonthly           = '월간 구독';
  static const String planYearly            = '연간 구독';
  static const String planPrice             = '월 13,800원';
  static const String planYearlyDiscount    = '연간 결제 시 20% 할인';
  static const String planFirstDiscount     = '첫 결제 첫 달 20% 할인';
  static const String planTrial             = '3일 무료 체험';
  static const String planCharLimit         = '월 200,000자 제공';
  static const String subscribeCta          = '구독 시작하기';
  static const String restorePurchase       = '구매 복원';
  static const String subscriptionTerms     = '구독 이용약관';
  static const String subscriptionPrivacy   = '개인정보처리방침';

  // ── 캡처 / 공유 ───────────────────────────────────────────
  static const String captureTitle       = '요약 미리보기';
  static const String captureSubtitle    = 'AI가 상담 내용을 600자 이내로 요약했어요.';
  static const String captureShareCta    = '이미지로 공유하기';
  static const String captureSaveCta    = '갤러리에 저장';
  static const String captureSaved       = '갤러리에 저장되었습니다.';

  // ── 프로필 드로어 ─────────────────────────────────────────
  static const String profileTitle       = '내 정보';
  static const String profileCredit      = '잔여 크레딧';
  static const String profileSettings    = '설정';
  static const String profileLogout      = '로그아웃';
  static const String profileLogoutConfirm = '로그아웃 하시겠어요?';

  // ── 온보딩 주의사항 본문 ───────────────────────────────────
  static const String noticeBody = '''
• 이도AI점술은 오락 및 참고 목적의 서비스입니다.
• 상담 결과는 AI 생성 콘텐츠로, 실제 미래를 보장하거나 예측하지 않습니다.
• 의료·법률·재정 등 전문 영역의 결정은 반드시 해당 분야 전문가와 상담하세요.
• 입력하신 개인정보는 상담 목적으로만 사용되며 제3자에게 제공되지 않습니다.
• 만 17세 미만은 이용하실 수 없습니다.
• 상담 내용은 서비스 품질 향상을 위해 활용될 수 있습니다.
''';
}
