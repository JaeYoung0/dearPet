import 'package:get/get.dart';
import '../controllers/feed_controller.dart';

/// 피드 모듈 바인딩
class FeedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeedController>(() => FeedController());
  }
}
