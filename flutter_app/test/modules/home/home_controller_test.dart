import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/modules/home/controllers/home_controller.dart';

void main() {
  group('HomeController', () {
    late HomeController controller;

    setUp(() {
      Get.testMode = true;
      controller = HomeController();
      Get.put(controller);
    });

    tearDown(() {
      Get.reset();
    });

    group('초기화', () {
      test('HomeController가 생성되어야 한다', () {
        expect(controller, isNotNull);
      });
    });
  });
}
