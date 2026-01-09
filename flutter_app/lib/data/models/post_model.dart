import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_model.dart';

/// 포스트(편지) 모델
/// React Native의 src/server/posts/model.ts에서 마이그레이션
class PostModel {
  final String? id;
  final PostUserInfo user;
  final String title;
  final String content;
  final String? photoURL;
  final DateTime? createdAt;

  PostModel({
    this.id,
    required this.user,
    required this.title,
    required this.content,
    this.photoURL,
    this.createdAt,
  });

  /// Firestore Document에서 PostModel 생성
  factory PostModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return PostModel(
      id: doc.id,
      user: PostUserInfo.fromMap(data['user'] as Map<String, dynamic>),
      title: data['title'] as String,
      content: data['content'] as String,
      photoURL: data['photoURL'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Map에서 PostModel 생성
  factory PostModel.fromMap(Map<String, dynamic> map, {String? id}) {
    return PostModel(
      id: id ?? map['id'] as String?,
      user: PostUserInfo.fromMap(map['user'] as Map<String, dynamic>),
      title: map['title'] as String,
      content: map['content'] as String,
      photoURL: map['photoURL'] as String?,
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  /// Firestore 저장용 Map으로 변환
  Map<String, dynamic> toFirestore() {
    return {
      'user': user.toMap(),
      'title': title,
      'content': content,
      'photoURL': photoURL,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  /// 복사본 생성
  PostModel copyWith({
    String? id,
    PostUserInfo? user,
    String? title,
    String? content,
    String? photoURL,
    DateTime? createdAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      user: user ?? this.user,
      title: title ?? this.title,
      content: content ?? this.content,
      photoURL: photoURL ?? this.photoURL,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'PostModel(id: $id, title: $title, user: ${user.licenseId})';
  }
}

/// 포스트 내 사용자 정보 (임베디드)
class PostUserInfo {
  final String licenseId;
  final String? displayName;
  final String? photoURL;

  PostUserInfo({
    required this.licenseId,
    this.displayName,
    this.photoURL,
  });

  factory PostUserInfo.fromMap(Map<String, dynamic> map) {
    return PostUserInfo(
      licenseId: map['licenseId'] as String,
      displayName: map['displayName'] as String?,
      photoURL: map['photoURL'] as String?,
    );
  }

  factory PostUserInfo.fromUserModel(UserModel user) {
    return PostUserInfo(
      licenseId: user.licenseId,
      displayName: user.displayName,
      photoURL: user.photoURL,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'licenseId': licenseId,
      'displayName': displayName,
      'photoURL': photoURL,
    };
  }
}
