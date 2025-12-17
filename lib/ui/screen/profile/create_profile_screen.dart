import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:submate_core/submate_core.dart';
import 'package:submate_data/submate_data_service.dart';

import '../../../view_model/profile/create_profile_view_model.dart';
import '../home/home_screen.dart';

/// 프로필 생성/수정 화면 (진입점)
class CreateProfileScreen extends StatelessWidget {
  const CreateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final dataService = context.read<SubmateDataService>();
        return CreateProfileViewModel(
          repository: dataService.profileRepository,
          currentUser: dataService.currentUser,
        )..loadExistingProfile();
      },
      child: const _CreateProfileView(),
    );
  }
}

/// 실제 UI (View)
class _CreateProfileView extends StatelessWidget {
  const _CreateProfileView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CreateProfileViewModel>();

    if (vm.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  vm.isEdit ? '프로필 수정' : '프로필 설정',
                  style: AppTextStyles.displaySmall.copyWith(color: AppColors.primary),
                ),
                const SizedBox(height: 8),
                Text(
                  vm.isEdit ? '닉네임과 프로필 이미지를 수정하세요' : 'SubMate에서 사용할 닉네임과 프로필 이미지를 설정하세요',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(color: Colors.black54),
                ),
                const SizedBox(height: 32),
                _AvatarSelector(
                  selectedAvatar: vm.selectedAvatar,
                  onSelect: vm.selectAvatar,
                ),
                const SizedBox(height: 24),
                _NicknameField(controller: vm.nicknameController),
                const SizedBox(height: 32),
                _SubmitButton(
                  isSaving: vm.isSaving,
                  isEdit: vm.isEdit,
                  onPressed: () => _handleSubmit(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleSubmit(BuildContext context) async {
    final vm = context.read<CreateProfileViewModel>();

    final nickname = vm.nicknameController.text.trim();
    if (nickname.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('닉네임을 입력해주세요.')),
      );
      return;
    }
    if (nickname.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('2글자 이상 입력해주세요.')),
      );
      return;
    }

    try {
      await vm.submit();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('프로필 저장 실패: $e')),
      );
    }
  }
}

/// 아바타 선택 위젯
class _AvatarSelector extends StatelessWidget {
  final String? selectedAvatar;
  final void Function(String) onSelect;

  const _AvatarSelector({
    required this.selectedAvatar,
    required this.onSelect,
  });

  static const _avatars = ['avatar_blue', 'avatar_green', 'avatar_purple', 'avatar_orange'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '프로필 이미지 선택 (선택 사항)',
          style: AppTextStyles.labelMedium.copyWith(color: Colors.black87),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: _avatars.map((id) {
            final selected = selectedAvatar == id;
            final color = AppColors.avatarColors[id] ?? AppColors.primary;

            return GestureDetector(
              onTap: () => onSelect(id),
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [color.withOpacity(0.9), color.withOpacity(0.6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: Border.all(
                    color: selected ? AppColors.accent : Colors.transparent,
                    width: 3,
                  ),
                ),
                child: const Icon(Icons.person, color: Colors.white),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// 닉네임 입력 필드
class _NicknameField extends StatelessWidget {
  final TextEditingController controller;

  const _NicknameField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: AppTextStyles.bodyLarge,
      decoration: InputDecoration(
        labelText: '닉네임',
        labelStyle: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
        hintText: '예: 필립, 홍길동',
        hintStyle: AppTextStyles.bodyMedium.copyWith(color: Colors.grey.shade400),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}

/// 저장 버튼
class _SubmitButton extends StatelessWidget {
  final bool isSaving;
  final bool isEdit;
  final VoidCallback onPressed;

  const _SubmitButton({
    required this.isSaving,
    required this.isEdit,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: isSaving ? null : onPressed,
        child: isSaving
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Text(
                isEdit ? '저장하기' : '시작하기',
                style: AppTextStyles.labelLarge.copyWith(color: Colors.white),
              ),
      ),
    );
  }
}
