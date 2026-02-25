import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // PopScope: 시스템 백 버튼도 pop(false) 처리
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.pop(false);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text(AppStrings.termsTitle),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => context.pop(false),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: const SingleChildScrollView(
                  child: Text(
                    AppStrings.termsBody,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.7,
                    ),
                  ),
                ),
              ),
            ),
            // TODO: 한국 법률상 서비스 이용약관, 개인정보 수집·이용 동의,
            //       마케팅 수신 동의를 별도 체크박스로 분리해야 합니다.
            //       현재는 placeholder 단일 동의 구조이며, 실서비스 전에
            //       최소 2개 필수(이용약관, 개인정보) + 1개 선택(마케팅)으로
            //       분리 예정입니다.
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () => context.pop(true),
                    child: const Text(AppStrings.termsAgreeButton),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
