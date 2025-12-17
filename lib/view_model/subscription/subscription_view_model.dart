import 'package:flutter/foundation.dart';
import 'package:submate_data/submate_data.dart';

import '../../service/notification_service.dart';

enum SortType { date, price }

/// 구독 서비스 관련 ViewModel
class SubscriptionViewModel extends ChangeNotifier {
  final SubscriptionRepository _subscriptionRepository;
  final SubscriptionMemberRepository _memberRepository;

  // 상태
  List<Subscription> _subscriptions = [];
  bool _isLoading = false;
  String? _errorMessage;
  SortType _sortType = SortType.date;

  // Getters
  List<Subscription> get subscriptions => _sortedSubscriptions;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  SortType get sortType => _sortType;

  List<Subscription> get _sortedSubscriptions {
    final sorted = List<Subscription>.from(_subscriptions);
    switch (_sortType) {
      case SortType.date:
        sorted.sort((a, b) => a.billingDay.compareTo(b.billingDay));
        break;
      case SortType.price:
        sorted.sort((a, b) => b.price.compareTo(a.price)); // 높은 가격 먼저
        break;
    }
    return sorted;
  }

  void setSortType(SortType type) {
    if (_sortType != type) {
      _sortType = type;
      notifyListeners();
    }
  }

  SubscriptionViewModel({
    required SubscriptionRepository subscriptionRepository,
    required SubscriptionMemberRepository memberRepository,
  })  : _subscriptionRepository = subscriptionRepository,
        _memberRepository = memberRepository;

  /// 내 구독 목록 로드
  Future<void> loadSubscriptions() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _subscriptions = await _subscriptionRepository.getMySubscriptions();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 구독 생성
  Future<Subscription?> createSubscription({
    required String serviceName,
    required int price,
    required int billingDay,
    int? billingMonth,
    BillingCycle billingCycle = BillingCycle.monthly,
    String? category,
    String? colorHex,
    String? memo,
    required bool isOwner,
    int? memberCount,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final subscription = await _subscriptionRepository.createSubscription(
        serviceName: serviceName,
        price: price,
        billingDay: billingDay,
        billingMonth: billingMonth,
        billingCycle: billingCycle.name,
        category: category,
        colorHex: colorHex,
        memo: memo,
      );

      if (isOwner && memberCount != null && memberCount > 1) {
        final shareAmount = price ~/ memberCount;
        await _memberRepository.createMember(
          subscriptionId: subscription.id,
          memberName: '나',
          shareAmount: shareAmount,
        );
        for (int i = 2; i <= memberCount; i++) {
          await _memberRepository.createMember(
            subscriptionId: subscription.id,
            memberName: '파티원 $i',
            shareAmount: shareAmount,
          );
        }
      } else if (!isOwner) {
        await _memberRepository.createMember(
          subscriptionId: subscription.id,
          memberName: '나',
          shareAmount: price,
        );
      }

      // 결제일 알림 예약 (ViewModel이 날짜 계산)
      await _scheduleBillingReminder(subscription);

      // 목록 갱신
      await loadSubscriptions();
      return subscription;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// 구독 삭제
  Future<bool> deleteSubscription(String subscriptionId) async {
    try {
      // 알림 취소
      await AppNotificationService.instance.notificationService.cancelNotification(subscriptionId.hashCode);

      await _subscriptionRepository.deleteSubscription(subscriptionId);
      _subscriptions.removeWhere((s) => s.id == subscriptionId);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// 결제일 알림 예약 (ViewModel이 날짜 계산 담당)
  Future<void> _scheduleBillingReminder(Subscription subscription) async {
    final now = DateTime.now();
    final scheduledDate = _calculateReminderDate(subscription, now);
    final formattedPrice = _formatCurrency(subscription.price);
    final cycleText = subscription.billingCycle == BillingCycle.yearly ? '연간' : '월간';
    
    await AppNotificationService.instance.notificationService.scheduleNotification(
      id: subscription.id.hashCode,
      title: '💳 내일 결제일이에요!',
      body: '${subscription.serviceName} ($cycleText) 결제 예정 ($formattedPrice)',
      scheduledDate: scheduledDate,
      payload: 'subscription:${subscription.id}',
      repeat: subscription.billingCycle == BillingCycle.monthly, // 매월만 반복
    );
  }

  /// 결제일 하루 전 날짜 계산
  DateTime _calculateReminderDate(Subscription subscription, DateTime now) {
    final billingDay = subscription.billingDay;
    
    if (subscription.billingCycle == BillingCycle.yearly) {
      // 매년 결제: 특정 월/일
      final billingMonth = subscription.billingMonth ?? now.month;
      return _getPreviousDay(now.year, billingMonth, billingDay, now, isYearly: true);
    } else {
      // 매월 결제
      return _getPreviousDay(now.year, now.month, billingDay, now, isYearly: false);
    }
  }

  /// 결제일 하루 전 날짜 반환 (월 경계 처리)
  DateTime _getPreviousDay(int year, int month, int day, DateTime now, {required bool isYearly}) {
    // 해당 월의 마지막 날 계산
    final lastDayOfMonth = DateTime(year, month + 1, 0).day;
    final actualDay = day > lastDayOfMonth ? lastDayOfMonth : day;
    
    // 결제일
    final billingDate = DateTime(year, month, actualDay);
    
    // 하루 전 (전날)
    final reminderDate = billingDate.subtract(const Duration(days: 1));
    
    // 오전 9시로 설정
    var scheduled = DateTime(reminderDate.year, reminderDate.month, reminderDate.day, 9, 0);
    
    // 이미 지난 날짜면 다음 주기로
    if (scheduled.isBefore(now)) {
      if (isYearly) {
        // 내년으로
        scheduled = DateTime(year + 1, month, actualDay).subtract(const Duration(days: 1));
        scheduled = DateTime(scheduled.year, scheduled.month, scheduled.day, 9, 0);
      } else {
        // 다음 달로
        final nextMonth = month == 12 ? 1 : month + 1;
        final nextYear = month == 12 ? year + 1 : year;
        final nextLastDay = DateTime(nextYear, nextMonth + 1, 0).day;
        final nextActualDay = day > nextLastDay ? nextLastDay : day;
        final nextBillingDate = DateTime(nextYear, nextMonth, nextActualDay);
        final nextReminderDate = nextBillingDate.subtract(const Duration(days: 1));
        scheduled = DateTime(nextReminderDate.year, nextReminderDate.month, nextReminderDate.day, 9, 0);
      }
    }
    
    return scheduled;
  }

  /// 모든 구독에 대한 알림 재등록 (앱 시작 시 호출)
  Future<void> rescheduleAllNotifications() async {
    for (final subscription in _subscriptions) {
      await _scheduleBillingReminder(subscription);
    }
  }

  String _formatCurrency(int amount) {
    return '₩${amount.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}';
  }

  /// 구독 + 멤버 조회
  Future<SubscriptionWithMembers?> getSubscriptionWithMembers(
      String subscriptionId) async {
    final subscription =
        await _subscriptionRepository.getSubscriptionById(subscriptionId);
    if (subscription == null) return null;

    final members =
        await _memberRepository.getMembersBySubscriptionId(subscriptionId);
    return SubscriptionWithMembers(
      subscription: subscription,
      members: members,
    );
  }
}

class SubscriptionWithMembers {
  final Subscription subscription;
  final List<SubscriptionMember> members;

  const SubscriptionWithMembers({
    required this.subscription,
    required this.members,
  });
}
