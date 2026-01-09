import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/core/constants/app_styles.dart';

void main() {
  group('AppStyles', () {
    group('Border Radius', () {
      test('radiusSmall이 정의되어야 한다', () {
        expect(AppStyles.radiusSmall, 8.0);
      });

      test('radiusMedium이 정의되어야 한다', () {
        expect(AppStyles.radiusMedium, 12.0);
      });

      test('radiusLarge가 정의되어야 한다', () {
        expect(AppStyles.radiusLarge, 16.0);
      });

      test('radiusXLarge가 정의되어야 한다', () {
        expect(AppStyles.radiusXLarge, 24.0);
      });
    });

    group('Spacing', () {
      test('spacingXS가 정의되어야 한다', () {
        expect(AppStyles.spacingXS, 4.0);
      });

      test('spacingS가 정의되어야 한다', () {
        expect(AppStyles.spacingS, 8.0);
      });

      test('spacingM이 정의되어야 한다', () {
        expect(AppStyles.spacingM, 16.0);
      });

      test('spacingL이 정의되어야 한다', () {
        expect(AppStyles.spacingL, 24.0);
      });

      test('spacingXL이 정의되어야 한다', () {
        expect(AppStyles.spacingXL, 32.0);
      });
    });

    group('Shadows', () {
      test('shadowSmall이 BoxShadow 리스트를 반환해야 한다', () {
        expect(AppStyles.shadowSmall, isA<List<BoxShadow>>());
        expect(AppStyles.shadowSmall.length, 1);
      });

      test('shadowMedium이 BoxShadow 리스트를 반환해야 한다', () {
        expect(AppStyles.shadowMedium, isA<List<BoxShadow>>());
        expect(AppStyles.shadowMedium.length, 1);
      });

      test('shadowLarge가 BoxShadow 리스트를 반환해야 한다', () {
        expect(AppStyles.shadowLarge, isA<List<BoxShadow>>());
        expect(AppStyles.shadowLarge.length, 1);
      });
    });

    group('Text Styles', () {
      test('heading1이 정의되어야 한다', () {
        expect(AppStyles.heading1, isA<TextStyle>());
        expect(AppStyles.heading1.fontSize, 28);
        expect(AppStyles.heading1.fontWeight, FontWeight.bold);
      });

      test('heading2가 정의되어야 한다', () {
        expect(AppStyles.heading2, isA<TextStyle>());
        expect(AppStyles.heading2.fontSize, 24);
      });

      test('heading3이 정의되어야 한다', () {
        expect(AppStyles.heading3, isA<TextStyle>());
        expect(AppStyles.heading3.fontSize, 20);
      });

      test('bodyLarge가 정의되어야 한다', () {
        expect(AppStyles.bodyLarge, isA<TextStyle>());
        expect(AppStyles.bodyLarge.fontSize, 16);
      });

      test('bodyMedium이 정의되어야 한다', () {
        expect(AppStyles.bodyMedium, isA<TextStyle>());
        expect(AppStyles.bodyMedium.fontSize, 14);
      });

      test('bodySmall이 정의되어야 한다', () {
        expect(AppStyles.bodySmall, isA<TextStyle>());
        expect(AppStyles.bodySmall.fontSize, 12);
      });

      test('caption이 정의되어야 한다', () {
        expect(AppStyles.caption, isA<TextStyle>());
        expect(AppStyles.caption.fontSize, 10);
      });
    });

    group('Button Styles', () {
      test('primaryButton이 정의되어야 한다', () {
        expect(AppStyles.primaryButton, isA<ButtonStyle>());
      });

      test('outlinedButton이 정의되어야 한다', () {
        expect(AppStyles.outlinedButton, isA<ButtonStyle>());
      });
    });

    group('Input Decoration', () {
      test('inputDecoration이 InputDecoration을 반환해야 한다', () {
        final decoration = AppStyles.inputDecoration();
        expect(decoration, isA<InputDecoration>());
      });

      test('inputDecoration에 hintText를 설정할 수 있어야 한다', () {
        final decoration = AppStyles.inputDecoration(hintText: '힌트');
        expect(decoration.hintText, '힌트');
      });

      test('inputDecoration에 labelText를 설정할 수 있어야 한다', () {
        final decoration = AppStyles.inputDecoration(labelText: '라벨');
        expect(decoration.labelText, '라벨');
      });

      test('inputDecoration에 prefixIcon을 설정할 수 있어야 한다', () {
        const icon = Icon(Icons.email);
        final decoration = AppStyles.inputDecoration(prefixIcon: icon);
        expect(decoration.prefixIcon, icon);
      });

      test('inputDecoration에 suffixIcon을 설정할 수 있어야 한다', () {
        const icon = Icon(Icons.visibility);
        final decoration = AppStyles.inputDecoration(suffixIcon: icon);
        expect(decoration.suffixIcon, icon);
      });

      test('inputDecoration이 filled 스타일이어야 한다', () {
        final decoration = AppStyles.inputDecoration();
        expect(decoration.filled, isTrue);
        expect(decoration.fillColor, Colors.white);
      });
    });
  });
}
