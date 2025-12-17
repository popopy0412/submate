import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// 로컬(SharedPreferences)에 유저 관련 정보 저장 책임 전담
class UserLocalStorage {
  static const _keyUserId = 'user_id';
  static const _keyUserEmail = 'user_email';

  /// 현재 유저 정보를 저장
  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserId, user.id);
    if (user.email != null) {
      await prefs.setString(_keyUserEmail, user.email!);
    }
  }

  /// 저장된 유저 정보 로드
  Future<Map<String, String?>> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'user_id': prefs.getString(_keyUserId),
      'user_email': prefs.getString(_keyUserEmail),
    };
  }

  /// 저장된 유저 정보 삭제
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserEmail);
  }
}
