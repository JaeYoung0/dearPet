import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/widgets/loading/loading_widget.dart';

void main() {
  group('LoadingWidget', () {
    testWidgets('CircularProgressIndicator가 표시되어야 한다', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('메시지가 없을 때 텍스트가 표시되지 않아야 한다', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      expect(find.byType(Text), findsNothing);
    });

    testWidgets('메시지가 있을 때 텍스트가 표시되어야 한다', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(message: '로딩 중...'),
          ),
        ),
      );

      expect(find.text('로딩 중...'), findsOneWidget);
    });

    testWidgets('위젯이 중앙에 배치되어야 한다', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: LoadingWidget(),
          ),
        ),
      );

      expect(find.byType(Center), findsOneWidget);
    });
  });
}
