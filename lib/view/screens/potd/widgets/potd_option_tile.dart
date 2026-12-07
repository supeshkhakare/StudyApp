import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

/// Reusable option tile for the POTD question card matching the reference:
/// - Letter indicator circle:
///   - Selected: Solid violet/purple circle with white bold letter
///   - Default: Soft light grey/lavender tinted circle with muted letter
/// - Option text in readable dark navy/grey
/// - Trailing purple checkmark icon when selected
/// - Subtle borders:
///   - Selected: Vibrant violet border (2px)
///   - Default: Crisp light grey border (1px)
/// - Correct/Incorrect states after submission with soft green/red backgrounds and icons
class POTDOptionTile extends StatelessWidget {
  final String letter;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isWrong;
  final bool isSubmitted;
  final VoidCallback onTap;

  const POTDOptionTile({
    super.key,
    required this.letter,
    required this.text,
    required this.isSelected,
    this.isCorrect = false,
    this.isWrong = false,
    this.isSubmitted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color borderColor;
    Color letterCircleBg;
    Color letterTextColor;
    Color optionTextColor = AppColors.textPrimary;
    Widget? trailingWidget;

    if (isSubmitted) {
      if (isCorrect) {
        // Correct option styling
        backgroundColor = const Color(0xFFF0FDF4); // light green
        borderColor = const Color(0xFF22C55E); // green
        letterCircleBg = const Color(0xFF22C55E);
        letterTextColor = Colors.white;
        trailingWidget = const Icon(
          Icons.check_circle_rounded,
          color: Color(0xFF22C55E),
          size: 22,
        );
      } else if (isWrong) {
        // Wrong option styling
        backgroundColor = const Color(0xFFFEF2F2); // light red
        borderColor = const Color(0xFFEF4444); // red
        letterCircleBg = const Color(0xFFEF4444);
        letterTextColor = Colors.white;
        trailingWidget = const Icon(
          Icons.cancel_rounded,
          color: Color(0xFFEF4444),
          size: 22,
        );
      } else {
        backgroundColor = Colors.white;
        borderColor = const Color(0xFFE2E8F0);
        letterCircleBg = const Color(0xFFF1F5F9);
        letterTextColor = const Color(0xFF94A3B8);
      }
    } else if (isSelected) {
      // Selected state matching reference screenshot
      backgroundColor = Colors.white;
      borderColor = const Color(0xFF635BFF); // Vibrant purple/violet
      letterCircleBg = const Color(0xFF635BFF);
      letterTextColor = Colors.white;
      trailingWidget = const Icon(
        Icons.check_rounded,
        color: Color(0xFF635BFF),
        size: 20,
      );
    } else {
      // Default unselected state
      backgroundColor = Colors.white;
      borderColor = const Color(0xFFE2E8F0);
      letterCircleBg = const Color(0xFFF8FAFC);
      letterTextColor = const Color(0xFF94A3B8);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: borderColor,
            width: (isSelected || (isSubmitted && (isCorrect || isWrong))) ? 2 : 1,
          ),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: const Color(0xFF635BFF).withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 3),
              )
            else
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: isSubmitted ? null : onTap,
            borderRadius: BorderRadius.circular(20),
            splashColor: const Color(0xFF635BFF).withValues(alpha: 0.1),
            highlightColor: const Color(0xFF635BFF).withValues(alpha: 0.05),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  // Circular Letter Indicator
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: letterCircleBg,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        letter,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: letterTextColor,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  // Option Text
                  Expanded(
                    child: Text(
                      text,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: optionTextColor,
                        height: 1.35,
                      ),
                    ),
                  ),

                  // Trailing checkmark or submission status
                  if (trailingWidget != null) ...[
                    const SizedBox(width: 8),
                    trailingWidget,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
