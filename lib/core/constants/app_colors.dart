import 'package:flutter/material.dart';

/// Centralized color palette for NextLearn.
/// All colors extracted from the reference design screenshot.
class AppColors {
  AppColors._();

  // ── Primary — Purple / Violet ─────────────────────────────────────────────
  static const Color primary      = Color(0xFF6C3AED); // vibrant violet
  static const Color primaryDark  = Color(0xFF4F46E5); // deep indigo
  static const Color primaryLight = Color(0xFFEDE9FE); // lavender tint

  // ── Header gradient ───────────────────────────────────────────────────────
  static const List<Color> headerGradient = [Color(0xFF7C3AED), Color(0xFF4338CA)];

  // ── Accent — Orange (active nav, action highlights) ───────────────────────
  static const Color accent      = Color(0xFFF97316);
  static const Color accentLight = Color(0xFFFFF3E0);

  // ── Background ────────────────────────────────────────────────────────────
  static const Color bgPrimary  = Color(0xFFF5F3FF); // soft lavender-gray
  static const Color bgSurface  = Color(0xFFFFFFFF); // white cards
  static const Color bgInput    = Color(0xFFF1F0FF); // form fields

  // ── Text ─────────────────────────────────────────────────────────────────
  static const Color textPrimary    = Color(0xFF1A1033); // deep navy
  static const Color textSecondary  = Color(0xFF6B7280); // cool gray
  static const Color textMuted      = Color(0xFF9CA3AF); // light gray
  static const Color textWhite      = Color(0xFFFFFFFF);
  static const Color textWhiteSoft  = Color(0xCCFFFFFF); // 80% white

  // ── Status ────────────────────────────────────────────────────────────────
  static const Color success      = Color(0xFF10B981);
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color error        = Color(0xFFEF4444);
  static const Color errorLight   = Color(0xFFFEE2E2);
  static const Color warning      = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);

  // ── Icon accent backgrounds (used in Explore tiles, account settings) ─────
  static const Color iconPink      = Color(0xFFEC4899);
  static const Color iconPinkBg    = Color(0xFFFCE7F3);
  static const Color iconOrange    = Color(0xFFF97316);
  static const Color iconOrangeBg  = Color(0xFFFFF3E0);
  static const Color iconBlue      = Color(0xFF3B82F6);
  static const Color iconBlueBg    = Color(0xFFDBEAFE);
  static const Color iconGreen     = Color(0xFF10B981);
  static const Color iconGreenBg   = Color(0xFFD1FAE5);
  static const Color iconViolet    = Color(0xFF7C3AED);
  static const Color iconVioletBg  = Color(0xFFEDE9FE);
  static const Color iconRed       = Color(0xFFEF4444);
  static const Color iconRedBg     = Color(0xFFFEE2E2);

  // ── Borders / Dividers ────────────────────────────────────────────────────
  static const Color border      = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color divider     = Color(0xFFF3F4F6);
}
