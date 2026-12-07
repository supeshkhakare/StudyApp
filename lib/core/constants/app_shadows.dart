import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Reusable shadow definitions for NextLearn.
class AppShadows {
  AppShadows._();

  /// Standard white card shadow — very subtle
  static const BoxShadow card = BoxShadow(
    color: Color(0x0C1A1033),
    blurRadius: 16,
    spreadRadius: 0,
    offset: Offset(0, 4),
  );

  /// Elevated card — slightly stronger
  static const BoxShadow cardElevated = BoxShadow(
    color: Color(0x181A1033),
    blurRadius: 24,
    spreadRadius: 0,
    offset: Offset(0, 8),
  );

  /// Purple glow — for primary buttons and FAB
  static BoxShadow primaryGlow = BoxShadow(
    color: AppColors.primary.withOpacity(0.35),
    blurRadius: 16,
    spreadRadius: 0,
    offset: const Offset(0, 6),
  );

  /// Bottom navigation bar shadow
  static const BoxShadow navBar = BoxShadow(
    color: Color(0x181A1033),
    blurRadius: 24,
    spreadRadius: 0,
    offset: Offset(0, -6),
  );

  /// Gradient header bottom shadow — gives depth above content
  static const BoxShadow header = BoxShadow(
    color: Color(0x286C3AED),
    blurRadius: 24,
    spreadRadius: 0,
    offset: Offset(0, 8),
  );
}
