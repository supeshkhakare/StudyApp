import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'circular_timer_painter.dart';

/// Large Circular Countdown Timer Card matching reference UI:
/// - White card with soft glowing shadow and rounded corners
/// - Thick circular purple ring with soft outer track and dynamic progress arc
/// - Inner Subject dropdown pill ("Study ▼")
/// - "TIMER" uppercase label
/// - Large bold countdown digits "25:00"
/// - Tap to open custom duration picker
/// - "Ready to focus" / "Focusing..." / "Paused" / "Session completed! 🎉" status text
class FocusTimerCard extends StatelessWidget {
  final String formattedTime;
  final double progress; // 1.0 (full) -> 0.0 (done)
  final String selectedSubject;
  final List<String> subjects;
  final ValueChanged<String> onSubjectChanged;
  final String statusText;
  final VoidCallback onTap;

  const FocusTimerCard({
    super.key,
    required this.formattedTime,
    required this.progress,
    required this.selectedSubject,
    required this.subjects,
    required this.onSubjectChanged,
    required this.onTap,
    this.statusText = 'Ready to focus',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C4F46E5),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: SizedBox(
          width: 250,
          height: 250,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Custom circular progress ring (Track + Animated Purple Progress)
              CustomPaint(
                size: const Size(240, 240),
                painter: CircularTimerPainter(
                  progress: progress,
                  trackColor: const Color(0xFFEFF1FE),
                  progressColor: const Color(0xFF5B4DF5), // Vibrant purple
                  strokeWidth: 14,
                ),
              ),

              // Content inside circular timer - tap to set custom duration
              Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Subject dropdown chip
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F4FD),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 1,
                            ),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: selectedSubject,
                              icon: const Padding(
                                padding: EdgeInsets.only(left: 4),
                                child: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 16,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              isDense: true,
                              borderRadius: BorderRadius.circular(16),
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF334155),
                              ),
                              items: subjects.map((sub) {
                                return DropdownMenuItem<String>(
                                  value: sub,
                                  child: Text(sub),
                                );
                              }).toList(),
                              onChanged: (newVal) {
                                if (newVal != null) onSubjectChanged(newVal);
                              },
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // "TIMER" label
                        Text(
                          'TIMER',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            color: const Color(0xFF64748B),
                          ),
                        ),

                        const SizedBox(height: 4),

                        // Big bold time digits: "25:00"
                        Text(
                          formattedTime,
                          style: GoogleFonts.inter(
                            fontSize: 48,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.2,
                            color: const Color(0xFF0F172A),
                            height: 1.05,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Status text
                        Text(
                          statusText,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: statusText.contains('🎉')
                                ? const Color(0xFF10B981) // Emerald for completed
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
