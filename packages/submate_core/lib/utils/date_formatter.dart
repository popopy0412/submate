import 'package:intl/intl.dart';

/// 날짜 포맷 유틸
class DateFormatter {
  /// 예: 2025-12-17 → 2025년 12월 17일
  static String toKoreanDate(DateTime date) {
    return DateFormat('yyyy년 M월 d일', 'ko_KR').format(date);
  }

  /// 예: 2025-12-17 → 12/17
  static String toShortDate(DateTime date) {
    return DateFormat('M/d').format(date);
  }

  /// 예: 2025-12-17 → 2025-12-17
  static String toIsoDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }
}

