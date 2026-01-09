import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:dear_pet/widgets/modals/basic_modal.dart';

void main() {
  group('BasicModal', () {
    setUp(() {
      Get.testMode = true;
    });

    tearDown(() {
      Get.reset();
    });

    testWidgets('제목과 내용이 표시되어야 한다', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '테스트 제목',
              content: '테스트 내용',
            ),
          ),
        ),
      );

      expect(find.text('테스트 제목'), findsOneWidget);
      expect(find.text('테스트 내용'), findsOneWidget);
    });

    testWidgets('확인 버튼이 표시되어야 한다', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
              onConfirm: () {},
            ),
          ),
        ),
      );

      expect(find.text('확인'), findsOneWidget);
    });

    testWidgets('취소 버튼이 있을 때만 표시되어야 한다', (tester) async {
      // onCancel이 null일 때
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
            ),
          ),
        ),
      );

      expect(find.text('취소'), findsNothing);

      // onCancel이 있을 때
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
              onCancel: () {},
            ),
          ),
        ),
      );

      expect(find.text('취소'), findsOneWidget);
    });

    testWidgets('커스텀 버튼 텍스트가 적용되어야 한다', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
              confirmText: '예',
              cancelText: '아니오',
              onCancel: () {},
            ),
          ),
        ),
      );

      expect(find.text('예'), findsOneWidget);
      expect(find.text('아니오'), findsOneWidget);
    });

    testWidgets('확인 버튼 클릭 시 onConfirm이 호출되어야 한다', (tester) async {
      bool confirmCalled = false;

      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
              onConfirm: () {
                confirmCalled = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('확인'));
      await tester.pumpAndSettle();

      expect(confirmCalled, isTrue);
    });

    testWidgets('취소 버튼 클릭 시 onCancel이 호출되어야 한다', (tester) async {
      bool cancelCalled = false;

      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(
            body: BasicModal(
              title: '제목',
              content: '내용',
              onCancel: () {
                cancelCalled = true;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('취소'));
      await tester.pumpAndSettle();

      expect(cancelCalled, isTrue);
    });
  });
}
