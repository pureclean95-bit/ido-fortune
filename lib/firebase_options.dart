// GENERATED FILE — FlutterFire CLI로 자동 생성됩니다.
// 실행: flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID
// 이 파일을 수동으로 수정하지 마세요.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web is not supported');
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS     => ios,
      _ => throw UnsupportedError(
          '지원하지 않는 플랫폼: $defaultTargetPlatform',
        ),
    };
  }

  // ── Android ─────────────────────────────────────────────
  // flutterfire configure 실행 후 실제 값으로 교체됩니다
  static const FirebaseOptions android = FirebaseOptions(
    apiKey:            'YOUR_ANDROID_API_KEY',
    appId:             'YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId:         'YOUR_PROJECT_ID',
    storageBucket:     'YOUR_STORAGE_BUCKET',
  );

  // ── iOS ─────────────────────────────────────────────────
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey:            'YOUR_IOS_API_KEY',
    appId:             'YOUR_IOS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId:         'YOUR_PROJECT_ID',
    storageBucket:     'YOUR_STORAGE_BUCKET',
    iosBundleId:       'com.yourcompany.idoFortune',
  );
}
