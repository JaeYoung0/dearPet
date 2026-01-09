import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../global/controllers/auth_global_controller.dart';
import '../../../app/routes/app_routes.dart';

/// 인증 화면 컨트롤러
class AuthController extends GetxController {
  final AuthGlobalController _authGlobal = Get.find<AuthGlobalController>();

  // ===== Form Controllers =====
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final displayNameController = TextEditingController();

  // ===== 반응형 상태 =====
  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final RxBool agreeToTerms = false.obs;

  // ===== Getters (전역 상태 접근) =====
  bool get isLoading => _authGlobal.isLoading.value;
  String get errorMessage => _authGlobal.errorMessage.value;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    displayNameController.dispose();
    super.onClose();
  }

  /// Google 로그인
  Future<void> signInWithGoogle() async {
    await _authGlobal.signInWithGoogle();
  }

  /// Kakao 로그인
  Future<void> signInWithKakao() async {
    // TODO: Kakao SDK에서 kakaoId 획득
    // final kakaoId = await KakaoSdk.login();
    // await _authGlobal.signInWithKakao(kakaoId);
  }

  /// Apple 로그인
  Future<void> signInWithApple() async {
    // TODO: Apple Sign In 구현
    // final credential = await SignInWithApple.getAppleIDCredential(...);
    // await _authGlobal.signInWithApple(credential);
  }

  /// 이메일 로그인
  Future<void> signInWithEmail() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        '입력 오류',
        '이메일과 비밀번호를 입력해주세요.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    await _authGlobal.signInWithEmail(email, password);
  }

  /// 회원가입
  Future<void> signUp() async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;
    final displayName = displayNameController.text.trim();

    // 유효성 검사
    if (email.isEmpty || password.isEmpty || displayName.isEmpty) {
      Get.snackbar(
        '입력 오류',
        '모든 필드를 입력해주세요.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar(
        '입력 오류',
        '비밀번호가 일치하지 않습니다.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (!agreeToTerms.value) {
      Get.snackbar(
        '약관 동의',
        '이용약관에 동의해주세요.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // TODO: 회원가입 로직 구현
  }

  /// 로그인 화면으로 이동
  void goToLogin() {
    Get.toNamed(Routes.LOGIN);
  }

  /// 회원가입 화면으로 이동
  void goToSignUp() {
    Get.toNamed(Routes.SIGN_UP);
  }

  /// 비밀번호 표시 토글
  void togglePasswordVisibility() {
    isPasswordVisible.toggle();
  }

  /// 비밀번호 확인 표시 토글
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.toggle();
  }

  /// 약관 동의 토글
  void toggleAgreeToTerms() {
    agreeToTerms.toggle();
  }

  /// 에러 클리어
  void clearError() {
    _authGlobal.clearError();
  }
}
