import 'package:flutter/material.dart';

enum SubjectDifficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard');

  final String label;
  const SubjectDifficulty(this.label);
}

class PlannerSubjectConfig {
  String name;
  SubjectDifficulty difficulty;
  int preparationPercentage;

  PlannerSubjectConfig({
    required this.name,
    this.difficulty = SubjectDifficulty.medium,
    this.preparationPercentage = 50,
  });
}

class ScheduleTaskItem {
  final String id;
  final String subject;
  final String timeRange;
  final String topic;
  final int durationMinutes;
  final String priority; // 'High Priority', 'Medium Priority', 'Low Priority'
  final Color iconColor;
  final Color iconBgColor;
  final IconData icon;
  final bool isBreak;
  bool isCompleted;

  ScheduleTaskItem({
    required this.id,
    required this.subject,
    required this.timeRange,
    required this.topic,
    required this.durationMinutes,
    this.priority = 'Medium Priority',
    required this.iconColor,
    required this.iconBgColor,
    required this.icon,
    this.isBreak = false,
    this.isCompleted = false,
  });
}
