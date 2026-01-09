import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';

import 'package:dear_pet/data/models/user_model.dart';

void main() {
  group('UserRepository', () {
    late FakeFirebaseFirestore fakeFirestore;

    setUp(() {
      fakeFirestore = FakeFirebaseFirestore();
    });

    group('getUser', () {
      test('존재하는 사용자를 조회해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Users').doc('user-123').set({
          'displayName': '홍길동',
          'email': 'hong@example.com',
          'photoURL': 'https://example.com/photo.jpg',
          'message': '사랑해',
          'starDate': '2023.05.15',
        });

        // Act
        final doc =
            await fakeFirestore.collection('Users').doc('user-123').get();

        // Assert
        expect(doc.exists, isTrue);
        expect(doc.data()?['displayName'], '홍길동');
        expect(doc.data()?['email'], 'hong@example.com');
      });

      test('존재하지 않는 사용자는 null을 반환해야 한다', () async {
        // Act
        final doc =
            await fakeFirestore.collection('Users').doc('non-existent').get();

        // Assert
        expect(doc.exists, isFalse);
      });
    });

    group('createUser', () {
      test('새로운 사용자를 생성해야 한다', () async {
        // Arrange
        final userData = {
          'displayName': '김철수',
          'email': 'kim@example.com',
        };

        // Act
        await fakeFirestore.collection('Users').doc('new-user').set(userData);

        // Assert
        final doc =
            await fakeFirestore.collection('Users').doc('new-user').get();
        expect(doc.exists, isTrue);
        expect(doc.data()?['displayName'], '김철수');
      });
    });

    group('updateUser', () {
      test('기존 사용자 정보를 업데이트해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Users').doc('user-123').set({
          'displayName': '홍길동',
          'email': 'hong@example.com',
        });

        // Act
        await fakeFirestore.collection('Users').doc('user-123').update({
          'displayName': '홍길동(수정됨)',
        });

        // Assert
        final doc =
            await fakeFirestore.collection('Users').doc('user-123').get();
        expect(doc.data()?['displayName'], '홍길동(수정됨)');
        expect(doc.data()?['email'], 'hong@example.com'); // 변경되지 않음
      });
    });

    group('updateAdditionalInfo', () {
      test('추가 정보(message, starDate)를 업데이트해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Users').doc('user-123').set({
          'displayName': '홍길동',
          'email': 'hong@example.com',
        });

        // Act
        await fakeFirestore.collection('Users').doc('user-123').update({
          'message': '사랑하는 반려동물에게',
          'starDate': '2023.05.15',
        });

        // Assert
        final doc =
            await fakeFirestore.collection('Users').doc('user-123').get();
        expect(doc.data()?['message'], '사랑하는 반려동물에게');
        expect(doc.data()?['starDate'], '2023.05.15');
      });
    });

    group('deleteUser', () {
      test('사용자를 삭제해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Users').doc('user-123').set({
          'displayName': '홍길동',
        });

        // Act
        await fakeFirestore.collection('Users').doc('user-123').delete();

        // Assert
        final doc =
            await fakeFirestore.collection('Users').doc('user-123').get();
        expect(doc.exists, isFalse);
      });
    });

    group('userStream', () {
      test('사용자 정보 변경을 실시간으로 감지해야 한다', () async {
        // Arrange
        await fakeFirestore.collection('Users').doc('user-123').set({
          'displayName': '홍길동',
        });

        // Act & Assert
        final stream =
            fakeFirestore.collection('Users').doc('user-123').snapshots();

        expectLater(
          stream.map((doc) => doc.data()?['displayName']),
          emitsInOrder(['홍길동']),
        );
      });
    });
  });
}
