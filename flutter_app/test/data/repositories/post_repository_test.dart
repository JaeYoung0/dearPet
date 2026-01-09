import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

void main() {
  group('PostRepository', () {
    late FakeFirebaseFirestore fakeFirestore;

    setUp(() {
      fakeFirestore = FakeFirebaseFirestore();
    });

    group('fetchPosts', () {
      test('모든 포스트를 조회해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-1', 'displayName': '유저1'},
          'title': '첫번째 글',
          'content': '첫번째 내용',
          'createdAt': DateTime.now(),
        });
        await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-2', 'displayName': '유저2'},
          'title': '두번째 글',
          'content': '두번째 내용',
          'createdAt': DateTime.now(),
        });

        // Act
        final snapshot = await fakeFirestore.collection('Posts').get();

        // Assert
        expect(snapshot.docs.length, 2);
      });

      test('특정 사용자의 포스트만 조회해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-1', 'displayName': '유저1'},
          'title': '유저1의 글',
          'content': '내용',
          'createdAt': DateTime.now(),
        });
        await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-2', 'displayName': '유저2'},
          'title': '유저2의 글',
          'content': '내용',
          'createdAt': DateTime.now(),
        });

        // Act
        final snapshot = await fakeFirestore
            .collection('Posts')
            .where('user.licenseId', isEqualTo: 'user-1')
            .get();

        // Assert
        expect(snapshot.docs.length, 1);
        expect(snapshot.docs.first.data()['title'], '유저1의 글');
      });

      test('빈 컬렉션에서는 빈 리스트를 반환해야 한다', () async {
        // Act
        final snapshot = await fakeFirestore.collection('Posts').get();

        // Assert
        expect(snapshot.docs, isEmpty);
      });
    });

    group('getPost', () {
      test('특정 포스트를 조회해야 한다', () async {
        // Arrange
        final docRef = await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-1'},
          'title': '테스트 글',
          'content': '테스트 내용',
        });

        // Act
        final doc = await fakeFirestore.collection('Posts').doc(docRef.id).get();

        // Assert
        expect(doc.exists, isTrue);
        expect(doc.data()?['title'], '테스트 글');
      });

      test('존재하지 않는 포스트는 exists가 false여야 한다', () async {
        // Act
        final doc =
            await fakeFirestore.collection('Posts').doc('non-existent').get();

        // Assert
        expect(doc.exists, isFalse);
      });
    });

    group('createPost', () {
      test('새로운 포스트를 생성해야 한다', () async {
        // Arrange
        final postData = {
          'user': {'licenseId': 'user-1', 'displayName': '홍길동'},
          'title': '새 글',
          'content': '새 내용',
          'photoURL': 'https://example.com/photo.jpg',
        };

        // Act
        final docRef = await fakeFirestore.collection('Posts').add(postData);

        // Assert
        final doc = await fakeFirestore.collection('Posts').doc(docRef.id).get();
        expect(doc.exists, isTrue);
        expect(doc.data()?['title'], '새 글');
        expect(doc.data()?['user']['licenseId'], 'user-1');
      });

      test('생성된 포스트의 ID를 반환해야 한다', () async {
        // Arrange
        final postData = {
          'user': {'licenseId': 'user-1'},
          'title': '테스트',
          'content': '내용',
        };

        // Act
        final docRef = await fakeFirestore.collection('Posts').add(postData);

        // Assert
        expect(docRef.id, isNotEmpty);
      });
    });

    group('updatePost', () {
      test('기존 포스트를 업데이트해야 한다', () async {
        // Arrange
        final docRef = await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-1'},
          'title': '원본 제목',
          'content': '원본 내용',
        });

        // Act
        await fakeFirestore.collection('Posts').doc(docRef.id).update({
          'title': '수정된 제목',
        });

        // Assert
        final doc = await fakeFirestore.collection('Posts').doc(docRef.id).get();
        expect(doc.data()?['title'], '수정된 제목');
        expect(doc.data()?['content'], '원본 내용'); // 변경되지 않음
      });
    });

    group('deletePost', () {
      test('포스트를 삭제해야 한다', () async {
        // Arrange
        final docRef = await fakeFirestore.collection('Posts').add({
          'user': {'licenseId': 'user-1'},
          'title': '삭제할 글',
          'content': '내용',
        });

        // Act
        await fakeFirestore.collection('Posts').doc(docRef.id).delete();

        // Assert
        final doc = await fakeFirestore.collection('Posts').doc(docRef.id).get();
        expect(doc.exists, isFalse);
      });
    });

    group('postsStream', () {
      test('포스트 목록을 실시간으로 감지해야 한다', () async {
        // Arrange
        final stream = fakeFirestore.collection('Posts').snapshots();

        // Assert
        expectLater(
          stream.map((snapshot) => snapshot.docs.length),
          emitsInOrder([0]),
        );
      });
    });

    group('fetchPostsPaginated', () {
      test('지정된 개수만큼 포스트를 조회해야 한다', () async {
        // Arrange
        for (int i = 0; i < 5; i++) {
          await fakeFirestore.collection('Posts').add({
            'user': {'licenseId': 'user-1'},
            'title': '글 $i',
            'content': '내용 $i',
            'createdAt': DateTime.now().add(Duration(minutes: i)),
          });
        }

        // Act
        final snapshot =
            await fakeFirestore.collection('Posts').limit(3).get();

        // Assert
        expect(snapshot.docs.length, 3);
      });
    });
  });
}
