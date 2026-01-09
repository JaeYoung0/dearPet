import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:dio/dio.dart';

import '../models/user_model.dart';
import 'user_repository.dart';

/// 인증 레포지토리
/// React Native의 src/screens/Login/hooks/useAuth.ts에서 마이그레이션
class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final UserRepository _userRepository = UserRepository();

  /// 현재 Firebase User
  User? get currentUser => _auth.currentUser;

  /// 인증 상태 스트림
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Google 로그인
  Future<UserModel?> signInWithGoogle() async {
    try {
      // Google Sign In
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      // Google Auth
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Firebase Credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Firebase Sign In
      final userCredential = await _auth.signInWithCredential(credential);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) return null;

      // Firestore에서 사용자 조회 또는 생성
      UserModel? user = await _userRepository.getUser(firebaseUser.uid);
      if (user == null) {
        user = UserModel(
          licenseId: firebaseUser.uid,
          displayName: firebaseUser.displayName,
          email: firebaseUser.email,
          photoURL: firebaseUser.photoURL,
        );
        await _userRepository.createUser(user);
      }

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Kakao 로그인 (Custom Token 방식)
  Future<UserModel?> signInWithKakao(String kakaoId) async {
    try {
      // Cloud Function에서 Custom Token 받기
      final dio = Dio();
      final response = await dio.get(
        'https://asia-northeast3-noders-1.cloudfunctions.net/app/customToken/$kakaoId',
      );

      final customToken = response.data['token'] as String;

      // Firebase Custom Token으로 로그인
      final userCredential = await _auth.signInWithCustomToken(customToken);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) return null;

      // Firestore에서 사용자 조회 또는 생성
      UserModel? user = await _userRepository.getUser(firebaseUser.uid);
      if (user == null) {
        user = UserModel(
          licenseId: firebaseUser.uid,
        );
        await _userRepository.createUser(user);
      }

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Apple 로그인
  Future<UserModel?> signInWithApple(AuthCredential credential) async {
    try {
      final userCredential = await _auth.signInWithCredential(credential);
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) return null;

      // Firestore에서 사용자 조회 또는 생성
      UserModel? user = await _userRepository.getUser(firebaseUser.uid);
      if (user == null) {
        user = UserModel(
          licenseId: firebaseUser.uid,
          displayName: firebaseUser.displayName,
          email: firebaseUser.email,
        );
        await _userRepository.createUser(user);
      }

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// 이메일/비밀번호 로그인
  Future<UserModel?> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) return null;

      return await _userRepository.getUser(firebaseUser.uid);
    } catch (e) {
      rethrow;
    }
  }

  /// 이메일/비밀번호 회원가입
  Future<UserModel?> signUpWithEmail(
    String email,
    String password,
    String displayName,
  ) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final firebaseUser = userCredential.user;

      if (firebaseUser == null) return null;

      // Display name 업데이트
      await firebaseUser.updateDisplayName(displayName);

      // Firestore에 사용자 생성
      final user = UserModel(
        licenseId: firebaseUser.uid,
        displayName: displayName,
        email: email,
      );
      await _userRepository.createUser(user);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// 로그아웃
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
