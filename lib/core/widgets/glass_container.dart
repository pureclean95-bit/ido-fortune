import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// 글래스모피즘 컨테이너
///
/// 사용 예시:
/// ```dart
/// GlassContainer(
///   child: Text('내용'),
/// )
///
/// // 커스텀 반투명도
/// GlassContainer.frosted(
///   opacity: 0.6,
///   child: Text('내용'),
/// )
/// ```
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(20),
    this.margin,
    this.borderRadius = 20,
    this.fillOpacity = 0.70,       // 기본: 흰색 70%
    this.blurSigma = 12.0,         // 배경 블러 강도
    this.borderOpacity = 0.40,     // 테두리 흰색 40%
    this.shadowOpacity = 0.08,     // 그림자 메인블루 8%
    this.shadowBlurRadius = 24,
    this.shadowOffset = const Offset(0, 4),
    this.onTap,
    this.borderWidth = 1.0,
    this.clipBehavior = Clip.antiAlias,
  });

  /// 더 뚜렷한 글래스 (배경이 진할 때)
  const GlassContainer.frosted({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(20),
    this.margin,
    this.borderRadius = 20,
    this.fillOpacity = 0.55,
    this.blurSigma = 20.0,
    this.borderOpacity = 0.50,
    this.shadowOpacity = 0.12,
    this.shadowBlurRadius = 32,
    this.shadowOffset = const Offset(0, 6),
    this.onTap,
    this.borderWidth = 1.2,
    this.clipBehavior = Clip.antiAlias,
  });

  /// 카드 목록용 (패딩/그림자 최소화)
  const GlassContainer.card({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    this.margin,
    this.borderRadius = 16,
    this.fillOpacity = 0.75,
    this.blurSigma = 8.0,
    this.borderOpacity = 0.35,
    this.shadowOpacity = 0.06,
    this.shadowBlurRadius = 16,
    this.shadowOffset = const Offset(0, 2),
    this.onTap,
    this.borderWidth = 1.0,
    this.clipBehavior = Clip.antiAlias,
  });

  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final double fillOpacity;
  final double blurSigma;
  final double borderOpacity;
  final double shadowOpacity;
  final double shadowBlurRadius;
  final Offset shadowOffset;
  final VoidCallback? onTap;
  final double borderWidth;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);

    Widget container = Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: radius,
        // 글래스 그림자 — 메인 블루 계열
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(shadowOpacity),
            blurRadius: shadowBlurRadius,
            offset: shadowOffset,
          ),
          // 내부 하이라이트 효과 (흰색 내부 그림자)
          BoxShadow(
            color: Colors.white.withOpacity(0.6),
            blurRadius: 1,
            offset: const Offset(0, 0),
            spreadRadius: -1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        clipBehavior: clipBehavior,
        child: BackdropFilter(
          // 배경 블러 — 글래스모피즘 핵심
          filter: ImageFilter.blur(
            sigmaX: blurSigma,
            sigmaY: blurSigma,
          ),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              // 흰색 반투명 채움
              color: Colors.white.withOpacity(fillOpacity),
              borderRadius: radius,
              // 유리 테두리 (상단 + 좌측 밝게, 하단 + 우측 어둡게)
              border: Border.all(
                color: Colors.white.withOpacity(borderOpacity),
                width: borderWidth,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );

    if (onTap != null) {
      container = GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: container,
      );
    }

    return container;
  }
}

/// 글래스 구분선
class GlassDivider extends StatelessWidget {
  const GlassDivider({
    super.key,
    this.height = 1,
    this.indent = 0,
    this.endIndent = 0,
  });

  final double height;
  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: indent, right: endIndent),
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white.withOpacity(0.6),
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}

/// 글래스 배지 (사용량, 라벨 등)
class GlassBadge extends StatelessWidget {
  const GlassBadge({
    super.key,
    required this.label,
    this.color,
    this.textColor,
    this.icon,
  });

  final String label;
  final Color? color;
  final Color? textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final bg = color ?? AppColors.primary;
    final fg = textColor ?? Colors.white;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: bg.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: bg.withOpacity(0.4),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 12, color: bg),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: bg,
                  fontFamily: 'Pretendard',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
