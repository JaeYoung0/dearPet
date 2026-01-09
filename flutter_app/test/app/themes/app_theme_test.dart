import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/app/themes/app_theme.dart';
import 'package:dear_pet/core/constants/palette.dart';

void main() {
  group('AppTheme', () {
    group('Light Theme', () {
      test('ThemeData를 반환해야 한다', () {
        expect(AppTheme.light, isA<ThemeData>());
      });

      test('brightness가 light이어야 한다', () {
        expect(AppTheme.light.brightness, Brightness.light);
      });

      test('primaryColor가 Palette.primary여야 한다', () {
        expect(AppTheme.light.primaryColor, Palette.primary);
      });

      test('scaffoldBackgroundColor가 설정되어야 한다', () {
        expect(AppTheme.light.scaffoldBackgroundColor, Palette.background);
      });

      test('useMaterial3이 true여야 한다', () {
        expect(AppTheme.light.useMaterial3, isTrue);
      });

      test('colorScheme이 설정되어야 한다', () {
        expect(AppTheme.light.colorScheme, isNotNull);
        expect(AppTheme.light.colorScheme.primary, Palette.primary);
      });

      test('appBarTheme이 설정되어야 한다', () {
        expect(AppTheme.light.appBarTheme, isNotNull);
        expect(AppTheme.light.appBarTheme.backgroundColor, Colors.white);
        expect(AppTheme.light.appBarTheme.elevation, 0);
        expect(AppTheme.light.appBarTheme.centerTitle, isTrue);
      });

      test('bottomNavigationBarTheme이 설정되어야 한다', () {
        expect(AppTheme.light.bottomNavigationBarTheme, isNotNull);
        expect(AppTheme.light.bottomNavigationBarTheme.backgroundColor,
            Colors.white);
        expect(AppTheme.light.bottomNavigationBarTheme.selectedItemColor,
            Palette.primary);
      });

      test('elevatedButtonTheme이 설정되어야 한다', () {
        expect(AppTheme.light.elevatedButtonTheme, isNotNull);
        expect(AppTheme.light.elevatedButtonTheme.style, isNotNull);
      });

      test('cardTheme이 설정되어야 한다', () {
        expect(AppTheme.light.cardTheme, isNotNull);
        expect(AppTheme.light.cardTheme.color, Colors.white);
        expect(AppTheme.light.cardTheme.elevation, 2);
      });
    });

    group('Dark Theme', () {
      test('ThemeData를 반환해야 한다', () {
        expect(AppTheme.dark, isA<ThemeData>());
      });

      test('brightness가 dark이어야 한다', () {
        expect(AppTheme.dark.brightness, Brightness.dark);
      });

      test('primaryColor가 Palette.primary여야 한다', () {
        expect(AppTheme.dark.primaryColor, Palette.primary);
      });

      test('scaffoldBackgroundColor가 설정되어야 한다', () {
        expect(AppTheme.dark.scaffoldBackgroundColor, Palette.backgroundDark);
      });

      test('useMaterial3이 true여야 한다', () {
        expect(AppTheme.dark.useMaterial3, isTrue);
      });

      test('colorScheme이 dark로 설정되어야 한다', () {
        expect(AppTheme.dark.colorScheme, isNotNull);
        expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
      });

      test('appBarTheme이 설정되어야 한다', () {
        expect(AppTheme.dark.appBarTheme, isNotNull);
        expect(
            AppTheme.dark.appBarTheme.backgroundColor, Palette.backgroundDark);
        expect(AppTheme.dark.appBarTheme.foregroundColor, Colors.white);
      });

      test('bottomNavigationBarTheme이 설정되어야 한다', () {
        expect(AppTheme.dark.bottomNavigationBarTheme, isNotNull);
        expect(AppTheme.dark.bottomNavigationBarTheme.selectedItemColor,
            Palette.starYellow);
      });

      test('cardTheme이 설정되어야 한다', () {
        expect(AppTheme.dark.cardTheme, isNotNull);
        expect(AppTheme.dark.cardTheme.color, Palette.surfaceDark);
        expect(AppTheme.dark.cardTheme.elevation, 4);
      });
    });

    group('Theme Comparison', () {
      test('light와 dark 테마가 다르게 설정되어야 한다', () {
        expect(AppTheme.light.brightness, isNot(AppTheme.dark.brightness));
        expect(AppTheme.light.scaffoldBackgroundColor,
            isNot(AppTheme.dark.scaffoldBackgroundColor));
      });
    });
  });
}
