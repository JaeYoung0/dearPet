import 'package:get/get.dart';
import '../controllers/healing_controller.dart';

class HealingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HealingController>(() => HealingController());
  }
}
