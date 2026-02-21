import 'package:intl/intl.dart';

/// 날짜/시간 포매터 유틸
abstract final class DateFormatter {
  // 생년월일: "1990년 01월 01일"
  static String birthDate(DateTime dt) =>
      DateFormat('yyyy년 MM월 dd일', 'ko_KR').format(dt);

  // 짧은 날짜: "01월 01일"
  static String shortDate(DateTime dt) =>
      DateFormat('MM월 dd일', 'ko_KR').format(dt);

  // 채팅 타임스탬프: "오후 3:24"
  static String chatTime(DateTime dt) =>
      DateFormat('a h:mm', 'ko_KR').format(dt);

  // 세션 날짜: "2024년 12월 01일"
  static String sessionDate(DateTime dt) =>
      DateFormat('yyyy년 MM월 dd일', 'ko_KR').format(dt);

  // 상대 시간: "방금 전", "3분 전", "어제" 등
  static String relative(DateTime dt) {
    final now  = DateTime.now();
    final diff = now.difference(dt);

    if (diff.inSeconds < 60)  return '방금 전';
    if (diff.inMinutes < 60)  return '${diff.inMinutes}분 전';
    if (diff.inHours < 24)    return '${diff.inHours}시간 전';
    if (diff.inDays == 1)     return '어제';
    if (diff.inDays < 7)      return '${diff.inDays}일 전';
    return shortDate(dt);
  }

  // 월 사용량 리셋 기준 문자열: "2024-12"
  static String yearMonth(DateTime dt) =>
      DateFormat('yyyy-MM').format(dt);
}
