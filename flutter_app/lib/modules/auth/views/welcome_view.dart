import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/palette.dart';
import '../../../core/constants/app_styles.dart';
import '../controllers/auth_controller.dart';

/// 웰컴 화면
class WelcomeView extends GetView<AuthController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: Palette.universeGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppStyles.spacingL),
            child: Column(
              children: [
                const Spacer(flex: 2),
                // 로고 및 타이틀
                _buildHeader(),
                const Spacer(flex: 3),
                // 소셜 로그인 버튼들
                _buildSocialLoginButtons(),
                const SizedBox(height: AppStyles.spacingL),
                // 이메일 로그인 버튼
                _buildEmailLoginButton(),
                const SizedBox(height: AppStyles.spacingM),
                // 회원가입 링크
                _buildSignUpLink(),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // 별 아이콘 (우주 테마)
        const Icon(
          Icons.star,
          size: 80,
          color: Palette.starYellow,
        ),
        const SizedBox(height: AppStyles.spacingM),
        const Text(
          'DearPet',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: AppStyles.spacingS),
        Text(
          '소중한 반려동물과의 추억을 간직하세요',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialLoginButtons() {
    return Column(
      children: [
        // Google 로그인
        _SocialLoginButton(
          onPressed: controller.signInWithGoogle,
          icon: Icons.g_mobiledata,
          label: 'Google로 계속하기',
          backgroundColor: Colors.white,
          textColor: Colors.black87,
        ),
        const SizedBox(height: AppStyles.spacingM),
        // Kakao 로그인
        _SocialLoginButton(
          onPressed: controller.signInWithKakao,
          icon: Icons.chat_bubble,
          label: 'Kakao로 계속하기',
          backgroundColor: const Color(0xFFFEE500),
          textColor: Colors.black87,
        ),
        const SizedBox(height: AppStyles.spacingM),
        // Apple 로그인
        _SocialLoginButton(
          onPressed: controller.signInWithApple,
          icon: Icons.apple,
          label: 'Apple로 계속하기',
          backgroundColor: Colors.black,
          textColor: Colors.white,
        ),
      ],
    );
  }

  Widget _buildEmailLoginButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: controller.goToLogin,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white54),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
          ),
        ),
        child: const Text('이메일로 로그인'),
      ),
    );
  }

  Widget _buildSignUpLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '계정이 없으신가요?',
          style: TextStyle(color: Colors.white.withOpacity(0.7)),
        ),
        TextButton(
          onPressed: controller.goToSignUp,
          child: const Text(
            '회원가입',
            style: TextStyle(
              color: Palette.starYellow,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

/// 소셜 로그인 버튼 위젯
class _SocialLoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color textColor;

  const _SocialLoginButton({
    required this.onPressed,
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: textColor),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusMedium),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}
