import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

/// 글래스모피즘 텍스트 필드
///
/// 사용 예시:
/// ```dart
/// GlassTextField(
///   controller: _ctrl,
///   label: '이름',
///   hint: '실명을 입력해 주세요',
///   prefixIcon: Icons.person_outline,
/// )
/// ```
class GlassTextField extends StatefulWidget {
  const GlassTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.errorText,
    this.helperText,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.focusNode,
    this.autofocus = false,
    this.enabled = true,
    this.fillColor,
    this.borderRadius = 14,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final String? errorText;
  final String? helperText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool enabled;
  final Color? fillColor;
  final double borderRadius;

  @override
  State<GlassTextField> createState() => _GlassTextFieldState();
}

class _GlassTextFieldState extends State<GlassTextField>
    with SingleTickerProviderStateMixin {
  late final FocusNode _focusNode;
  late final AnimationController _animCtrl;
  late final Animation<double> _borderAnim;

  bool get _isFocused => _focusNode.hasFocus;
  bool get _hasError  => widget.errorText != null;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _animCtrl  = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _borderAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
    );
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {});
    if (_focusNode.hasFocus) {
      _animCtrl.forward();
    } else {
      _animCtrl.reverse();
    }
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  Color get _borderColor {
    if (_hasError)   return AppColors.error;
    if (_isFocused)  return AppColors.primary;
    return AppColors.border;
  }

  double get _borderWidth {
    if (_isFocused || _hasError) return 1.5;
    return 1.0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 라벨
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: AppTextStyles.labelMedium.copyWith(
              color: _isFocused ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
        ],

        // 필드 본체
        AnimatedBuilder(
          animation: _borderAnim,
          builder: (_, __) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  decoration: BoxDecoration(
                    color: (widget.fillColor ?? Colors.white)
                        .withOpacity(0.80),
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    border: Border.all(
                      color: _borderColor,
                      width: _borderWidth,
                    ),
                    boxShadow: _isFocused
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.12),
                              blurRadius: 12,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : [],
                  ),
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    obscureText: widget.obscureText,
                    keyboardType: widget.keyboardType,
                    textInputAction: widget.textInputAction,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    onTap: widget.onTap,
                    readOnly: widget.readOnly,
                    maxLines: widget.obscureText ? 1 : widget.maxLines,
                    maxLength: widget.maxLength,
                    inputFormatters: widget.inputFormatters,
                    autofocus: widget.autofocus,
                    enabled: widget.enabled,
                    style: AppTextStyles.inputText,
                    decoration: InputDecoration(
                      hintText:  widget.hint,
                      hintStyle: AppTextStyles.inputHint,
                      // 글로벌 테마의 border 덮어쓰기
                      filled:    false,
                      border:    InputBorder.none,
                      enabledBorder:  InputBorder.none,
                      focusedBorder:  InputBorder.none,
                      errorBorder:    InputBorder.none,
                      disabledBorder: InputBorder.none,
                      counterText: '',         // maxLength 카운터 숨김
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: (widget.maxLines != null && widget.maxLines! > 1)
                            ? 14
                            : 0,
                      ),
                      prefixIcon: widget.prefixIcon != null
                          ? Icon(
                              widget.prefixIcon,
                              size: 18,
                              color: _isFocused
                                  ? AppColors.primary
                                  : AppColors.textHint,
                            )
                          : null,
                      suffixIcon: widget.suffixIcon != null
                          ? GestureDetector(
                              onTap: widget.onSuffixTap,
                              child: Icon(
                                widget.suffixIcon,
                                size: 18,
                                color: AppColors.textHint,
                              ),
                            )
                          : null,
                      // 기본 높이 정렬
                      isCollapsed: (widget.maxLines == 1),
                    ),
                  ),
                ),
              ),
            );
          },
        ),

        // 에러 / 헬퍼 텍스트
        if (widget.errorText != null) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 13,
                color: AppColors.error,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  widget.errorText!,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
        ] else if (widget.helperText != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.helperText!,
            style: AppTextStyles.caption,
          ),
        ],
      ],
    );
  }
}

// ── 날짜 선택 전용 필드 ─────────────────────────────────────────
/// readOnly + 탭 시 DatePicker 노출
class GlassDateField extends StatelessWidget {
  const GlassDateField({
    super.key,
    required this.label,
    this.value,
    this.hint,
    required this.onChanged,
    this.errorText,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final DateTime? value;
  final String? hint;
  final ValueChanged<DateTime> onChanged;
  final String? errorText;
  final DateTime? firstDate;
  final DateTime? lastDate;

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? DateTime(now.year - 25),
      firstDate: firstDate ?? DateTime(1930),
      lastDate: lastDate ?? now,
      locale: const Locale('ko', 'KR'),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.primary,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: AppColors.textPrimary,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) onChanged(picked);
  }

  String _format(DateTime dt) =>
      '${dt.year}년 ${dt.month.toString().padLeft(2, '0')}월 '
      '${dt.day.toString().padLeft(2, '0')}일';

  @override
  Widget build(BuildContext context) {
    return GlassTextField(
      label: label,
      hint: hint ?? '날짜를 선택해 주세요',
      controller: TextEditingController(
        text: value != null ? _format(value!) : '',
      ),
      readOnly: true,
      prefixIcon: Icons.calendar_today_outlined,
      suffixIcon: Icons.keyboard_arrow_down_rounded,
      onTap: () => _pickDate(context),
      errorText: errorText,
    );
  }
}

// ── 드롭다운 선택 필드 ──────────────────────────────────────────
class GlassDropdownField<T> extends StatelessWidget {
  const GlassDropdownField({
    super.key,
    required this.label,
    required this.items,
    this.value,
    required this.onChanged,
    this.hint,
    this.errorText,
    this.prefixIcon,
  });

  final String label;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? hint;
  final String? errorText;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium,
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.80),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: errorText != null ? AppColors.error : AppColors.border,
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  if (prefixIcon != null) ...[
                    Icon(prefixIcon, size: 18, color: AppColors.textHint),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<T>(
                        value: value,
                        hint: Text(
                          hint ?? '선택해 주세요',
                          style: AppTextStyles.inputHint,
                        ),
                        items: items,
                        onChanged: onChanged,
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.textHint,
                          size: 20,
                        ),
                        style: AppTextStyles.inputText,
                        isExpanded: true,
                        dropdownColor: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: AppTextStyles.caption.copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }
}
