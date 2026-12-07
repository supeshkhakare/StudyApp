import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../view_model/providers/auth_provider.dart';
import '../../../view_model/providers/study_provider.dart';
import '../../../view_model/providers/nav_provider.dart';
import '../../../data/models/planner_config_model.dart';
import 'widgets/planner_app_bar.dart';
import 'widgets/planner_header_card.dart';
import 'widgets/planner_card_section.dart';
import 'widgets/subject_config_row.dart';
import 'widgets/exam_date_selector.dart';
import 'widgets/study_time_settings_view.dart';
import 'widgets/available_days_selector.dart';
import 'widgets/syllabus_topics_input_view.dart';
import 'widgets/generate_study_plan_button.dart';
import 'creating_study_plan_screen.dart';

/// AI Study Planner Screen
/// Matches Reference Image 1 with responsive support, NextLearn styling, and Provider state
class AIStudyPlannerScreen extends StatefulWidget {
  const AIStudyPlannerScreen({super.key});

  @override
  State<AIStudyPlannerScreen> createState() => _AIStudyPlannerScreenState();
}

class _AIStudyPlannerScreenState extends State<AIStudyPlannerScreen> {
  final List<PlannerSubjectConfig> _subjects = [];
  final TextEditingController _syllabusController = TextEditingController();

  DateTime _examDate = DateTime(2026, 11, 15);
  int _availableHours = 3;
  TimeOfDay _startTime = const TimeOfDay(hour: 18, minute: 0); // 6:00 PM
  int _sessionDuration = 45; // 45 min
  int _breakDuration = 10; // 10 min
  final Set<String> _availableDays = {'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'};

  bool _initializedFromProvider = false;

  @override
  void initState() {
    super.initState();
    _initDefaultSubjects();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchSubjectsIfNeeded();
    });
  }

  void _initDefaultSubjects() {
    _subjects.addAll([
      PlannerSubjectConfig(
        name: 'Java',
        difficulty: SubjectDifficulty.medium,
        preparationPercentage: 70,
      ),
      PlannerSubjectConfig(
        name: 'DBMS',
        difficulty: SubjectDifficulty.hard,
        preparationPercentage: 30,
      ),
      PlannerSubjectConfig(
        name: 'Operating Systems',
        difficulty: SubjectDifficulty.medium,
        preparationPercentage: 50,
      ),
    ]);
  }

  void _fetchSubjectsIfNeeded() {
    final studyProvider = Provider.of<StudyProvider>(context, listen: false);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    if (studyProvider.subjects.isEmpty && !studyProvider.isLoading) {
      final semester = authProvider.user?.semester ?? 6;
      studyProvider.initializeData(semester);
    } else if (studyProvider.subjects.isNotEmpty && !_initializedFromProvider) {
      _initializedFromProvider = true;
    }
  }

  @override
  void dispose() {
    _syllabusController.dispose();
    super.dispose();
  }

  void _addNewSubject() {
    setState(() {
      _subjects.add(
        PlannerSubjectConfig(
          name: '',
          difficulty: SubjectDifficulty.medium,
          preparationPercentage: 50,
        ),
      );
    });
  }

  void _removeSubject(int index) {
    if (_subjects.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('At least one subject is required for study planning.'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    setState(() {
      _subjects.removeAt(index);
    });
  }

  bool _isFormValid() {
    return _subjects.any((s) => s.name.trim().isNotEmpty) && _availableDays.isNotEmpty;
  }

  Future<void> _handleGeneratePlan() async {
    if (!_isFormValid()) return;

    final validSubjects = _subjects
        .where((s) => s.name.trim().isNotEmpty)
        .toList();

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CreatingStudyPlanScreen(
          subjects: validSubjects,
          examDate: _examDate,
          availableHours: _availableHours,
          startTime: _startTime,
          sessionDuration: _sessionDuration,
          breakDuration: _breakDuration,
          availableDays: _availableDays,
          optionalTopics: _syllabusController.text.trim().isNotEmpty
              ? _syllabusController.text.trim()
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideScreen = constraints.maxWidth > 768;
            final horizontalPadding = isWideScreen ? 32.0 : 16.0;
            final maxFormWidth = isWideScreen ? 620.0 : double.infinity;

            return Column(
              children: [
                // Top App Bar
                PlannerAppBar(
                  onBackTap: () {
                    context.read<NavProvider>().setIndex(0);
                  },
                  onCalendarTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Saved study calendars will appear here.'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),

                // Scrollable Form matching Reference Image 1
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      4,
                      horizontalPadding,
                      120, // Leave room above bottom navigation bar
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxFormWidth),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Top Header Card ──────────────────────────────
                            const PlannerHeaderCard(),

                            const SizedBox(height: 16),

                            // ── 1. Subjects Section ──────────────────────────
                            PlannerCardSection(
                              icon: Icons.layers_rounded,
                              iconColor: const Color(0xFF6C3AED),
                              iconBgColor: const Color(0xFFEDE9FE),
                              title: 'Subjects',
                              subtitle: 'Add your subjects with difficulty level and preparation status',
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Subject rows
                                  ...List.generate(_subjects.length, (index) {
                                    final config = _subjects[index];
                                    return SubjectConfigRow(
                                      key: ValueKey('subject_${config.hashCode}_$index'),
                                      config: config,
                                      onNameChanged: (val) {
                                        config.name = val;
                                      },
                                      onDifficultyChanged: (diff) {
                                        setState(() {
                                          config.difficulty = diff;
                                        });
                                      },
                                      onPercentageChanged: (pct) {
                                        config.preparationPercentage = pct;
                                      },
                                      onDelete: () => _removeSubject(index),
                                    );
                                  }),

                                  const SizedBox(height: 4),

                                  // "+ Add Subject" pill button
                                  InkWell(
                                    onTap: _addNewSubject,
                                    borderRadius: BorderRadius.circular(10),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFAF5FF),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: const Color(0xFFDDD6FE),
                                          width: 1.2,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.add_rounded,
                                            size: 16,
                                            color: Color(0xFF6C3AED),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Add Subject',
                                            style: GoogleFonts.inter(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF6C3AED),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // ── 2. Exam Date Section ─────────────────────────
                            PlannerCardSection(
                              icon: Icons.calendar_month_rounded,
                              iconColor: const Color(0xFF6C3AED),
                              iconBgColor: const Color(0xFFEDE9FE),
                              title: 'Exam Date',
                              subtitle: 'Select your exam date',
                              child: ExamDateSelector(
                                selectedDate: _examDate,
                                onDateSelected: (newDate) {
                                  setState(() => _examDate = newDate);
                                },
                              ),
                            ),

                            // ── 3. Study Time Settings Section ───────────────
                            PlannerCardSection(
                              icon: Icons.access_time_rounded,
                              iconColor: const Color(0xFF6C3AED),
                              iconBgColor: const Color(0xFFEDE9FE),
                              title: 'Study Time Settings',
                              subtitle: 'Set your daily study plan preferences',
                              child: StudyTimeSettingsView(
                                availableHours: _availableHours,
                                onAvailableHoursChanged: (hrs) {
                                  _availableHours = hrs;
                                },
                                startTime: _startTime,
                                onStartTimeChanged: (time) {
                                  setState(() => _startTime = time);
                                },
                                sessionDuration: _sessionDuration,
                                onSessionDurationChanged: (dur) {
                                  _sessionDuration = dur;
                                },
                                breakDuration: _breakDuration,
                                onBreakDurationChanged: (dur) {
                                  _breakDuration = dur;
                                },
                              ),
                            ),

                            // ── 4. Available Study Days Section ──────────────
                            PlannerCardSection(
                              icon: Icons.calendar_view_week_rounded,
                              iconColor: const Color(0xFF6C3AED),
                              iconBgColor: const Color(0xFFEDE9FE),
                              title: 'Available Study Days',
                              subtitle: 'Select the days you can study',
                              child: AvailableDaysSelector(
                                selectedDays: _availableDays,
                                onDayToggled: (day) {
                                  setState(() {
                                    if (_availableDays.contains(day)) {
                                      if (_availableDays.length > 1) {
                                        _availableDays.remove(day);
                                      }
                                    } else {
                                      _availableDays.add(day);
                                    }
                                  });
                                },
                              ),
                            ),

                            // ── 5. Optional Syllabus Topics Section ──────────
                            PlannerCardSection(
                              icon: Icons.article_outlined,
                              iconColor: const Color(0xFF6C3AED),
                              iconBgColor: const Color(0xFFEDE9FE),
                              title: 'Optional Syllabus Topics',
                              subtitle: 'Add specific topics for each subject (optional)',
                              child: SyllabusTopicsInputView(
                                controller: _syllabusController,
                                onChanged: (_) => setState(() {}),
                              ),
                            ),

                            const SizedBox(height: 8),

                            // ── 6. Generate Study Plan Button ────────────────
                            GenerateStudyPlanButton(
                              isEnabled: _isFormValid(),
                              isLoading: false,
                              onPressed: _handleGeneratePlan,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
