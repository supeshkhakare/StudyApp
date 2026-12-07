import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Previous and Next/Submit navigation buttons matching reference screenshot:
/// - Previous: Soft lavender background (#EDE7FD), purple text (#703BF7)
/// - Next/Submit: Vibrant purple background (#703BF7), white text
class TestNavigationButtons extends StatelessWidget {
  final bool canGoPrevious;
  final bool isLastQuestion;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool isSubmitting;

  const TestNavigationButtons({
    super.key,
    required this.canGoPrevious,
    required this.isLastQuestion,
    required this.onPrevious,
    required this.onNext,
    this.isSubmitting = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ── Previous Button ──────────────────────────────────────────────────
        Expanded(
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: canGoPrevious ? onPrevious : null,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: const Color(0xFFF1EBFD), // Soft lavender
                disabledBackgroundColor: const Color(0xFFF1F5F9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.arrow_back_rounded,
                    size: 18,
                    color: canGoPrevious
                        ? const Color(0xFF703BF7)
                        : const Color(0xFF94A3B8),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Previous',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: canGoPrevious
                          ? const Color(0xFF703BF7)
                          : const Color(0xFF94A3B8),
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        // ── Next / Submit Button ─────────────────────────────────────────────
        Expanded(
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: isSubmitting ? null : onNext,
              style: ElevatedButton.styleFrom(
                elevation: 4,
                shadowColor: const Color(0xFF703BF7).withValues(alpha: 0.35),
                backgroundColor: const Color(0xFF703BF7), // Purple
                disabledBackgroundColor: const Color(0xFF703BF7).withValues(alpha: 0.6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: isSubmitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.2,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isLastQuestion ? 'Submit Test' : 'Next',
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          isLastQuestion
                              ? Icons.check_circle_outline_rounded
                              : Icons.arrow_forward_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
