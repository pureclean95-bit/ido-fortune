import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_login_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordConfirmController = TextEditingController();

  bool _codeSent = false;
  bool _codeVerified = false;
  int _timerSeconds = 180;
  Timer? _timer;

  String? _emailError;
  String? _passwordError;
  String? _passwordConfirmError;

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  // ──────────── 이메일 검증 ────────────
  static final _emailRegex =
      RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$');

  bool _isValidEmail(String email) {
    return _emailRegex.hasMatch(email.trim());
  }

  // ──────────── 인증번호 발송 ────────────
  void _sendCode() {
    final email = _emailController.text.trim();
    if (!_isValidEmail(email)) {
      setState(() => _emailError = AppStrings.registerInvalidEmail);
      return;
    }
    setState(() {
      _emailError = null;
      _codeSent = true;
      _codeVerified = false;
      _codeController.clear();
      _timerSeconds = 180;
    });
    _startTimer();
    // TODO: 이메일 인증번호 발송 로직 (4단계)
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timerSeconds <= 0) {
        timer.cancel();
        // 타이머 만료 → OTP 필드 숨기고 재발송 유도
        setState(() => _codeSent = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(AppStrings.registerCodeExpired),
            ),
          );
        }
        return;
      }
      setState(() => _timerSeconds--);
    });
  }

  String get _timerText {
    final minutes = (_timerSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_timerSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  // ──────────── 인증번호 확인 ────────────
  void _verifyCode() {
    // TODO: 실제 인증번호 검증 로직 (4단계)
    if (_codeController.text.length == 6) {
      _timer?.cancel();
      setState(() => _codeVerified = true);
    }
  }

  // ──────────── 비밀번호 검증 ────────────
  bool _validatePassword(String password) {
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasLowercase = password.contains(RegExp(r'[a-z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    final hasMinLength = password.length >= 8;
    return hasUppercase && hasLowercase && hasDigit && hasMinLength;
  }

  void _onPasswordChanged(String value) {
    setState(() {
      if (value.isNotEmpty && !_validatePassword(value)) {
        _passwordError = AppStrings.registerPasswordRule;
      } else {
        _passwordError = null;
      }
      _checkPasswordMatch();
    });
  }

  void _onPasswordConfirmChanged(String value) {
    setState(() => _checkPasswordMatch());
  }

  void _checkPasswordMatch() {
    if (_passwordConfirmController.text.isNotEmpty &&
        _passwordController.text != _passwordConfirmController.text) {
      _passwordConfirmError = AppStrings.registerPasswordMismatch;
    } else {
      _passwordConfirmError = null;
    }
  }

  bool get _isFormValid {
    return _codeVerified &&
        _validatePassword(_passwordController.text) &&
        _passwordController.text == _passwordConfirmController.text;
  }

  void _onRegister() {
    if (!_isFormValid) return;
    // TODO: 회원가입 로직 (4단계)
    context.go(RoutePaths.profileSetup);
  }

  void _onSocialRegister(SocialLoginType type) {
    // TODO: 소셜 회원가입 로직
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => context.go(RoutePaths.login),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),

                // Logo
                Center(
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 60,
                    height: 60,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight10,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.auto_awesome,
                            size: 30, color: AppColors.primary),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Headline
                const Text(
                  AppStrings.registerHeadline,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  AppStrings.registerSubhead,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 28),

                // ──────────── Email + Send Code ────────────
                Row(
                  children: [
                    Expanded(
                      child: AuthTextField(
                        controller: _emailController,
                        hintText: AppStrings.registerEmailHint,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        enabled: !_codeVerified,
                        errorText: _emailError,
                        prefixIcon: const Icon(Icons.alternate_email,
                            color: AppColors.textHint, size: 20),
                        onChanged: (_) {
                          if (_emailError != null) {
                            setState(() => _emailError = null);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _codeVerified
                            ? null
                            : (_codeSent && _timerSeconds > 0
                                ? null
                                : _sendCode),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.textWhite,
                          disabledBackgroundColor: AppColors.disabled,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                AppTheme.buttonRadius),
                          ),
                          padding:
                              const EdgeInsets.symmetric(horizontal: 16),
                        ),
                        child: Text(
                          AppStrings.registerSendCode,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // ──────────── OTP + Verify ────────────
                if (_codeSent) ...[
                  Row(
                    children: [
                      Expanded(
                        child: AuthTextField(
                          controller: _codeController,
                          hintText: AppStrings.registerCodeHint,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          maxLength: 6,
                          enabled: !_codeVerified,
                          onChanged: (_) => setState(() {}),
                          suffixIconConstraints: const BoxConstraints(
                            minWidth: 90,
                            minHeight: 48,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: _codeVerified
                                ? const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.check_circle,
                                          color: AppColors.success,
                                          size: 18),
                                      SizedBox(width: 4),
                                      Text(
                                        AppStrings.registerCodeVerified,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: AppColors.success,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  )
                                : Text(
                                    _timerText,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: _timerSeconds > 0
                                          ? AppColors.error
                                          : AppColors.textHint,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      if (!_codeVerified) ...[
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 52,
                          child: ElevatedButton(
                            onPressed: _codeController.text.length == 6
                                ? _verifyCode
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.textWhite,
                              disabledBackgroundColor: AppColors.disabled,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    AppTheme.buttonRadius),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16),
                            ),
                            child: const Text(
                              AppStrings.registerVerifyCode,
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                ],

                // ──────────── Password ────────────
                AuthTextField(
                  controller: _passwordController,
                  hintText: AppStrings.registerPasswordHint,
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newPassword],
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textHint, size: 20),
                  errorText: _passwordError,
                  onChanged: _onPasswordChanged,
                ),
                const SizedBox(height: 12),

                // Password Confirm
                AuthTextField(
                  controller: _passwordConfirmController,
                  hintText: AppStrings.registerPasswordConfirmHint,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.newPassword],
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textHint, size: 20),
                  errorText: _passwordConfirmError,
                  onChanged: _onPasswordConfirmChanged,
                ),
                const SizedBox(height: 24),

                // ──────────── Register Button ────────────
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isFormValid ? _onRegister : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isFormValid
                          ? AppColors.primary
                          : AppColors.disabled,
                    ),
                    child: const Text(AppStrings.registerButton),
                  ),
                ),
                const SizedBox(height: 24),

                // Divider
                Row(
                  children: [
                    const Expanded(
                        child: Divider(color: AppColors.divider)),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        AppStrings.registerDivider,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textHint,
                        ),
                      ),
                    ),
                    const Expanded(
                        child: Divider(color: AppColors.divider)),
                  ],
                ),
                const SizedBox(height: 24),

                // Social (카카오 → 구글 → 네이버 → 애플)
                SocialLoginButton(
                  type: SocialLoginType.kakao,
                  variant: SocialLoginVariant.register,
                  onPressed: () =>
                      _onSocialRegister(SocialLoginType.kakao),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.google,
                  variant: SocialLoginVariant.register,
                  onPressed: () =>
                      _onSocialRegister(SocialLoginType.google),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.naver,
                  variant: SocialLoginVariant.register,
                  onPressed: () =>
                      _onSocialRegister(SocialLoginType.naver),
                ),
                const SizedBox(height: 10),
                SocialLoginButton(
                  type: SocialLoginType.apple,
                  variant: SocialLoginVariant.register,
                  onPressed: () =>
                      _onSocialRegister(SocialLoginType.apple),
                ),
                const SizedBox(height: 24),

                // Go to login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      AppStrings.registerHasAccount,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: () => context.go(RoutePaths.login),
                      child: const Text(
                        AppStrings.registerGoLogin,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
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
