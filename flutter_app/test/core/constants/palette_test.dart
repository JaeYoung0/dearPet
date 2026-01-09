import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/core/constants/palette.dart';

void main() {
  group('Palette', () {
    group('Primary Colors', () {
      test('primary 색상이 정의되어야 한다', () {
        expect(Palette.primary, isA<Color>());
        expect(Palette.primary, const Color(0xFF6B4EFF));
      });

      test('primaryLight 색상이 정의되어야 한다', () {
        expect(Palette.primaryLight, isA<Color>());
      });

      test('primaryDark 색상이 정의되어야 한다', () {
        expect(Palette.primaryDark, isA<Color>());
      });
    });

    group('Background Colors', () {
      test('background 색상이 정의되어야 한다', () {
        expect(Palette.background, isA<Color>());
      });

      test('backgroundDark 색상이 정의되어야 한다', () {
        expect(Palette.backgroundDark, isA<Color>());
      });

      test('surface 색상이 정의되어야 한다', () {
        expect(Palette.surface, isA<Color>());
        expect(Palette.surface, Colors.white);
      });
    });

    group('Text Colors', () {
      test('textPrimary 색상이 정의되어야 한다', () {
        expect(Palette.textPrimary, isA<Color>());
      });

      test('textSecondary 색상이 정의되어야 한다', () {
        expect(Palette.textSecondary, isA<Color>());
      });

      test('textHint 색상이 정의되어야 한다', () {
        expect(Palette.textHint, isA<Color>());
      });

      test('textOnPrimary 색상이 정의되어야 한다', () {
        expect(Palette.textOnPrimary, Colors.white);
      });
    });

    group('Status Colors', () {
      test('success 색상이 정의되어야 한다', () {
        expect(Palette.success, isA<Color>());
      });

      test('error 색상이 정의되어야 한다', () {
        expect(Palette.error, isA<Color>());
      });

      test('warning 색상이 정의되어야 한다', () {
        expect(Palette.warning, isA<Color>());
      });

      test('info 색상이 정의되어야 한다', () {
        expect(Palette.info, isA<Color>());
      });
    });

    group('Universe Theme Colors', () {
      test('spaceBlack 색상이 정의되어야 한다', () {
        expect(Palette.spaceBlack, isA<Color>());
      });

      test('starYellow 색상이 정의되어야 한다', () {
        expect(Palette.starYellow, isA<Color>());
      });

      test('moonWhite 색상이 정의되어야 한다', () {
        expect(Palette.moonWhite, isA<Color>());
      });

      test('nebulaPurple 색상이 정의되어야 한다', () {
        expect(Palette.nebulaPurple, isA<Color>());
      });
    });

    group('Gradients', () {
      test('primaryGradient가 정의되어야 한다', () {
        expect(Palette.primaryGradient, isA<LinearGradient>());
        expect(Palette.primaryGradient.colors.length, 2);
      });

      test('universeGradient가 정의되어야 한다', () {
        expect(Palette.universeGradient, isA<LinearGradient>());
        expect(Palette.universeGradient.colors.length, 3);
      });
    });
  });
}
