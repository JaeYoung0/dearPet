import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/modules/auth/controllers/auth_controller.dart';
import 'package:dear_pet/global/controllers/auth_global_controller.dart';
import 'package:dear_pet/data/repositories/auth_repository.dart';
import 'package:dear_pet/data/repositories/user_repository.dart';
import 'package:dear_pet/data/repositories/post_repository.dart';

// Mock AuthGlobalController
class MockAuthGlobalController extends GetxController
    implements AuthGlobalController {
  @override
  final Rxn<dynamic> user = Rxn<dynamic>();

  @override
  final RxBool isLoading = false.obs;

  @override
  final RxString errorMessage = ''.obs;

  @override
  dynamic get currentUser => user.value;

  @override
  bool get isLoggedIn => user.value != null;

  @override
  bool get hasAdditionalInfo => false;

  @override
  Future<void> signInWithGoogle() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 100));
    isLoading.value = false;
  }

  @override
  Future<void> signInWithKakao(String kakaoId) async {}

  @override
  Future<void> signInWithApple(dynamic credential) async {}

  @override
  Future<void> signInWithEmail(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      errorMessage.value = '이메일과 비밀번호를 입력해주세요.';
      return;
    }
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 100));
    isLoading.value = false;
  }

  @override
  Future<void> signOut() async {
    user.value = null;
  }

  @override
  Future<void> refreshUser() async {}

  @override
  void updateUser(dynamic updatedUser) {
    user.value = updatedUser;
  }

  @override
  void clearError() {
    errorMessage.value = '';
  }
}

void main() {
  group('AuthController', () {
    late AuthController controller;
    late MockAuthGlobalController mockAuthGlobal;

    setUp(() {
      Get.testMode = true;

      // Mock 컨트롤러 등록
      mockAuthGlobal = MockAuthGlobalController();
      Get.put<AuthGlobalController>(mockAuthGlobal);

      // AuthController 생성
      controller = AuthController();
      Get.put(controller);
    });

    tearDown(() {
      Get.reset();
    });

    group('초기화', () {
      test('TextEditingController들이 초기화되어야 한다', () {
        expect(controller.emailController, isNotNull);
        expect(controller.passwordController, isNotNull);
        expect(controller.confirmPasswordController, isNotNull);
        expect(controller.displayNameController, isNotNull);
      });

      test('초기 상태값이 올바르게 설정되어야 한다', () {
        expect(controller.isPasswordVisible.value, isFalse);
        expect(controller.isConfirmPasswordVisible.value, isFalse);
        expect(controller.agreeToTerms.value, isFalse);
      });
    });

    group('토글 기능', () {
      test('togglePasswordVisibility가 상태를 토글해야 한다', () {
        expect(controller.isPasswordVisible.value, isFalse);

        controller.togglePasswordVisibility();
        expect(controller.isPasswordVisible.value, isTrue);

        controller.togglePasswordVisibility();
        expect(controller.isPasswordVisible.value, isFalse);
      });

      test('toggleConfirmPasswordVisibility가 상태를 토글해야 한다', () {
        expect(controller.isConfirmPasswordVisible.value, isFalse);

        controller.toggleConfirmPasswordVisibility();
        expect(controller.isConfirmPasswordVisible.value, isTrue);

        controller.toggleConfirmPasswordVisibility();
        expect(controller.isConfirmPasswordVisible.value, isFalse);
      });

      test('toggleAgreeToTerms가 상태를 토글해야 한다', () {
        expect(controller.agreeToTerms.value, isFalse);

        controller.toggleAgreeToTerms();
        expect(controller.agreeToTerms.value, isTrue);

        controller.toggleAgreeToTerms();
        expect(controller.agreeToTerms.value, isFalse);
      });
    });

    group('Getter', () {
      test('isLoading이 AuthGlobalController의 값을 반환해야 한다', () {
        expect(controller.isLoading, isFalse);

        mockAuthGlobal.isLoading.value = true;
        expect(controller.isLoading, isTrue);
      });

      test('errorMessage가 AuthGlobalController의 값을 반환해야 한다', () {
        expect(controller.errorMessage, isEmpty);

        mockAuthGlobal.errorMessage.value = '에러 메시지';
        expect(controller.errorMessage, '에러 메시지');
      });
    });

    group('clearError', () {
      test('에러 메시지를 클리어해야 한다', () {
        mockAuthGlobal.errorMessage.value = '에러 메시지';
        expect(controller.errorMessage, isNotEmpty);

        controller.clearError();
        expect(controller.errorMessage, isEmpty);
      });
    });
  });
}
