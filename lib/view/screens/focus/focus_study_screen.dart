import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/focus_duration_selector.dart';
import 'widgets/focus_timer_card.dart';
import 'widgets/focus_controls_row.dart';
import 'widgets/focus_tip_card.dart';
import 'widgets/custom_duration_dialog.dart';

enum TimerState {
  initial,
  running,
  paused,
  completed,
}

/// Focus Study Screen
/// Recreated to match the reference screenshot with full timer interaction:
/// - Preset durations: 15m, 25m, 45m, 60m (default 25m)
/// - Interactive custom duration dialog on tapping timer card / digits
/// - Accurate, lifecycle-resilient countdown timer with start / pause / resume
/// - Dynamic circular progress ring synchronized with countdown
/// - Gentle floating FocusMascot animation
/// - Reset timer confirmation dialog resetting strictly to 25:00
class FocusStudyScreen extends StatefulWidget {
  const FocusStudyScreen({super.key});

  @override
  State<FocusStudyScreen> createState() => _FocusStudyScreenState();
}

class _FocusStudyScreenState extends State<FocusStudyScreen>
    with WidgetsBindingObserver {
  // Preset or custom total session seconds (default 25 min = 1500s)
  int _totalSeconds = 25 * 60;
  int _remainingSeconds = 25 * 60;

  TimerState _timerState = TimerState.initial;
  Timer? _timer;

  // Backgrounding timestamp for lifecycle catch-up
  DateTime? _lastTickTime;

  String _selectedSubject = 'Study';
  final List<String> _subjects = ['Study', 'Coding', 'Math', 'Physics', 'Revision'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopTimer();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_timerState == TimerState.running) {
      if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
        _lastTickTime = DateTime.now();
      } else if (state == AppLifecycleState.resumed && _lastTickTime != null) {
        final elapsedSinceBackground =
            DateTime.now().difference(_lastTickTime!).inSeconds;
        _lastTickTime = null;
        if (elapsedSinceBackground > 0) {
          setState(() {
            _remainingSeconds = (_remainingSeconds - elapsedSinceBackground).clamp(0, _totalSeconds);
            if (_remainingSeconds <= 0) {
              _onTimerCompleted();
            }
          });
        }
      }
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _startTimer() {
    _stopTimer();
    setState(() {
      _timerState = TimerState.running;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_remainingSeconds > 1) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _onTimerCompleted();
      }
    });
  }

  void _pauseTimer() {
    _stopTimer();
    setState(() {
      _timerState = TimerState.paused;
    });
  }

  void _resumeTimer() {
    _startTimer();
  }

  void _onTimerCompleted() {
    _stopTimer();
    setState(() {
      _remainingSeconds = 0;
      _timerState = TimerState.completed;
    });
  }

  void _onSelectPreset(int minutes) {
    if (_timerState == TimerState.running) {
      _showPauseFirstSnackbar();
      return;
    }

    setState(() {
      _totalSeconds = minutes * 60;
      _remainingSeconds = _totalSeconds;
      _timerState = TimerState.initial;
    });
  }

  void _showPauseFirstSnackbar() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Please pause the timer before changing duration.',
          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _openCustomDurationDialog() async {
    if (_timerState == TimerState.running) {
      _showPauseFirstSnackbar();
      return;
    }

    final currentMins = _totalSeconds ~/ 60;
    final currentSecs = _totalSeconds % 60;

    final result = await showDialog<int>(
      context: context,
      builder: (_) => CustomDurationDialog(
        initialMinutes: currentMins,
        initialSeconds: currentSecs,
      ),
    );

    if (result != null && result > 0) {
      setState(() {
        _totalSeconds = result;
        _remainingSeconds = result;
        _timerState = TimerState.initial;
      });
    }
  }

  Future<void> _showResetConfirmationDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.refresh_rounded,
                color: Color(0xFFEF4444),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Reset Timer?',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF0F172A),
              ),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to reset the timer to 25:00?',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF475569),
            height: 1.4,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF64748B),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: Text(
              'Reset',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      _stopTimer();
      setState(() {
        _totalSeconds = 25 * 60;
        _remainingSeconds = 25 * 60;
        _timerState = TimerState.initial;
      });
    }
  }

  String get _formattedRemainingTime {
    final mins = _remainingSeconds ~/ 60;
    final secs = _remainingSeconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  double get _progress {
    if (_totalSeconds <= 0) return 0.0;
    return (_remainingSeconds / _totalSeconds).clamp(0.0, 1.0);
  }

  int? get _selectedPresetMinutes {
    // Only highlight a preset chip if totalSeconds matches exactly 15m, 25m, 45m, or 60m
    final mins = _totalSeconds ~/ 60;
    final secs = _totalSeconds % 60;
    if (secs == 0 && FocusDurationSelector.options.contains(mins)) {
      return mins;
    }
    return null;
  }

  String get _statusText {
    switch (_timerState) {
      case TimerState.initial:
        return 'Ready to focus';
      case TimerState.running:
        return 'Focusing...';
      case TimerState.paused:
        return 'Paused';
      case TimerState.completed:
        return 'Session completed! 🎉';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFE),
      body: SafeArea(
        child: Column(
          children: [
            // ── 1. Top Header ───────────────────────────────────────────────
            _buildHeader(context),

            // ── 2. Scrollable Body ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),

                    // Duration Selector (15m, 25m, 45m, 60m)
                    FocusDurationSelector(
                      selectedMinutes: _selectedPresetMinutes,
                      onSelected: _onSelectPreset,
                    ),

                    const SizedBox(height: 10),

                    // Large Circular Countdown Timer Card (Tap to set custom duration)
                    FocusTimerCard(
                      formattedTime: _formattedRemainingTime,
                      progress: _progress,
                      selectedSubject: _selectedSubject,
                      subjects: _subjects,
                      onSubjectChanged: (subject) {
                        setState(() {
                          _selectedSubject = subject;
                        });
                      },
                      statusText: _statusText,
                      onTap: _openCustomDurationDialog,
                    ),

                    // Controls Row containing ONLY the floating FocusMascot
                    const FocusControlsRow(),

                    const SizedBox(height: 4),

                    // Action Buttons Row: Dynamic Start / Pause / Resume + Reset Button
                    _buildActionButtons(context),

                    const SizedBox(height: 14),

                    // Bottom Focus Tip Card
                    const FocusTipCard(
                      tipText: 'Put your phone on silent and focus on one task at a time.',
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Circular Back Button
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFF1F5F9),
                width: 1,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Color(0xFF334155),
                size: 18,
              ),
              splashRadius: 22,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),

          const SizedBox(width: 14),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Focus Study',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'One session at a time',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),

          // "• FOCUS MODE" pill badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF0EDFF),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFFDDD6FE),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xFF6366F1),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  'FOCUS MODE',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: const Color(0xFF6366F1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    String buttonText;
    IconData buttonIcon;
    List<Color> buttonGradient;

    switch (_timerState) {
      case TimerState.initial:
        buttonText = 'Start Focusing';
        buttonIcon = Icons.play_arrow_rounded;
        buttonGradient = const [Color(0xFF8B5CF6), Color(0xFF5B4DF5)];
        break;
      case TimerState.running:
        buttonText = 'Pause';
        buttonIcon = Icons.pause_rounded;
        buttonGradient = const [Color(0xFF6366F1), Color(0xFF4F46E5)];
        break;
      case TimerState.paused:
        buttonText = 'Resume';
        buttonIcon = Icons.play_arrow_rounded;
        buttonGradient = const [Color(0xFF8B5CF6), Color(0xFF5B4DF5)];
        break;
      case TimerState.completed:
        buttonText = 'Start Again';
        buttonIcon = Icons.replay_rounded;
        buttonGradient = const [Color(0xFF10B981), Color(0xFF059669)];
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          // Dynamic Main Button
          Expanded(
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: buttonGradient,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: buttonGradient.last.withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    switch (_timerState) {
                      case TimerState.initial:
                        _startTimer();
                        break;
                      case TimerState.running:
                        _pauseTimer();
                        break;
                      case TimerState.paused:
                        _resumeTimer();
                        break;
                      case TimerState.completed:
                        setState(() {
                          _remainingSeconds = _totalSeconds;
                        });
                        _startTimer();
                        break;
                    }
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          buttonIcon,
                          color: Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          buttonText,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Reset button with confirmation dialog
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFFE2E8F0),
                width: 1.2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x06000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.refresh_rounded,
                color: Color(0xFF475569),
                size: 22,
              ),
              splashRadius: 24,
              onPressed: _showResetConfirmationDialog,
            ),
          ),
        ],
      ),
    );
  }
}
