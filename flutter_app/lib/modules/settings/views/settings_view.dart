import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../../../app/routes/app_routes.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        children: [
          _buildItem(Icons.person, '내 정보', () => Get.toNamed(Routes.MY_INFO)),
          _buildItem(Icons.notifications, '공지사항', () => Get.toNamed(Routes.NOTICE)),
          _buildItem(Icons.favorite, '후원하기', () => Get.toNamed(Routes.DONATION)),
          _buildItem(Icons.privacy_tip, '개인정보 처리방침', () => Get.toNamed(Routes.PRIVACY)),
          const Divider(),
          _buildItem(Icons.logout, '로그아웃', controller.signOut, color: Palette.error),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
