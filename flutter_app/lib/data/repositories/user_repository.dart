import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

/// 사용자 레포지토리
/// React Native의 src/server/users/service.ts에서 마이그레이션
class UserRepository {
  final CollectionReference<Map<String, dynamic>> _usersCollection =
      FirebaseFirestore.instance.collection('Users');

  /// 사용자 조회
  Future<UserModel?> getUser(String licenseId) async {
    try {
      final doc = await _usersCollection.doc(licenseId).get();
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    } catch (e) {
      rethrow;
    }
  }

  /// 사용자 생성
  Future<void> createUser(UserModel user) async {
    try {
      await _usersCollection.doc(user.licenseId).set(user.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  /// 사용자 정보 업데이트
  Future<void> updateUser(UserModel user) async {
    try {
      await _usersCollection.doc(user.licenseId).update(user.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  /// 추가 정보 업데이트 (message, starDate)
  Future<void> updateAdditionalInfo({
    required String licenseId,
    required String message,
    required String starDate,
    String? photoURL,
  }) async {
    try {
      final data = <String, dynamic>{
        'message': message,
        'starDate': starDate,
      };
      if (photoURL != null) {
        data['photoURL'] = photoURL;
      }
      await _usersCollection.doc(licenseId).update(data);
    } catch (e) {
      rethrow;
    }
  }

  /// 사용자 삭제
  Future<void> deleteUser(String licenseId) async {
    try {
      await _usersCollection.doc(licenseId).delete();
    } catch (e) {
      rethrow;
    }
  }

  /// 사용자 실시간 스트림
  Stream<UserModel?> userStream(String licenseId) {
    return _usersCollection.doc(licenseId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    });
  }
}
