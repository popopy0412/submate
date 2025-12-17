// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardSummaryImpl _$$DashboardSummaryImplFromJson(
        Map<String, dynamic> json) =>
    _$DashboardSummaryImpl(
      totalMonthlyExpense: (json['total_monthly_expense'] as num).toInt(),
      categoryExpenses: Map<String, int>.from(json['category_expenses'] as Map),
    );

Map<String, dynamic> _$$DashboardSummaryImplToJson(
        _$DashboardSummaryImpl instance) =>
    <String, dynamic>{
      'total_monthly_expense': instance.totalMonthlyExpense,
      'category_expenses': instance.categoryExpenses,
    };
