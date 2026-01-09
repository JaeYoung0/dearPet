import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_styles.dart';
import '../../../global/controllers/auth_global_controller.dart';

class MyInfoView extends GetView<AuthGlobalController> {
  const MyInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('내 정보')),
      body: Obx(() {
        final user = controller.currentUser;
        if (user == null) return const Center(child: Text('로그인이 필요합니다'));

        return Padding(
          padding: const EdgeInsets.all(AppStyles.spacingL),
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: user.photoURL != null
                    ? NetworkImage(user.photoURL!)
                    : null,
                child: user.photoURL == null
                    ? const Icon(Icons.person, size: 50)
                    : null,
              ),
              const SizedBox(height: AppStyles.spacingM),
              Text(user.displayName ?? '이름 없음', style: AppStyles.heading2),
              Text(user.email ?? '', style: AppStyles.bodySmall),
              const Divider(height: 40),
              _buildInfoRow('메시지', user.message ?? '-'),
              _buildInfoRow('별이 된 날', user.starDate ?? '-'),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppStyles.spacingS),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppStyles.bodyMedium),
          Text(value, style: AppStyles.bodyMedium),
        ],
      ),
    );
  }
}
