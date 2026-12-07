import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultTopHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const ResultTopHeader({
    super.key,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Purple calendar icon in container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E8FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFFDDD6FE),
                width: 1.2,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.calendar_today_rounded,
                color: Color(0xFF6C3AED),
                size: 22,
              ),
            ),
          ),

          const SizedBox(width: 14),

          // Title & Subtitle with lavender underline
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SMART STUDY PLANNER',
                  style: GoogleFonts.inter(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Your personalized path to success',
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 4),
                // Decorative small purple line
                Container(
                  width: 40,
                  height: 2.5,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7C3AED),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),

          if (onBack != null)
            IconButton(
              icon: const Icon(Icons.close_rounded, color: Color(0xFF64748B)),
              onPressed: onBack,
              splashRadius: 20,
            ),
        ],
      ),
    );
  }
}
