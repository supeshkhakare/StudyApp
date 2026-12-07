import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/api_study_plan_model.dart';
import '../../../../data/models/planner_config_model.dart';
import 'schedule_task_card.dart';

class DailyTimetableView extends StatefulWidget {
  final List<ApiDayPlan> dailyTimetable;

  const DailyTimetableView({
    super.key,
    required this.dailyTimetable,
  });

  @override
  State<DailyTimetableView> createState() => _DailyTimetableViewState();
}

class _DailyTimetableViewState extends State<DailyTimetableView> {
  int _selectedDayIndex = 0;
  final Map<String, bool> _completedMap = {};

  IconData _getSubjectIcon(String subject) {
    final lower = subject.toLowerCase();
    if (lower.contains('java') || lower.contains('python') || lower.contains('code')) {
      return Icons.code_rounded;
    } else if (lower.contains('dbms') || lower.contains('data') || lower.contains('sql')) {
      return Icons.dns_rounded;
    } else if (lower.contains('operating') || lower.contains('network') || lower.contains('os')) {
      return Icons.developer_board_rounded;
    }
    return Icons.menu_book_rounded;
  }

  Color _getSubjectIconColor(String subject) {
    final lower = subject.toLowerCase();
    if (lower.contains('java')) return const Color(0xFFD97706);
    if (lower.contains('dbms')) return const Color(0xFF7C3AED);
    if (lower.contains('operating') || lower.contains('os')) return const Color(0xFF059669);
    return const Color(0xFF2563EB);
  }

  Color _getSubjectIconBg(String subject) {
    final lower = subject.toLowerCase();
    if (lower.contains('java')) return const Color(0xFFFEF3C7);
    if (lower.contains('dbms')) return const Color(0xFFEDE9FE);
    if (lower.contains('operating') || lower.contains('os')) return const Color(0xFFD1FAE5);
    return const Color(0xFFDBEAFE);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.dailyTimetable.isEmpty) return const SizedBox.shrink();

    final safeIndex = _selectedDayIndex.clamp(0, widget.dailyTimetable.length - 1);
    final currentDayPlan = widget.dailyTimetable[safeIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_rounded,
                  color: Color(0xFF6C3AED),
                  size: 19,
                ),
                const SizedBox(width: 8),
                Text(
                  'Daily Timetable',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
            Text(
              '${currentDayPlan.day}, ${currentDayPlan.date}',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Date selector horizontal chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: List.generate(widget.dailyTimetable.length, (idx) {
              final dayPlan = widget.dailyTimetable[idx];
              final isSelected = idx == safeIndex;
              final shortDate = dayPlan.date.length >= 5 ? dayPlan.date.substring(5) : dayPlan.date;

              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () => setState(() => _selectedDayIndex = idx),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF7C3AED) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF7C3AED) : const Color(0xFFE2E8F0),
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: const Color(0xFF7C3AED).withValues(alpha: 0.25),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      children: [
                        Text(
                          dayPlan.day.length > 3 ? dayPlan.day.substring(0, 3) : dayPlan.day,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? Colors.white : const Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          shortDate,
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white.withValues(alpha: 0.9) : const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        const SizedBox(height: 14),

        // Session list for the selected day with breaks
        if (currentDayPlan.sessions.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                'No sessions scheduled for this day.',
                style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF94A3B8)),
              ),
            ),
          )
        else
          ..._buildSessionItems(currentDayPlan.sessions),
      ],
    );
  }

  List<Widget> _buildSessionItems(List<ApiStudySession> sessions) {
    final List<Widget> list = [];

    for (int i = 0; i < sessions.length; i++) {
      final session = sessions[i];
      final isCompleted = _completedMap[session.id] ?? (session.status == 'completed');

      // Schedule Task Card
      final taskItem = ScheduleTaskItem(
        id: session.id,
        subject: session.subject,
        timeRange: '${session.startTime} – ${session.endTime}',
        topic: session.sessionType == 'revision' ? 'Revision: ${session.topic}' : session.topic,
        durationMinutes: session.duration,
        priority: '${session.priority} Priority',
        iconColor: _getSubjectIconColor(session.subject),
        iconBgColor: _getSubjectIconBg(session.subject),
        icon: _getSubjectIcon(session.subject),
        isCompleted: isCompleted,
      );

      list.add(
        ScheduleTaskCard(
          key: ValueKey('session_${session.id}'),
          task: taskItem,
          onCompletionChanged: (val) {
            setState(() {
              _completedMap[session.id] = val ?? false;
            });
          },
        ),
      );

      // If session specifies a break_after, show break card
      if (session.breakAfter > 0 && i < sessions.length - 1) {
        final breakItem = ScheduleTaskItem(
          id: 'break_${session.id}',
          subject: 'Break Time',
          timeRange: '',
          topic: 'Relax and recharge',
          durationMinutes: session.breakAfter,
          iconColor: const Color(0xFF4F46E5),
          iconBgColor: const Color(0xFFF1F5F9),
          icon: Icons.local_cafe_rounded,
          isBreak: true,
        );
        list.add(
          ScheduleTaskCard(
            key: ValueKey('break_${session.id}'),
            task: breakItem,
            onCompletionChanged: (_) {},
          ),
        );
      }
    }

    return list;
  }
}
