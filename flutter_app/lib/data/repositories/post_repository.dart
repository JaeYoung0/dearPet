import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/post_model.dart';

/// 포스트(편지) 레포지토리
/// React Native의 src/server/posts/service.ts에서 마이그레이션
class PostRepository {
  final CollectionReference<Map<String, dynamic>> _postsCollection =
      FirebaseFirestore.instance.collection('Posts');

  /// 포스트 목록 조회
  /// [licenseId]가 있으면 해당 사용자의 포스트만, 없으면 전체 조회
  Future<List<PostModel>> fetchPosts({String? licenseId}) async {
    try {
      Query<Map<String, dynamic>> query =
          _postsCollection.orderBy('createdAt', descending: true);

      if (licenseId != null) {
        query = query.where('user.licenseId', isEqualTo: licenseId);
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => PostModel.fromFirestore(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// 단일 포스트 조회
  Future<PostModel?> getPost(String postId) async {
    try {
      final doc = await _postsCollection.doc(postId).get();
      if (!doc.exists) return null;
      return PostModel.fromFirestore(doc);
    } catch (e) {
      rethrow;
    }
  }

  /// 포스트 생성
  Future<String> createPost(PostModel post) async {
    try {
      final docRef = await _postsCollection.add(post.toFirestore());
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  /// 포스트 수정
  Future<void> updatePost(PostModel post) async {
    try {
      if (post.id == null) throw Exception('Post ID is required for update');
      await _postsCollection.doc(post.id).update(post.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  /// 포스트 삭제
  Future<void> deletePost(String postId) async {
    try {
      await _postsCollection.doc(postId).delete();
    } catch (e) {
      rethrow;
    }
  }

  /// 포스트 실시간 스트림 (전체)
  Stream<List<PostModel>> postsStream({String? licenseId}) {
    Query<Map<String, dynamic>> query =
        _postsCollection.orderBy('createdAt', descending: true);

    if (licenseId != null) {
      query = query.where('user.licenseId', isEqualTo: licenseId);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => PostModel.fromFirestore(doc)).toList();
    });
  }

  /// 페이지네이션 포스트 조회
  Future<List<PostModel>> fetchPostsPaginated({
    String? licenseId,
    DocumentSnapshot? lastDocument,
    int limit = 20,
  }) async {
    try {
      Query<Map<String, dynamic>> query = _postsCollection
          .orderBy('createdAt', descending: true)
          .limit(limit);

      if (licenseId != null) {
        query = query.where('user.licenseId', isEqualTo: licenseId);
      }

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      final snapshot = await query.get();
      return snapshot.docs.map((doc) => PostModel.fromFirestore(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }
}
