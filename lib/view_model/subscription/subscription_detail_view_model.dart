import 'package:flutter/foundation.dart';
import 'package:submate_data/submate_data.dart';

/// 구독 상세 화면 전용 ViewModel
class SubscriptionDetailViewModel extends ChangeNotifier {
  final SubscriptionRepository _subscriptionRepository;
  final SubscriptionMemberRepository _memberRepository;
  final String subscriptionId;

  SubscriptionDetailViewModel({
    required SubscriptionRepository subscriptionRepository,
    required SubscriptionMemberRepository memberRepository,
    required this.subscriptionId,
  })  : _subscriptionRepository = subscriptionRepository,
        _memberRepository = memberRepository;

  // 상태
  Subscription? _subscription;
  List<SubscriptionMember> _members = [];
  bool _isOwner = true;
  bool _isLoading = true;

  // Getters
  Subscription? get subscription => _subscription;
  List<SubscriptionMember> get members => _members;
  bool get isOwner => _isOwner;
  bool get isLoading => _isLoading;
  int get memberCount => _members.isEmpty ? 1 : _members.length;
  int get perPersonAmount => _subscription != null ? _subscription!.price ~/ memberCount : 0;

  /// 데이터 로드
  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _subscription = await _subscriptionRepository.getSubscriptionById(subscriptionId);
      if (_subscription != null) {
        _members = await _memberRepository.getMembersBySubscriptionId(subscriptionId);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 결제자 여부 토글
  void toggleIsOwner(bool value) {
    _isOwner = value;
    notifyListeners();
  }

  /// 멤버 결제 상태 토글 (Optimistic UI)
  Future<void> toggleMemberPaidStatus(String memberId) async {
    final index = _members.indexWhere((m) => m.id == memberId);
    if (index == -1) return;

    final original = _members[index];
    _members[index] = original.copyWith(isPaid: !original.isPaid);
    notifyListeners();

    try {
      final updated = await _memberRepository.togglePaidStatus(memberId);
      _members[index] = updated;
    } catch (e) {
      // 실패 시 롤백
      _members[index] = original;
    }
    notifyListeners();
  }

  /// 멤버 추가
  Future<void> addMember({
    required String memberName,
    required int shareAmount,
  }) async {
    final member = await _memberRepository.createMember(
      subscriptionId: subscriptionId,
      memberName: memberName,
      shareAmount: shareAmount,
    );
    _members.add(member);
    notifyListeners();
  }

  /// 구독 수정
  Future<bool> updateSubscription({
    String? serviceName,
    int? price,
    int? billingDay,
    String? category,
    String? colorHex,
    String? memo,
  }) async {
    try {
      _subscription = await _subscriptionRepository.updateSubscription(
        subscriptionId: subscriptionId,
        serviceName: serviceName,
        price: price,
        billingDay: billingDay,
        category: category,
        colorHex: colorHex,
        memo: memo,
      );
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 구독 삭제
  Future<bool> deleteSubscription() async {
    try {
      await _subscriptionRepository.deleteSubscription(subscriptionId);
      return true;
    } catch (e) {
      return false;
    }
  }
}

