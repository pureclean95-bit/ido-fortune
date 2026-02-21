/// 나이 검증 유틸
abstract final class AgeValidator {
  /// 만 나이 계산
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    // 아직 생일이 지나지 않았으면 1살 빼기
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  /// 만 17세 이상 여부
  static bool isEligible(DateTime birthDate) {
    return calculateAge(birthDate) >= 17;
  }

  /// 검증 — 미달 시 에러 메시지 반환, 통과 시 null
  static String? validate(DateTime? birthDate) {
    if (birthDate == null) return '생년월일을 입력해 주세요.';
    if (!isEligible(birthDate)) {
      return '이도AI점술은 만 17세 이상만 이용하실 수 있습니다.';
    }
    return null;
  }
}
