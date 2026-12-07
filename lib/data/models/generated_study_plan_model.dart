import 'package:flutter/material.dart';
import 'planner_config_model.dart';

export 'planner_config_model.dart';

enum SprintStatus {
  completed,
  inProgress,
  upcoming,
}

class StudySprint {
  final int sprintNumber;
  final String title;
  final String subject;
  final String unitTopicRange;
  final int days;
  final int topicCount;
  final int allocatedHours;
  final SprintStatus status;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  StudySprint({
    required this.sprintNumber,
    required this.title,
    required this.subject,
    required this.unitTopicRange,
    required this.days,
    required this.topicCount,
    required this.allocatedHours,
    required this.status,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });
}

class SubjectTimeAllocation {
  final String subjectName;
  final int allocatedHours;
  final double percentage; // 0.0 to 1.0 (e.g. 0.40 = 40%)
  final Color accentColor;

  SubjectTimeAllocation({
    required this.subjectName,
    required this.allocatedHours,
    required this.percentage,
    required this.accentColor,
  });
}

class GeneratedStudyPlan {
  final List<String> subjects;
  final String duration;
  final String durationUnit;
  final DateTime createdAt;
  final int totalStudyHours;
  final int dailyAverageHours;
  final List<SubjectTimeAllocation> subjectDistributions;
  final List<StudySprint> sprints;
  final List<ScheduleTaskItem> todaySchedule;
  final String upcomingExamSubject;
  final String upcomingExamDate;
  final int upcomingExamDaysLeft;
  final int upcomingExamSyllabusPercent;

  GeneratedStudyPlan({
    required this.subjects,
    required this.duration,
    required this.durationUnit,
    required this.createdAt,
    required this.totalStudyHours,
    required this.dailyAverageHours,
    required this.subjectDistributions,
    required this.sprints,
    this.todaySchedule = const [],
    this.upcomingExamSubject = 'DBMS',
    this.upcomingExamDate = '15 Nov 2026',
    this.upcomingExamDaysLeft = 5,
    this.upcomingExamSyllabusPercent = 30,
  });

  /// Factory helper that computes coherent hours, subject percentages,
  /// sprint breakdowns, and daily schedule matching Reference Image 2
  factory GeneratedStudyPlan.create({
    required List<String> subjects,
    required String duration,
    required String durationUnit,
    List<PlannerSubjectConfig>? subjectConfigs,
    DateTime? examDate,
    String? startTimeString,
    int? sessionDurationMin,
    int? breakDurationMin,
  }) {
    final int durationNum = int.tryParse(duration) ?? 15;
    final bool isMonths = durationUnit.toLowerCase().contains('month');
    final int days = isMonths ? durationNum * 30 : durationNum;

    // Daily average is set sensibly (e.g. 2 hours/day)
    final int dailyAverage = 2;
    final int totalHours = days * dailyAverage;

    // Palette of accent colors for subjects
    final List<Color> colors = [
      const Color(0xFF7C3AED), // vibrant violet / purple
      const Color(0xFF2563EB), // vibrant blue
      const Color(0xFFEC4899), // vibrant pink / magenta
      const Color(0xFF059669), // emerald green
      const Color(0xFFD97706), // amber / orange
      const Color(0xFF0284C7), // sky blue
    ];

    final int subjectCount = subjects.isNotEmpty ? subjects.length : 1;

    // Distribute hours across subjects
    final List<SubjectTimeAllocation> distributions = [];
    int remainingHours = totalHours;

    for (int i = 0; i < subjects.length; i++) {
      final subject = subjects[i];
      final color = colors[i % colors.length];

      int allocated;
      if (i == subjects.length - 1) {
        allocated = remainingHours;
      } else {
        final weight = (subjects.length - i + 1);
        final totalWeights = (subjects.length * (subjects.length + 1)) ~/ 2 + subjects.length;
        allocated = ((totalHours * weight) / totalWeights).round();
        if (allocated < 1) allocated = 1;
        remainingHours -= allocated;
      }

      final percentage = totalHours > 0 ? (allocated / totalHours) : 0.0;
      distributions.add(
        SubjectTimeAllocation(
          subjectName: subject,
          allocatedHours: allocated,
          percentage: percentage,
          accentColor: color,
        ),
      );
    }

    // Palette for sprint icons
    final List<Map<String, dynamic>> sprintStyles = [
      {
        'icon': Icons.description_outlined,
        'color': const Color(0xFF2563EB),
        'bg': const Color(0xFFEFF6FF),
      },
      {
        'icon': Icons.psychology_outlined,
        'color': const Color(0xFFEC4899),
        'bg': const Color(0xFFFDF2F8),
      },
      {
        'icon': Icons.settings_outlined,
        'color': const Color(0xFF64748B),
        'bg': const Color(0xFFF1F5F9),
      },
      {
        'icon': Icons.dns_outlined,
        'color': const Color(0xFF7C3AED),
        'bg': const Color(0xFFEDE9FE),
      },
    ];

    // Build sprints from selected subjects
    final List<StudySprint> sprints = [];
    final int sprintDays = (days / subjectCount).clamp(1, 14).round();

    for (int i = 0; i < subjects.length; i++) {
      final subject = subjects[i];
      final style = sprintStyles[i % sprintStyles.length];
      final dist = distributions[i];

      SprintStatus status;
      if (i == 0) {
        status = SprintStatus.inProgress;
      } else {
        status = SprintStatus.upcoming;
      }

      sprints.add(
        StudySprint(
          sprintNumber: i + 1,
          title: 'Sprint ${i + 1}',
          subject: subject,
          unitTopicRange: '$subject – Unit 1 & 2',
          days: sprintDays,
          topicCount: 8 + (i * 2),
          allocatedHours: dist.allocatedHours,
          status: status,
          icon: style['icon'] as IconData,
          iconColor: style['color'] as Color,
          iconBgColor: style['bg'] as Color,
        ),
      );
    }

    // Determine upcoming exam info
    String examSub = 'DBMS';
    String examDateText = '15 Nov 2026';
    int daysLeft = 5;
    int syllabusPercent = 30;

    if (subjectConfigs != null && subjectConfigs.isNotEmpty) {
      examSub = subjectConfigs.first.name;
      syllabusPercent = subjectConfigs.first.preparationPercentage;
    } else if (subjects.isNotEmpty) {
      examSub = subjects.first;
    }

    if (examDate != null) {
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      examDateText = '${examDate.day} ${months[examDate.month - 1]} ${examDate.year}';
      final diff = examDate.difference(DateTime.now()).inDays;
      daysLeft = diff > 0 ? diff : 1;
    }

    // Build Today's Schedule matching Reference Image 2:
    // 1. Java (OOP & Inheritance) - Medium Priority - completed (checked)
    // 2. Break Time (Relax and recharge) - 10 min
    // 3. DBMS (Normalization) - High Priority - unchecked
    // 4. Break Time (Relax and recharge) - 10 min
    // 5. Operating Systems (Process Scheduling) - Medium Priority - unchecked
    // 6. Break Time (Relax and recharge) - 10 min
    // 7. Revision (Quick daily recap) - Low Priority - unchecked

    final List<ScheduleTaskItem> schedule = [];
    final List<String> subs = subjects.isNotEmpty ? subjects : ['Java', 'DBMS', 'Operating Systems'];

    // Item 1
    schedule.add(
      ScheduleTaskItem(
        id: '1',
        subject: subs.isNotEmpty ? subs[0] : 'Java',
        timeRange: '6:00 PM – 6:45 PM',
        topic: 'OOP & Inheritance',
        durationMinutes: sessionDurationMin ?? 45,
        priority: 'Medium Priority',
        iconColor: const Color(0xFFD97706),
        iconBgColor: const Color(0xFFEFF6FF),
        icon: Icons.coffee_rounded, // or coffee cup / java logo
        isCompleted: true,
      ),
    );

    // Break 1
    schedule.add(
      ScheduleTaskItem(
        id: 'break_1',
        subject: 'Break Time',
        timeRange: '',
        topic: 'Relax and recharge',
        durationMinutes: breakDurationMin ?? 10,
        iconColor: const Color(0xFF4F46E5),
        iconBgColor: const Color(0xFFF1F5F9),
        icon: Icons.local_cafe_rounded,
        isBreak: true,
      ),
    );

    // Item 2
    schedule.add(
      ScheduleTaskItem(
        id: '2',
        subject: subs.length > 1 ? subs[1] : 'DBMS',
        timeRange: '6:55 PM – 7:40 PM',
        topic: 'Normalization',
        durationMinutes: sessionDurationMin ?? 45,
        priority: 'High Priority',
        iconColor: const Color(0xFF7C3AED),
        iconBgColor: const Color(0xFFFDF2F8),
        icon: Icons.dns_rounded,
        isCompleted: false,
      ),
    );

    // Break 2
    schedule.add(
      ScheduleTaskItem(
        id: 'break_2',
        subject: 'Break Time',
        timeRange: '',
        topic: 'Relax and recharge',
        durationMinutes: breakDurationMin ?? 10,
        iconColor: const Color(0xFF4F46E5),
        iconBgColor: const Color(0xFFF1F5F9),
        icon: Icons.local_cafe_rounded,
        isBreak: true,
      ),
    );

    // Item 3
    schedule.add(
      ScheduleTaskItem(
        id: '3',
        subject: subs.length > 2 ? subs[2] : 'Operating Systems',
        timeRange: '7:50 PM – 8:35 PM',
        topic: 'Process Scheduling',
        durationMinutes: sessionDurationMin ?? 45,
        priority: 'Medium Priority',
        iconColor: const Color(0xFF059669),
        iconBgColor: const Color(0xFFECFDF5),
        icon: Icons.developer_board_rounded,
        isCompleted: false,
      ),
    );

    // Break 3
    schedule.add(
      ScheduleTaskItem(
        id: 'break_3',
        subject: 'Break Time',
        timeRange: '',
        topic: 'Relax and recharge',
        durationMinutes: breakDurationMin ?? 10,
        iconColor: const Color(0xFF4F46E5),
        iconBgColor: const Color(0xFFF1F5F9),
        icon: Icons.local_cafe_rounded,
        isBreak: true,
      ),
    );

    // Item 4: Revision
    schedule.add(
      ScheduleTaskItem(
        id: '4',
        subject: 'Revision',
        timeRange: '8:45 PM – 9:00 PM',
        topic: 'Quick daily recap',
        durationMinutes: 15,
        priority: 'Low Priority',
        iconColor: const Color(0xFFD97706),
        iconBgColor: const Color(0xFFFEF3C7),
        icon: Icons.menu_book_rounded,
        isCompleted: false,
      ),
    );

    return GeneratedStudyPlan(
      subjects: subjects,
      duration: duration,
      durationUnit: durationUnit,
      createdAt: DateTime.now(),
      totalStudyHours: totalHours,
      dailyAverageHours: dailyAverage,
      subjectDistributions: distributions,
      sprints: sprints,
      todaySchedule: schedule,
      upcomingExamSubject: examSub,
      upcomingExamDate: examDateText,
      upcomingExamDaysLeft: daysLeft,
      upcomingExamSyllabusPercent: syllabusPercent,
    );
  }
}
