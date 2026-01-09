import 'package:get/get.dart';

import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/repositories/post_repository.dart';
import '../../global/controllers/auth_global_controller.dart';

/// 앱 시작 시 초기 의존성 바인딩
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // ===== Repositories (영구 등록) =====
    Get.lazyPut<AuthRepository>(
      () => AuthRepository(),
      fenix: true,
    );
    Get.lazyPut<UserRepository>(
      () => UserRepository(),
      fenix: true,
    );
    Get.lazyPut<PostRepository>(
      () => PostRepository(),
      fenix: true,
    );

    // ===== Global Controllers =====
    // AuthGlobalController는 main.dart에서 permanent로 등록
  }
}
