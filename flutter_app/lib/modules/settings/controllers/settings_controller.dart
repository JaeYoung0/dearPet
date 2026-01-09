import 'package:get/get.dart';
import '../../../global/controllers/auth_global_controller.dart';

class SettingsController extends GetxController {
  final AuthGlobalController _authGlobal = Get.find<AuthGlobalController>();

  Future<void> signOut() async {
    await _authGlobal.signOut();
  }
}
