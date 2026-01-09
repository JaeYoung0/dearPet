import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/data/models/user_model.dart';
import 'package:dear_pet/modules/settings/controllers/settings_controller.dart';
import 'package:dear_pet/global/controllers/auth_global_controller.dart';
import 'package:dear_pet/data/repositories/auth_repository.dart';
import 'package:dear_pet/data/repositories/user_repository.dart';
import 'package:dear_pet/data/repositories/post_repository.dart';

// Mock AuthGlobalController
class MockAuthGlobalController extends GetxController
    implements AuthGlobalController {
  @override
  final Rxn<UserModel> user = Rxn<UserModel>();

  @override
  final RxBool isLoading = false.obs;

  @override
  final RxString errorMessage = ''.obs;

  bool signOutCalled = false;

  @override
  UserModel? get currentUser => user.value;

  @override
  bool get isLoggedIn => user.value != null;

  @override
  bool get hasAdditionalInfo => user.value?.hasAdditionalInfo ?? false;

  @override
  Future<void> signInWithGoogle() async {}

  @override
  Future<void> signInWithKakao(String kakaoId) async {}

  @override
  Future<void> signInWithApple(dynamic credential) async {}

  @override
  Future<void> signInWithEmail(String email, String password) async {}

  @override
  Future<void> signOut() async {
    signOutCalled = true;
    user.value = null;
  }

  @override
  Future<void> refreshUser() async {}

  @override
  void updateUser(dynamic updatedUser) {}

  @override
  void clearError() {}
}

void main() {
  group('SettingsController', () {
    late SettingsController controller;
    late MockAuthGlobalController mockAuthGlobal;

    final mockUser = UserModel(
      licenseId: 'user-123',
      displayName: '테스트유저',
      email: 'test@example.com',
    );

    setUp(() {
      Get.testMode = true;

      mockAuthGlobal = MockAuthGlobalController();
      mockAuthGlobal.user.value = mockUser;

      Get.put<AuthGlobalController>(mockAuthGlobal);

      controller = SettingsController();
      Get.put(controller);
    });

    tearDown(() {
      Get.reset();
    });

    group('signOut', () {
      test('로그아웃이 호출되어야 한다', () async {
        expect(mockAuthGlobal.signOutCalled, isFalse);

        await controller.signOut();

        expect(mockAuthGlobal.signOutCalled, isTrue);
      });

      test('로그아웃 후 user가 null이어야 한다', () async {
        expect(mockAuthGlobal.currentUser, isNotNull);

        await controller.signOut();

        expect(mockAuthGlobal.currentUser, isNull);
      });
    });
  });
}
