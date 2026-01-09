import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/feed_controller.dart';
import '../../../widgets/modals/basic_modal.dart';

/// 포스트 상세 화면
class PostCardView extends GetView<FeedController> {
  const PostCardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('편지'),
        actions: [
          Obx(() {
            final post = controller.selectedPost.value;
            if (post == null || !controller.isMyPost(post)) {
              return const SizedBox.shrink();
            }
            return PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'delete') {
                  _showDeleteConfirm();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Palette.error),
                      SizedBox(width: 8),
                      Text('삭제', style: TextStyle(color: Palette.error)),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
      body: Obx(() {
        final post = controller.selectedPost.value;
        if (post == null) {
          return const Center(child: Text('포스트를 찾을 수 없습니다'));
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 이미지
              if (post.photoURL != null)
                CachedNetworkImage(
                  imageUrl: post.photoURL!,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              // 내용
              Padding(
                padding: const EdgeInsets.all(AppStyles.spacingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 작성자 정보
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Palette.primaryLight,
                          backgroundImage: post.user.photoURL != null
                              ? CachedNetworkImageProvider(post.user.photoURL!)
                              : null,
                          child: post.user.photoURL == null
                              ? const Icon(Icons.person, color: Colors.white)
                              : null,
                        ),
                        const SizedBox(width: AppStyles.spacingM),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              post.user.displayName ?? '익명',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            if (post.createdAt != null)
                              Text(
                                _formatDate(post.createdAt!),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Palette.textHint,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppStyles.spacingL),
                    // 제목
                    Text(
                      post.title,
                      style: AppStyles.heading2,
                    ),
                    const SizedBox(height: AppStyles.spacingM),
                    // 내용
                    Text(
                      post.content,
                      style: AppStyles.bodyLarge.copyWith(height: 1.8),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }

  void _showDeleteConfirm() {
    BasicModal.show(
      title: '편지 삭제',
      content: '이 편지를 삭제하시겠습니까?\n삭제된 편지는 복구할 수 없습니다.',
      onConfirm: () {
        final postId = controller.selectedPost.value?.id;
        if (postId != null) {
          controller.deletePost(postId);
        }
      },
      onCancel: () {},
    );
  }
}
