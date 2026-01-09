import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/data/models/user_model.dart';
import 'package:dear_pet/data/models/post_model.dart';

/// 테스트용 Mock 데이터
class TestData {
  static UserModel get mockUser => UserModel(
        licenseId: 'test-user-123',
        displayName: '테스트유저',
        email: 'test@example.com',
        photoURL: 'https://example.com/photo.jpg',
        message: '사랑하는 반려동물에게',
        starDate: '2023.05.15',
        createdAt: DateTime(2023, 1, 1),
      );

  static UserModel get mockUserWithoutAdditionalInfo => UserModel(
        licenseId: 'test-user-456',
        displayName: '새로운유저',
        email: 'new@example.com',
      );

  static PostModel get mockPost => PostModel(
        id: 'post-123',
        user: PostUserInfo(
          licenseId: 'test-user-123',
          displayName: '테스트유저',
          photoURL: 'https://example.com/photo.jpg',
        ),
        title: '테스트 편지',
        content: '이것은 테스트 편지 내용입니다.',
        photoURL: 'https://example.com/post-photo.jpg',
        createdAt: DateTime(2023, 6, 1),
      );

  static List<PostModel> get mockPosts => [
        mockPost,
        PostModel(
          id: 'post-456',
          user: PostUserInfo(
            licenseId: 'test-user-456',
            displayName: '다른유저',
          ),
          title: '두번째 편지',
          content: '두번째 편지 내용입니다.',
          createdAt: DateTime(2023, 6, 2),
        ),
        PostModel(
          id: 'post-789',
          user: PostUserInfo(
            licenseId: 'test-user-123',
            displayName: '테스트유저',
          ),
          title: '세번째 편지',
          content: '세번째 편지 내용입니다.',
          createdAt: DateTime(2023, 6, 3),
        ),
      ];
}

/// GetX 테스트 헬퍼
class GetXTestHelper {
  /// GetX 테스트 환경 초기화
  static void setUp() {
    Get.testMode = true;
  }

  /// GetX 테스트 환경 정리
  static void tearDown() {
    Get.reset();
  }
}

/// 위젯 테스트 헬퍼
Widget createTestableWidget(Widget child) {
  return GetMaterialApp(
    home: child,
  );
}

/// Material App으로 감싸는 헬퍼
Widget wrapWithMaterialApp(Widget child) {
  return MaterialApp(
    home: Scaffold(body: child),
  );
}
