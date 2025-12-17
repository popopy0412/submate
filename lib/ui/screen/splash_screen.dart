import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:submate_app/app_initializer.dart';
import 'package:submate_core/submate_core.dart';
import 'package:submate_data/submate_data_service.dart';

import 'home/home_screen.dart';
import 'login_screen.dart';
import 'profile/create_profile_screen.dart';

/// 앱 시작 시 로그인 상태 확인 후 적절한 화면으로 라우팅
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkAuthAndNavigate());
  }

  Future<void> _checkAuthAndNavigate() async {
    debugPrint('[Splash] 시작');

    final dataService = context.read<SubmateDataService>();
    final user = dataService.currentUser;
    debugPrint('[Splash] currentUser: ${user?.email}');

    // 로그인 안 됨 → 로그인 화면
    if (user == null) {
      debugPrint('[Splash] → LoginScreen');
      AppInitializer.removeSplash();
      _navigateTo(const LoginScreen());
      return;
    }

    // 로그인 됨 → 프로필 확인
    try {
      debugPrint('[Splash] 프로필 조회 중...');
      final profile = await dataService.profileRepository.getCurrentProfile();
      debugPrint('[Splash] 프로필: ${profile?.nickname}');
      if (!mounted) return;

      if (profile == null) {
        debugPrint('[Splash] → CreateProfileScreen');
        AppInitializer.removeSplash();
        _navigateTo(const CreateProfileScreen());
      } else {
        debugPrint('[Splash] → HomeScreen');
        AppInitializer.removeSplash();
        _navigateTo(const HomeScreen());
      }
    } catch (e) {
      debugPrint('[Splash] 에러: $e');
      if (!mounted) return;
      AppInitializer.removeSplash();
      _navigateTo(const HomeScreen());
    }
  }

  void _navigateTo(Widget page) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      ),
    );
  }
}
