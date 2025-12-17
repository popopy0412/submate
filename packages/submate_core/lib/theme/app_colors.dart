import 'package:flutter/material.dart';

/// 앱 전역 색상 정의
abstract class AppColors {
  // 기본 브랜드 컬러
  static const Color primary = Color(0xFF1A237E); // Deep Blue
  static const Color accent = Color(0xFFFFC107); // Gold
  static const Color background = Color(0xFFF5F5F5); // Off-white

  // 로그인 화면 그라디언트
  static const Color gradientStart = Color(0xFF141E30);
  static const Color gradientEnd = Color(0xFF243B55);

  // 아바타 색상
  static const Color avatarBlue = Color(0xFF1A237E);
  static const Color avatarGreen = Color(0xFF2E7D32);
  static const Color avatarPurple = Color(0xFF6A1B9A);
  static const Color avatarOrange = Color(0xFFF57C00);

  static const Map<String, Color> avatarColors = {
    'avatar_blue': avatarBlue,
    'avatar_green': avatarGreen,
    'avatar_purple': avatarPurple,
    'avatar_orange': avatarOrange,
  };
}

