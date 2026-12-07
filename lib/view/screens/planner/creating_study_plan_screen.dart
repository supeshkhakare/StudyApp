import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'widgets/plan_loading_app_bar.dart';
import 'widgets/generation_timeline.dart';
import 'widgets/ai_generation_illustration.dart';
import 'widgets/generation_tip_card.dart';
import 'study_plan_result_screen.dart';
import '../../../view_model/providers/study_plan_provider.dart';

/// Screen displayed when creating/generating an AI study plan
class CreatingStudyPlanScreen extends StatefulWidget {
  final List<PlannerSubjectConfig> subjects;
  final DateTime examDate;
  final int availableHours;
  final TimeOfDay startTime;
  final int sessionDuration;
  final int breakDuration;
  final Set<String> availableDays;
  final String? optionalTopics;

  const CreatingStudyPlanScreen({
    super.key,
    required this.subjects,
    required this.examDate,
    required this.availableHours,
    required this.startTime,
    required this.sessionDuration,
    required this.breakDuration,
    required this.availableDays,
    this.optionalTopics,
  });

  @override
  State<CreatingStudyPlanScreen> createState() => _CreatingStudyPlanScreenState();
}

class _CreatingStudyPlanScreenState extends State<CreatingStudyPlanScreen> {
  int _currentStage = 0;
  double _progressPercentage = 0.20;
  Timer? _stageTimer;

  @override
  void initState() {
    super.initState();
    _startAnimation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _executeApiCall();
    });
  }

  @override
  void dispose() {
    _stageTimer?.cancel();
    super.dispose();
  }

  void _startAnimation() {
    _stageTimer = Timer.periodic(const Duration(milliseconds: 700), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        if (_currentStage < 3) {
          _currentStage++;
          _progressPercentage = (_currentStage + 1) * 0.24;
        }
      });
    });
  }

  Future<void> _executeApiCall() async {
    final provider = context.read<StudyPlanProvider>();

    final success = await provider.generatePlan(
      subjects: widget.subjects,
      examDate: widget.examDate,
      availableHoursPerDay: widget.availableHours,
      startTime: widget.startTime,
      sessionDuration: widget.sessionDuration,
      breakDuration: widget.breakDuration,
      availableDays: widget.availableDays,
      optionalTopicsText: widget.optionalTopics,
    );

    if (!mounted) return;

    if (success && provider.plan != null) {
      _stageTimer?.cancel();
      setState(() {
        _currentStage = 3;
        _progressPercentage = 1.0;
      });

      await Future.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;

      // Navigate to results screen with real API response
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => StudyPlanResultScreen(
            apiPlan: provider.plan,
            warnings: provider.warnings,
          ),
        ),
      );
    }
  }

  Future<bool> _handleWillPop() async {
    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Cancel Generation?',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Your AI study plan is currently being generated. Are you sure you want to go back?',
          style: GoogleFonts.inter(fontSize: 13.5, color: const Color(0xFF64748B)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep Waiting'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            child: const Text('Cancel Plan'),
          ),
        ],
      ),
    );

    return shouldCancel ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudyPlanProvider>();
    final hasError = provider.errorMessage != null;

    final subjectCount = widget.subjects.where((s) => s.name.trim().isNotEmpty).length;

    final steps = [
      TimelineStepData(
        title: 'Connecting to FastAPI Planner for $subjectCount subjects',
        subtitle: 'Formatting parameters and exam deadlines...',
        status: _currentStage > 0
            ? TimelineStepStatus.completed
            : (_currentStage == 0
                ? TimelineStepStatus.inProgress
                : TimelineStepStatus.pending),
      ),
      TimelineStepData(
        title: 'Estimating coverage & revision sessions',
        subtitle: 'Balancing ${widget.availableHours}h daily across active days...',
        status: _currentStage > 1
            ? TimelineStepStatus.completed
            : (_currentStage == 1
                ? TimelineStepStatus.inProgress
                : TimelineStepStatus.pending),
      ),
      TimelineStepData(
        title: 'Generating daily and weekly timetable',
        subtitle: 'Scheduling ${widget.sessionDuration}m sessions with ${widget.breakDuration}m breaks...',
        status: _currentStage > 2
            ? TimelineStepStatus.completed
            : (_currentStage == 2
                ? TimelineStepStatus.inProgress
                : TimelineStepStatus.pending),
      ),
      TimelineStepData(
        title: 'Finalizing personalized study plan',
        subtitle: 'Synthesizing recommendations & warnings...',
        status: _currentStage >= 3
            ? TimelineStepStatus.inProgress
            : TimelineStepStatus.pending,
      ),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final canLeave = await _handleWillPop();
        if (canLeave && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFBFBFE),
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWideScreen = constraints.maxWidth > 768;
              final horizontalPadding = isWideScreen ? 32.0 : 20.0;
              final maxContentWidth = isWideScreen ? 540.0 : double.infinity;

              return Column(
                children: [
                  PlanLoadingAppBar(
                    onBack: () async {
                      final canLeave = await _handleWillPop();
                      if (canLeave && context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: 10,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: maxContentWidth),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                size: 30,
                                color: Color(0xFF0F172A),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Creating Your Plan',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: const Color(0xFF0F172A),
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'FastAPI engine is calculating optimal coverage and preparing your schedule.',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF64748B),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 28),
                              GenerationTimeline(steps: steps),
                              const SizedBox(height: 24),
                              const AiGenerationIllustration(),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: TweenAnimationBuilder<double>(
                                        duration: const Duration(milliseconds: 350),
                                        curve: Curves.easeInOut,
                                        tween: Tween<double>(
                                          begin: 0.15,
                                          end: _progressPercentage.clamp(0.0, 1.0),
                                        ),
                                        builder: (context, val, _) {
                                          return LinearProgressIndicator(
                                            value: val,
                                            minHeight: 5,
                                            backgroundColor: const Color(0xFFE2E8F0),
                                            valueColor: const AlwaysStoppedAnimation<Color>(
                                              Color(0xFF7C3AED),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Text(
                                    '${(_progressPercentage * 100).toInt()}%',
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: const Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              const GenerationTipCard(),
                              const SizedBox(height: 20),

                              // Error State banner if API failed
                              if (hasError)
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEE2E2),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: const Color(0xFFFCA5A5)),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.error_outline_rounded, color: Color(0xFFEF4444)),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Generation Failed',
                                            style: GoogleFonts.inter(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: const Color(0xFF991B1B),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        provider.errorMessage ?? 'Please check server connection.',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          color: const Color(0xFF7F1D1D),
                                          height: 1.35,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: ElevatedButton(
                                          onPressed: _executeApiCall,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFFEF4444),
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                          child: const Text('Retry Request'),
                                        ),
                                      ),
                                    ],
                                  ),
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
      ),
    );
  }
}
