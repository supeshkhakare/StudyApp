import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/generated_study_plan_model.dart';

/// Sprint Card matching reference screenshot:
/// - Soft pastel icon container on the left
/// - Sprint title (e.g. "Sprint 1")
/// - Status badge:
///    * "Completed" -> light green pill `#DCFCE7` with green text `#15803D`
///    * "In Progress" -> light blue pill `#EFF6FF` with blue text `#2563EB`
///    * "Upcoming" -> light gray pill `#F1F5F9` with slate text `#64748B`
/// - Subject name and unit/topic range (e.g. "Cloud Computing – Unit 1 & 2")
/// - Sprint duration, topic count, and allocated hours (e.g. "4 Days • 12 Topics • 8 Hours")
/// - Right-chevron icon indicating clickable card
class StudySprintCard extends StatelessWidget {
  final StudySprint sprint;
  final VoidCallback? onTap;

  const StudySprintCard({
    super.key,
    required this.sprint,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFF1F5F9),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF64748B).withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Pastel icon container
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: sprint.iconBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Icon(
                      sprint.icon,
                      color: sprint.iconColor,
                      size: 22,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // Sprint Information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Sprint Title & Status Badge
                      Row(
                        children: [
                          Text(
                            sprint.title,
                            style: GoogleFonts.inter(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildStatusBadge(sprint.status),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // Subject & Unit Range
                      Text(
                        sprint.unitTopicRange,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF334155),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 5),

                      // Meta details: "4 Days • 12 Topics • 8 Hours"
                      Text(
                        '${sprint.days} Days  •  ${sprint.topicCount} Topics  •  ${sprint.allocatedHours} Hours',
                        style: GoogleFonts.inter(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Right Chevron
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFCBD5E1),
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(SprintStatus status) {
    Color bg;
    Color textColor;
    String label;

    switch (status) {
      case SprintStatus.completed:
        bg = const Color(0xFFDCFCE7); // light pastel green
        textColor = const Color(0xFF15803D); // forest green
        label = 'Completed';
        break;
      case SprintStatus.inProgress:
        bg = const Color(0xFFDBEAFE); // light pastel blue
        textColor = const Color(0xFF1D4ED8); // deep blue
        label = 'In Progress';
        break;
      case SprintStatus.upcoming:
        bg = const Color(0xFFF1F5F9); // cool gray
        textColor = const Color(0xFF64748B); // muted slate
        label = 'Upcoming';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}
