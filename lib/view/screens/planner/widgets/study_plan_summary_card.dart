import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Plan summary card slightly overlapping the purple header:
/// - Rounded white surface with soft shadow
/// - Top row: Calendar icon in pastel lavender container, "X Days Plan", and "X Subjects" pill badge
/// - Bottom summary: Total Study Time (with clock icon) and Daily Average
class StudyPlanSummaryCard extends StatelessWidget {
  final String duration;
  final String durationUnit;
  final int subjectCount;
  final int totalStudyHours;
  final int dailyAverageHours;

  const StudyPlanSummaryCard({
    super.key,
    required this.duration,
    required this.durationUnit,
    required this.subjectCount,
    required this.totalStudyHours,
    required this.dailyAverageHours,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E1B4B).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: const Color(0xFF64748B).withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── Top Row: Icon + Title + Subjects Badge ────────────────────────
          Row(
            children: [
              // Calendar icon in pastel lavender container
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E8FF), // soft lavender
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(
                    Icons.calendar_month_outlined,
                    color: Color(0xFF7C3AED),
                    size: 22,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              // "15 Days Plan"
              Expanded(
                child: Text(
                  '$duration $durationUnit Plan',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.3,
                  ),
                ),
              ),

              // "3 Subjects" badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9), // light cool gray pill
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '$subjectCount Subjects',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF475569),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ── Divider ───────────────────────────────────────────────────────
          const Divider(
            color: Color(0xFFF1F5F9),
            height: 1,
            thickness: 1,
          ),

          const SizedBox(height: 16),

          // ── Bottom Summary Row: Total Study Time | Daily Average ──────────
          Row(
            children: [
              // Total Study Time
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Study Time',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 18,
                          color: Color(0xFF0F172A),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$totalStudyHours Hours',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF0F172A),
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Vertical subtle separator
              Container(
                height: 38,
                width: 1,
                color: const Color(0xFFF1F5F9),
              ),

              const SizedBox(width: 20),

              // Daily Average
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Average',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF94A3B8),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$dailyAverageHours Hours',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF0F172A),
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
