# DearPet Flutter 마이그레이션 계획서

## 1. 프로젝트 개요

### 현재 상태 (React Native)
| 항목 | 내용 |
|-----|------|
| **프로젝트 명** | DearPet (반려동물 추도 SNS) |
| **플랫폼** | iOS, Android |
| **기술 스택** | React Native 0.67.2 (TypeScript) |
| **상태관리** | Recoil + React Query |
| **백엔드** | Firebase (Auth, Firestore, Storage, Cloud Functions) |
| **인증** | Google, Kakao, Apple, Email |
| **화면 수** | 18개 |

### 마이그레이션 목표 (Flutter)
| 항목 | 내용 |
|-----|------|
| **Flutter 버전** | 3.x (최신 stable) |
| **언어** | Dart |
| **상태관리** | GetX (상태관리 + 라우팅 + 의존성 주입 올인원) |
| **백엔드** | Firebase (기존 유지) |
| **아키텍처** | GetX Pattern (Controller + Binding + View) |

---

## 2. 기술 스택 매핑

### 2.1 핵심 라이브러리 매핑

| React Native | Flutter | 비고 |
|-------------|---------|------|
| `react-navigation` | `get` (GetX) | GetX 내장 라우팅 |
| `recoil` | `get` (GetX) | GetxController + Obx 반응형 상태관리 |
| `react-query` | `get` (GetX) | GetxController에서 비동기 상태 관리 |
| `@react-native-firebase/*` | `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage` | 동일 Firebase |
| `react-hook-form` + `yup` | `flutter_form_builder` + `form_builder_validators` | 폼 관리 |
| `react-native-reanimated` | Flutter 기본 애니메이션 | 내장 지원 |
| `react-native-vector-icons` | `flutter_vector_icons` 또는 `icons_launcher` | 아이콘 |
| `react-native-fast-image` | `cached_network_image` | 이미지 캐싱 |
| `react-native-snap-carousel` | `carousel_slider` | 캐러셀 |
| `react-native-video` | `video_player` 또는 `chewie` | 비디오 |
| `axios` | `dio` 또는 `http` | HTTP 클라이언트 |
| `dayjs` | `intl` (Dart 기본) | 날짜 처리 |
| `async-storage` | `shared_preferences` 또는 `hive` | 로컬 저장소 |

### 2.2 소셜 로그인 매핑

| React Native | Flutter |
|-------------|---------|
| `@react-native-google-signin/google-signin` | `google_sign_in` |
| `@react-native-seoul/kakao-login` | `kakao_flutter_sdk` |
| `@invertase/react-native-apple-authentication` | `sign_in_with_apple` |

### 2.3 Flutter 의존성 (pubspec.yaml 예시)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # GetX (상태관리 + 라우팅 + 의존성 주입)
  get: ^4.6.6

  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.6.0

  # 소셜 로그인
  google_sign_in: ^6.2.1
  kakao_flutter_sdk: ^1.8.0
  sign_in_with_apple: ^5.0.0

  # UI
  cached_network_image: ^3.3.1
  carousel_slider: ^4.2.1
  flutter_svg: ^2.0.9
  video_player: ^2.8.2

  # 폼
  flutter_form_builder: ^9.2.0
  form_builder_validators: ^9.1.0

  # 유틸리티
  dio: ^5.4.0
  get_storage: ^2.1.1          # GetX 로컬 스토리지
  uuid: ^4.3.1
  intl: ^0.18.1
  image_picker: ^1.0.7

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
```

---

## 3. 폴더 구조 설계

### Flutter 프로젝트 구조 (GetX Pattern)

```
lib/
├── main.dart                    # 진입점
│
├── app/                         # 앱 설정
│   ├── routes/
│   │   ├── app_pages.dart       # GetX 라우트 정의
│   │   └── app_routes.dart      # 라우트 이름 상수
│   ├── bindings/
│   │   └── initial_binding.dart # 초기 의존성 바인딩
│   └── themes/
│       └── app_theme.dart       # 테마 설정
│
├── core/                        # 공통 코어
│   ├── constants/
│   │   ├── palette.dart         # 색상 정의
│   │   └── app_styles.dart      # 기본 스타일
│   ├── utils/
│   │   ├── adjust_size.dart     # 반응형 크기
│   │   └── extensions.dart      # Dart 확장
│   └── services/
│       ├── firebase_service.dart    # Firebase 초기화
│       └── storage_service.dart     # GetStorage 서비스
│
├── data/                        # 데이터 레이어
│   ├── models/
│   │   ├── user_model.dart
│   │   └── post_model.dart
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── user_repository.dart
│   │   └── post_repository.dart
│   └── providers/               # API/Firebase 데이터 소스
│       ├── firebase_auth_provider.dart
│       ├── firestore_provider.dart
│       └── storage_provider.dart
│
├── modules/                     # 기능별 모듈 (GetX Pattern)
│   ├── auth/                    # 인증 모듈
│   │   ├── bindings/
│   │   │   └── auth_binding.dart
│   │   ├── controllers/
│   │   │   └── auth_controller.dart
│   │   └── views/
│   │       ├── login_view.dart
│   │       ├── sign_up_view.dart
│   │       └── welcome_view.dart
│   │
│   ├── home/                    # 홈(우주) 모듈
│   │   ├── bindings/
│   │   │   └── home_binding.dart
│   │   ├── controllers/
│   │   │   └── home_controller.dart
│   │   └── views/
│   │       └── universe_view.dart
│   │
│   ├── feed/                    # 피드 모듈
│   │   ├── bindings/
│   │   │   └── feed_binding.dart
│   │   ├── controllers/
│   │   │   ├── feed_controller.dart
│   │   │   └── post_controller.dart
│   │   └── views/
│   │       ├── feed_view.dart
│   │       ├── post_card_view.dart
│   │       └── my_feed_view.dart
│   │
│   ├── user/                    # 사용자 모듈
│   │   ├── bindings/
│   │   │   └── user_binding.dart
│   │   ├── controllers/
│   │   │   └── user_controller.dart
│   │   └── views/
│   │       ├── additional_info_view.dart
│   │       └── my_info_view.dart
│   │
│   ├── healing/                 # 치유 가이드 모듈
│   │   ├── bindings/
│   │   │   └── healing_binding.dart
│   │   ├── controllers/
│   │   │   └── healing_controller.dart
│   │   └── views/
│   │       └── healing_guide_view.dart
│   │
│   ├── settings/                # 설정 모듈
│   │   ├── bindings/
│   │   │   └── settings_binding.dart
│   │   ├── controllers/
│   │   │   └── settings_controller.dart
│   │   └── views/
│   │       ├── settings_view.dart
│   │       ├── notice_view.dart
│   │       ├── donation_view.dart
│   │       └── privacy_view.dart
│   │
│   └── main/                    # 메인 탭바 모듈
│       ├── bindings/
│       │   └── main_binding.dart
│       ├── controllers/
│       │   └── main_controller.dart
│       └── views/
│           └── main_view.dart   # BottomNavigationBar
│
├── global/                      # 전역 컨트롤러
│   └── controllers/
│       ├── auth_global_controller.dart  # 전역 인증 상태
│       └── modal_controller.dart        # 모달 관리
│
├── widgets/                     # 공유 위젯
│   ├── modals/
│   │   ├── root_modal.dart
│   │   └── basic_modal.dart
│   ├── avatar/
│   │   └── avatar_widget.dart
│   ├── header/
│   │   └── custom_header.dart
│   ├── layout/
│   │   └── screen_layout.dart
│   ├── form/
│   │   └── custom_input.dart
│   └── loading/
│       └── loading_widget.dart
│
└── firebase_options.dart        # FlutterFire 설정
```

---

## 4. 화면별 마이그레이션 계획

### 4.1 화면 목록 및 우선순위

| 우선순위 | 화면 | RN 파일 | Flutter 파일 | 복잡도 |
|---------|------|--------|-------------|-------|
| 1 | 로그인 | `screens/Login/` | `features/auth/presentation/screens/login_screen.dart` | 높음 |
| 2 | 회원가입 | `screens/SignUp/` | `features/auth/presentation/screens/sign_up_screen.dart` | 중간 |
| 3 | 웰컴 | `screens/Welcome/` | `features/auth/presentation/screens/welcome_screen.dart` | 낮음 |
| 4 | 추가정보 | `screens/AdditionalInfo/` | `features/user/presentation/screens/additional_info_screen.dart` | 중간 |
| 5 | 메인 피드 | `screens/FeedBase/` | `features/posts/presentation/screens/feed_screen.dart` | 높음 |
| 6 | 포스트 상세 | `screens/PostCard/` | `features/posts/presentation/screens/post_card_screen.dart` | 높음 |
| 7 | 치유 가이드 | `screens/HealingGuide/` | `features/healing/presentation/screens/healing_guide_screen.dart` | 중간 |
| 8 | 내 피드 | `screens/MyFeed/` | `features/posts/presentation/screens/my_feed_screen.dart` | 중간 |
| 9 | 내 정보 | `screens/MyInfo/` | `features/user/presentation/screens/my_info_screen.dart` | 중간 |
| 10 | 우주 | `screens/Universe/` | `features/home/presentation/screens/universe_screen.dart` | 중간 |
| 11 | 설정 | `screens/Setting/` | `features/settings/presentation/screens/setting_screen.dart` | 낮음 |
| 12-18 | 기타 | ... | ... | 낮음 |

### 4.2 네비게이션 구조 (GetX)

```dart
// lib/app/routes/app_routes.dart
abstract class Routes {
  static const WELCOME = '/welcome';
  static const LOGIN = '/login';
  static const SIGN_UP = '/sign-up';
  static const ADDITIONAL_INFO = '/additional-info';
  static const MAIN = '/main';
  static const FEED = '/feed';
  static const POST_DETAIL = '/post/:id';
  static const HEALING_GUIDE = '/healing-guide';
  static const MY_FEED = '/my-feed';
  static const SETTINGS = '/settings';
}

// lib/app/routes/app_pages.dart
class AppPages {
  static const INITIAL = Routes.WELCOME;

  static final routes = [
    // 인증 라우트
    GetPage(
      name: Routes.WELCOME,
      page: () => const WelcomeView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.SIGN_UP,
      page: () => const SignUpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: Routes.ADDITIONAL_INFO,
      page: () => const AdditionalInfoView(),
      binding: UserBinding(),
    ),

    // 메인 앱 (하단 탭)
    GetPage(
      name: Routes.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
      children: [
        GetPage(
          name: Routes.FEED,
          page: () => const FeedView(),
          binding: FeedBinding(),
        ),
        GetPage(
          name: Routes.POST_DETAIL,
          page: () => const PostCardView(),
          binding: FeedBinding(),
        ),
        GetPage(
          name: Routes.HEALING_GUIDE,
          page: () => const HealingGuideView(),
          binding: HealingBinding(),
        ),
        GetPage(
          name: Routes.SETTINGS,
          page: () => const SettingsView(),
          binding: SettingsBinding(),
        ),
      ],
    ),
  ];
}

// lib/main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();

  // 전역 컨트롤러 등록
  Get.put(AuthGlobalController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DearPet',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: InitialBinding(),
    );
  }
}
```

### 4.3 GetX 네비게이션 사용법

```dart
// 화면 이동
Get.toNamed(Routes.LOGIN);

// 파라미터와 함께 이동
Get.toNamed(Routes.POST_DETAIL, arguments: {'postId': '123'});

// 이전 화면으로 돌아가기
Get.back();

// 모든 이전 화면 제거하고 이동
Get.offAllNamed(Routes.MAIN);

// 현재 화면 교체
Get.offNamed(Routes.MAIN);
```

---

## 5. 상태관리 마이그레이션

### 5.1 Recoil → GetX 변환

**React Native (Recoil):**
```typescript
// src/modules/user/atoms.ts
export const userStatus = atom<UserModel | null>({
  key: 'user',
  default: null,
})
```

**Flutter (GetX):**
```dart
// lib/global/controllers/auth_global_controller.dart
class AuthGlobalController extends GetxController {
  // 반응형 상태 (Rx)
  final Rxn<UserModel> user = Rxn<UserModel>();

  // 상태 접근
  UserModel? get currentUser => user.value;
  bool get isLoggedIn => user.value != null;

  // 상태 변경 메서드
  Future<void> signIn(AuthCredential credential) async {
    final authRepository = Get.find<AuthRepository>();
    user.value = await authRepository.signIn(credential);
  }

  void signOut() {
    user.value = null;
    Get.offAllNamed(Routes.WELCOME);
  }
}

// 사용 예시 (View에서)
class ProfileView extends GetView<AuthGlobalController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final user = controller.currentUser;
      if (user == null) return const LoginPrompt();
      return Text('안녕하세요, ${user.displayName}님');
    });
  }
}
```

### 5.2 React Query → GetX Controller

**React Native (React Query):**
```typescript
// src/modules/posts/usePosts.ts
function usePosts(licenseId?: string) {
  return useQuery(['@modules/posts', licenseId],
    () => fetchPosts(licenseId ?? null),
    {
      retry: 3,
      staleTime: 1000 * 60 * 3,
      cacheTime: 1000 * 60 * 5,
    }
  )
}
```

**Flutter (GetX):**
```dart
// lib/modules/feed/controllers/feed_controller.dart
class FeedController extends GetxController {
  final PostRepository _postRepository = Get.find<PostRepository>();

  // 반응형 상태
  final RxList<PostModel> posts = <PostModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString? error = RxString('');

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts({String? licenseId}) async {
    try {
      isLoading.value = true;
      error.value = '';

      final result = await _postRepository.fetchPosts(licenseId: licenseId);
      posts.assignAll(result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refresh() async {
    await fetchPosts();
  }
}

// lib/modules/feed/bindings/feed_binding.dart
class FeedBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeedController>(() => FeedController());
  }
}

// lib/modules/feed/views/feed_view.dart
class FeedView extends GetView<FeedController> {
  const FeedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('오류: ${controller.error.value}'),
                ElevatedButton(
                  onPressed: controller.refresh,
                  child: const Text('다시 시도'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.refresh,
          child: ListView.builder(
            itemCount: controller.posts.length,
            itemBuilder: (context, index) {
              return PostCard(post: controller.posts[index]);
            },
          ),
        );
      }),
    );
  }
}
```

### 5.3 GetX 의존성 주입 (Binding)

```dart
// lib/app/bindings/initial_binding.dart
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Repository 등록
    Get.lazyPut<AuthRepository>(() => AuthRepository(), fenix: true);
    Get.lazyPut<PostRepository>(() => PostRepository(), fenix: true);
    Get.lazyPut<UserRepository>(() => UserRepository(), fenix: true);

    // 전역 컨트롤러는 main.dart에서 permanent로 등록
  }
}

// lib/modules/auth/bindings/auth_binding.dart
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
```

### 5.4 GetX 반응형 상태 타입

```dart
// 단일 값
final count = 0.obs;                    // RxInt
final name = ''.obs;                    // RxString
final isLoading = false.obs;            // RxBool
final user = Rxn<UserModel>();          // Rxn<T> (nullable)

// 컬렉션
final posts = <PostModel>[].obs;        // RxList<T>
final userMap = <String, UserModel>{}.obs;  // RxMap<K, V>

// 값 변경
count.value = 10;
name.value = 'DearPet';
posts.add(newPost);
posts.assignAll(newPosts);

// UI에서 구독 (자동 리빌드)
Obx(() => Text('Count: ${count.value}'));
```

---

## 6. Firebase 서비스 마이그레이션

### 6.1 Firestore 서비스

**React Native:**
```typescript
// src/server/posts/service.ts
export async function fetchPosts(licenseId: string | null) {
  let query = postsCollection.orderBy('createdAt', 'desc')
  if (licenseId) {
    query = query.where('user.licenseId', '==', licenseId)
  }
  const snapShot = await query.get()
  return snapShot.docs.map((doc) => ({
    id: doc.id,
    ...doc.data(),
  }))
}
```

**Flutter:**
```dart
// lib/features/posts/data/datasources/firestore_post_datasource.dart
class FirestorePostDatasource {
  final FirebaseFirestore _firestore;

  FirestorePostDatasource(this._firestore);

  Future<List<PostModel>> fetchPosts({String? licenseId}) async {
    Query<Map<String, dynamic>> query = _firestore
        .collection('Posts')
        .orderBy('createdAt', descending: true);

    if (licenseId != null) {
      query = query.where('user.licenseId', isEqualTo: licenseId);
    }

    final snapshot = await query.get();
    return snapshot.docs
        .map((doc) => PostModel.fromFirestore(doc))
        .toList();
  }

  Future<void> createPost(PostModel post) async {
    await _firestore.collection('Posts').add(post.toFirestore());
  }

  Future<void> deletePost(String postId) async {
    await _firestore.collection('Posts').doc(postId).delete();
  }
}
```

### 6.2 인증 서비스

```dart
// lib/features/auth/data/datasources/firebase_auth_datasource.dart
class FirebaseAuthDatasource {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthDatasource(this._auth, this._googleSignIn);

  // Google 로그인
  Future<UserCredential> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    final googleAuth = await googleUser?.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    return _auth.signInWithCredential(credential);
  }

  // Kakao 로그인 (Custom Token)
  Future<UserCredential> signInWithKakao() async {
    final kakaoToken = await UserApi.instance.loginWithKakaoTalk();
    final kakaoId = /* get kakao user id */;

    // Cloud Function에서 Custom Token 받기
    final response = await Dio().get(
      'https://asia-northeast3-noders-1.cloudfunctions.net/app/customToken/$kakaoId',
    );

    return _auth.signInWithCustomToken(response.data['token']);
  }

  // Apple 로그인
  Future<UserCredential> signInWithApple() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    final oAuthProvider = OAuthProvider('apple.com');
    final credential = oAuthProvider.credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );

    return _auth.signInWithCredential(credential);
  }
}
```

---

## 7. UI 컴포넌트 마이그레이션

### 7.1 모달 시스템

**React Native:**
```typescript
// RootModal + BasicModal 사용
const { openModal, closeModal } = useModal();
openModal({ type: 'basic', props: { title: '확인', ... } });
```

**Flutter (GetX):**
```dart
// lib/widgets/modals/basic_modal.dart
class BasicModal extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const BasicModal({
    super.key,
    required this.title,
    required this.content,
    this.onConfirm,
    this.onCancel,
  });

  // GetX 다이얼로그로 표시
  static Future<void> show({
    required String title,
    required String content,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return Get.dialog(
      BasicModal(
        title: title,
        content: content,
        onConfirm: onConfirm,
        onCancel: onCancel,
      ),
      barrierDismissible: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: [
        if (onCancel != null)
          TextButton(
            onPressed: () {
              Get.back();
              onCancel?.call();
            },
            child: const Text('취소'),
          ),
        TextButton(
          onPressed: () {
            Get.back();
            onConfirm?.call();
          },
          child: const Text('확인'),
        ),
      ],
    );
  }
}

// 사용 예시
BasicModal.show(
  title: '삭제 확인',
  content: '정말 삭제하시겠습니까?',
  onConfirm: () => controller.deletePost(),
  onCancel: () {},
);

// GetX 내장 스낵바/다이얼로그
Get.snackbar('알림', '저장되었습니다');
Get.defaultDialog(title: '확인', middleText: '계속하시겠습니까?');
```

### 7.2 캐러셀 컴포넌트

**Flutter:**
```dart
// lib/features/posts/presentation/widgets/healing_carousel.dart
class HealingCarousel extends StatelessWidget {
  final List<HealingGuide> guides;

  const HealingCarousel({required this.guides});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: guides.length,
      itemBuilder: (context, index, realIndex) {
        return HealingGuideCard(guide: guides[index]);
      },
      options: CarouselOptions(
        height: 200,
        viewportFraction: 0.8,
        enlargeCenterPage: true,
        autoPlay: true,
      ),
    );
  }
}
```

---

## 8. 마이그레이션 단계별 실행 계획

### Phase 1: 프로젝트 설정 (1단계)
- [ ] Flutter 프로젝트 생성
- [ ] 폴더 구조 설정
- [ ] 의존성 설치 (pubspec.yaml)
- [ ] Firebase 설정 (FlutterFire CLI)
- [ ] 기본 테마 및 스타일 설정

### Phase 2: 코어 인프라 (2단계)
- [ ] GetX 라우터 설정 (GetMaterialApp, AppPages)
- [ ] GetX Binding 및 Controller 구조 설정
- [ ] Firebase 서비스 연동
- [ ] 공통 위젯 구현 (Modal, Header, Layout)

### Phase 3: 인증 기능 (3단계)
- [ ] Firebase Auth 연동
- [ ] Google 로그인 구현
- [ ] Kakao 로그인 구현
- [ ] Apple 로그인 구현
- [ ] 로그인/회원가입 화면 구현
- [ ] 웰컴 화면 구현

### Phase 4: 사용자 기능 (4단계)
- [ ] 사용자 Firestore 연동
- [ ] 추가정보 입력 화면
- [ ] 내 정보 화면

### Phase 5: 포스트 기능 (5단계)
- [ ] 포스트 Firestore 연동
- [ ] 메인 피드 화면
- [ ] 포스트 상세 화면
- [ ] 포스트 작성/삭제
- [ ] 내 피드 화면

### Phase 6: 부가 기능 (6단계)
- [ ] 치유 가이드 화면
- [ ] 우주 화면
- [ ] 설정 화면
- [ ] 공지사항, 후원, 개인정보 화면

### Phase 7: 최적화 및 테스트 (7단계)
- [ ] 성능 최적화
- [ ] UI/UX 개선
- [ ] 테스트 작성
- [ ] 버그 수정

### Phase 8: 배포 (8단계)
- [ ] iOS 빌드 및 App Store 배포
- [ ] Android 빌드 및 Play Store 배포

---

## 9. 주요 고려사항

### 9.1 장점
1. **성능**: Flutter는 네이티브 컴파일로 더 나은 성능 제공
2. **일관성**: iOS/Android 완전히 동일한 UI
3. **개발 속도**: Hot Reload로 빠른 개발
4. **위젯 시스템**: 풍부한 커스터마이징 가능

### 9.2 주의사항
1. **Kakao SDK**: Flutter용 Kakao SDK가 React Native 버전과 API가 다를 수 있음
2. **Firebase 설정**: 새로운 설정 파일 필요 (google-services.json, GoogleService-Info.plist)
3. **애니메이션**: react-native-reanimated의 복잡한 애니메이션은 Flutter로 재구현 필요
4. **테스트**: 기존 테스트가 있다면 완전히 새로 작성 필요

### 9.3 리스크
1. **학습 곡선**: Dart 언어 및 Flutter 패러다임 학습 필요
2. **패키지 호환성**: 일부 React Native 패키지는 Flutter 대안이 없을 수 있음
3. **마이그레이션 기간**: 전체 재작성이므로 상당한 시간 소요

---

## 10. 결론

DearPet 프로젝트는 Firebase 백엔드를 사용하고 있어 Flutter로 마이그레이션이 비교적 수월합니다. Firebase는 Flutter를 공식 지원하며, 대부분의 React Native 라이브러리에 Flutter 대안이 존재합니다.

**권장 접근 방식**:
1. 기존 React Native 앱을 유지하면서 Flutter 앱을 병행 개발
2. Phase별로 기능을 점진적으로 마이그레이션
3. 충분한 테스트 후 Flutter 앱으로 전환

**예상 작업량**:
- 전체 마이그레이션에 필요한 주요 작업: Clean Architecture 구조 설계, 18개 화면 재구현, Firebase 연동, 소셜 로그인 구현
- 기존 코드의 로직은 Dart로 변환하여 재사용 가능
