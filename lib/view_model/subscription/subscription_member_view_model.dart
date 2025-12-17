import 'package:flutter/foundation.dart';
import 'package:submate_data/submate_data.dart';

/// 구독 멤버 관련 ViewModel
class SubscriptionMemberViewModel extends ChangeNotifier {
  final SubscriptionMemberRepository _repository;

  // 상태
  List<SubscriptionMember> _members = [];
  bool _isLoading = false;

  // Getters
  List<SubscriptionMember> get members => _members;
  bool get isLoading => _isLoading;

  SubscriptionMemberViewModel({required SubscriptionMemberRepository repository})
      : _repository = repository;

  /// 특정 구독의 멤버 로드
  Future<void> loadMembers(String subscriptionId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _members = await _repository.getMembersBySubscriptionId(subscriptionId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 멤버 추가
  Future<SubscriptionMember?> createMember({
    required String subscriptionId,
    required String memberName,
    required int shareAmount,
  }) async {
    try {
      final member = await _repository.createMember(
        subscriptionId: subscriptionId,
        memberName: memberName,
        shareAmount: shareAmount,
      );
      _members.add(member);
      notifyListeners();
      return member;
    } catch (e) {
      return null;
    }
  }

  /// 결제 상태 토글 (Optimistic UI)
  Future<void> togglePaidStatus(String memberId) async {
    // 1. 즉시 UI 업데이트 (Optimistic)
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1) return;

    final original = _members[index];
    _members[index] = SubscriptionMember(
      id: original.id,
      subscriptionId: original.subscriptionId,
      memberName: original.memberName,
      shareAmount: original.shareAmount,
      isPaid: !original.isPaid,
      createdAt: original.createdAt,
    );
    notifyListeners();

    // 2. 서버 반영
    try {
      final updated = await _repository.togglePaidStatus(memberId);
      _members[index] = updated;
    } catch (e) {
      // 실패 시 롤백
      _members[index] = original;
    }
    notifyListeners();
  }

  /// 멤버 삭제
  Future<bool> deleteMember(String memberId) async {
    try {
      await _repository.deleteMember(memberId);
      _members.removeWhere((m) => m.id == memberId);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}
