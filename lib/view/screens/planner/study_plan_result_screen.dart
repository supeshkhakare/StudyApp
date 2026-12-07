import 'package:flutter/material.dart';
import '../../../data/models/generated_study_plan_model.dart';
import '../../../data/models/api_study_plan_model.dart';
import 'widgets/result_top_header.dart';
import 'widgets/result_progress_card.dart';
import 'widgets/plan_warnings_card.dart';
import 'widgets/plan_overview_card.dart';
import 'widgets/daily_timetable_view.dart';
import 'widgets/weekly_timetable_section.dart';
import 'widgets/subject_summary_section.dart';
import 'widgets/upcoming_exam_bottom_card.dart';

// Re-export models so existing references remain valid
export '../../../data/models/generated_study_plan_model.dart';
export '../../../data/models/api_study_plan_model.dart';

/// NextLearn AI Study Plan Result Screen:
/// Displays real FastAPI Study Planner backend response:
/// - Warnings card (if any)
/// - Plan Overview (start & end dates, total study minutes, total sessions)
/// - Today's Plan banner card with real study time and completion tracking
/// - Daily Timetable grouped by date with topics, time ranges, priorities, and status
/// - Weekly Timetable with subject minutes and daily session breakdowns
/// - Subject Summary with exam dates, priorities, session counts, coverage %
/// - Upcoming Exam bottom card
class StudyPlanResultScreen extends StatefulWidget {
  final GeneratedStudyPlan? plan;
  final ApiStudyPlan? apiPlan;
  final List<String> warnings;

  const StudyPlanResultScreen({
    super.key,
    this.plan,
    this.apiPlan,
    this.warnings = const [],
  });

  @override
  State<StudyPlanResultScreen> createState() => _StudyPlanResultScreenState();
}

class _StudyPlanResultScreenState extends State<StudyPlanResultScreen> {
  @override
  Widget build(BuildContext context) {
    final apiPlan = widget.apiPlan;

    // Calculate progress from first day or overall plan
    final firstDaySessions = apiPlan?.dailyTimetable.isNotEmpty == true
        ? apiPlan!.dailyTimetable.first.sessions
        : <ApiStudySession>[];

    final totalTasks = firstDaySessions.isNotEmpty ? firstDaySessions.length : 5;
    final completedTasks = firstDaySessions.where((s) => s.status == 'completed').length;
    final progressPercent = totalTasks > 0 ? ((completedTasks / totalTasks) * 100).round() : 0;

    // Compute today study time string
    final todayStudyMinutes = apiPlan?.dailyTimetable.isNotEmpty == true
        ? apiPlan!.dailyTimetable.first.totalMinutes
        : (widget.plan?.totalStudyHours ?? 3) * 60;

    final studyHours = todayStudyMinutes ~/ 60;
    final studyMins = todayStudyMinutes % 60;
    final studyTimeStr = studyHours > 0 ? '${studyHours}h ${studyMins.toString().padLeft(2, '0')}m' : '${studyMins}m';

    // Upcoming exam info from subject summary or fallback
    String upcomingSubject = 'Exam';
    String upcomingDate = '15 Nov 2026';
    int daysLeft = 5;
    int syllabusPercent = 30;

    if (apiPlan?.subjectSummary.isNotEmpty == true) {
      final firstSub = apiPlan!.subjectSummary.first;
      upcomingSubject = firstSub.subject;
      upcomingDate = firstSub.examDate;
      daysLeft = firstSub.daysUntilExam;
      syllabusPercent = firstSub.coveragePercent;
    } else if (widget.plan != null) {
      upcomingSubject = widget.plan!.upcomingExamSubject;
      upcomingDate = widget.plan!.upcomingExamDate;
      daysLeft = widget.plan!.upcomingExamDaysLeft;
      syllabusPercent = widget.plan!.upcomingExamSyllabusPercent;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideScreen = constraints.maxWidth > 768;
            final maxContentWidth = isWideScreen ? 620.0 : double.infinity;
            final horizontalPadding = isWideScreen ? 32.0 : 16.0;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                8,
                horizontalPadding,
                110, // Leave room above bottom navbar
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxContentWidth),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── 1. Top Header ─────────────────────────────────────
                      ResultTopHeader(
                        onBack: () => Navigator.of(context).pop(),
                      ),

                      const SizedBox(height: 14),

                      // ── 2. Warnings Card (if backend returned warnings) ──
                      if (widget.warnings.isNotEmpty)
                        PlanWarningsCard(warnings: widget.warnings),

                      // ── 3. Plan Overview (Start, End, Total Hours, Sessions)
                      if (apiPlan != null)
                        PlanOverviewCard(plan: apiPlan),

                      // ── 4. Today's Plan Purple Gradient Card ──────────────
                      ResultProgressCard(
                        studyTimeText: studyTimeStr,
                        completedTasks: completedTasks,
                        totalTasks: totalTasks,
                        progressPercent: progressPercent,
                      ),

                      const SizedBox(height: 22),

                      // ── 5. Daily Timetable Section ────────────────────────
                      if (apiPlan != null && apiPlan.dailyTimetable.isNotEmpty)
                        DailyTimetableView(dailyTimetable: apiPlan.dailyTimetable),

                      const SizedBox(height: 22),

                      // ── 6. Weekly Timetable Section ───────────────────────
                      if (apiPlan != null && apiPlan.weeklyTimetable.isNotEmpty)
                        WeeklyTimetableSection(weeklyTimetable: apiPlan.weeklyTimetable),

                      const SizedBox(height: 22),

                      // ── 7. Subject Summary Section ────────────────────────
                      if (apiPlan != null && apiPlan.subjectSummary.isNotEmpty)
                        SubjectSummarySection(summaries: apiPlan.subjectSummary),

                      const SizedBox(height: 14),

                      // ── 8. Bottom Upcoming Exam Card ──────────────────────
                      UpcomingExamBottomCard(
                        subjectName: upcomingSubject,
                        examDate: upcomingDate,
                        daysLeft: daysLeft,
                        syllabusPercentage: syllabusPercent,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$upcomingSubject Exam syllabus details coming soon!'),
                              duration: const Duration(seconds: 2),
                              backgroundColor: const Color(0xFF1E293B),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
