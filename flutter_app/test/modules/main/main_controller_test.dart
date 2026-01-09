import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/modules/main/controllers/main_controller.dart';

void main() {
  group('MainController', () {
    late MainController controller;

    setUp(() {
      Get.testMode = true;
      controller = MainController();
      Get.put(controller);
    });

    tearDown(() {
      Get.reset();
    });

    group('초기화', () {
      test('currentIndex 초기값이 0이어야 한다', () {
        expect(controller.currentIndex.value, 0);
      });
    });

    group('changePage', () {
      test('페이지를 변경할 수 있어야 한다', () {
        expect(controller.currentIndex.value, 0);

        controller.changePage(1);
        expect(controller.currentIndex.value, 1);

        controller.changePage(2);
        expect(controller.currentIndex.value, 2);

        controller.changePage(0);
        expect(controller.currentIndex.value, 0);
      });

      test('음수 인덱스도 설정할 수 있어야 한다', () {
        controller.changePage(-1);
        expect(controller.currentIndex.value, -1);
      });

      test('큰 인덱스도 설정할 수 있어야 한다', () {
        controller.changePage(100);
        expect(controller.currentIndex.value, 100);
      });
    });

    group('반응형 상태', () {
      test('currentIndex 변경 시 반응형으로 업데이트되어야 한다', () {
        final values = <int>[];

        ever(controller.currentIndex, (value) => values.add(value));

        controller.changePage(1);
        controller.changePage(2);
        controller.changePage(0);

        expect(values, [1, 2, 0]);
      });
    });
  });
}
