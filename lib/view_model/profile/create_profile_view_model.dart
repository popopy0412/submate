import 'package:flutter/material.dart';
import 'package:submate_data/submate_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// 프로필 생성/수정 화면 전용 ViewModel
class CreateProfileViewModel extends ChangeNotifier {
  final ProfileRepository _repository;
  final User? _currentUser;

  CreateProfileViewModel({
    required ProfileRepository repository,
    required User? currentUser,
  })  : _repository = repository,
        _currentUser = currentUser;

  // 상태
  final TextEditingController nicknameController = TextEditingController();
  String? _selectedAvatar;
  bool _isEdit = false;
  bool _isSaving = false;
  bool _isLoading = true;

  // Getters
  String? get selectedAvatar => _selectedAvatar;
  bool get isEdit => _isEdit;
  bool get isSaving => _isSaving;
  bool get isLoading => _isLoading;

  /// 기존 프로필 로드 (수정 모드 판단)
  Future<void> loadExistingProfile() async {
    _isLoading = true;
    notifyListeners();

    try {
      final existing = await _repository.getCurrentProfile();
      if (existing != null) {
        _isEdit = true;
        nicknameController.text = existing.nickname ?? '';
        _selectedAvatar = existing.avatarUrl;
      }
    } catch (_) {
      // 조회 실패 시 신규 생성 플로우
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 아바타 선택
  void selectAvatar(String avatarId) {
    _selectedAvatar = avatarId;
    notifyListeners();
  }

  /// 프로필 저장 (생성 or 수정)
  Future<void> submit() async {
    if (_currentUser == null) {
      throw Exception('로그인 정보가 없습니다.');
    }

    _isSaving = true;
    notifyListeners();

    try {
      final nickname = nicknameController.text.trim();

      if (_isEdit) {
        await _repository.updateProfile(
          nickname: nickname,
          avatarUrl: _selectedAvatar,
        );
      } else {
        await _repository.createProfile(
          userId: _currentUser!.id,
          email: _currentUser!.email,
          nickname: nickname,
          avatarUrl: _selectedAvatar,
        );
      }
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    nicknameController.dispose();
    super.dispose();
  }
}

