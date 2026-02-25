import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_strings.dart';
import '../storage/shared_prefs_provider.dart';
import 'route_names.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/profile_setup_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/onboarding/presentation/screens/terms_screen.dart';

// top-level final 대신 함수로 생성
// → SharedPrefsProvider.init() 이후에 호출되므로 initialLocation이 정확함
GoRouter createAppRouter() => GoRouter(
      initialLocation: SharedPrefsProvider.hasSeenOnboarding
          ? RoutePaths.login
          : RoutePaths.onboarding,
      redirect: (BuildContext context, GoRouterState state) {
        final seen = SharedPrefsProvider.hasSeenOnboarding;
        final loc = state.uri.path; // matchedLocation 대신 uri.path 사용

        final goingToOnboarding = loc == RoutePaths.onboarding;

        // 온보딩 안 봤는데 다른 곳 접근 → 온보딩으로
        if (!seen && !goingToOnboarding) {
          return RoutePaths.onboarding;
        }
        // 온보딩 봤는데 온보딩 접근 → 로그인으로
        if (seen && goingToOnboarding) {
          return RoutePaths.login;
        }
        return null;
      },
      errorBuilder: (context, state) =>
          const _PlaceholderScreen(title: AppStrings.placeholder404),
      routes: [
        GoRoute(
          name: RouteNames.onboarding,
          path: RoutePaths.onboarding,
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          name: RouteNames.login,
          path: RoutePaths.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          name: RouteNames.register,
          path: RoutePaths.register,
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          name: RouteNames.profileSetup,
          path: RoutePaths.profileSetup,
          builder: (context, state) => const ProfileSetupScreen(),
        ),
        GoRoute(
          name: RouteNames.terms,
          path: RoutePaths.terms,
          builder: (context, state) => const TermsScreen(),
        ),
        GoRoute(
          name: RouteNames.home,
          path: RoutePaths.home,
          builder: (context, state) =>
              const _PlaceholderScreen(title: AppStrings.placeholderHome),
        ),
        GoRoute(
          name: RouteNames.fortuneType,
          path: RoutePaths.fortuneType,
          builder: (context, state) => const _PlaceholderScreen(
              title: AppStrings.placeholderFortuneType),
        ),
        GoRoute(
          name: RouteNames.sajuInput,
          path: RoutePaths.sajuInput,
          builder: (context, state) => const _PlaceholderScreen(
              title: AppStrings.placeholderSajuInput),
        ),
        GoRoute(
          name: RouteNames.tarotDraw,
          path: RoutePaths.tarotDraw,
          builder: (context, state) => const _PlaceholderScreen(
              title: AppStrings.placeholderTarotDraw),
        ),
        GoRoute(
          name: RouteNames.chat,
          path: RoutePaths.chat,
          builder: (context, state) =>
              const _PlaceholderScreen(title: AppStrings.placeholderChat),
        ),
        GoRoute(
          name: RouteNames.capturePreview,
          path: RoutePaths.capturePreview,
          builder: (context, state) => const _PlaceholderScreen(
              title: AppStrings.placeholderCapturePreview),
        ),
        GoRoute(
          name: RouteNames.subscription,
          path: RoutePaths.subscription,
          builder: (context, state) => const _PlaceholderScreen(
              title: AppStrings.placeholderSubscription),
        ),
        GoRoute(
          name: RouteNames.notice,
          path: RoutePaths.notice,
          builder: (context, state) =>
              const _PlaceholderScreen(title: AppStrings.placeholderNotice),
        ),
      ],
    );

class _PlaceholderScreen extends StatelessWidget {
  final String title;
  const _PlaceholderScreen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}
