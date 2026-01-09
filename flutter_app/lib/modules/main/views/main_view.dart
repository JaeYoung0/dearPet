import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../controllers/main_controller.dart';
import '../../home/views/universe_view.dart';
import '../../feed/views/feed_view.dart';
import '../../settings/views/settings_view.dart';

/// 메인 화면 (하단 탭 네비게이션)
class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const UniverseView(),
      const FeedView(),
      const SettingsView(),
    ];

    return Scaffold(
      body: Obx(() => IndexedStack(
            index: controller.currentIndex.value,
            children: pages,
          )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.star),
                label: '우주',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.mail),
                label: '피드',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: '설정',
              ),
            ],
            selectedItemColor: Palette.primary,
          )),
    );
  }
}
