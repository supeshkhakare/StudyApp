import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Centralized typography system using Inter via google_fonts.
class AppTextStyles {
  AppTextStyles._();

  // ── Display / Headings ────────────────────────────────────────────────────
  static TextStyle get display => GoogleFonts.inter(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
        height: 1.1,
      );

  static TextStyle get h1 => GoogleFonts.inter(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        letterSpacing: -0.5,
      );

  static TextStyle get h2 => GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle get h3 => GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle get h4 => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  // ── Body ──────────────────────────────────────────────────────────────────
  static TextStyle get bodyLg => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      );

  static TextStyle get body => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      );

  static TextStyle get bodySm => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      );

  // ── Label / Caption ───────────────────────────────────────────────────────
  static TextStyle get label => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.textMuted,
        letterSpacing: 0.8,
      );

  static TextStyle get caption => GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: AppColors.textMuted,
      );

  // ── Button ────────────────────────────────────────────────────────────────
  static TextStyle get button => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      );

  // ── White variants (for use on gradient headers) ──────────────────────────
  static TextStyle get displayWhite =>
      display.copyWith(color: AppColors.textWhite, fontSize: 28);

  static TextStyle get h1White =>
      h1.copyWith(color: AppColors.textWhite);

  static TextStyle get h2White =>
      h2.copyWith(color: AppColors.textWhite);

  static TextStyle get bodyWhite =>
      body.copyWith(color: AppColors.textWhiteSoft);

  static TextStyle get bodySmWhite =>
      bodySm.copyWith(color: AppColors.textWhiteSoft);

  static TextStyle get labelWhite =>
      label.copyWith(color: AppColors.textWhite.withOpacity(0.7));
}
