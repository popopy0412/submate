import 'dart:developer';
import 'dart:io' show Platform;

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../google_oauth_config.dart';

/// Supabase 기반 인증 관련 책임 전담
class AuthRepository {
  late final SupabaseClient _client;
  late final GoogleOAuthConfig? _googleConfig;
  final List scopes = ['email', 'profile'];
  final googleSignIn = GoogleSignIn.instance;

  AuthRepository({
    required SupabaseClient client,
    GoogleOAuthConfig? googleConfig,
    String? defaultRedirectTo,
  })  : _client = client,
        _googleConfig = googleConfig;

  SupabaseClient get client => _client;

  GoogleOAuthConfig? get googleConfig => _googleConfig;

  /// Google OAuth 로그인
  // Future<bool> signInWithGoogle({String? redirectTo}) async {
  //   final targetRedirect = redirectTo ?? _defaultRedirectTo;
  //   return _client.auth.signInWithOAuth(
  //     OAuthProvider.google,
  //     redirectTo: targetRedirect,
  //   );
  // }
  Future<bool> signInWithGoogle() async {
    final webClientId = _googleConfig?.webClientId;
    final iosClientId = _googleConfig?.iosClientId;
    final androidClientId = _googleConfig?.androidClientId;

    final scopes = ['email', 'profile'];
    final googleSignIn = GoogleSignIn.instance;

    // 플랫폼별 clientId 설정
    final clientId = Platform.isIOS ? iosClientId : androidClientId;

    await googleSignIn.initialize(
      serverClientId: webClientId,
      clientId: clientId,
    );

    // 기존 세션 완전 정리 (reauth failed 방지)
    await googleSignIn.signOut();
    await googleSignIn.disconnect();

    final googleUser = await googleSignIn.authenticate(scopeHint: scopes);

    // authorization 새로 요청 (캐시 무시)
    final authorization = await googleUser.authorizationClient.authorizeScopes(scopes);
    final idToken = googleUser.authentication.idToken;
    if (idToken == null) {
      throw AuthException('No ID Token found.');
    }
    final response = await client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: authorization.accessToken,
    );

    log(response.user?.email ?? 'Failed');
    return response.user != null;
  }

  /// 현재 로그인한 유저
  User? get currentUser => _client.auth.currentUser;

  /// 인증 상태 변경 스트림
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  /// 로그아웃
  Future<void> signOut() async {
    await _client.auth.signOut();
  }
}
