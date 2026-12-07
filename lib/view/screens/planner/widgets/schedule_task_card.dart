import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/planner_config_model.dart';

class ScheduleTaskCard extends StatelessWidget {
  final ScheduleTaskItem task;
  final ValueChanged<bool?> onCompletionChanged;

  const ScheduleTaskCard({
    super.key,
    required this.task,
    required this.onCompletionChanged,
  });

  Color _getPriorityBg(String priority) {
    if (priority.contains('High')) {
      return const Color(0xFFFEE2E2); // pastel red/pink
    } else if (priority.contains('Low')) {
      return const Color(0xFFFEF3C7); // pastel yellow/amber
    }
    return const Color(0xFFDBEAFE); // pastel blue
  }

  Color _getPriorityTextColor(String priority) {
    if (priority.contains('High')) {
      return const Color(0xFFEF4444);
    } else if (priority.contains('Low')) {
      return const Color(0xFFD97706);
    }
    return const Color(0xFF2563EB);
  }

  Color _getLeftBarColor() {
    if (task.subject.contains('Java')) {
      return const Color(0xFF3B82F6); // blue left border
    } else if (task.subject.contains('DBMS')) {
      return const Color(0xFFEF4444); // red left border
    } else if (task.subject.contains('Operating')) {
      return const Color(0xFF10B981); // green left border
    } else if (task.subject.contains('Revision')) {
      return const Color(0xFFF59E0B); // amber left border
    }
    return const Color(0xFF7C3AED);
  }

  @override
  Widget build(BuildContext context) {
    if (task.isBreak) {
      // Break Time Card: soft subtle banner
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF1F5F9)),
        ),
        child: Row(
          children: [
            // Coffee cup icon
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE9FE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Icon(
                  Icons.local_cafe_rounded,
                  color: Color(0xFF6C3AED),
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.subject,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  Text(
                    task.topic,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: Color(0xFF94A3B8),
                ),
                const SizedBox(width: 4),
                Text(
                  '${task.durationMinutes} min',
                  style: GoogleFonts.inter(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    // Main subject session card
    final leftBorderColor = _getLeftBarColor();
    final priorityBg = _getPriorityBg(task.priority);
    final priorityText = _getPriorityTextColor(task.priority);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left colored stripe accent (Blue for Java, Red for DBMS, Green for OS, Amber for Revision)
            Container(
              width: 4.5,
              color: leftBorderColor,
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Subject illustration or icon container
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: task.iconBgColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: task.iconColor.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          task.icon,
                          color: task.iconColor,
                          size: 26,
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Subject details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (task.timeRange.isNotEmpty)
                            Text(
                              task.timeRange,
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF94A3B8),
                              ),
                            ),
                          const SizedBox(height: 2),
                          Text(
                            task.subject,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF0F172A),
                              letterSpacing: -0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            task.topic,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF64748B),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          // Priority pill badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
                            decoration: BoxDecoration(
                              color: priorityBg,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              task.priority,
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: priorityText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Duration and completion check icon
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time_rounded,
                              size: 13,
                              color: Color(0xFF94A3B8),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${task.durationMinutes} min',
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Checkbox or Completed circle
                        InkWell(
                          onTap: () => onCompletionChanged(!task.isCompleted),
                          borderRadius: BorderRadius.circular(12),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: task.isCompleted ? const Color(0xFF10B981) : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: task.isCompleted ? const Color(0xFF10B981) : const Color(0xFFCBD5E1),
                                width: 1.6,
                              ),
                            ),
                            child: task.isCompleted
                                ? const Center(
                                    child: Icon(
                                      Icons.check_rounded,
                                      size: 14,
                                      color: Colors.white,
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
