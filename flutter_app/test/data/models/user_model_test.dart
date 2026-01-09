import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:dear_pet/data/models/user_model.dart';

void main() {
  group('UserModel', () {
    group('생성자', () {
      test('필수 필드만으로 인스턴스 생성이 가능해야 한다', () {
        final user = UserModel(licenseId: 'test-123');

        expect(user.licenseId, 'test-123');
        expect(user.displayName, isNull);
        expect(user.email, isNull);
        expect(user.photoURL, isNull);
        expect(user.message, isNull);
        expect(user.starDate, isNull);
        expect(user.createdAt, isNull);
      });

      test('모든 필드로 인스턴스 생성이 가능해야 한다', () {
        final createdAt = DateTime(2023, 1, 1);
        final user = UserModel(
          licenseId: 'test-123',
          displayName: '홍길동',
          email: 'hong@example.com',
          photoURL: 'https://example.com/photo.jpg',
          message: '사랑해',
          starDate: '2023.05.15',
          createdAt: createdAt,
        );

        expect(user.licenseId, 'test-123');
        expect(user.displayName, '홍길동');
        expect(user.email, 'hong@example.com');
        expect(user.photoURL, 'https://example.com/photo.jpg');
        expect(user.message, '사랑해');
        expect(user.starDate, '2023.05.15');
        expect(user.createdAt, createdAt);
      });
    });

    group('fromMap', () {
      test('Map에서 UserModel을 생성해야 한다', () {
        final map = {
          'licenseId': 'test-123',
          'displayName': '홍길동',
          'email': 'hong@example.com',
          'photoURL': 'https://example.com/photo.jpg',
          'message': '사랑해',
          'starDate': '2023.05.15',
        };

        final user = UserModel.fromMap(map);

        expect(user.licenseId, 'test-123');
        expect(user.displayName, '홍길동');
        expect(user.email, 'hong@example.com');
      });

      test('null 값이 포함된 Map도 처리해야 한다', () {
        final map = {
          'licenseId': 'test-123',
          'displayName': null,
          'email': null,
        };

        final user = UserModel.fromMap(map);

        expect(user.licenseId, 'test-123');
        expect(user.displayName, isNull);
        expect(user.email, isNull);
      });
    });

    group('toFirestore', () {
      test('Firestore 저장용 Map을 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          displayName: '홍길동',
          email: 'hong@example.com',
          message: '사랑해',
          starDate: '2023.05.15',
        );

        final map = user.toFirestore();

        expect(map['displayName'], '홍길동');
        expect(map['email'], 'hong@example.com');
        expect(map['message'], '사랑해');
        expect(map['starDate'], '2023.05.15');
        // licenseId는 document ID로 사용되므로 포함되지 않음
        expect(map.containsKey('licenseId'), isFalse);
      });
    });

    group('copyWith', () {
      test('일부 필드만 변경된 복사본을 생성해야 한다', () {
        final original = UserModel(
          licenseId: 'test-123',
          displayName: '홍길동',
          email: 'hong@example.com',
        );

        final copied = original.copyWith(displayName: '김철수');

        expect(copied.licenseId, 'test-123');
        expect(copied.displayName, '김철수');
        expect(copied.email, 'hong@example.com');
        // 원본은 변경되지 않아야 함
        expect(original.displayName, '홍길동');
      });

      test('모든 필드를 변경할 수 있어야 한다', () {
        final original = UserModel(licenseId: 'test-123');

        final copied = original.copyWith(
          licenseId: 'new-id',
          displayName: '새이름',
          email: 'new@example.com',
          photoURL: 'https://new.com/photo.jpg',
          message: '새메시지',
          starDate: '2024.01.01',
        );

        expect(copied.licenseId, 'new-id');
        expect(copied.displayName, '새이름');
        expect(copied.email, 'new@example.com');
        expect(copied.photoURL, 'https://new.com/photo.jpg');
        expect(copied.message, '새메시지');
        expect(copied.starDate, '2024.01.01');
      });
    });

    group('hasAdditionalInfo', () {
      test('message와 starDate가 모두 있으면 true를 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          message: '사랑해',
          starDate: '2023.05.15',
        );

        expect(user.hasAdditionalInfo, isTrue);
      });

      test('message가 없으면 false를 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          starDate: '2023.05.15',
        );

        expect(user.hasAdditionalInfo, isFalse);
      });

      test('starDate가 없으면 false를 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          message: '사랑해',
        );

        expect(user.hasAdditionalInfo, isFalse);
      });

      test('message가 빈 문자열이면 false를 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          message: '',
          starDate: '2023.05.15',
        );

        expect(user.hasAdditionalInfo, isFalse);
      });

      test('둘 다 없으면 false를 반환해야 한다', () {
        final user = UserModel(licenseId: 'test-123');

        expect(user.hasAdditionalInfo, isFalse);
      });
    });

    group('toString', () {
      test('올바른 문자열 표현을 반환해야 한다', () {
        final user = UserModel(
          licenseId: 'test-123',
          displayName: '홍길동',
          email: 'hong@example.com',
        );

        final str = user.toString();

        expect(str, contains('licenseId: test-123'));
        expect(str, contains('displayName: 홍길동'));
        expect(str, contains('email: hong@example.com'));
      });
    });
  });
}
