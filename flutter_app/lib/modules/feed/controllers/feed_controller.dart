import 'package:get/get.dart';

import '../../../data/models/post_model.dart';
import '../../../data/repositories/post_repository.dart';
import '../../../global/controllers/auth_global_controller.dart';
import '../../../app/routes/app_routes.dart';

/// 피드 컨트롤러
class FeedController extends GetxController {
  final PostRepository _postRepository = Get.find<PostRepository>();
  final AuthGlobalController _authGlobal = Get.find<AuthGlobalController>();

  // ===== 반응형 상태 =====
  final RxList<PostModel> posts = <PostModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<PostModel> selectedPost = Rxn<PostModel>();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  /// 포스트 목록 조회
  Future<void> fetchPosts({String? licenseId}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _postRepository.fetchPosts(licenseId: licenseId);
      posts.assignAll(result);
    } catch (e) {
      errorMessage.value = '게시글을 불러오는데 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    try {
      isRefreshing.value = true;
      await fetchPosts();
    } finally {
      isRefreshing.value = false;
    }
  }

  /// 내 포스트만 조회
  Future<void> fetchMyPosts() async {
    final userId = _authGlobal.currentUser?.licenseId;
    if (userId == null) return;
    await fetchPosts(licenseId: userId);
  }

  /// 포스트 상세 보기
  void viewPostDetail(PostModel post) {
    selectedPost.value = post;
    Get.toNamed(Routes.POST_DETAIL, arguments: {'post': post});
  }

  /// 포스트 생성
  Future<void> createPost({
    required String title,
    required String content,
    String? photoURL,
  }) async {
    try {
      isLoading.value = true;
      final user = _authGlobal.currentUser;
      if (user == null) return;

      final post = PostModel(
        user: PostUserInfo.fromUserModel(user),
        title: title,
        content: content,
        photoURL: photoURL,
      );

      await _postRepository.createPost(post);
      await refresh();
      Get.back();
      Get.snackbar('성공', '편지가 작성되었습니다.');
    } catch (e) {
      errorMessage.value = '편지 작성에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 포스트 삭제
  Future<void> deletePost(String postId) async {
    try {
      isLoading.value = true;
      await _postRepository.deletePost(postId);
      posts.removeWhere((post) => post.id == postId);
      Get.back();
      Get.snackbar('성공', '편지가 삭제되었습니다.');
    } catch (e) {
      errorMessage.value = '편지 삭제에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 내 포스트인지 확인
  bool isMyPost(PostModel post) {
    return post.user.licenseId == _authGlobal.currentUser?.licenseId;
  }
}
