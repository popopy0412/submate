import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_summary.freezed.dart';
part 'dashboard_summary.g.dart';

/// 대시보드 요약 정보 모델
@Freezed(toJson: true, fromJson: true)
class DashboardSummary with _$DashboardSummary {
  const factory DashboardSummary({
    @JsonKey(name: 'total_monthly_expense') required int totalMonthlyExpense,
    @JsonKey(name: 'category_expenses') required Map<String, int> categoryExpenses,
  }) = _DashboardSummary;

  factory DashboardSummary.fromJson(Map<String, dynamic> json) => _$DashboardSummaryFromJson(json);
}
