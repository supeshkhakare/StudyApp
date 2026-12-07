import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tip card matching reference screenshot:
/// - Light lavender background container with rounded corners
/// - Small bulb / lightbulb icon
/// - "Tip" title in bold navy
/// - Explanation text on what AI analyzes
class GenerationTipCard extends StatelessWidget {
  final String tipText;

  const GenerationTipCard({
    super.key,
    this.tipText = 'We analyze your syllabus PDFs to create an accurate and personalized plan.',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF), // soft light lavender
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEDE9FE),
          width: 1.2,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Light bulb icon in soft background
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFFFEF3C7), // soft warm amber
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.lightbulb_outline_rounded,
              color: Color(0xFFD97706),
              size: 18,
            ),
          ),

          const SizedBox(width: 12),

          // Tip details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tip',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tipText,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
