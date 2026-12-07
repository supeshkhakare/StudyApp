import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

/// Side-by-side Progress Cards:
/// 1. Current Streak: Flame icon with warm orange accent, streak value, "Current streak"
/// 2. Solved Challenges: Trophy icon with purple accent, solved count, "Solved challenges"
class POTDStatsCards extends StatelessWidget {
  final int streakDays;
  final int solvedCount;
  final bool isLoading;

  const POTDStatsCards({
    super.key,
    required this.streakDays,
    required this.solvedCount,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ── Streak Card ─────────────────────────────────────────────────────
        Expanded(
          child: _StatCard(
            badgeIcon: Icons.local_fire_department_rounded,
            badgeColor: const Color(0xFFF97316),
            badgeBgColor: const Color(0xFFFFF3E0),
            badgeTitle: 'STREAK',
            value: '$streakDays days',
            label: 'Current streak',
            isLoading: isLoading,
          ),
        ),

        const SizedBox(width: 14),

        // ── Solved Challenges Card ──────────────────────────────────────────
        Expanded(
          child: _StatCard(
            badgeIcon: Icons.emoji_events_rounded,
            badgeColor: const Color(0xFF7C3AED),
            badgeBgColor: const Color(0xFFEDE9FE),
            badgeTitle: 'SOLVED',
            value: '$solvedCount',
            label: 'Solved challenges',
            isLoading: isLoading,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData badgeIcon;
  final Color badgeColor;
  final Color badgeBgColor;
  final String badgeTitle;
  final String value;
  final String label;
  final bool isLoading;

  const _StatCard({
    required this.badgeIcon,
    required this.badgeColor,
    required this.badgeBgColor,
    required this.badgeTitle,
    required this.value,
    required this.label,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Tag: Small Icon + Uppercase Label
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: badgeBgColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    badgeIcon,
                    color: badgeColor,
                    size: 13,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                badgeTitle,
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Main Stat Value
          if (isLoading)
            Container(
              height: 26,
              width: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(6),
              ),
            )
          else
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: AppColors.textPrimary,
                letterSpacing: -0.4,
              ),
            ),

          const SizedBox(height: 3),

          // Bottom Description Label
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
