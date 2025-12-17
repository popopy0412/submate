import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:submate_app/service/notification_service.dart';
import 'package:submate_app/view_model/home/dashboard_view_model.dart';
import 'package:submate_app/view_model/profile/profile_view_model.dart';
import 'package:submate_app/view_model/subscription/subscription_member_view_model.dart';
import 'package:submate_app/view_model/subscription/subscription_view_model.dart';
import 'package:submate_data/google_oauth_config.dart';
import 'package:submate_data/submate_data_service.dart';
import 'package:submate_data/configs/supabase_config.dart';

/// 앱 초기화 담당 클래스
class AppInitializer {
  AppInitializer._();

  static SubmateDataService? _dataService;
  static List<SingleChildWidget>? _providers;
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static SubmateDataService get dataService {
    if (_dataService == null) {
      throw StateError('AppInitializer.initialize()가 먼저 호출되어야 합니다.');
    }
    return _dataService!;
  }

  static List<SingleChildWidget> get providers {
    if (_providers == null) {
      throw StateError('Provider가 초기화되지 않았습니다.');
    }
    return _providers!;
  }

  /// 앱 초기화 (main에서 호출)
  static Future<void> initialize() async {
    // Flutter 바인딩 & 네이티브 스플래시 유지
    final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

    // DataService 초기화
    await _initDataService();

    // 알림 서비스 초기화 (navigatorKey 전달)
    await AppNotificationService.instance.initialize(navigatorKey);

    // Provider 초기화
    _initProviders();
  }

  static Future<void> _initDataService() async {
    // 환경변수 로드
    await dotenv.load();

    // DataService 초기화
    _dataService = await SubmateDataService.initialize(
      supabaseConfig: SupabaseConfig(
        url: dotenv.env['SUPABASE_URL'] ?? '',
        anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
        redirectTo: dotenv.env['SUPABASE_REDIRECT_TO'] ?? '',
      ),
      googleOAuthConfig: GoogleOAuthConfig(
        webClientId: dotenv.env['GOOGLE_OAUTH_WEB_CLIENT_ID'] ?? '',
        iosClientId: dotenv.env['GOOGLE_OAUTH_IOS_CLIENT_ID'] ?? '',
        androidClientId: dotenv.env['GOOGLE_OAUTH_ANDROID_CLIENT_ID'],
      ),
    );
  }

  static void _initProviders() {
    _providers = [
      Provider<SubmateDataService>.value(value: dataService),
      ChangeNotifierProvider<SubscriptionViewModel>(
        create: (_) => SubscriptionViewModel(
          subscriptionRepository: dataService.subscriptionRepository,
          memberRepository: dataService.subscriptionMemberRepository,
        ),
      ),
      ChangeNotifierProvider<SubscriptionMemberViewModel>(
        create: (_) => SubscriptionMemberViewModel(
          repository: dataService.subscriptionMemberRepository,
        ),
      ),
      ChangeNotifierProvider<DashboardViewModel>(
        create: (_) => DashboardViewModel(
          repository: dataService.dashboardRepository,
        ),
      ),
      ChangeNotifierProvider<ProfileViewModel>(
        create: (_) => ProfileViewModel(
          repository: dataService.profileRepository,
        ),
      ),
    ];
  }

  /// 네이티브 스플래시 제거 (초기화 완료 후 호출)
  static void removeSplash() {
    FlutterNativeSplash.remove();
  }
}
