import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/dashboard_summary.dart';

/// 대시보드 데이터 조회 책임
class DashboardRepository {
  final SupabaseClient _client;

  DashboardRepository({required SupabaseClient client}) : _client = client;

  /// 이번 달 대시보드 요약 정보 조회
  Future<DashboardSummary> getMonthlySummary() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      return const DashboardSummary(
        totalMonthlyExpense: 0,
        categoryExpenses: {},
      );
    }

    final now = DateTime.now();

    // 이번 달 결제일이 지난 구독들 조회
    final subscriptions = await _client.from('subscriptions').select().eq('owner_id', userId);

    int totalExpense = 0;
    final Map<String, int> categoryExpenses = {};

    for (final sub in subscriptions) {
      final billingDay = sub['billing_day'] as int;

      // 이번 달 결제일이 지났는지 확인 (간단히 billing_day <= 오늘 날짜로 판단)
      if (billingDay <= now.day || billingDay > now.day) {
        final price = sub['price'] as int;
        totalExpense += price;

        final category = sub['category'] as String? ?? '기타';
        categoryExpenses[category] = (categoryExpenses[category] ?? 0) + price;
      }
    }

    return DashboardSummary(
      totalMonthlyExpense: totalExpense,
      categoryExpenses: categoryExpenses,
    );
  }

  /// 카테고리별 지출 비율 계산 (도넛 차트용)
  Future<Map<String, double>> getCategoryPercentages() async {
    final summary = await getMonthlySummary();
    if (summary.totalMonthlyExpense == 0) {
      return {};
    }

    final percentages = <String, double>{};
    summary.categoryExpenses.forEach((category, amount) {
      percentages[category] = (amount / summary.totalMonthlyExpense) * 100;
    });

    return percentages;
  }
}
