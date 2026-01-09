import 'package:get/get.dart';

import 'app_routes.dart';
import '../../modules/auth/bindings/auth_binding.dart';
import '../../modules/auth/views/welcome_view.dart';
import '../../modules/auth/views/login_view.dart';
import '../../modules/auth/views/sign_up_view.dart';
import '../../modules/user/bindings/user_binding.dart';
import '../../modules/user/views/additional_info_view.dart';
import '../../modules/user/views/my_info_view.dart';
import '../../modules/main/bindings/main_binding.dart';
import '../../modules/main/views/main_view.dart';
import '../../modules/feed/bindings/feed_binding.dart';
import '../../modules/feed/views/feed_view.dart';
import '../../modules/feed/views/post_card_view.dart';
import '../../modules/feed/views/my_feed_view.dart';
import '../../modules/home/bindings/home_binding.dart';
import '../../modules/home/views/universe_view.dart';
import '../../modules/healing/bindings/healing_binding.dart';
import '../../modules/healing/views/healing_guide_view.dart';
import '../../modules/settings/bindings/settings_binding.dart';
import '../../modules/settings/views/settings_view.dart';
import '../../modules/settings/views/notice_view.dart';
import '../../modules/settings/views/donation_view.dart';
import '../../modules/settings/views/privacy_view.dart';

/// DearPet 앱 페이지 라우트 설정
class AppPages {
  AppPages._();

  /// 초기 라우트
  static const INITIAL = Routes.WELCOME;

  /// 전체 라우트 목록
  static final routes = [
    // ===== 인증 관련 =====
    GetPage(
      name: Routes.WELCOME,
      page: () => const WelcomeView(),
      binding: AuthBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.SIGN_UP,
      page: () => const SignUpView(),
      binding: AuthBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.ADDITIONAL_INFO,
      page: () => const AdditionalInfoView(),
      binding: UserBinding(),
      transition: Transition.rightToLeft,
    ),

    // ===== 메인 앱 (하단 탭) =====
    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
      transition: Transition.fadeIn,
    ),

    // ===== 피드 관련 =====
    GetPage(
      name: Routes.FEED,
      page: () => const FeedView(),
      binding: FeedBinding(),
    ),
    GetPage(
      name: Routes.POST_DETAIL,
      page: () => const PostCardView(),
      binding: FeedBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.MY_FEED,
      page: () => const MyFeedView(),
      binding: FeedBinding(),
      transition: Transition.rightToLeft,
    ),

    // ===== 홈(우주) =====
    GetPage(
      name: Routes.UNIVERSE,
      page: () => const UniverseView(),
      binding: HomeBinding(),
    ),

    // ===== 치유 가이드 =====
    GetPage(
      name: Routes.HEALING_GUIDE,
      page: () => const HealingGuideView(),
      binding: HealingBinding(),
      transition: Transition.rightToLeft,
    ),

    // ===== 사용자 정보 =====
    GetPage(
      name: Routes.MY_INFO,
      page: () => const MyInfoView(),
      binding: UserBinding(),
      transition: Transition.rightToLeft,
    ),

    // ===== 설정 관련 =====
    GetPage(
      name: Routes.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: Routes.NOTICE,
      page: () => const NoticeView(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.DONATION,
      page: () => const DonationView(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: Routes.PRIVACY,
      page: () => const PrivacyView(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}
