import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';
import '../router/route_names.dart';
import 'glass_button.dart';
import 'glass_container.dart';

/// 비로그인 사용자가 채팅 등 보호된 기능 접근 시 노출되는 바텀시트
///
/// 사용 예시:
/// ```dart
/// LoginRequiredModal.show(context, redirectPath: '/fortune-type');
/// ```
class LoginRequiredModal extends StatelessWidget {
  const LoginRequiredModal({
    super.key,
    this.redirectPath,
  });

  /// 로그인 완료 후 돌아올 경로
  final String? redirectPath;

  static Future<void> show(
    BuildContext context, {
    String? redirectPath,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      // 뒤 배경 블러
      barrierColor: Colors.black.withOpacity(0.35),
      builder: (_) => LoginRequiredModal(redirectPath: redirectPath),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // 키보드 올라올 때 modal 함께 올라오도록
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.92),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withOpacity(0.7),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 드래그 핸들
                    Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // 아이콘
                    GlassContainer(
                      padding: const EdgeInsets.all(18),
                      borderRadius: 24,
                      fillOpacity: 0.6,
                      child: const Icon(
                        Icons.lock_outline_rounded,
                        size: 36,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 타이틀
                    Text(
                      AppStrings.loginRequiredTitle,
                      style: AppTextStyles.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),

                    // 설명
                    Text(
                      AppStrings.loginRequiredMessage,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),

                    // 로그인 버튼
                    PrimaryButton(
                      label: AppStrings.goToLogin,
                      icon: Icons.login_rounded,
                      onPressed: () {
                        Navigator.of(context).pop(); // 모달 닫기
                        final loginPath = redirectPath != null
                            ? '${RoutePaths.login}'
                              '?redirect=${Uri.encodeComponent(redirectPath!)}'
                            : RoutePaths.login;
                        context.push(loginPath);
                      },
                    ),
                    const SizedBox(height: 12),

                    // 닫기 버튼
                    OutlineGlassButton(
                      label: AppStrings.close,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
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

// ── 사용량 초과 모달 ─────────────────────────────────────────────
/// 무료 한도 초과 시 구독 유도 바텀시트
class UsageLimitModal extends StatelessWidget {
  const UsageLimitModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.35),
      builder: (_) => const UsageLimitModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.92),
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.7), width: 1),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 드래그 핸들
                  Container(
                    width: 36, height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // 아이콘 (경고)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.1),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.warning.withOpacity(0.3),
                      ),
                    ),
                    child: const Icon(
                      Icons.bar_chart_rounded,
                      size: 36,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 타이틀
                  Text(
                    AppStrings.usageLimitTitle,
                    style: AppTextStyles.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    AppStrings.usageLimitMessage,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // 사용량 표시 바
                  _UsageBar(),

                  const SizedBox(height: 28),

                  // 구독 CTA
                  PrimaryButton(
                    label: AppStrings.usageLimitCta,
                    icon: Icons.workspace_premium_rounded,
                    onPressed: () {
                      Navigator.of(context).pop();
                      context.push(RoutePaths.subscription);
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlineGlassButton(
                    label: AppStrings.close,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UsageBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            size: 15,
            color: AppColors.textSecondary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '무료 플랜: 월 10,000자 | 구독 플랜: 월 200,000자',
              style: AppTextStyles.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
