import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/data/models/post_model.dart';
import 'package:dear_pet/data/models/user_model.dart';

void main() {
  group('PostModel', () {
    group('생성자', () {
      test('필수 필드로 인스턴스 생성이 가능해야 한다', () {
        final post = PostModel(
          user: PostUserInfo(licenseId: 'user-123'),
          title: '테스트 제목',
          content: '테스트 내용',
        );

        expect(post.id, isNull);
        expect(post.user.licenseId, 'user-123');
        expect(post.title, '테스트 제목');
        expect(post.content, '테스트 내용');
        expect(post.photoURL, isNull);
        expect(post.createdAt, isNull);
      });

      test('모든 필드로 인스턴스 생성이 가능해야 한다', () {
        final createdAt = DateTime(2023, 6, 1);
        final post = PostModel(
          id: 'post-123',
          user: PostUserInfo(
            licenseId: 'user-123',
            displayName: '홍길동',
            photoURL: 'https://example.com/user.jpg',
          ),
          title: '테스트 제목',
          content: '테스트 내용',
          photoURL: 'https://example.com/post.jpg',
          createdAt: createdAt,
        );

        expect(post.id, 'post-123');
        expect(post.user.licenseId, 'user-123');
        expect(post.user.displayName, '홍길동');
        expect(post.user.photoURL, 'https://example.com/user.jpg');
        expect(post.title, '테스트 제목');
        expect(post.content, '테스트 내용');
        expect(post.photoURL, 'https://example.com/post.jpg');
        expect(post.createdAt, createdAt);
      });
    });

    group('fromMap', () {
      test('Map에서 PostModel을 생성해야 한다', () {
        final map = {
          'user': {
            'licenseId': 'user-123',
            'displayName': '홍길동',
            'photoURL': 'https://example.com/user.jpg',
          },
          'title': '테스트 제목',
          'content': '테스트 내용',
          'photoURL': 'https://example.com/post.jpg',
        };

        final post = PostModel.fromMap(map, id: 'post-123');

        expect(post.id, 'post-123');
        expect(post.user.licenseId, 'user-123');
        expect(post.user.displayName, '홍길동');
        expect(post.title, '테스트 제목');
        expect(post.content, '테스트 내용');
        expect(post.photoURL, 'https://example.com/post.jpg');
      });

      test('id 파라미터 없이도 Map의 id를 사용할 수 있어야 한다', () {
        final map = {
          'id': 'map-id-123',
          'user': {'licenseId': 'user-123'},
          'title': '제목',
          'content': '내용',
        };

        final post = PostModel.fromMap(map);

        expect(post.id, 'map-id-123');
      });
    });

    group('toFirestore', () {
      test('Firestore 저장용 Map을 반환해야 한다', () {
        final post = PostModel(
          id: 'post-123',
          user: PostUserInfo(
            licenseId: 'user-123',
            displayName: '홍길동',
          ),
          title: '테스트 제목',
          content: '테스트 내용',
          photoURL: 'https://example.com/post.jpg',
        );

        final map = post.toFirestore();

        expect(map['title'], '테스트 제목');
        expect(map['content'], '테스트 내용');
        expect(map['photoURL'], 'https://example.com/post.jpg');
        expect(map['user']['licenseId'], 'user-123');
        expect(map['user']['displayName'], '홍길동');
        // id는 document ID로 사용되므로 포함되지 않음
        expect(map.containsKey('id'), isFalse);
      });
    });

    group('copyWith', () {
      test('일부 필드만 변경된 복사본을 생성해야 한다', () {
        final original = PostModel(
          id: 'post-123',
          user: PostUserInfo(licenseId: 'user-123'),
          title: '원본 제목',
          content: '원본 내용',
        );

        final copied = original.copyWith(title: '새 제목');

        expect(copied.id, 'post-123');
        expect(copied.title, '새 제목');
        expect(copied.content, '원본 내용');
        // 원본은 변경되지 않아야 함
        expect(original.title, '원본 제목');
      });

      test('user를 변경할 수 있어야 한다', () {
        final original = PostModel(
          user: PostUserInfo(licenseId: 'user-123', displayName: '홍길동'),
          title: '제목',
          content: '내용',
        );

        final newUser = PostUserInfo(licenseId: 'user-456', displayName: '김철수');
        final copied = original.copyWith(user: newUser);

        expect(copied.user.licenseId, 'user-456');
        expect(copied.user.displayName, '김철수');
      });
    });

    group('toString', () {
      test('올바른 문자열 표현을 반환해야 한다', () {
        final post = PostModel(
          id: 'post-123',
          user: PostUserInfo(licenseId: 'user-123'),
          title: '테스트 제목',
          content: '테스트 내용',
        );

        final str = post.toString();

        expect(str, contains('id: post-123'));
        expect(str, contains('title: 테스트 제목'));
        expect(str, contains('user: user-123'));
      });
    });
  });

  group('PostUserInfo', () {
    group('생성자', () {
      test('필수 필드만으로 인스턴스 생성이 가능해야 한다', () {
        final userInfo = PostUserInfo(licenseId: 'user-123');

        expect(userInfo.licenseId, 'user-123');
        expect(userInfo.displayName, isNull);
        expect(userInfo.photoURL, isNull);
      });

      test('모든 필드로 인스턴스 생성이 가능해야 한다', () {
        final userInfo = PostUserInfo(
          licenseId: 'user-123',
          displayName: '홍길동',
          photoURL: 'https://example.com/photo.jpg',
        );

        expect(userInfo.licenseId, 'user-123');
        expect(userInfo.displayName, '홍길동');
        expect(userInfo.photoURL, 'https://example.com/photo.jpg');
      });
    });

    group('fromMap', () {
      test('Map에서 PostUserInfo를 생성해야 한다', () {
        final map = {
          'licenseId': 'user-123',
          'displayName': '홍길동',
          'photoURL': 'https://example.com/photo.jpg',
        };

        final userInfo = PostUserInfo.fromMap(map);

        expect(userInfo.licenseId, 'user-123');
        expect(userInfo.displayName, '홍길동');
        expect(userInfo.photoURL, 'https://example.com/photo.jpg');
      });
    });

    group('fromUserModel', () {
      test('UserModel에서 PostUserInfo를 생성해야 한다', () {
        final user = UserModel(
          licenseId: 'user-123',
          displayName: '홍길동',
          photoURL: 'https://example.com/photo.jpg',
          email: 'hong@example.com', // email은 PostUserInfo에 포함되지 않음
        );

        final userInfo = PostUserInfo.fromUserModel(user);

        expect(userInfo.licenseId, 'user-123');
        expect(userInfo.displayName, '홍길동');
        expect(userInfo.photoURL, 'https://example.com/photo.jpg');
      });
    });

    group('toMap', () {
      test('Map을 반환해야 한다', () {
        final userInfo = PostUserInfo(
          licenseId: 'user-123',
          displayName: '홍길동',
          photoURL: 'https://example.com/photo.jpg',
        );

        final map = userInfo.toMap();

        expect(map['licenseId'], 'user-123');
        expect(map['displayName'], '홍길동');
        expect(map['photoURL'], 'https://example.com/photo.jpg');
      });
    });
  });
}
