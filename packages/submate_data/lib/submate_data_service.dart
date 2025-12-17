import 'package:supabase_flutter/supabase_flutter.dart';

import 'repository/auth_repository.dart';
import 'google_oauth_config.dart';
import 'configs/supabase_config.dart';
import 'user_local_storage.dart';
import 'repository/profile_repository.dart';
import 'repository/subscription_repository.dart';
import 'repository/subscription_member_repository.dart';
import 'repository/dashboard_repository.dart';

/// Data 모듈 - 인스턴스 기반 DI
class SubmateDataService {
  final SupabaseClient _client;
  final UserLocalStorage _userLocalStorage;

  // Repositories
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final SubscriptionRepository subscriptionRepository;
  final SubscriptionMemberRepository subscriptionMemberRepository;
  final DashboardRepository dashboardRepository;

  SubmateDataService._({
    required SupabaseClient client,
    required this.authRepository,
    required this.profileRepository,
    required this.subscriptionRepository,
    required this.subscriptionMemberRepository,
    required this.dashboardRepository,
    required UserLocalStorage userLocalStorage,
  })  : _client = client,
        _userLocalStorage = userLocalStorage;

  /// 팩토리 초기화 메서드
  static Future<SubmateDataService> initialize({
    required SupabaseConfig supabaseConfig,
    GoogleOAuthConfig? googleOAuthConfig,
  }) async {
    await Supabase.initialize(
      url: supabaseConfig.url,
      anonKey: supabaseConfig.anonKey,
    );

    final client = Supabase.instance.client;
    final userLocalStorage = UserLocalStorage();

    final authRepository = AuthRepository(
      client: client,
      googleConfig: googleOAuthConfig,
      defaultRedirectTo: supabaseConfig.redirectTo,
    );

    return SubmateDataService._(
      client: client,
      authRepository: authRepository,
      profileRepository: ProfileRepository(client: client),
      subscriptionRepository: SubscriptionRepository(client: client),
      subscriptionMemberRepository: SubscriptionMemberRepository(client: client),
      dashboardRepository: DashboardRepository(client: client),
      userLocalStorage: userLocalStorage,
    );
  }

  /// 현재 로그인한 유저
  User? get currentUser => authRepository.currentUser;

  /// 인증 상태 스트림
  Stream<AuthState> get authStateChanges => authRepository.authStateChanges;

  /// Google OAuth 로그인
  Future<bool> signInWithGoogle() => authRepository.signInWithGoogle();

  /// 로그아웃
  Future<void> signOut() async {
    await authRepository.signOut();
    await _userLocalStorage.clear();
  }

  /// 현재 유저 로컬 저장
  Future<void> saveCurrentUserLocally() async {
    final user = currentUser;
    if (user == null) return;
    await _userLocalStorage.saveUser(user);
  }

  /// 로컬 유저 정보 불러오기
  Future<Map<String, String?>> loadLocalUser() => _userLocalStorage.loadUser();
}
