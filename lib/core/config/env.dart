import 'package:envied/envied.dart';

part 'env.g.dart';

/// 환경변수 — 실제 값은 프로젝트 루트 .env 파일에 기입
/// build_runner 실행: dart run build_runner build --delete-conflicting-outputs
/// .env 파일은 반드시 .gitignore에 포함시킬 것
@Envied(path: '.env', obfuscate: true)
abstract class Env {
  /// Cloud Functions SSE 엔드포인트 베이스 URL
  /// 예) https://asia-northeast3-YOUR_PROJECT.cloudfunctions.net
  @EnviedField(varName: 'FUNCTIONS_BASE_URL', obfuscate: true)
  static final String functionsBaseUrl = _Env.functionsBaseUrl;

  /// RevenueCat API Key (Android)
  @EnviedField(varName: 'REVENUECAT_ANDROID_KEY', obfuscate: true)
  static final String revenueCatAndroidKey = _Env.revenueCatAndroidKey;

  /// RevenueCat API Key (iOS)
  @EnviedField(varName: 'REVENUECAT_IOS_KEY', obfuscate: true)
  static final String revenueCatIosKey = _Env.revenueCatIosKey;

  /// Kakao Native App Key
  @EnviedField(varName: 'KAKAO_NATIVE_KEY', obfuscate: true)
  static final String kakaoNativeKey = _Env.kakaoNativeKey;
}
