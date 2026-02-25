import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';

enum SocialLoginType { kakao, google, naver, apple }

enum SocialLoginVariant { login, register }

class SocialLoginButton extends StatelessWidget {
  final SocialLoginType type;
  final SocialLoginVariant variant;
  final VoidCallback onPressed;

  const SocialLoginButton({
    super.key,
    required this.type,
    required this.variant,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _backgroundColor,
          foregroundColor: _textColor,
          elevation: type == SocialLoginType.google ? 1 : 0,
          surfaceTintColor: Colors.transparent, // Material3 tint 제거
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
            side: type == SocialLoginType.google
                ? const BorderSide(color: AppColors.border)
                : BorderSide.none,
          ),
          textStyle: const TextStyle(
            fontFamily: 'Pretendard',
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              _iconPath,
              width: 20,
              height: 20,
              errorBuilder: (context, error, stackTrace) {
                return Icon(_fallbackIcon, size: 20, color: _textColor);
              },
            ),
            const SizedBox(width: 8),
            Text(_label),
          ],
        ),
      ),
    );
  }

  Color get _backgroundColor {
    switch (type) {
      case SocialLoginType.kakao:
        return AppColors.kakao;
      case SocialLoginType.google:
        return AppColors.google;
      case SocialLoginType.naver:
        return AppColors.naver;
      case SocialLoginType.apple:
        return AppColors.apple;
    }
  }

  Color get _textColor {
    switch (type) {
      case SocialLoginType.kakao:
        return AppColors.kakaoText;
      case SocialLoginType.google:
        return AppColors.googleText;
      case SocialLoginType.naver:
        return AppColors.textWhite;
      case SocialLoginType.apple:
        return AppColors.textWhite;
    }
  }

  String get _iconPath {
    switch (type) {
      case SocialLoginType.kakao:
        return 'assets/icons/kakao.png';
      case SocialLoginType.google:
        return 'assets/icons/google.png';
      case SocialLoginType.naver:
        return 'assets/icons/naver.png';
      case SocialLoginType.apple:
        return 'assets/icons/apple.png';
    }
  }

  IconData get _fallbackIcon {
    switch (type) {
      case SocialLoginType.kakao:
        return Icons.chat_bubble;
      case SocialLoginType.google:
        return Icons.g_mobiledata;
      case SocialLoginType.naver:
        return Icons.north;
      case SocialLoginType.apple:
        return Icons.apple;
    }
  }

  String get _label {
    switch (type) {
      case SocialLoginType.kakao:
        return variant == SocialLoginVariant.login
            ? AppStrings.kakaoLogin
            : AppStrings.kakaoRegister;
      case SocialLoginType.google:
        return variant == SocialLoginVariant.login
            ? AppStrings.googleLogin
            : AppStrings.googleRegister;
      case SocialLoginType.naver:
        return variant == SocialLoginVariant.login
            ? AppStrings.naverLogin
            : AppStrings.naverRegister;
      case SocialLoginType.apple:
        return variant == SocialLoginVariant.login
            ? AppStrings.appleLogin
            : AppStrings.appleRegister;
    }
  }
}
