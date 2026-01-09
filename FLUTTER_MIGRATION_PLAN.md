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
| **상태관리** | Riverpod (Recoil 대체) + flutter_query (React Query 대체) |
| **백엔드** | Firebase (기존 유지) |
| **아키텍처** | Clean Architecture |

---

## 2. 기술 스택 매핑

### 2.1 핵심 라이브러리 매핑

| React Native | Flutter | 비고 |
|-------------|---------|------|
| `react-navigation` | `go_router` | 선언적 라우팅 |
| `recoil` | `riverpod` | 유사한 atom 기반 상태관리 |
| `react-query` | `flutter_query` 또는 `riverpod` | 서버 상태 캐싱 |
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

  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.6.0

  # 상태관리
  flutter_riverpod: ^2.4.9
  riverpod_annotation: ^2.3.3

  # 라우팅
  go_router: ^13.0.0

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
  shared_preferences: ^2.2.2
  uuid: ^4.3.1
  intl: ^0.18.1
  image_picker: ^1.0.7

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  riverpod_generator: ^2.3.9
  build_runner: ^2.4.8
```

---

## 3. 폴더 구조 설계

### Flutter 프로젝트 구조 (Clean Architecture)

```
lib/
├── main.dart                    # 진입점
├── app.dart                     # MaterialApp 설정
│
├── core/                        # 공통 코어
│   ├── constants/
│   │   ├── palette.dart         # 색상 정의
│   │   └── app_styles.dart      # 기본 스타일
│   ├── utils/
│   │   ├── adjust_size.dart     # 반응형 크기
│   │   └── extensions.dart      # Dart 확장
│   ├── router/
│   │   └── app_router.dart      # go_router 설정
│   └── providers/
│       └── app_providers.dart   # 전역 Provider
│
├── features/                    # 기능별 모듈
│   ├── auth/                    # 인증 기능
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── user_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository_impl.dart
│   │   │   └── datasources/
│   │   │       └── firebase_auth_datasource.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── user_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart
│   │   │   └── usecases/
│   │   │       ├── sign_in_with_google.dart
│   │   │       ├── sign_in_with_kakao.dart
│   │   │       └── sign_in_with_apple.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_provider.dart
│   │       ├── screens/
│   │       │   ├── login_screen.dart
│   │       │   ├── sign_up_screen.dart
│   │       │   └── welcome_screen.dart
│   │       └── widgets/
│   │           └── social_login_button.dart
│   │
│   ├── posts/                   # 포스트 기능
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── post_model.dart
│   │   │   ├── repositories/
│   │   │   │   └── post_repository_impl.dart
│   │   │   └── datasources/
│   │   │       └── firestore_post_datasource.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── post_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── post_repository.dart
│   │   │   └── usecases/
│   │   │       ├── fetch_posts.dart
│   │   │       ├── create_post.dart
│   │   │       └── delete_post.dart
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── posts_provider.dart
│   │       ├── screens/
│   │       │   ├── feed_screen.dart
│   │       │   ├── post_card_screen.dart
│   │       │   └── my_feed_screen.dart
│   │       └── widgets/
│   │           ├── post_thumbnail.dart
│   │           └── post_card.dart
│   │
│   ├── user/                    # 사용자 프로필
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   │       └── screens/
│   │           ├── additional_info_screen.dart
│   │           └── my_info_screen.dart
│   │
│   ├── healing/                 # 치유 가이드
│   │   └── presentation/
│   │       └── screens/
│   │           └── healing_guide_screen.dart
│   │
│   └── settings/                # 설정
│       └── presentation/
│           └── screens/
│               ├── setting_screen.dart
│               ├── notice_screen.dart
│               ├── donation_screen.dart
│               └── privacy_screen.dart
│
├── shared/                      # 공유 컴포넌트
│   ├── widgets/
│   │   ├── modals/
│   │   │   ├── root_modal.dart
│   │   │   └── basic_modal.dart
│   │   ├── avatar/
│   │   │   └── avatar.dart
│   │   ├── header/
│   │   │   └── custom_header.dart
│   │   ├── layout/
│   │   │   └── screen_layout.dart
│   │   ├── form/
│   │   │   └── custom_input.dart
│   │   └── loading/
│   │       └── loading_indicator.dart
│   └── providers/
│       └── modal_provider.dart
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

### 4.2 네비게이션 구조 (go_router)

```dart
// lib/core/router/app_router.dart
final goRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final isLoggedIn = /* auth state */;
    final isOnboarding = /* onboarding state */;

    if (!isLoggedIn) {
      return '/welcome';
    }
    if (!isOnboarding) {
      return '/additional-info';
    }
    return null;
  },
  routes: [
    // 인증 라우트
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/sign-up',
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: '/additional-info',
      builder: (context, state) => const AdditionalInfoScreen(),
    ),

    // 메인 앱 (하단 탭)
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        // 우주 탭
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/universe',
              builder: (context, state) => const UniverseScreen(),
            ),
          ],
        ),
        // 내 반려동물 탭
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/my-pet',
              builder: (context, state) => const MyPetScreen(),
            ),
          ],
        ),
        // 피드 탭
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/feed',
              builder: (context, state) => const FeedScreen(),
              routes: [
                GoRoute(
                  path: 'post/:id',
                  builder: (context, state) => PostCardScreen(
                    postId: state.pathParameters['id']!,
                  ),
                ),
                GoRoute(
                  path: 'healing-guide',
                  builder: (context, state) => const HealingGuideScreen(),
                ),
              ],
            ),
          ],
        ),
        // 설정 탭
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
```

---

## 5. 상태관리 마이그레이션

### 5.1 Recoil → Riverpod 변환

**React Native (Recoil):**
```typescript
// src/modules/user/atoms.ts
export const userStatus = atom<UserModel | null>({
  key: 'user',
  default: null,
})
```

**Flutter (Riverpod):**
```dart
// lib/features/auth/presentation/providers/auth_provider.dart
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  UserEntity? build() => null;

  Future<void> signIn(AuthCredential credential) async {
    state = await ref.read(signInUseCaseProvider)(credential);
  }

  void signOut() {
    state = null;
  }
}
```

### 5.2 React Query → Riverpod AsyncValue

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

**Flutter (Riverpod):**
```dart
// lib/features/posts/presentation/providers/posts_provider.dart
@riverpod
Future<List<PostEntity>> posts(PostsRef ref, {String? licenseId}) async {
  final repository = ref.watch(postRepositoryProvider);
  return repository.fetchPosts(licenseId: licenseId);
}

// 사용 예시
final postsAsync = ref.watch(postsProvider(licenseId: userId));

postsAsync.when(
  data: (posts) => PostsList(posts: posts),
  loading: () => const LoadingIndicator(),
  error: (error, stack) => ErrorWidget(error: error),
);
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

**Flutter:**
```dart
// lib/shared/widgets/modals/basic_modal.dart
class BasicModal extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const BasicModal({
    required this.title,
    required this.content,
    this.onConfirm,
    this.onCancel,
  });

  static Future<void> show(BuildContext context, {
    required String title,
    required String content,
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      builder: (context) => BasicModal(
        title: title,
        content: content,
        onConfirm: onConfirm,
      ),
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
              Navigator.of(context).pop();
              onCancel?.call();
            },
            child: const Text('취소'),
          ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm?.call();
          },
          child: const Text('확인'),
        ),
      ],
    );
  }
}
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
- [ ] 라우터 설정 (go_router)
- [ ] Riverpod Provider 설정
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
