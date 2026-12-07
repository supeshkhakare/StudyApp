import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/potd_model.dart';
import '../../../../view_model/providers/auth_provider.dart';
import '../../../../view_model/providers/potd_provider.dart';
import '../../../../view_model/providers/study_provider.dart';
import 'potd_option_tile.dart';
import 'potd_submit_button.dart';

/// Main Question Card matching reference design:
/// - White card with rounded corners (r: 28) and subtle shadow
/// - Small subject icon + Subject Name in amber/orange uppercase (e.g. ☁ CLOUD COMPUTING)
/// - Bold navy question text (e.g. "What does 'S' stand for in SaaS?")
/// - Vertically stacked answer options (A, B, C, D)
/// - Result feedback banner (correct/incorrect)
/// - Full-width Submit Answer button
class POTDQuestionCard extends StatelessWidget {
  final POTDModel potd;

  const POTDQuestionCard({
    super.key,
    required this.potd,
  });

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AuthProvider, String>((auth) => auth.user?.id ?? '');

    // Resolve subject name and theme dynamically
    final subjectInfo = context.select<StudyProvider, ({String name, IconData icon, Color color, Color bg})>((study) {
      if (potd.subjectId == null) {
        return (
          name: "GENERAL KNOWLEDGE",
          icon: Icons.lightbulb_outline_rounded,
          color: const Color(0xFFD97706),
          bg: const Color(0xFFFEF3C7),
        );
      }
      final subject = study.subjects.where((s) => s.id == potd.subjectId).firstOrNull;
      final name = subject?.name.toUpperCase() ?? "GENERAL KNOWLEDGE";

      // Subject-appropriate icon
      IconData icon = Icons.lightbulb_outline_rounded;
      Color color = const Color(0xFFD97706);
      Color bg = const Color(0xFFFEF3C7);

      final lower = name.toLowerCase();
      if (lower.contains('cloud')) {
        icon = Icons.cloud_outlined;
        color = const Color(0xFFD97706); // warm amber like the screenshot
        bg = const Color(0xFFFEF3C7);
      } else if (lower.contains('ai') || lower.contains('intel')) {
        icon = Icons.psychology_outlined;
        color = const Color(0xFF7C3AED);
        bg = const Color(0xFFEDE9FE);
      } else if (lower.contains('software')) {
        icon = Icons.code_rounded;
        color = const Color(0xFF0284C7);
        bg = const Color(0xFFE0F2FE);
      } else if (lower.contains('iot')) {
        icon = Icons.sensors_rounded;
        color = const Color(0xFF059669);
        bg = const Color(0xFFD1FAE5);
      }

      return (name: name, icon: icon, color: color, bg: bg);
    });

    final options = [
      ('A', potd.optionA),
      ('B', potd.optionB),
      ('C', potd.optionC),
      ('D', potd.optionD),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Subject Header (Icon + Name) ──────────────────────────────────
          Row(
            children: [
              Icon(
                subjectInfo.icon,
                size: 16,
                color: subjectInfo.color,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  subjectInfo.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: subjectInfo.color,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Question Text ─────────────────────────────────────────────────
          Text(
            potd.question,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              height: 1.35,
              letterSpacing: -0.3,
            ),
          ),

          const SizedBox(height: 20),

          // ── Answer Options (A, B, C, D) ───────────────────────────────────
          Consumer<POTDProvider>(
            builder: (context, provider, _) {
              return Column(
                children: options.map((opt) {
                  final letter = opt.$1;
                  final text = opt.$2;
                  final isSelected = provider.selectedOption == letter;
                  final isCorrect = provider.isSubmitted && potd.correctAnswer == letter;
                  final isWrong = provider.isSubmitted && isSelected && potd.correctAnswer != letter;

                  return POTDOptionTile(
                    letter: letter,
                    text: text,
                    isSelected: isSelected,
                    isCorrect: isCorrect,
                    isWrong: isWrong,
                    isSubmitted: provider.isSubmitted,
                    onTap: () => provider.selectOption(letter),
                  );
                }).toList(),
              );
            },
          ),

          const SizedBox(height: 8),

          // ── Result Feedback Banner ────────────────────────────────────────
          Consumer<POTDProvider>(
            builder: (context, provider, _) {
              if (!provider.isSubmitted) return const SizedBox.shrink();

              final isCorrect = provider.isCorrect;
              final correctLetter = potd.correctAnswer;
              final correctText = potd.getOptionByLetter(correctLetter);

              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isCorrect ? const Color(0xFFF0FDF4) : const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isCorrect ? const Color(0xFF86EFAC) : const Color(0xFFFCA5A5),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle_rounded : Icons.info_rounded,
                        color: isCorrect ? const Color(0xFF16A34A) : const Color(0xFFDC2626),
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isCorrect ? "Correct! Well done!" : "Incorrect Answer",
                              style: GoogleFonts.inter(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: isCorrect ? const Color(0xFF166534) : const Color(0xFF991B1B),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isCorrect
                                  ? "You've earned progress toward your daily streak!"
                                  : "The correct answer is $correctLetter: \"$correctText\".",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: isCorrect ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // ── Submit Answer Button ──────────────────────────────────────────
          Consumer<POTDProvider>(
            builder: (context, provider, _) {
              final isEnabled = provider.selectedOption != null && !provider.isSubmitted;

              return POTDSubmitButton(
                isEnabled: isEnabled,
                isLoading: provider.isLoading,
                isSubmitted: provider.isSubmitted,
                onSubmit: () {
                  if (userId.isNotEmpty) {
                    provider.submitAnswer(userId);
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
