import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/auth_controller.dart';

/// 회원가입 화면
class SignUpView extends GetView<AuthController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('회원가입'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppStyles.spacingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppStyles.spacingL),
              // 닉네임 입력
              TextField(
                controller: controller.displayNameController,
                decoration: AppStyles.inputDecoration(
                  labelText: '닉네임',
                  hintText: '사용할 닉네임을 입력하세요',
                  prefixIcon: const Icon(Icons.person_outlined),
                ),
              ),
              const SizedBox(height: AppStyles.spacingM),
              // 이메일 입력
              TextField(
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: AppStyles.inputDecoration(
                  labelText: '이메일',
                  hintText: 'example@email.com',
                  prefixIcon: const Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: AppStyles.spacingM),
              // 비밀번호 입력
              Obx(() => TextField(
                    controller: controller.passwordController,
                    obscureText: !controller.isPasswordVisible.value,
                    decoration: AppStyles.inputDecoration(
                      labelText: '비밀번호',
                      hintText: '6자 이상 입력하세요',
                      prefixIcon: const Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: controller.togglePasswordVisibility,
                      ),
                    ),
                  )),
              const SizedBox(height: AppStyles.spacingM),
              // 비밀번호 확인
              Obx(() => TextField(
                    controller: controller.confirmPasswordController,
                    obscureText: !controller.isConfirmPasswordVisible.value,
                    decoration: AppStyles.inputDecoration(
                      labelText: '비밀번호 확인',
                      prefixIcon: const Icon(Icons.lock_outlined),
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isConfirmPasswordVisible.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: controller.toggleConfirmPasswordVisibility,
                      ),
                    ),
                  )),
              const SizedBox(height: AppStyles.spacingL),
              // 약관 동의
              Obx(() => CheckboxListTile(
                    value: controller.agreeToTerms.value,
                    onChanged: (_) => controller.toggleAgreeToTerms(),
                    title: const Text(
                      '이용약관 및 개인정보처리방침에 동의합니다',
                      style: TextStyle(fontSize: 14),
                    ),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    activeColor: Palette.primary,
                  )),
              const SizedBox(height: AppStyles.spacingL),
              // 에러 메시지
              Obx(() {
                if (controller.errorMessage.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Container(
                  padding: const EdgeInsets.all(AppStyles.spacingM),
                  margin: const EdgeInsets.only(bottom: AppStyles.spacingM),
                  decoration: BoxDecoration(
                    color: Palette.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppStyles.radiusSmall),
                  ),
                  child: Text(
                    controller.errorMessage,
                    style: const TextStyle(color: Palette.error),
                  ),
                );
              }),
              // 회원가입 버튼
              Obx(() => ElevatedButton(
                    onPressed:
                        controller.isLoading ? null : controller.signUp,
                    style: AppStyles.primaryButton,
                    child: controller.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('회원가입'),
                  )),
              const SizedBox(height: AppStyles.spacingM),
              // 로그인 링크
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('이미 계정이 있으신가요?'),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: const Text(
                      '로그인',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
