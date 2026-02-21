import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';

import 'app.dart';
import 'core/config/app_config.dart';
import 'core/config/env.dart';
import 'firebase_options.dart'; // FlutterFire CLI 생성 파일

// FCM 백그라운드 메시지 핸들러
// — 반드시 최상위(top-level) 함수여야 함
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // 백그라운드 알림 처리는 11단계(FCM)에서 구현
  debugPrint('[FCM 백그라운드] 메시지 수신: ${message.messageId}');
}

Future<void> main() async {
  // ── Flutter 엔진 초기화 ─────────────────────────────────
  WidgetsFlutterBinding.ensureInitialized();

  // ── 화면 방향 고정 (세로 고정) ───────────────────────────
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ── 상태바 / 네비게이션바 투명 설정 ─────────────────────
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor:           Colors.transparent,
      statusBarIconBrightness:  Brightness.dark,
      statusBarBrightness:      Brightness.light,
    ),
  );

  // ── Firebase 초기화 ─────────────────────────────────────
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ── FCM 백그라운드 핸들러 등록 ───────────────────────────
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // ── Kakao SDK 초기화 ─────────────────────────────────────
  KakaoSdk.init(nativeAppKey: Env.kakaoNativeKey);

  // ── AppConfig prod 초기화 (env 값 주입) ──────────────────
  AppConfig.init(prodFunctionsBaseUrl: Env.functionsBaseUrl);

  // ── 앱 실행 ──────────────────────────────────────────────
  runApp(
    const ProviderScope(
      child: IdoFortuneApp(),
    ),
  );
}
