import 'package:flutter_test/flutter_test.dart';

import 'package:dear_pet/app/routes/app_routes.dart';

void main() {
  group('Routes', () {
    group('인증 관련 라우트', () {
      test('WELCOME 라우트가 정의되어야 한다', () {
        expect(Routes.WELCOME, '/welcome');
      });

      test('LOGIN 라우트가 정의되어야 한다', () {
        expect(Routes.LOGIN, '/login');
      });

      test('SIGN_UP 라우트가 정의되어야 한다', () {
        expect(Routes.SIGN_UP, '/sign-up');
      });

      test('ADDITIONAL_INFO 라우트가 정의되어야 한다', () {
        expect(Routes.ADDITIONAL_INFO, '/additional-info');
      });
    });

    group('메인 앱 라우트', () {
      test('MAIN 라우트가 정의되어야 한다', () {
        expect(Routes.MAIN, '/main');
      });
    });

    group('피드 관련 라우트', () {
      test('FEED 라우트가 정의되어야 한다', () {
        expect(Routes.FEED, '/feed');
      });

      test('POST_DETAIL 라우트가 정의되어야 한다', () {
        expect(Routes.POST_DETAIL, '/post-detail');
      });

      test('MY_FEED 라우트가 정의되어야 한다', () {
        expect(Routes.MY_FEED, '/my-feed');
      });
    });

    group('기타 화면 라우트', () {
      test('UNIVERSE 라우트가 정의되어야 한다', () {
        expect(Routes.UNIVERSE, '/universe');
      });

      test('MY_PET 라우트가 정의되어야 한다', () {
        expect(Routes.MY_PET, '/my-pet');
      });

      test('HEALING_GUIDE 라우트가 정의되어야 한다', () {
        expect(Routes.HEALING_GUIDE, '/healing-guide');
      });

      test('MY_INFO 라우트가 정의되어야 한다', () {
        expect(Routes.MY_INFO, '/my-info');
      });
    });

    group('설정 관련 라우트', () {
      test('SETTINGS 라우트가 정의되어야 한다', () {
        expect(Routes.SETTINGS, '/settings');
      });

      test('NOTICE 라우트가 정의되어야 한다', () {
        expect(Routes.NOTICE, '/notice');
      });

      test('DONATION 라우트가 정의되어야 한다', () {
        expect(Routes.DONATION, '/donation');
      });

      test('PRIVACY 라우트가 정의되어야 한다', () {
        expect(Routes.PRIVACY, '/privacy');
      });
    });

    group('라우트 유일성', () {
      test('모든 라우트가 유일한 값을 가져야 한다', () {
        final routes = [
          Routes.WELCOME,
          Routes.LOGIN,
          Routes.SIGN_UP,
          Routes.ADDITIONAL_INFO,
          Routes.MAIN,
          Routes.FEED,
          Routes.POST_DETAIL,
          Routes.MY_FEED,
          Routes.UNIVERSE,
          Routes.MY_PET,
          Routes.HEALING_GUIDE,
          Routes.MY_INFO,
          Routes.SETTINGS,
          Routes.NOTICE,
          Routes.DONATION,
          Routes.PRIVACY,
        ];

        final uniqueRoutes = routes.toSet();
        expect(routes.length, uniqueRoutes.length);
      });

      test('모든 라우트가 /로 시작해야 한다', () {
        final routes = [
          Routes.WELCOME,
          Routes.LOGIN,
          Routes.SIGN_UP,
          Routes.ADDITIONAL_INFO,
          Routes.MAIN,
          Routes.FEED,
          Routes.POST_DETAIL,
          Routes.MY_FEED,
          Routes.UNIVERSE,
          Routes.MY_PET,
          Routes.HEALING_GUIDE,
          Routes.MY_INFO,
          Routes.SETTINGS,
          Routes.NOTICE,
          Routes.DONATION,
          Routes.PRIVACY,
        ];

        for (final route in routes) {
          expect(route.startsWith('/'), isTrue,
              reason: '$route should start with /');
        }
      });
    });
  });
}
