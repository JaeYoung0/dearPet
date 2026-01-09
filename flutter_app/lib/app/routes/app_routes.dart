/// DearPet 앱 라우트 상수 정의
abstract class Routes {
  Routes._();

  // 인증 관련
  static const WELCOME = '/welcome';
  static const LOGIN = '/login';
  static const SIGN_UP = '/sign-up';
  static const ADDITIONAL_INFO = '/additional-info';

  // 메인 앱
  static const MAIN = '/main';

  // 피드 관련
  static const FEED = '/feed';
  static const POST_DETAIL = '/post-detail';
  static const MY_FEED = '/my-feed';

  // 기타 화면
  static const UNIVERSE = '/universe';
  static const MY_PET = '/my-pet';
  static const HEALING_GUIDE = '/healing-guide';
  static const MY_INFO = '/my-info';

  // 설정 관련
  static const SETTINGS = '/settings';
  static const NOTICE = '/notice';
  static const DONATION = '/donation';
  static const PRIVACY = '/privacy';
}
