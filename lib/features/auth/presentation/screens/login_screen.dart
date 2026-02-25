import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_names.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    // TODO: 로그인 로직 (4단계 Firebase Auth)
  }

  void _onSocialLogin(SocialLoginType type) {
    // TODO: 소셜 로그인 로직
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),

                // Logo
                Image.asset(
                  'assets/images/logo.png',
                  width: 80,
                  height: 80,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight10,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.auto_awesome,
                          size: 40, color: AppColors.primary),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Headline
                const Text(
                  AppStrings.loginHeadline,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  AppStrings.loginSubhead,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 36),

                // Email
                AuthTextField(
                  controller: _emailController,
                  hintText: AppStrings.loginEmailHint,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  prefixIcon: const Icon(Icons.alternate_email,
                      color: AppColors.textHint, size: 20),
                ),
                const SizedBox(height: 12),

                // Password
                AuthTextField(
                  controller: _passwordController,
                  hintText: AppStrings.loginPasswordHint,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textHint, size: 20),
                ),
                const SizedBox(height: 8),

                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: 비밀번호 찾기
                    },
                    child: const Text(
                      AppStrings.loginForgotPassword,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Login button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _onLogin,
                    child: const Text(AppStrings.loginButton),
                  ),
                ),
                const SizedBox(height: 16),

                // Go to register (소셜 위)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      AppStrings.loginNoAccount,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => context.go(RoutePaths.register),
                      child: const Text(
                        AppStrings.loginGoRegister,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.divider)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        AppStrings.loginDivider,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textHint,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.divider)),
                  ],
                ),
                const SizedBox(height: 24),

                // Social (카카오 → 구글 → 네이버 → 애플)
                SocialLoginButton(
                  type: SocialLoginType.kakao,
                  variant: SocialLoginVariant.login,
                  onPressed: () => _onSocialLogin(SocialLoginType.kakao),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.google,
                  variant: SocialLoginVariant.login,
                  onPressed: () => _onSocialLogin(SocialLoginType.google),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.naver,
                  variant: SocialLoginVariant.login,
                  onPressed: () => _onSocialLogin(SocialLoginType.naver),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.apple,
                  variant: SocialLoginVariant.login,
                  onPressed: () => _onSocialLogin(SocialLoginType.apple),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
