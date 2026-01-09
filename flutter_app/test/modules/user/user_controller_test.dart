import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/data/models/user_model.dart';
import 'package:dear_pet/modules/user/controllers/user_controller.dart';
import 'package:dear_pet/global/controllers/auth_global_controller.dart';
import 'package:dear_pet/data/repositories/user_repository.dart';
import 'package:dear_pet/data/repositories/auth_repository.dart';
import 'package:dear_pet/data/repositories/post_repository.dart';

// Mock UserRepository
class MockUserRepository implements UserRepository {
  UserModel? _user;
  bool shouldThrowError = false;

  void setUser(UserModel? user) {
    _user = user;
  }

  @override
  Future<UserModel?> getUser(String licenseId) async {
    if (shouldThrowError) throw Exception('테스트 에러');
    return _user;
  }

  @override
  Future<void> createUser(UserModel user) async {
    _user = user;
  }

  @override
  Future<void> updateUser(UserModel user) async {
    _user = user;
  }

  @override
  Future<void> updateAdditionalInfo({
    required String licenseId,
    required String message,
    required String starDate,
    String? photoURL,
  }) async {
    if (shouldThrowError) throw Exception('테스트 에러');
    _user = _user?.copyWith(message: message, starDate: starDate);
  }

  @override
  Future<void> deleteUser(String licenseId) async {
    _user = null;
  }

  @override
  Stream<UserModel?> userStream(String licenseId) {
    return Stream.value(_user);
  }
}

// Mock AuthGlobalController
class MockAuthGlobalController extends GetxController
    implements AuthGlobalController {
  @override
  final Rxn<UserModel> user = Rxn<UserModel>();

  @override
  final RxBool isLoading = false.obs;

  @override
  final RxString errorMessage = ''.obs;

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
  Future<void> signOut() async {}

  @override
  Future<void> refreshUser() async {}

  @override
  void updateUser(dynamic updatedUser) {}

  @override
  void clearError() {}
}

void main() {
  group('UserController', () {
    late UserController controller;
    late MockUserRepository mockUserRepository;
    late MockAuthGlobalController mockAuthGlobal;

    final mockUser = UserModel(
      licenseId: 'user-123',
      displayName: '테스트유저',
      email: 'test@example.com',
      message: '기존 메시지',
      starDate: '2023.01.01',
    );

    setUp(() {
      Get.testMode = true;

      mockUserRepository = MockUserRepository();
      mockUserRepository.setUser(mockUser);

      mockAuthGlobal = MockAuthGlobalController();
      mockAuthGlobal.user.value = mockUser;

      Get.put<UserRepository>(mockUserRepository);
      Get.put<AuthGlobalController>(mockAuthGlobal);

      controller = UserController();
      Get.put(controller);
    });

    tearDown(() {
      Get.reset();
    });

    group('초기화', () {
      test('기존 사용자 정보로 컨트롤러가 초기화되어야 한다', () {
        expect(controller.messageController.text, '기존 메시지');
        expect(controller.starDateController.text, '2023.01.01');
      });

      test('isLoading 초기값이 false여야 한다', () {
        expect(controller.isLoading.value, isFalse);
      });

      test('selectedDate 초기값이 null이어야 한다', () {
        expect(controller.selectedDate.value, isNull);
      });
    });

    group('selectDate', () {
      test('날짜를 선택하면 selectedDate와 starDateController가 업데이트되어야 한다', () {
        final date = DateTime(2024, 5, 15);

        controller.selectDate(date);

        expect(controller.selectedDate.value, date);
        expect(controller.starDateController.text, '2024.5.15');
      });
    });

    group('saveAdditionalInfo', () {
      test('추가 정보가 저장되어야 한다', () async {
        controller.messageController.text = '새로운 메시지';
        controller.starDateController.text = '2024.06.01';

        await controller.saveAdditionalInfo();

        expect(controller.isLoading.value, isFalse);
      });

      test('사용자가 없으면 아무것도 하지 않아야 한다', () async {
        mockAuthGlobal.user.value = null;

        await controller.saveAdditionalInfo();

        expect(controller.isLoading.value, isFalse);
      });

      test('에러 발생 시 isLoading이 false로 복원되어야 한다', () async {
        mockUserRepository.shouldThrowError = true;

        await controller.saveAdditionalInfo();

        expect(controller.isLoading.value, isFalse);
      });
    });
  });
}
