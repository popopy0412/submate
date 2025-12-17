import 'package:flutter/material.dart';
import 'package:submate_data/submate_data.dart' as data;

/// 앱 레벨 알림 서비스 (화면 이동 처리)
class AppNotificationService {
  static final AppNotificationService _instance = AppNotificationService._();
  static AppNotificationService get instance => _instance;

  AppNotificationService._();

  final data.NotificationService _notificationService = data.NotificationService();
  GlobalKey<NavigatorState>? _navigatorKey;

  data.NotificationService get notificationService => _notificationService;

  /// 초기화 (navigatorKey 필요)
  Future<void> initialize(GlobalKey<NavigatorState> navigatorKey) async {
    _navigatorKey = navigatorKey;
    await _notificationService.initialize(onTap: _handleNotificationTap);
  }

  /// 알림 탭 시 화면 이동 처리
  void _handleNotificationTap(String? payload) {
    if (payload == null || _navigatorKey?.currentContext == null) return;

    // payload 형식: "subscription:구독ID"
    if (payload.startsWith('subscription:')) {
      final subscriptionId = payload.replaceFirst('subscription:', '');
      _navigateToSubscriptionDetail(subscriptionId);
    }
  }

  void _navigateToSubscriptionDetail(String subscriptionId) {
    // Navigator를 통해 상세 화면으로 이동
    // 실제 구현은 main.dart에서 navigatorKey를 전달받아 처리
    _navigatorKey?.currentState?.pushNamed(
      '/subscription/$subscriptionId',
    );
  }

  /// 권한 요청 (delegate)
  Future<bool> requestPermission() => _notificationService.requestPermission();

  /// 테스트 알림
  Future<void> showTestNotification() async {
    await _notificationService.showNotification(
      id: 0,
      title: '🔔 SubMate 알림 테스트',
      body: '알림이 정상적으로 작동합니다!',
    );
  }
}
