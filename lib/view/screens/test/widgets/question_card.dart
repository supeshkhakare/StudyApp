import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../data/models/test_model.dart';
import 'answer_option_tile.dart';

/// Question Card component matching the reference screenshot:
/// - White rounded card with subtle shadow
/// - "MCQ" badge in a soft lavender pill
/// - Bold question text in dark navy
/// - Vertically stacked answer options
class QuestionCard extends StatelessWidget {
  final TestQuestionModel question;
  final int? selectedOptionIndex;
  final ValueChanged<int> onOptionSelected;

  const QuestionCard({
    super.key,
    required this.question,
    required this.selectedOptionIndex,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── MCQ badge ──────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1EBFD), // Light lavender
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              question.questionType,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF703BF7), // Purple text
                letterSpacing: 0.3,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ── Question Text ──────────────────────────────────────────────────
          Text(
            question.questionText,
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F172A),
              height: 1.35,
              letterSpacing: -0.3,
            ),
          ),

          const SizedBox(height: 20),

          // ── Options List ───────────────────────────────────────────────────
          ...List.generate(question.options.length, (index) {
            final option = question.options[index];
            final isSelected = selectedOptionIndex == index;

            return AnswerOptionTile(
              optionText: option,
              isSelected: isSelected,
              onTap: () => onOptionSelected(index),
            );
          }),
        ],
      ),
    );
  }
}
