import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_theme.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  // ──────────── Gender ────────────
  String? _selectedGender;
  final List<String> _genders = [
    AppStrings.profileGenderMale,
    AppStrings.profileGenderFemale,
    AppStrings.profileGenderNone,
  ];

  // ──────────── Birth Date ────────────
  int? _selectedYear;
  int? _selectedMonth;
  int? _selectedDay;

  // ──────────── Birth Place ────────────
  final _birthPlaceController = TextEditingController();
  bool _birthPlaceUnknown = false;

  // ──────────── Birth Time ────────────
  String _amPm = AppStrings.profileBirthTimeAm;
  int? _selectedHour;
  int? _selectedMinute;
  bool _birthTimeUnknown = false;

  // ──────────── Terms ────────────
  bool _termsAgreed = false;

  // ──────────── Form attempted ────────────
  bool _formSubmitAttempted = false;

  // Year: 1920 ~ (현재연도 - 17)
  List<int> get _years {
    final maxYear = DateTime.now().year - 17;
    return List.generate(maxYear - 1920 + 1, (i) => maxYear - i);
  }

  List<int> get _months => List.generate(12, (i) => i + 1);

  List<int> get _days {
    if (_selectedYear == null || _selectedMonth == null) {
      return List.generate(31, (i) => i + 1);
    }
    final daysInMonth =
        DateUtils.getDaysInMonth(_selectedYear!, _selectedMonth!);
    return List.generate(daysInMonth, (i) => i + 1);
  }

  List<int> get _hours => List.generate(12, (i) => i + 1);
  List<int> get _minutes => List.generate(60, (i) => i);

  // ──────────── 섹션별 유효성 ────────────
  bool get _isGenderValid => _selectedGender != null;

  bool get _isBirthDateValid =>
      _selectedYear != null &&
      _selectedMonth != null &&
      _selectedDay != null;

  bool get _isBirthPlaceValid =>
      _birthPlaceUnknown || _birthPlaceController.text.trim().isNotEmpty;

  bool get _isBirthTimeValid =>
      _birthTimeUnknown ||
      (_selectedHour != null && _selectedMinute != null);

  bool get _isFormValid {
    if (!_isGenderValid) return false;
    if (!_isBirthDateValid) return false;
    if (!_isBirthPlaceValid) return false;
    if (!_isBirthTimeValid) return false;
    if (!_termsAgreed) return false;
    if (_validateAge() != null) return false;
    return true;
  }

  String? _validateAge() {
    if (!_isBirthDateValid) return null;
    final now = DateTime.now();
    final birthDate =
        DateTime(_selectedYear!, _selectedMonth!, _selectedDay!);
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    if (age < 17) {
      return AppStrings.profileAgeError;
    }
    return null;
  }

  void _onComplete() {
    setState(() => _formSubmitAttempted = true);

    final ageError = _validateAge();
    if (ageError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ageError)),
      );
      return;
    }
    if (!_isFormValid) return;
    // TODO: 프로필 저장 로직 (4단계)
    context.go(RoutePaths.home);
  }

  Future<void> _openTerms() async {
    final result = await context.push<bool>(RoutePaths.terms);
    if (result == true) {
      setState(() => _termsAgreed = true);
    }
  }

  void _adjustDay() {
    if (_selectedYear != null &&
        _selectedMonth != null &&
        _selectedDay != null) {
      final maxDay =
          DateUtils.getDaysInMonth(_selectedYear!, _selectedMonth!);
      if (_selectedDay! > maxDay) {
        _selectedDay = maxDay;
      }
    }
  }

  @override
  void dispose() {
    _birthPlaceController.dispose();
    super.dispose();
  }

  // ──────────── 섹션별 에러 텍스트 (submit 시도 후에만 표시) ────────────
  String? get _genderErrorText =>
      _formSubmitAttempted && !_isGenderValid
          ? AppStrings.profileGenderError
          : null;

  String? get _birthDateErrorText {
    if (_formSubmitAttempted && !_isBirthDateValid) {
      return AppStrings.profileBirthDateError;
    }
    return _validateAge();
  }

  String? get _birthPlaceErrorText =>
      _formSubmitAttempted && !_isBirthPlaceValid
          ? AppStrings.profileBirthPlaceError
          : null;

  String? get _birthTimeErrorText =>
      _formSubmitAttempted && !_isBirthTimeValid
          ? AppStrings.profileBirthTimeError
          : null;

  String? get _termsErrorText =>
      _formSubmitAttempted && !_termsAgreed
          ? AppStrings.profileTermsError
          : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(AppStrings.profileHeadline),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              AppStrings.profileSubhead,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 28),

            // ════════════ Gender (필수) ════════════
            const _SectionLabel(AppStrings.profileGenderLabel),
            const SizedBox(height: 10),
            Row(
              children: _genders.map((gender) {
                final isSelected = _selectedGender == gender;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: gender != _genders.last ? 8 : 0,
                    ),
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedGender = gender),
                      child: Container(
                        height: 46,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(
                              AppTheme.buttonRadius),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.border,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          gender,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.textWhite
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            if (_genderErrorText != null) ...[
              const SizedBox(height: 6),
              Text(
                _genderErrorText!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],
            const SizedBox(height: 24),

            // ════════════ Birth Date (필수) ════════════
            const _SectionLabel(AppStrings.profileBirthDateLabel),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _DropdownField<int>(
                    value: _selectedYear,
                    hint: AppStrings.profileBirthDateYear,
                    items: _years
                        .map((y) => DropdownMenuItem(
                              value: y,
                              child: Text(
                                  '$y${AppStrings.profileBirthDateYear}'),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() {
                      _selectedYear = v;
                      _adjustDay();
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: _DropdownField<int>(
                    value: _selectedMonth,
                    hint: AppStrings.profileBirthDateMonth,
                    items: _months
                        .map((m) => DropdownMenuItem(
                              value: m,
                              child: Text(
                                  '$m${AppStrings.profileBirthDateMonth}'),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() {
                      _selectedMonth = v;
                      _adjustDay();
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: _DropdownField<int>(
                    value: _selectedDay,
                    hint: AppStrings.profileBirthDateDay,
                    items: _days
                        .map((d) => DropdownMenuItem(
                              value: d,
                              child: Text(
                                  '$d${AppStrings.profileBirthDateDay}'),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedDay = v),
                  ),
                ),
              ],
            ),
            if (_birthDateErrorText != null) ...[
              const SizedBox(height: 6),
              Text(
                _birthDateErrorText!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],
            const SizedBox(height: 24),

            // ════════════ Birth Place (입력 or 모름) ════════════
            const _SectionLabel(AppStrings.profileBirthPlaceLabel),
            const SizedBox(height: 10),
            TextField(
              controller: _birthPlaceController,
              enabled: !_birthPlaceUnknown,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: AppStrings.profileBirthPlaceHint,
                filled: true,
                fillColor: _birthPlaceUnknown
                    ? AppColors.disabled
                    : AppColors.inputBackground,
              ),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            _CheckRow(
              label: AppStrings.profileBirthPlaceUnknown,
              value: _birthPlaceUnknown,
              onChanged: (v) => setState(() {
                _birthPlaceUnknown = v;
                if (v) _birthPlaceController.clear();
              }),
            ),
            if (_birthPlaceErrorText != null) ...[
              const SizedBox(height: 6),
              Text(
                _birthPlaceErrorText!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],
            const SizedBox(height: 24),

            // ════════════ Birth Time (선택 or 모름) ════════════
            const _SectionLabel(AppStrings.profileBirthTimeLabel),
            const SizedBox(height: 10),
            Row(
              children: [
                _AmPmToggle(
                  value: _amPm,
                  onChanged: _birthTimeUnknown
                      ? null
                      : (v) => setState(() => _amPm = v),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DropdownField<int>(
                    value: _selectedHour,
                    hint: AppStrings.profileBirthTimeHour,
                    enabled: !_birthTimeUnknown,
                    items: _hours
                        .map((h) => DropdownMenuItem(
                              value: h,
                              child: Text(
                                  '$h${AppStrings.profileBirthTimeHour}'),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _selectedHour = v),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DropdownField<int>(
                    value: _selectedMinute,
                    hint: AppStrings.profileBirthTimeMinute,
                    enabled: !_birthTimeUnknown,
                    items: _minutes
                        .map((m) => DropdownMenuItem(
                              value: m,
                              child: Text(
                                  '${m.toString().padLeft(2, '0')}${AppStrings.profileBirthTimeMinute}'),
                            ))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _selectedMinute = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _CheckRow(
              label: AppStrings.profileBirthTimeUnknown,
              value: _birthTimeUnknown,
              onChanged: (v) => setState(() {
                _birthTimeUnknown = v;
                if (v) {
                  _selectedHour = null;
                  _selectedMinute = null;
                }
              }),
            ),
            if (_birthTimeErrorText != null) ...[
              const SizedBox(height: 6),
              Text(
                _birthTimeErrorText!,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],

            const SizedBox(height: 120),
          ],
        ),
      ),

      // ──────────── Fixed Bottom ────────────
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          decoration: const BoxDecoration(
            color: AppColors.background,
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow5,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Terms checkbox + view link
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _termsAgreed,
                      onChanged: (v) =>
                          setState(() => _termsAgreed = v ?? false),
                      activeColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _termsAgreed = !_termsAgreed),
                      child: const Text(
                        AppStrings.profileTermsAgree,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _openTerms,
                    child: const Text(
                      AppStrings.profileTermsView,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              // Terms error
              if (_termsErrorText != null) ...[
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _termsErrorText!,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.error),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              // Complete button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isFormValid ? _onComplete : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isFormValid
                        ? AppColors.primary
                        : AppColors.disabled,
                  ),
                  child: const Text(AppStrings.profileCompleteButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ════════════ Private Widgets ════════════

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _DropdownField<T> extends StatelessWidget {
  final T? value;
  final String hint;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool enabled;

  const _DropdownField({
    required this.value,
    required this.hint,
    required this.items,
    this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: enabled ? AppColors.inputBackground : AppColors.disabled,
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Text(
            hint,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textHint,
            ),
          ),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: AppColors.textHint, size: 20),
          items: items,
          onChanged: enabled ? onChanged : null,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textPrimary,
            fontFamily: 'Pretendard',
          ),
        ),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _CheckRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _AmPmToggle extends StatelessWidget {
  final String value;
  final ValueChanged<String>? onChanged;

  const _AmPmToggle({
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _amPmButton(AppStrings.profileBirthTimeAm, isLeft: true),
          _amPmButton(AppStrings.profileBirthTimePm, isLeft: false),
        ],
      ),
    );
  }

  Widget _amPmButton(String label, {required bool isLeft}) {
    final isSelected = value == label;
    return GestureDetector(
      onTap: onChanged != null ? () => onChanged!(label) : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: isLeft
              ? BorderRadius.only(
                  topLeft: Radius.circular(AppTheme.buttonRadius - 1),
                  bottomLeft:
                      Radius.circular(AppTheme.buttonRadius - 1),
                )
              : BorderRadius.only(
                  topRight: Radius.circular(AppTheme.buttonRadius - 1),
                  bottomRight:
                      Radius.circular(AppTheme.buttonRadius - 1),
                ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color:
                isSelected ? AppColors.textWhite : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
