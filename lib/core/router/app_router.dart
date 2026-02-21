import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/profile_setup_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/fortune/presentation/screens/fortune_type_screen.dart';
import '../../features/fortune/presentation/screens/saju_input_screen.dart';
import '../../features/fortune/presentation/screens/tarot_draw_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/capture/presentation/screens/capture_preview_screen.dart';
import '../../features/subscription/presentation/screens/subscription_screen.dart';
import '../../features/onboarding/presentation/screens/notice_screen.dart';
import 'route_names.dart';

part 'app_router.g.dart';

// ── 라우터 Provider ──────────────────────────────────────────
@riverpod
GoRouter appRouter(Ref ref) {
  // 인증 상태를 리슨하여 redirect 트리거
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: RoutePaths.home,
    debugLogDiagnostics: true, // dev 환경에서만 활성화 (prod 빌드 시 false)
    redirect: (BuildContext context, GoRouterState state) {
      // 인증 상태 로딩 중 — 리다이렉트 없이 대기
      if (authState.isLoading) return null;

      final isLoggedIn   = authState.value != null;
      final isGoingLogin = state.matchedLocation == RoutePaths.login ||
                           state.matchedLocation == RoutePaths.register;

      // 로그인된 상태에서 로그인 화면 접근 → 홈으로
      if (isLoggedIn && isGoingLogin) return RoutePaths.home;

      // 로그아웃 상태에서 보호 경로 접근 → 로그인으로
      // (홈/공지/구독은 비로그인도 열람 가능 — 채팅만 모달로 차단)
      final protectedPaths = [
        RoutePaths.chat,
        RoutePaths.fortuneType,
        RoutePaths.sajuInput,
        RoutePaths.tarotDraw,
        RoutePaths.capturePreview,
        RoutePaths.profile,
        RoutePaths.profileSetup,
      ];

      final isGoingProtected = protectedPaths.any(
        (p) => state.matchedLocation.startsWith(
          // ':sessionId' 같은 파라미터 경로 prefix 처리
          p.split(':').first,
        ),
      );

      if (!isLoggedIn && isGoingProtected) {
        // 로그인 완료 후 원래 경로로 돌아오기 위해 redirect 파라미터 보존
        return '${RoutePaths.login}?redirect=${Uri.encodeComponent(state.uri.toString())}';
      }

      return null; // 리다이렉트 없음
    },
    routes: [
      // ── 홈 (쉘 없이 단일 경로) ───────────────────────────
      GoRoute(
        path:  RoutePaths.home,
        name:  RouteNames.home,
        builder: (_, __) => const HomeScreen(),
      ),

      // ── 인증 ─────────────────────────────────────────────
      GoRoute(
        path:  RoutePaths.login,
        name:  RouteNames.login,
        builder: (_, state) {
          final redirect = state.uri.queryParameters['redirect'];
          return LoginScreen(redirectPath: redirect);
        },
      ),
      GoRoute(
        path:  RoutePaths.register,
        name:  RouteNames.register,
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path:  RoutePaths.profileSetup,
        name:  RouteNames.profileSetup,
        builder: (_, state) {
          // 소셜 로그인 직후 extra로 uid 전달
          final uid = state.extra as String?;
          return ProfileSetupScreen(uid: uid);
        },
      ),

      // ── 온보딩 / 주의사항 ────────────────────────────────
      GoRoute(
        path:  RoutePaths.notice,
        name:  RouteNames.notice,
        builder: (_, state) {
          // extra: 주의사항 확인 후 이동할 다음 경로
          final nextRoute = state.extra as String? ?? RoutePaths.fortuneType;
          return NoticeScreen(nextRoute: nextRoute);
        },
      ),

      // ── 상담 유형 선택 ───────────────────────────────────
      GoRoute(
        path:  RoutePaths.fortuneType,
        name:  RouteNames.fortuneType,
        builder: (_, __) => const FortuneTypeScreen(),
      ),
      GoRoute(
        path:  RoutePaths.sajuInput,
        name:  RouteNames.sajuInput,
        builder: (_, __) => const SajuInputScreen(),
      ),
      GoRoute(
        path:  RoutePaths.tarotDraw,
        name:  RouteNames.tarotDraw,
        builder: (_, __) => const TarotDrawScreen(),
      ),

      // ── 채팅 ─────────────────────────────────────────────
      GoRoute(
        path:  RoutePaths.chat, // '/chat/:sessionId'
        name:  RouteNames.chat,
        builder: (_, state) {
          final sessionId = state.pathParameters['sessionId']!;
          return ChatScreen(sessionId: sessionId);
        },
      ),

      // ── 캡처 / 공유 ──────────────────────────────────────
      GoRoute(
        path:  RoutePaths.capturePreview,
        name:  RouteNames.capturePreview,
        builder: (_, state) {
          // extra: 요약 텍스트(String)
          final summaryText = state.extra as String? ?? '';
          return CapturePreviewScreen(summaryText: summaryText);
        },
      ),

      // ── 구독 ─────────────────────────────────────────────
      GoRoute(
        path:  RoutePaths.subscription,
        name:  RouteNames.subscription,
        builder: (_, __) => const SubscriptionScreen(),
      ),
    ],

    // ── 에러 페이지 ───────────────────────────────────────
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 56, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              '페이지를 찾을 수 없습니다.',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go(RoutePaths.home),
              child: const Text('홈으로 돌아가기'),
            ),
          ],
        ),
      ),
    ),
  );
}
