import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/data/models/post_model.dart';
import 'package:dear_pet/data/models/user_model.dart';
import 'package:dear_pet/modules/feed/controllers/feed_controller.dart';
import 'package:dear_pet/global/controllers/auth_global_controller.dart';
import 'package:dear_pet/data/repositories/post_repository.dart';
import 'package:dear_pet/data/repositories/auth_repository.dart';
import 'package:dear_pet/data/repositories/user_repository.dart';

// Mock PostRepository
class MockPostRepository implements PostRepository {
  List<PostModel> _posts = [];
  bool shouldThrowError = false;

  void setPosts(List<PostModel> posts) {
    _posts = posts;
  }

  @override
  Future<List<PostModel>> fetchPosts({String? licenseId}) async {
    if (shouldThrowError) {
      throw Exception('테스트 에러');
    }
    if (licenseId != null) {
      return _posts.where((p) => p.user.licenseId == licenseId).toList();
    }
    return _posts;
  }

  @override
  Future<PostModel?> getPost(String postId) async {
    try {
      return _posts.firstWhere((p) => p.id == postId);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<String> createPost(PostModel post) async {
    final newPost = post.copyWith(id: 'new-post-id');
    _posts.add(newPost);
    return 'new-post-id';
  }

  @override
  Future<void> updatePost(PostModel post) async {
    final index = _posts.indexWhere((p) => p.id == post.id);
    if (index != -1) {
      _posts[index] = post;
    }
  }

  @override
  Future<void> deletePost(String postId) async {
    _posts.removeWhere((p) => p.id == postId);
  }

  @override
  Stream<List<PostModel>> postsStream({String? licenseId}) {
    return Stream.value(_posts);
  }

  @override
  Future<List<PostModel>> fetchPostsPaginated({
    String? licenseId,
    dynamic lastDocument,
    int limit = 20,
  }) async {
    return _posts.take(limit).toList();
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
  group('FeedController', () {
    late FeedController controller;
    late MockPostRepository mockPostRepository;
    late MockAuthGlobalController mockAuthGlobal;

    final mockUser = UserModel(
      licenseId: 'user-123',
      displayName: '테스트유저',
    );

    final mockPosts = [
      PostModel(
        id: 'post-1',
        user: PostUserInfo(licenseId: 'user-123', displayName: '테스트유저'),
        title: '첫번째 글',
        content: '내용 1',
      ),
      PostModel(
        id: 'post-2',
        user: PostUserInfo(licenseId: 'user-456', displayName: '다른유저'),
        title: '두번째 글',
        content: '내용 2',
      ),
      PostModel(
        id: 'post-3',
        user: PostUserInfo(licenseId: 'user-123', displayName: '테스트유저'),
        title: '세번째 글',
        content: '내용 3',
      ),
    ];

    setUp(() {
      Get.testMode = true;

      // Mock 설정
      mockPostRepository = MockPostRepository();
      mockPostRepository.setPosts(mockPosts);

      mockAuthGlobal = MockAuthGlobalController();
      mockAuthGlobal.user.value = mockUser;

      // 의존성 등록
      Get.put<PostRepository>(mockPostRepository);
      Get.put<AuthGlobalController>(mockAuthGlobal);
    });

    tearDown(() {
      Get.reset();
    });

    group('fetchPosts', () {
      test('모든 포스트를 가져와야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        // onInit에서 fetchPosts가 호출됨
        await Future.delayed(const Duration(milliseconds: 100));

        expect(controller.posts.length, 3);
        expect(controller.isLoading.value, isFalse);
        expect(controller.errorMessage.value, isEmpty);
      });

      test('에러 발생 시 errorMessage를 설정해야 한다', () async {
        mockPostRepository.shouldThrowError = true;

        controller = FeedController();
        Get.put(controller);

        await Future.delayed(const Duration(milliseconds: 100));

        expect(controller.posts, isEmpty);
        expect(controller.errorMessage.value, contains('실패'));
      });
    });

    group('refresh', () {
      test('포스트 목록을 새로고침해야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        await Future.delayed(const Duration(milliseconds: 100));

        // 새 포스트 추가
        mockPostRepository.setPosts([
          ...mockPosts,
          PostModel(
            id: 'post-4',
            user: PostUserInfo(licenseId: 'user-789'),
            title: '새 글',
            content: '새 내용',
          ),
        ]);

        await controller.refresh();

        expect(controller.posts.length, 4);
      });
    });

    group('fetchMyPosts', () {
      test('현재 사용자의 포스트만 가져와야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        await controller.fetchMyPosts();

        expect(controller.posts.length, 2);
        expect(
          controller.posts.every((p) => p.user.licenseId == 'user-123'),
          isTrue,
        );
      });
    });

    group('viewPostDetail', () {
      test('선택된 포스트를 설정해야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        await Future.delayed(const Duration(milliseconds: 100));

        final post = mockPosts.first;
        controller.viewPostDetail(post);

        expect(controller.selectedPost.value, isNotNull);
        expect(controller.selectedPost.value?.id, post.id);
      });
    });

    group('deletePost', () {
      test('포스트를 삭제해야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        await Future.delayed(const Duration(milliseconds: 100));
        expect(controller.posts.length, 3);

        await controller.deletePost('post-1');

        expect(controller.posts.length, 2);
        expect(controller.posts.any((p) => p.id == 'post-1'), isFalse);
      });
    });

    group('isMyPost', () {
      test('내 포스트면 true를 반환해야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        final myPost = PostModel(
          id: 'post-1',
          user: PostUserInfo(licenseId: 'user-123'),
          title: '내 글',
          content: '내용',
        );

        expect(controller.isMyPost(myPost), isTrue);
      });

      test('다른 사람 포스트면 false를 반환해야 한다', () async {
        controller = FeedController();
        Get.put(controller);

        final otherPost = PostModel(
          id: 'post-2',
          user: PostUserInfo(licenseId: 'user-456'),
          title: '다른 사람 글',
          content: '내용',
        );

        expect(controller.isMyPost(otherPost), isFalse);
      });
    });
  });
}
