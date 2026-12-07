import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Test Center Progress Card matching reference:
/// - Vibrant purple outer rounded container `#7C3AED` with soft shadow
/// - Heading: "Test Center" in bold white
/// - Subtitle: "Track your test completion progress" in soft white
/// - Inset white card:
///    - Left side:
///       * "Your Test Progress" in muted gray
///       * Big percentage: "60%" in bold navy `#0F172A`
///       * Horizontal purple progress bar
///       * "6 of 10 assigned tests completed" in small muted gray
///    - Right side:
///       * Synchronized circular progress indicator with percentage in center
class TestCenterProgressCard extends StatelessWidget {
  final int percentage;
  final int completedTests;
  final int assignedTests;

  const TestCenterProgressCard({
    super.key,
    required this.percentage,
    required this.completedTests,
    required this.assignedTests,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = assignedTests > 0
        ? (completedTests / assignedTests).clamp(0.0, 1.0)
        : (percentage / 100.0).clamp(0.0, 1.0);

    final int displayPercent = assignedTests > 0
        ? (progress * 100).round()
        : percentage;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF7C3AED), // vibrant purple
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Text
          Text(
            'Test Center',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Track your test completion progress',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),

          const SizedBox(height: 18),

          // Inset White Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left Side: Metrics, Bar, and Subtext
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Test Progress',
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$displayPercent%',
                        style: GoogleFonts.inter(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF0F172A),
                          letterSpacing: -0.8,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          backgroundColor: const Color(0xFFF1F5F9),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF7C3AED),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$completedTests of $assignedTests assigned tests completed',
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                // Right Side: Circular Progress Indicator
                SizedBox(
                  width: 68,
                  height: 68,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 64,
                        height: 64,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 5.5,
                          backgroundColor: const Color(0xFFF3E8FF), // pastel lavender track
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF7C3AED), // vibrant purple
                          ),
                        ),
                      ),
                      Text(
                        '$displayPercent%',
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
