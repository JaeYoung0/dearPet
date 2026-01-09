import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../data/repositories/user_repository.dart';
import '../../../global/controllers/auth_global_controller.dart';
import '../../../app/routes/app_routes.dart';

class UserController extends GetxController {
  final UserRepository _userRepository = Get.find<UserRepository>();
  final AuthGlobalController _authGlobal = Get.find<AuthGlobalController>();

  final messageController = TextEditingController();
  final starDateController = TextEditingController();

  final RxBool isLoading = false.obs;
  final Rxn<DateTime> selectedDate = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    final user = _authGlobal.currentUser;
    if (user != null) {
      messageController.text = user.message ?? '';
      starDateController.text = user.starDate ?? '';
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    starDateController.dispose();
    super.onClose();
  }

  Future<void> saveAdditionalInfo() async {
    final user = _authGlobal.currentUser;
    if (user == null) return;

    try {
      isLoading.value = true;
      await _userRepository.updateAdditionalInfo(
        licenseId: user.licenseId,
        message: messageController.text,
        starDate: starDateController.text,
      );

      await _authGlobal.refreshUser();
      Get.offAllNamed(Routes.MAIN);
      Get.snackbar('완료', '정보가 저장되었습니다.');
    } catch (e) {
      Get.snackbar('오류', '저장에 실패했습니다.');
    } finally {
      isLoading.value = false;
    }
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
    starDateController.text = '${date.year}.${date.month}.${date.day}';
  }
}
