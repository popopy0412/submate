import 'package:flutter/foundation.dart';
import 'package:submate_data/submate_data.dart';

/// 대시보드 관련 ViewModel
class DashboardViewModel extends ChangeNotifier {
  final DashboardRepository _repository;

  // 상태
  DashboardSummary? _summary;
  Map<String, double> _categoryPercentages = {};
  bool _isLoading = false;

  // Getters
  DashboardSummary? get summary => _summary;
  Map<String, double> get categoryPercentages => _categoryPercentages;
  bool get isLoading => _isLoading;

  DashboardViewModel({required DashboardRepository repository})
      : _repository = repository;

  /// 대시보드 데이터 로드
  Future<void> loadDashboard() async {
    _isLoading = true;
    notifyListeners();

    try {
      _summary = await _repository.getMonthlySummary();
      _categoryPercentages = await _repository.getCategoryPercentages();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
