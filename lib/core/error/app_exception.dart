/// 앱 공통 예외 모델
/// 모든 repository / service 는 이 타입으로 예외를 래핑하여 throw
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// 네트워크 연결 불가
final class NetworkException extends AppException {
  const NetworkException([super.message = '네트워크 연결을 확인해 주세요.']);
}

/// 서버 오류 (5xx)
final class ServerException extends AppException {
  const ServerException([super.message = '서버 오류가 발생했습니다. 잠시 후 다시 시도해 주세요.']);
  factory ServerException.withCode(int code) =>
      ServerException('서버 오류가 발생했습니다. (오류 코드: $code)');
}

/// 인증 실패 / 토큰 만료
final class AuthException extends AppException {
  const AuthException([super.message = '로그인이 필요합니다.']);

  factory AuthException.fromCode(String code) {
    final msg = switch (code) {
      'user-not-found'     => '가입되지 않은 이메일입니다.',
      'wrong-password'     => '비밀번호가 올바르지 않습니다.',
      'email-already-in-use' => '이미 사용 중인 이메일입니다.',
      'invalid-email'      => '유효하지 않은 이메일 형식입니다.',
      'weak-password'      => '비밀번호는 6자 이상이어야 합니다.',
      'too-many-requests'  => '잠시 후 다시 시도해 주세요.',
      'network-request-failed' => '네트워크 연결을 확인해 주세요.',
      'user-disabled'      => '비활성화된 계정입니다. 고객센터에 문의해 주세요.',
      _                    => '로그인 중 오류가 발생했습니다.',
    };
    return AuthException(msg);
  }
}

/// 권한 없음 (다른 사용자의 리소스 접근 등)
final class PermissionException extends AppException {
  const PermissionException([super.message = '접근 권한이 없습니다.']);
}

/// 리소스를 찾을 수 없음
final class NotFoundException extends AppException {
  const NotFoundException([super.message = '요청한 정보를 찾을 수 없습니다.']);
}

/// 사용량 한도 초과 → 결제 유도
final class UsageLimitException extends AppException {
  const UsageLimitException([
    super.message = '이번 달 사용 가능한 글자 수를 모두 사용했습니다.',
  ]);
}

/// 요청 시간 초과
final class TimeoutException extends AppException {
  const TimeoutException([super.message = '요청 시간이 초과되었습니다. 다시 시도해 주세요.']);
}

/// SSE 스트리밍 오류
final class StreamException extends AppException {
  const StreamException([super.message = '답변 생성 중 오류가 발생했습니다. 다시 시도해 주세요.']);
}

/// 나이 제한 (만 17세 미만)
final class AgeLimitException extends AppException {
  const AgeLimitException()
      : super('이도AI점술은 만 17세 이상만 이용하실 수 있습니다.');
}

/// 입력값 검증 실패
final class ValidationException extends AppException {
  const ValidationException(super.message);
}
