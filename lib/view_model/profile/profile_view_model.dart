import 'package:flutter/foundation.dart';
import 'package:submate_data/submate_data.dart';

/// 프로필 관련 ViewModel
class ProfileViewModel extends ChangeNotifier {
  final ProfileRepository _repository;

  // 상태
  Profile? _profile;
  bool _isLoading = false;

  // Getters
  Profile? get profile => _profile;
  bool get isLoading => _isLoading;
  String get displayName => _profile?.nickname ?? '사용자';

  ProfileViewModel({required ProfileRepository repository})
      : _repository = repository;

  /// 현재 프로필 로드
  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await _repository.getCurrentProfile();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 프로필 생성
  Future<Profile?> createProfile({
    required String userId,
    String? email,
    String? nickname,
    String? avatarUrl,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await _repository.createProfile(
        userId: userId,
        email: email,
        nickname: nickname,
        avatarUrl: avatarUrl,
      );
      return _profile;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 프로필 업데이트
  Future<Profile?> updateProfile({
    String? nickname,
    String? avatarUrl,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _profile = await _repository.updateProfile(
        nickname: nickname,
        avatarUrl: avatarUrl,
      );
      return _profile;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
