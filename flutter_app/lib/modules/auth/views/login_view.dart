import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/auth_controller.dart';

/// 이메일 로그인 화면
class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('로그인'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppStyles.spacingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppStyles.spacingXL),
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
              const SizedBox(height: AppStyles.spacingL),
              // 에러 메시지
              Obx(() {
                if (controller.errorMessage.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Container(
                  padding: const EdgeInsets.all(AppStyles.spacingM),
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
              const SizedBox(height: AppStyles.spacingL),
              // 로그인 버튼
              Obx(() => ElevatedButton(
                    onPressed:
                        controller.isLoading ? null : controller.signInWithEmail,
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
                        : const Text('로그인'),
                  )),
              const SizedBox(height: AppStyles.spacingM),
              // 비밀번호 찾기
              TextButton(
                onPressed: () {
                  // TODO: 비밀번호 찾기 화면
                },
                child: const Text('비밀번호를 잊으셨나요?'),
              ),
              const Spacer(),
              // 회원가입 링크
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('계정이 없으신가요?'),
                  TextButton(
                    onPressed: controller.goToSignUp,
                    child: const Text(
                      '회원가입',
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
