import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Card 1 in the Learning Overview section:
/// Displays enrolled subject count with a soft lavender book icon container.
class EnrolledSubjectsCard extends StatelessWidget {
  final int subjectCount;
  final bool isLoading;
  final VoidCallback? onTap;

  const EnrolledSubjectsCard({
    Key? key,
    required this.subjectCount,
    this.isLoading = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
          // Pastel icon container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF), // Light lavender
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF7C3AED), // Purple
                size: 22,
              ),
            ),
          ),
          const SizedBox(height: 18),
          // Large subject count
          isLoading
              ? const SizedBox(
                  height: 38,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                  ),
                )
              : Text(
                  subjectCount.toString(),
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.5,
                  ),
                ),
          const SizedBox(height: 6),
          // Supporting label
          Text(
            'Enrolled Subjects',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Card 2 in the Learning Overview section:
/// Displays test completion percentage, slim purple progress bar, and assigned count.
class TestCompletionCard extends StatelessWidget {
  final int percentage;
  final int completedTests;
  final int assignedTests;

  const TestCompletionCard({
    Key? key,
    this.percentage = 60,
    this.completedTests = 6,
    this.assignedTests = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double progress = (assignedTests > 0)
        ? (completedTests / assignedTests).clamp(0.0, 1.0)
        : (percentage / 100.0).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Pastel icon container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF), // Light lavender
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Icon(
                Icons.assignment_turned_in_outlined,
                color: Color(0xFF7C3AED), // Purple
                size: 22,
              ),
            ),
          ),
          const SizedBox(height: 18),
          // Large completion percentage
          Text(
            '$percentage%',
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Test Completion',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 10),
          // Slim purple progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)),
            ),
          ),
          const SizedBox(height: 6),
          // Supporting text
          Text(
            '$completedTests of $assignedTests assigned',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}
