import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:submate_core/submate_core.dart';
import 'package:submate_data/submate_data_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'home/home_screen.dart';
import 'profile/create_profile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  StreamSubscription<AuthState>? _authSub;
  bool _isLoading = false;

  SubmateDataService get _dataService => context.read<SubmateDataService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authSub = _dataService.authStateChanges.listen(_onAuthStateChange);
    });
  }

  void _onAuthStateChange(AuthState authState) async {
    final session = authState.session;
    if (session != null) {
      await _dataService.saveCurrentUserLocally();
      await _handleAuthSuccess(session.user);
    }
  }

  Future<void> _handleAuthSuccess(User user) async {
    if (!mounted) return;

    try {
      final profile = await _dataService.profileRepository.getCurrentProfile();
      if (!mounted) return;

      if (profile == null) {
        _navigateTo(const CreateProfileScreen());
      } else {
        _navigateTo(const HomeScreen());
      }
    } catch (_) {
      if (!mounted) return;
      _navigateTo(const HomeScreen());
    }
  }

  void _navigateTo(Widget page) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  void dispose() {
    _authSub?.cancel();
    super.dispose();
  }

  Future<void> _onGoogleSignIn() async {
    setState(() => _isLoading = true);

    try {
      await _dataService.signInWithGoogle();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('로그인 실패: $e')),
      );
      setState(() => _isLoading = false);
    }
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
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: Colors.amber,
                  size: 56,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'SubMate',
                style: AppTextStyles.displayMedium.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                '구독 관리, 한 번에 정리하세요',
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: 260,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  onPressed: _isLoading ? null : _onGoogleSignIn,
                  icon: _isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(
                            'assets/icons/icon_google.svg',
                            fit: BoxFit.contain,
                          ),
                        ),
                  label: Text(
                    _isLoading ? '로그인 중...' : 'Google로 계속하기',
                    style: AppTextStyles.labelLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
