import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/profile.dart';

/// 프로필 관련 데이터 접근 책임
class ProfileRepository {
  final SupabaseClient _client;

  ProfileRepository({required SupabaseClient client}) : _client = client;

  /// 현재 로그인한 유저의 프로필 조회
  Future<Profile?> getCurrentProfile() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return null;

    final response = await _client.from('profiles').select().eq('id', userId).maybeSingle();

    if (response == null) return null;
    return Profile.fromJson(response);
  }

  /// 프로필 생성 (회원가입 시)
  Future<Profile> createProfile({
    required String userId,
    String? email,
    String? nickname,
    String? avatarUrl,
  }) async {
    final profile = {
      'id': userId,
      'email': email,
      'nickname': nickname,
      'avatar_url': avatarUrl,
    };

    // 동일한 PK(id)로 이미 존재할 수 있으므로 upsert로 처리하여 중복 에러(23505) 회피
    final response = await _client.from('profiles').upsert(profile, onConflict: 'id').select().single();
    return Profile.fromJson(response);
  }

  /// 프로필 업데이트
  Future<Profile> updateProfile({
    String? nickname,
    String? avatarUrl,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('로그인이 필요합니다.');
    }

    final updates = <String, dynamic>{};
    if (nickname != null) updates['nickname'] = nickname;
    if (avatarUrl != null) updates['avatar_url'] = avatarUrl;

    final response = await _client.from('profiles').update(updates).eq('id', userId).select().single();

    return Profile.fromJson(response);
  }
}
