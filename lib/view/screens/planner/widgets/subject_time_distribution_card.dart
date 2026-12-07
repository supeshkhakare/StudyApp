import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/generated_study_plan_model.dart';

/// Subject-wise Time Distribution card:
/// - Rounded white surface with soft border and shadow
/// - Title: "Subject-wise Time Distribution"
/// - List of selected subjects with colored circle, name, allocated hours (e.g. "12 hrs"),
///   horizontal progress bar, and percentage label (e.g. "40%")
class SubjectTimeDistributionCard extends StatelessWidget {
  final List<SubjectTimeAllocation> distributions;

  const SubjectTimeDistributionCard({
    super.key,
    required this.distributions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFF1F5F9),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Text(
            'Subject-wise Time Distribution',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
              letterSpacing: -0.3,
            ),
          ),

          const SizedBox(height: 18),

          // Distribution Rows
          ...distributions.map((item) {
            final int percentInt = (item.percentage * 100).round();

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row: Dot + Name + Hours
                  Row(
                    children: [
                      // Colored circle indicator
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: item.accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),

                      const SizedBox(width: 10),

                      // Subject Name
                      Expanded(
                        child: Text(
                          item.subjectName,
                          style: GoogleFonts.inter(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1E293B),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),

                      // Allocated Hours (e.g. "12 hrs")
                      Text(
                        '${item.allocatedHours} hrs',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Row: Progress Bar + Percentage
                  Row(
                    children: [
                      // Linear progress bar
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: item.percentage.clamp(0.0, 1.0),
                            minHeight: 6,
                            backgroundColor: const Color(0xFFF1F5F9),
                            valueColor: AlwaysStoppedAnimation<Color>(item.accentColor),
                          ),
                        ),
                      ),

                      const SizedBox(width: 14),

                      // Percentage label
                      SizedBox(
                        width: 38,
                        child: Text(
                          '$percentInt%',
                          textAlign: TextAlign.right,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: item.accentColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
