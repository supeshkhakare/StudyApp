import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum TimelineStepStatus {
  pending,
  inProgress,
  completed,
}

class TimelineStepData {
  final String title;
  final String subtitle;
  final TimelineStepStatus status;

  TimelineStepData({
    required this.title,
    required this.subtitle,
    required this.status,
  });
}

/// Generation Timeline vertical steps matching the reference screenshot:
/// 1. Reading syllabus for X subjects
/// 2. Estimating study time
/// 3. Distributing plan across X duration
/// 4. Finalizing your roadmap
class GenerationTimeline extends StatelessWidget {
  final List<TimelineStepData> steps;

  const GenerationTimeline({
    super.key,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column for icon indicator and connecting line
              Column(
                children: [
                  _buildStatusIndicator(step.status),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 1.5,
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        color: step.status == TimelineStepStatus.completed
                            ? const Color(0xFFC4B5FD)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                ],
              ),

              const SizedBox(width: 16),

              // Title and Subtitle
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: GoogleFonts.inter(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: step.status == TimelineStepStatus.pending
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF0F172A),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        step.subtitle,
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildStatusIndicator(TimelineStepStatus status) {
    switch (status) {
      case TimelineStepStatus.completed:
        return Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: Color(0xFFEDE9FE),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.check_rounded,
              color: Color(0xFF7C3AED),
              size: 16,
            ),
          ),
        );

      case TimelineStepStatus.inProgress:
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF7C3AED),
              width: 2.2,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withValues(alpha: 0.25),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)),
              ),
            ),
          ),
        );

      case TimelineStepStatus.pending:
        return Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFCBD5E1),
              width: 1.5,
            ),
          ),
        );
    }
  }
}
