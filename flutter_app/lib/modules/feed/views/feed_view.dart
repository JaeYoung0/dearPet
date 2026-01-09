import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/feed_controller.dart';
import '../../../data/models/post_model.dart';

/// 메인 피드 화면
class FeedView extends GetView<FeedController> {
  const FeedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('피드'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: 검색 화면
            },
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.posts.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.isNotEmpty && controller.posts.isEmpty) {
          return _buildErrorState();
        }

        if (controller.posts.isEmpty) {
          return _buildEmptyState();
        }

        return RefreshIndicator(
          onRefresh: controller.refresh,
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
              return _PostCard(post: controller.posts[index]);
            },
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: 포스트 작성 화면
        },
        backgroundColor: Palette.primary,
        child: const Icon(Icons.edit, color: Colors.white),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Palette.textHint,
          ),
          const SizedBox(height: AppStyles.spacingM),
          Text(
            controller.errorMessage.value,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Palette.textSecondary),
          ),
          const SizedBox(height: AppStyles.spacingL),
          ElevatedButton(
            onPressed: controller.fetchPosts,
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.mail_outline,
            size: 64,
            color: Palette.textHint.withOpacity(0.5),
          ),
          const SizedBox(height: AppStyles.spacingM),
          const Text(
            '아직 작성된 편지가 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: Palette.textSecondary,
            ),
          ),
          const SizedBox(height: AppStyles.spacingS),
          const Text(
            '첫 번째 편지를 작성해보세요',
            style: TextStyle(
              fontSize: 14,
              color: Palette.textHint,
            ),
          ),
        ],
      ),
    );
  }
}

/// 포스트 카드 위젯
class _PostCard extends GetView<FeedController> {
  final PostModel post;

  const _PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => controller.viewPostDetail(post),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 이미지
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppStyles.radiusMedium),
                ),
                child: post.photoURL != null
                    ? CachedNetworkImage(
                        imageUrl: post.photoURL!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => Container(
                          color: Palette.background,
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Palette.background,
                          child: const Icon(Icons.image_not_supported),
                        ),
                      )
                    : Container(
                        color: Palette.primaryLight.withOpacity(0.2),
                        child: const Center(
                          child: Icon(
                            Icons.mail,
                            size: 48,
                            color: Palette.primary,
                          ),
                        ),
                      ),
              ),
            ),
            // 내용
            Padding(
              padding: const EdgeInsets.all(AppStyles.spacingS),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    post.user.displayName ?? '익명',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
