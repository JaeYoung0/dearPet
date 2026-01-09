import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

/// 인증 모듈 바인딩
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
