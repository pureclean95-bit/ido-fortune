import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

// ── Primary 버튼 ────────────────────────────────────────────────
/// 그라디언트 채움 + 글래스 테두리
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = 52,
    this.borderRadius = 14,
    this.gradient,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;
  final double height;
  final double borderRadius;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null || isLoading;

    return AnimatedOpacity(
      opacity: isDisabled ? 0.6 : 1.0,
      duration: const Duration(milliseconds: 200),
      child: SizedBox(
        width: width ?? double.infinity,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: gradient ?? AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: isDisabled
                ? []
                : [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isDisabled ? null : onPressed,
              borderRadius: BorderRadius.circular(borderRadius),
              splashColor: Colors.white.withOpacity(0.15),
              highlightColor: Colors.white.withOpacity(0.05),
              child: Center(
                child: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null) ...[
                            Icon(icon, color: Colors.white, size: 18),
                            const SizedBox(width: 8),
                          ],
                          Text(label, style: AppTextStyles.labelLarge),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Outline(글래스) 버튼 ─────────────────────────────────────────
/// 배경 블러 + 메인 컬러 테두리
class OutlineGlassButton extends StatelessWidget {
  const OutlineGlassButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = 52,
    this.borderRadius = 14,
    this.foregroundColor,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final double? width;
  final double height;
  final double borderRadius;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final fg = foregroundColor ?? AppColors.primary;
    final isDisabled = onPressed == null || isLoading;

    return AnimatedOpacity(
      opacity: isDisabled ? 0.5 : 1.0,
      duration: const Duration(milliseconds: 200),
      child: SizedBox(
        width: width ?? double.infinity,
        height: height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Material(
              color: Colors.white.withOpacity(0.6),
              child: InkWell(
                onTap: isDisabled ? null : onPressed,
                splashColor: fg.withOpacity(0.08),
                highlightColor: fg.withOpacity(0.04),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    border: Border.all(color: fg.withOpacity(0.7), width: 1.5),
                  ),
                  child: Center(
                    child: isLoading
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: fg,
                              strokeWidth: 2,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (icon != null) ...[
                                Icon(icon, color: fg, size: 18),
                                const SizedBox(width: 8),
                              ],
                              Text(
                                label,
                                style: AppTextStyles.labelLarge.copyWith(
                                  color: fg,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── 소셜 로그인 버튼 ──────────────────────────────────────────────
/// 각 소셜 플랫폼 브랜드 컬러 & 로고 적용
class SocialLoginButton extends StatelessWidget {
  const SocialLoginButton({
    super.key,
    required this.provider,
    required this.onPressed,
    this.isLoading = false,
    this.height = 52,
  });

  final SocialProvider provider;
  final VoidCallback onPressed;
  final bool isLoading;
  final double height;

  @override
  Widget build(BuildContext context) {
    final config = _SocialConfig.of(provider);

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Material(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: config.borderColor ?? Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 로고
                SizedBox(
                  width: 22,
                  height: 22,
                  child: isLoading
                      ? CircularProgressIndicator(
                          color: config.foregroundColor,
                          strokeWidth: 2,
                        )
                      : Image.asset(
                          config.iconAsset,
                          width: 22,
                          height: 22,
                          errorBuilder: (_, __, ___) => Icon(
                            config.fallbackIcon,
                            size: 22,
                            color: config.foregroundColor,
                          ),
                        ),
                ),
                const SizedBox(width: 10),
                Text(
                  config.label,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: config.foregroundColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum SocialProvider { kakao, naver, google, apple, email }

class _SocialConfig {
  const _SocialConfig({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.iconAsset,
    required this.fallbackIcon,
    this.borderColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final String iconAsset;
  final IconData fallbackIcon;
  final Color? borderColor;

  static _SocialConfig of(SocialProvider provider) {
    return switch (provider) {
      SocialProvider.kakao => const _SocialConfig(
          label:           '카카오로 계속하기',
          backgroundColor: Color(0xFFFEE500),
          foregroundColor: Color(0xFF191919),
          iconAsset:       'assets/images/ic_kakao.png',
          fallbackIcon:    Icons.chat_bubble_rounded,
        ),
      SocialProvider.naver => const _SocialConfig(
          label:           '네이버로 계속하기',
          backgroundColor: Color(0xFF03C75A),
          foregroundColor: Colors.white,
          iconAsset:       'assets/images/ic_naver.png',
          fallbackIcon:    Icons.language_rounded,
        ),
      SocialProvider.google => const _SocialConfig(
          label:           'Google로 계속하기',
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1F1F1F),
          iconAsset:       'assets/images/ic_google.png',
          fallbackIcon:    Icons.g_mobiledata_rounded,
          borderColor:     Color(0xFFE0E0E0),
        ),
      SocialProvider.apple => const _SocialConfig(
          label:           'Apple로 계속하기',
          backgroundColor: Color(0xFF000000),
          foregroundColor: Colors.white,
          iconAsset:       'assets/images/ic_apple.png',
          fallbackIcon:    Icons.apple_rounded,
        ),
      SocialProvider.email => const _SocialConfig(
          label:           '이메일로 계속하기',
          backgroundColor: AppColors.surfaceGrey,
          foregroundColor: AppColors.textPrimary,
          iconAsset:       'assets/images/ic_email.png',
          fallbackIcon:    Icons.email_outlined,
          borderColor:     AppColors.border,
        ),
    };
  }
}

// ── 아이콘 텍스트 버튼 (채팅 액션용 등) ─────────────────────────
class IconTextButton extends StatelessWidget {
  const IconTextButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.color,
    this.size = 13,
    this.iconSize = 14,
    this.gap = 4,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final double size;
  final double iconSize;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final fg = color ?? AppColors.textSecondary;
    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: iconSize, color: fg),
            SizedBox(width: gap),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: fg,
                fontSize: size,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
