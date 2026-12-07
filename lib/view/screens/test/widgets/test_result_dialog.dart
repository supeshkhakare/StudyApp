import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/test_model.dart';

/// Test Result Dialog / Screen showing test summary
class TestResultDialog extends StatelessWidget {
  final TestModel test;
  final Map<int, int> userAnswers;
  final int totalTimeTakenSeconds;
  final VoidCallback onFinish;

  const TestResultDialog({
    super.key,
    required this.test,
    required this.userAnswers,
    required this.totalTimeTakenSeconds,
    required this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    int correctCount = 0;
    for (int i = 0; i < test.questions.length; i++) {
      if (userAnswers[i] == test.questions[i].correctOptionIndex) {
        correctCount++;
      }
    }
    final int total = test.questions.length;
    final int percentage = total > 0 ? ((correctCount / total) * 100).round() : 0;
    final bool passed = percentage >= 60;

    final mins = (totalTimeTakenSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalTimeTakenSeconds % 60).toString().padLeft(2, '0');

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: passed
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEE2E2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                passed ? Icons.emoji_events_rounded : Icons.info_outline_rounded,
                color: passed ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
                size: 32,
              ),
            ),
            const SizedBox(height: 16),

            Text(
              passed ? 'Great Job!' : 'Test Completed',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${test.title} • Semester ${test.semester}',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 20),

            // Score card
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ResultStat(
                    label: 'Score',
                    value: '$correctCount / $total',
                    color: const Color(0xFF703BF7),
                  ),
                  Container(height: 36, width: 1, color: const Color(0xFFE2E8F0)),
                  _ResultStat(
                    label: 'Percentage',
                    value: '$percentage%',
                    color: passed ? const Color(0xFF16A34A) : const Color(0xFFEA580C),
                  ),
                  Container(height: 36, width: 1, color: const Color(0xFFE2E8F0)),
                  _ResultStat(
                    label: 'Time Taken',
                    value: '$mins:$secs',
                    color: const Color(0xFF0F172A),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Done button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: onFinish,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF703BF7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Back to Subject',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ResultStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}
