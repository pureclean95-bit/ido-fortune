import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

/// 앱 루트 위젯
/// ProviderScope는 main.dart에서 감싸므로 여기서는 ConsumerWidget 사용
class IdoFortuneApp extends ConsumerWidget {
  const IdoFortuneApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // GoRouter 인스턴스 — authStateProvider 변경 시 자동 재빌드
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      // ── 기본 설정 ───────────────────────────────────────
      title:            '이도AI점술',
      debugShowCheckedModeBanner: false,

      // ── 라우팅 ──────────────────────────────────────────
      routerConfig: router,

      // ── 테마 ────────────────────────────────────────────
      theme:      AppTheme.light,
      themeMode:  ThemeMode.light, // 다크모드 미지원 (요구사항에 없음)

      // ── 로케일 (한국어 고정) ─────────────────────────────
      locale: const Locale('ko', 'KR'),
      supportedLocales: const [Locale('ko', 'KR')],
      localizationsDelegates: const [
        // 필요 시 flutter_localizations 추가
        // GlobalMaterialLocalizations.delegate,
        // GlobalWidgetsLocalizations.delegate,
        // GlobalCupertinoLocalizations.delegate,
      ],

      // ── 빌더: 전역 오버레이 설정 ─────────────────────────
      builder: (context, child) {
        // 시스템 폰트 스케일 고정 (접근성 고려 시 제거 가능)
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.85, 1.15),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
