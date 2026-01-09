import 'package:cloud_firestore/cloud_firestore.dart';

/// 사용자 모델
/// React Native의 src/server/users/model.ts에서 마이그레이션
class UserModel {
  final String licenseId;
  final String? displayName;
  final String? email;
  final String? photoURL;
  final String? message;
  final String? starDate;
  final DateTime? createdAt;

  UserModel({
    required this.licenseId,
    this.displayName,
    this.email,
    this.photoURL,
    this.message,
    this.starDate,
    this.createdAt,
  });

  /// Firestore Document에서 UserModel 생성
  factory UserModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return UserModel(
      licenseId: doc.id,
      displayName: data['displayName'] as String?,
      email: data['email'] as String?,
      photoURL: data['photoURL'] as String?,
      message: data['message'] as String?,
      starDate: data['starDate'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Map에서 UserModel 생성
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      licenseId: map['licenseId'] as String,
      displayName: map['displayName'] as String?,
      email: map['email'] as String?,
      photoURL: map['photoURL'] as String?,
      message: map['message'] as String?,
      starDate: map['starDate'] as String?,
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  /// Firestore 저장용 Map으로 변환
  Map<String, dynamic> toFirestore() {
    return {
      'displayName': displayName,
      'email': email,
      'photoURL': photoURL,
      'message': message,
      'starDate': starDate,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// 복사본 생성 (특정 필드만 변경)
  UserModel copyWith({
    String? licenseId,
    String? displayName,
    String? email,
    String? photoURL,
    String? message,
    String? starDate,
    DateTime? createdAt,
  }) {
    return UserModel(
      licenseId: licenseId ?? this.licenseId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoURL: photoURL ?? this.photoURL,
      message: message ?? this.message,
      starDate: starDate ?? this.starDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// 추가 정보가 입력되었는지 확인
  bool get hasAdditionalInfo =>
      message != null && message!.isNotEmpty && starDate != null;

  @override
  String toString() {
    return 'UserModel(licenseId: $licenseId, displayName: $displayName, email: $email)';
  }
}
