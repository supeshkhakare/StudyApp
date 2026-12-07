library;

/// API Models for FastAPI Study Planner
/// Matching the FastAPI OpenAPI schema (/generate-study-plan)

class SubjectInputModel {
  final String name;
  final dynamic difficulty; // int (0-100) or 'Easy', 'Medium', 'Hard'
  final num preparation; // 0-100 (%)
  final String examDate; // YYYY-MM-DD
  final List<String>? topics;

  SubjectInputModel({
    required this.name,
    required this.difficulty,
    required this.preparation,
    required this.examDate,
    this.topics,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'name': name,
      'difficulty': difficulty,
      'preparation': preparation,
      'exam_date': examDate,
    };
    if (topics != null && topics!.isNotEmpty) {
      map['topics'] = topics;
    }
    return map;
  }
}

class StudyPlanRequestModel {
  final List<SubjectInputModel> subjects;
  final num availableHoursPerDay;
  final String studyStartTime; // HH:MM
  final int sessionDuration; // minutes
  final int breakDuration; // minutes
  final List<String> availableDays;
  final String? startDate; // YYYY-MM-DD

  StudyPlanRequestModel({
    required this.subjects,
    required this.availableHoursPerDay,
    this.studyStartTime = '18:00',
    this.sessionDuration = 45,
    this.breakDuration = 10,
    required this.availableDays,
    this.startDate,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'subjects': subjects.map((s) => s.toJson()).toList(),
      'available_hours_per_day': availableHoursPerDay,
      'study_start_time': studyStartTime,
      'session_duration': sessionDuration,
      'break_duration': breakDuration,
      'available_days': availableDays,
    };
    if (startDate != null && startDate!.isNotEmpty) {
      map['start_date'] = startDate;
    }
    return map;
  }
}

class ApiStudySession {
  final String id;
  final String date;
  final String day;
  final String subject;
  final String topic;
  final String sessionType; // 'study' or 'revision'
  final String startTime;
  final String endTime;
  final int duration;
  final int breakAfter;
  final String priority; // 'High', 'Medium', 'Low'
  final String status; // 'pending' or 'completed'

  ApiStudySession({
    required this.id,
    required this.date,
    required this.day,
    required this.subject,
    required this.topic,
    required this.sessionType,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.breakAfter,
    required this.priority,
    this.status = 'pending',
  });

  factory ApiStudySession.fromJson(Map<String, dynamic> json) { 
    return ApiStudySession(
      id: json['id']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      day: json['day']?.toString() ?? '',
      subject: json['subject']?.toString() ?? '',
      topic: json['topic']?.toString() ?? '',
      sessionType: json['session_type']?.toString() ?? 'study',
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
      duration: (json['duration'] as num?)?.toInt() ?? 0,
      breakAfter: (json['break_after'] as num?)?.toInt() ?? 0,
      priority: json['priority']?.toString() ?? 'Medium',
      status: json['status']?.toString() ?? 'pending',
    );
  }
}

class ApiDayPlan {
  final String date;
  final String day;
  final int totalMinutes;
  final List<ApiStudySession> sessions;

  ApiDayPlan({
    required this.date,
    required this.day,
    required this.totalMinutes,
    required this.sessions,
  });

  factory ApiDayPlan.fromJson(Map<String, dynamic> json) {
    return ApiDayPlan(
      date: json['date']?.toString() ?? '',
      day: json['day']?.toString() ?? '',
      totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
      sessions: (json['sessions'] as List<dynamic>?)
              ?.map((s) => ApiStudySession.fromJson(s as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class ApiWeekPlan {
  final int weekNumber;
  final String weekStart;
  final String weekEnd;
  final int totalMinutes;
  final int totalSessions;
  final Map<String, int> subjectMinutes;
  final List<ApiDayPlan> days;

  ApiWeekPlan({
    required this.weekNumber,
    required this.weekStart,
    required this.weekEnd,
    required this.totalMinutes,
    required this.totalSessions,
    required this.subjectMinutes,
    required this.days,
  });

  factory ApiWeekPlan.fromJson(Map<String, dynamic> json) {
    final subMap = <String, int>{};
    if (json['subject_minutes'] is Map) {
      (json['subject_minutes'] as Map).forEach((k, v) {
        subMap[k.toString()] = (v as num?)?.toInt() ?? 0;
      });
    }

    return ApiWeekPlan(
      weekNumber: (json['week_number'] as num?)?.toInt() ?? 1,
      weekStart: json['week_start']?.toString() ?? '',
      weekEnd: json['week_end']?.toString() ?? '',
      totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
      totalSessions: (json['total_sessions'] as num?)?.toInt() ?? 0,
      subjectMinutes: subMap,
      days: (json['days'] as List<dynamic>?)
              ?.map((d) => ApiDayPlan.fromJson(d as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class ApiSubjectSummary {
  final String subject;
  final String examDate;
  final int daysUntilExam;
  final double priorityScore;
  final String priority; // 'High', 'Medium', 'Low'
  final int studySessions;
  final int revisionSessions;
  final int allocatedMinutes;
  final int recommendedMinutes;
  final int coveragePercent;

  ApiSubjectSummary({
    required this.subject,
    required this.examDate,
    required this.daysUntilExam,
    required this.priorityScore,
    required this.priority,
    required this.studySessions,
    required this.revisionSessions,
    required this.allocatedMinutes,
    required this.recommendedMinutes,
    required this.coveragePercent,
  });

  factory ApiSubjectSummary.fromJson(Map<String, dynamic> json) {
    return ApiSubjectSummary(
      subject: json['subject']?.toString() ?? '',
      examDate: json['exam_date']?.toString() ?? '',
      daysUntilExam: (json['days_until_exam'] as num?)?.toInt() ?? 0,
      priorityScore: (json['priority_score'] as num?)?.toDouble() ?? 0.0,
      priority: json['priority']?.toString() ?? 'Medium',
      studySessions: (json['study_sessions'] as num?)?.toInt() ?? 0,
      revisionSessions: (json['revision_sessions'] as num?)?.toInt() ?? 0,
      allocatedMinutes: (json['allocated_minutes'] as num?)?.toInt() ?? 0,
      recommendedMinutes: (json['recommended_minutes'] as num?)?.toInt() ?? 0,
      coveragePercent: (json['coverage_percent'] as num?)?.toInt() ?? 0,
    );
  }
}

class ApiStudyPlan {
  final String startDate;
  final String endDate;
  final int totalStudyMinutes;
  final int totalSessions;
  final List<ApiStudySession> sessions;
  final List<ApiDayPlan> dailyTimetable;
  final List<ApiWeekPlan> weeklyTimetable;
  final List<ApiSubjectSummary> subjectSummary;

  ApiStudyPlan({
    required this.startDate,
    required this.endDate,
    required this.totalStudyMinutes,
    required this.totalSessions,
    required this.sessions,
    required this.dailyTimetable,
    required this.weeklyTimetable,
    required this.subjectSummary,
  });

  factory ApiStudyPlan.fromJson(Map<String, dynamic> json) {
    return ApiStudyPlan(
      startDate: json['start_date']?.toString() ?? '',
      endDate: json['end_date']?.toString() ?? '',
      totalStudyMinutes: (json['total_study_minutes'] as num?)?.toInt() ?? 0,
      totalSessions: (json['total_sessions'] as num?)?.toInt() ?? 0,
      sessions: (json['sessions'] as List<dynamic>?)
              ?.map((s) => ApiStudySession.fromJson(s as Map<String, dynamic>))
              .toList() ??
          [],
      dailyTimetable: (json['daily_timetable'] as List<dynamic>?)
              ?.map((d) => ApiDayPlan.fromJson(d as Map<String, dynamic>))
              .toList() ??
          [],
      weeklyTimetable: (json['weekly_timetable'] as List<dynamic>?)
              ?.map((w) => ApiWeekPlan.fromJson(w as Map<String, dynamic>))
              .toList() ??
          [],
      subjectSummary: (json['subject_summary'] as List<dynamic>?)
              ?.map((s) => ApiSubjectSummary.fromJson(s as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

class ApiStudyPlanResponse {
  final String status;
  final ApiStudyPlan plan;
  final List<String> warnings;

  ApiStudyPlanResponse({
    required this.status,
    required this.plan,
    required this.warnings,
  });

  factory ApiStudyPlanResponse.fromJson(Map<String, dynamic> json) {
    return ApiStudyPlanResponse(
      status: json['status']?.toString() ?? 'success',
      plan: ApiStudyPlan.fromJson(json['plan'] as Map<String, dynamic>),
      warnings: (json['warnings'] as List<dynamic>?)
              ?.map((w) => w.toString())
              .toList() ??
          [],
    );
  }
}

class ApiErrorDetail {
  final String? field;
  final String message;

  ApiErrorDetail({
    this.field,
    required this.message,
  });
}

class ApiPlanException implements Exception {
  final String message;
  final int? statusCode;
  final List<ApiErrorDetail> errors;

  ApiPlanException({
    required this.message,
    this.statusCode,
    this.errors = const [],
  });

  @override
  String toString() => message;
}
