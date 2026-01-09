import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_styles.dart';
import '../controllers/feed_controller.dart';
import 'feed_view.dart';

/// 내 피드 화면
class MyFeedView extends GetView<FeedController> {
  const MyFeedView({super.key});

  @override
  Widget build(BuildContext context) {
    // 내 포스트만 조회
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchMyPosts();
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('내 편지'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.posts.isEmpty) {
          return const Center(
            child: Text(
              '작성한 편지가 없습니다',
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchMyPosts,
          child: GridView.builder(
            padding: const EdgeInsets.all(AppStyles.spacingM),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppStyles.spacingM,
              mainAxisSpacing: AppStyles.spacingM,
              childAspectRatio: 0.8,
            ),
            itemCount: controller.posts.length,
            itemBuilder: (context, index) {
              // Feed에서 사용하는 동일한 카드 사용
              return const Text('Post Card'); // TODO: 공유 위젯으로 분리
            },
          ),
        );
      }),
    );
  }
}
