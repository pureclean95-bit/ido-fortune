import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

/// 글래스모피즘 앱바
///
/// PreferredSizeWidget 구현 → Scaffold.appBar에 직접 사용 가능
///
/// 사용 예시:
/// ```dart
/// Scaffold(
///   appBar: GlassAppBar(title: '이도AI점술'),
/// )
/// ```
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.leading,
    this.actions,
    this.showBackButton = true,
    this.centerTitle = true,
    this.blurSigma = 10.0,
    this.fillOpacity = 0.85,
    this.bottom,
    this.onBackPressed,
  }) : assert(
          title == null || titleWidget == null,
          'title과 titleWidget을 동시에 사용할 수 없습니다.',
        );

  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showBackButton;
  final bool centerTitle;
  final double blurSigma;
  final double fillOpacity;
  final PreferredSizeWidget? bottom;
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(fillOpacity),
            border: Border(
              bottom: BorderSide(
                color: AppColors.border.withOpacity(0.6),
                width: 0.5,
              ),
            ),
          ),
          child: AppBar(
            // 글로벌 테마 투명 설정 유지
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: centerTitle,
            titleSpacing: 0,

            // 뒤로가기 버튼
            leading: leading ??
                (showBackButton && Navigator.of(context).canPop()
                    ? _BackButton(onPressed: onBackPressed)
                    : null),

            // 타이틀
            title: titleWidget ??
                (title != null
                    ? Text(title!, style: AppTextStyles.headlineMedium)
                    : null),

            // 우측 액션
            actions: actions,
            bottom: bottom,
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(
        Icons.arrow_back_ios_new_rounded,
        size: 20,
        color: AppColors.textPrimary,
      ),
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      tooltip: '뒤로',
    );
  }
}

// ── 홈 전용 앱바 ─────────────────────────────────────────────────
/// 좌: 프로필 아바타 / 중앙: 앱 로고+이름 / 우: 크레딧 + 메뉴
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.onProfileTap,
    required this.onCreditTap,
    required this.onMenuTap,
    this.charUsed = 0,
    this.charLimit = 10000,
    this.isSubscribed = false,
    this.userPhotoUrl,
    this.userName,
  });

  final VoidCallback onProfileTap;
  final VoidCallback onCreditTap;
  final VoidCallback onMenuTap;
  final int charUsed;
  final int charLimit;
  final bool isSubscribed;
  final String? userPhotoUrl;
  final String? userName;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  String get _usageLabel {
    final remaining = charLimit - charUsed;
    if (remaining <= 0) return '한도 초과';
    if (remaining >= 10000) {
      return '${(remaining / 10000).toStringAsFixed(1)}만자 남음';
    }
    return '$remaining자 남음';
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.88),
            border: Border(
              bottom: BorderSide(
                color: AppColors.border.withOpacity(0.5),
                width: 0.5,
              ),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // ── 좌: 프로필 버튼 ──────────────────────
                  _ProfileAvatar(
                    photoUrl: userPhotoUrl,
                    name: userName,
                    onTap: onProfileTap,
                  ),

                  // ── 중앙: 앱 이름 ──────────────────────
                  const Expanded(
                    child: Center(
                      child: Text(
                        '이도AI점술',
                        style: TextStyle(
                          fontFamily: 'Pretendard',
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ),

                  // ── 우: 크레딧 칩 + 메뉴 버튼 ──────────
                  _CreditChip(
                    label: _usageLabel,
                    isSubscribed: isSubscribed,
                    isOverLimit: charUsed >= charLimit,
                    onTap: onCreditTap,
                  ),
                  const SizedBox(width: 4),
                  IconButton(
                    onPressed: onMenuTap,
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: AppColors.textPrimary,
                      size: 22,
                    ),
                    tooltip: '상담 내역',
                    visualDensity: VisualDensity.compact,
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

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({this.photoUrl, this.name, this.onTap});
  final String? photoUrl;
  final String? name;
  final VoidCallback? onTap;

  String get _initials {
    if (name == null || name!.isEmpty) return '?';
    return name!.substring(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.primaryGradient,
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipOval(
          child: photoUrl != null
              ? Image.network(
                  photoUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _InitialText(_initials),
                )
              : _InitialText(_initials),
        ),
      ),
    );
  }
}

class _InitialText extends StatelessWidget {
  const _InitialText(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          fontFamily: 'Pretendard',
        ),
      ),
    );
  }
}

class _CreditChip extends StatelessWidget {
  const _CreditChip({
    required this.label,
    required this.isSubscribed,
    required this.isOverLimit,
    this.onTap,
  });
  final String label;
  final bool isSubscribed;
  final bool isOverLimit;
  final VoidCallback? onTap;

  Color get _bg {
    if (isOverLimit)   return AppColors.error;
    if (isSubscribed)  return AppColors.primary;
    return AppColors.surfaceGrey;
  }

  Color get _fg {
    if (isOverLimit || isSubscribed) return Colors.white;
    return AppColors.textSecondary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(20),
          border: isOverLimit || isSubscribed
              ? null
              : Border.all(color: AppColors.border),
          boxShadow: isSubscribed || isOverLimit
              ? [
                  BoxShadow(
                    color: _bg.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSubscribed
                  ? Icons.workspace_premium_rounded
                  : Icons.bar_chart_rounded,
              size: 12,
              color: _fg,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: _fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
