import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Full-width Submit Answer button matching the reference design:
/// - Purple / violet background when enabled with white text and trailing arrow "Submit Answer →"
/// - Disabled appearance with light neutral lavender-gray when no option is chosen
/// - Rounded pill-like corners (r: 18)
/// - Integrated loading spinner and post-submission state
class POTDSubmitButton extends StatelessWidget {
  final bool isEnabled;
  final bool isLoading;
  final bool isSubmitted;
  final VoidCallback? onSubmit;

  const POTDSubmitButton({
    super.key,
    required this.isEnabled,
    required this.isLoading,
    required this.isSubmitted,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    if (isSubmitted) {
      return Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle_outline_rounded,
                size: 20,
                color: Color(0xFF64748B),
              ),
              const SizedBox(width: 8),
              Text(
                'Challenge Completed',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final canPress = isEnabled && !isLoading;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        color: canPress ? const Color(0xFF5B4DFF) : const Color(0xFFEDE9FE).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(18),
        boxShadow: canPress
            ? [
                BoxShadow(
                  color: const Color(0xFF5B4DFF).withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canPress ? onSubmit : null,
          borderRadius: BorderRadius.circular(18),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.4,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        canPress ? 'Submit Answer' : 'Select an answer to continue',
                        style: GoogleFonts.inter(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: canPress ? Colors.white : const Color(0xFF94A3B8),
                        ),
                      ),
                      if (canPress) ...[
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ],
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
