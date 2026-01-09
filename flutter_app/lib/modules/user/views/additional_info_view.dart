import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/user_controller.dart';

class AdditionalInfoView extends GetView<UserController> {
  const AdditionalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('추가 정보')),
      body: Padding(
        padding: const EdgeInsets.all(AppStyles.spacingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('반려동물에게 전하고 싶은 메시지', style: AppStyles.bodyLarge),
            const SizedBox(height: AppStyles.spacingS),
            TextField(
              controller: controller.messageController,
              maxLines: 4,
              decoration: AppStyles.inputDecoration(hintText: '메시지를 입력하세요'),
            ),
            const SizedBox(height: AppStyles.spacingL),
            const Text('별이 된 날', style: AppStyles.bodyLarge),
            const SizedBox(height: AppStyles.spacingS),
            TextField(
              controller: controller.starDateController,
              readOnly: true,
              onTap: () => _selectDate(context),
              decoration: AppStyles.inputDecoration(
                hintText: '날짜를 선택하세요',
                suffixIcon: const Icon(Icons.calendar_today),
              ),
            ),
            const Spacer(),
            Obx(() => ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.saveAdditionalInfo,
                  style: AppStyles.primaryButton,
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('시작하기'),
                )),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      controller.selectDate(date);
    }
  }
}
