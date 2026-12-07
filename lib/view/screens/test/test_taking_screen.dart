import 'dart:async';
import 'package:flutter/material.dart';
import '../../../data/models/test_model.dart';
import '../../../data/models/subject_model.dart';
import 'widgets/test_header.dart';
import 'widgets/test_timer_progress_card.dart';
import 'widgets/question_card.dart';
import 'widgets/test_navigation_buttons.dart';
import 'widgets/test_result_dialog.dart';

/// Test Taking Screen exactly matching reference screenshot:
/// - Compact Purple Header with back button, test title, semester, chat & bell icons
/// - Timer and Question Progress Card (Time Left countdown, Question X / Y, horizontal progress line)
/// - Question Card (MCQ badge, dark bold question text, list of option tiles with radio circles)
/// - Previous & Next Navigation Buttons at bottom
/// - Auto-expiration when timer reaches 0
/// - Result dialog on test submission
class TestTakingScreen extends StatefulWidget {
  final SubjectModel subject;
  final TestModel test;

  const TestTakingScreen({
    super.key,
    required this.subject,
    required this.test,
  });

  @override
  State<TestTakingScreen> createState() => _TestTakingScreenState();
}

class _TestTakingScreenState extends State<TestTakingScreen> {
  late int _currentIndex;
  late int _remainingSeconds;
  Timer? _timer;
  final Map<int, int> _userAnswers = {}; // questionIndex -> selectedOptionIndex
  bool _isSubmitted = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
    _remainingSeconds = widget.test.durationMinutes * 60;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        _handleTimeExpired();
      }
    });
  }

  void _handleTimeExpired() {
    if (_isSubmitted) return;
    _submitTest(autoExpired: true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onOptionSelected(int optionIndex) {
    if (_isSubmitted) return;
    setState(() {
      _userAnswers[_currentIndex] = optionIndex;
    });
  }

  void _goToPrevious() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
    }
  }

  void _goToNext() {
    if (_currentIndex < widget.test.questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      _submitTest();
    }
  }

  void _submitTest({bool autoExpired = false}) {
    if (_isSubmitted) return;
    _timer?.cancel();
    setState(() {
      _isSubmitted = true;
    });

    final int totalTimeTaken = (widget.test.durationMinutes * 60) - _remainingSeconds;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => TestResultDialog(
        test: widget.test,
        userAnswers: _userAnswers,
        totalTimeTakenSeconds: totalTimeTaken,
        onFinish: () {
          Navigator.of(ctx).pop(); // close dialog
          Navigator.of(context).pop(); // back to subject screen
        },
      ),
    );
  }

  Future<bool> _onWillPop() async {
    if (_isSubmitted) return true;
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave Test?'),
        content: const Text(
          'Your progress will be lost if you leave without submitting.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: const Color(0xFFEF4444)),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    return shouldLeave ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final questions = widget.test.questions;
    final currentQuestion = questions.isNotEmpty
        ? questions[_currentIndex]
        : null;

    return PopScope(
      canPop: _isSubmitted,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldLeave = await _onWillPop();
        if (shouldLeave && context.mounted) {
          _timer?.cancel();
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 768;
            final maxW = isWide ? 600.0 : double.infinity;

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxW),
                child: Column(
                  children: [
                    // ── 1. Compact Purple Header ──────────────────────────────
                    TestHeader(
                      title: widget.test.title,
                      subtitle: 'Semester ${widget.test.semester}',
                      unreadCount: 1,
                      onBack: () async {
                        final shouldLeave = await _onWillPop();
                        if (shouldLeave && context.mounted) {
                          _timer?.cancel();
                          Navigator.of(context).pop();
                        }
                      },
                    ),

                    // ── 2. Scrollable Body Content ────────────────────────────
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Transform.translate(
                          offset: const Offset(0, -22),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                // Timer and Question Progress Card
                                TestTimerProgressCard(
                                  remainingSeconds: _remainingSeconds,
                                  currentIndex: _currentIndex,
                                  totalQuestions: questions.length,
                                ),

                                const SizedBox(height: 20),

                                // Question Card
                                if (currentQuestion != null)
                                  QuestionCard(
                                    question: currentQuestion,
                                    selectedOptionIndex:
                                        _userAnswers[_currentIndex],
                                    onOptionSelected: _onOptionSelected,  
                                  ),

                                const SizedBox(height: 28),

                                // Navigation Buttons (Previous & Next/Submit)
                                TestNavigationButtons(
                                  canGoPrevious: _currentIndex > 0,
                                  isLastQuestion:
                                      _currentIndex == questions.length - 1,
                                  onPrevious: _goToPrevious,
                                  onNext: _goToNext,
                                  isSubmitting: false,
                                ),

                                const SizedBox(height: 36),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
