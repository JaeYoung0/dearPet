import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/user_repository.dart';
import '../../app/routes/app_routes.dart';

/// 전역 인증 컨트롤러
/// 앱 전체에서 사용자 인증 상태를 관리
class AuthGlobalController extends GetxController {
  final AuthRepository _authRepository = Get.find<AuthRepository>();
  final UserRepository _userRepository = Get.find<UserRepository>();

  // ===== 반응형 상태 =====
  final Rxn<UserModel> user = Rxn<UserModel>();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  // ===== Getters =====
  UserModel? get currentUser => user.value;
  bool get isLoggedIn => user.value != null;
  bool get hasAdditionalInfo => user.value?.hasAdditionalInfo ?? false;

  @override
  void onInit() {
    super.onInit();
    _initAuthListener();
  }

  /// Firebase Auth 상태 리스너 초기화
  void _initAuthListener() {
    _authRepository.authStateChanges.listen((firebaseUser) async {
      if (firebaseUser != null) {
        // 로그인된 경우 Firestore에서 사용자 정보 조회
        final userData = await _userRepository.getUser(firebaseUser.uid);
        user.value = userData;
      } else {
        // 로그아웃된 경우
        user.value = null;
      }
    });
  }

  /// Google 로그인
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authRepository.signInWithGoogle();
      if (result != null) {
        user.value = result;
        _navigateAfterLogin();
      }
    } catch (e) {
      errorMessage.value = '구글 로그인에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// Kakao 로그인
  Future<void> signInWithKakao(String kakaoId) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authRepository.signInWithKakao(kakaoId);
      if (result != null) {
        user.value = result;
        _navigateAfterLogin();
      }
    } catch (e) {
      errorMessage.value = '카카오 로그인에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// Apple 로그인
  Future<void> signInWithApple(AuthCredential credential) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authRepository.signInWithApple(credential);
      if (result != null) {
        user.value = result;
        _navigateAfterLogin();
      }
    } catch (e) {
      errorMessage.value = '애플 로그인에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 이메일 로그인
  Future<void> signInWithEmail(String email, String password) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _authRepository.signInWithEmail(email, password);
      if (result != null) {
        user.value = result;
        _navigateAfterLogin();
      }
    } catch (e) {
      errorMessage.value = '이메일 로그인에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 로그아웃
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await _authRepository.signOut();
      user.value = null;
      Get.offAllNamed(Routes.WELCOME);
    } catch (e) {
      errorMessage.value = '로그아웃에 실패했습니다: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  /// 사용자 정보 갱신
  Future<void> refreshUser() async {
    if (currentUser == null) return;

    try {
      final userData = await _userRepository.getUser(currentUser!.licenseId);
      user.value = userData;
    } catch (e) {
      // Silent fail
    }
  }

  /// 사용자 정보 업데이트
  void updateUser(UserModel updatedUser) {
    user.value = updatedUser;
  }

  /// 로그인 후 네비게이션
  void _navigateAfterLogin() {
    if (hasAdditionalInfo) {
      Get.offAllNamed(Routes.MAIN);
    } else {
      Get.offAllNamed(Routes.ADDITIONAL_INFO);
    }
  }

  /// 에러 메시지 클리어
  void clearError() {
    errorMessage.value = '';
  }
}
