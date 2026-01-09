import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';

import 'app/routes/app_pages.dart';
import 'app/themes/app_theme.dart';
import 'app/bindings/initial_binding.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/post_repository.dart';
import 'global/controllers/auth_global_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase 초기화 (Firebase 설정 후 주석 해제)
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // GetStorage 초기화
  await GetStorage.init();

  // Repository 등록 (영구)
  Get.put<AuthRepository>(AuthRepository(), permanent: true);
  Get.put<UserRepository>(UserRepository(), permanent: true);
  Get.put<PostRepository>(PostRepository(), permanent: true);

  // 전역 컨트롤러 등록 (영구)
  Get.put<AuthGlobalController>(AuthGlobalController(), permanent: true);

  runApp(const DearPetApp());
}

/// DearPet 앱 루트 위젯
class DearPetApp extends StatelessWidget {
  const DearPetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DearPet',
      debugShowCheckedModeBanner: false,

      // 테마
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,

      // 라우팅
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: InitialBinding(),

      // 기본 트랜지션
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),

      // 로케일 (한국어)
      locale: const Locale('ko', 'KR'),
      fallbackLocale: const Locale('en', 'US'),
    );
  }
}
