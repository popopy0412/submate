import 'package:intl/intl.dart';

/// 화폐 관련 유틸
class CurrencyUtils {
  static final _formatter = NumberFormat('#,###', 'ko_KR');

  /// 원화 표기 (예: 15000 → ₩15,000)
  static String formatKRW(int amount) => '₩${_formatter.format(amount)}';

  /// 숫자만 포맷 (예: 15000 → 15,000)
  static String formatNumber(int amount) => _formatter.format(amount);
}

