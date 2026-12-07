import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'project_info_illustrations.dart';

/// Compact Top Header matching reference screenshot:
/// - Circular College Logo placeholder on the left
/// - ACADEMIC MAJOR PROJECT uppercase title
/// - Academic Year: 2026 – 2027
/// - Pill-shaped INFORMATION TECHNOLOGY department badge on right
class ProjectInfoHeader extends StatelessWidget {
  const ProjectInfoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: College Logo
          const CollegeLogoPlaceholder(size: 46),

          const SizedBox(width: 12),

          // Center Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'ACADEMIC MAJOR\nPROJECT',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    letterSpacing: 0.6,
                    color: const Color(0xFF6366F1), // Royal violet / indigo
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '2026 – 2027',
                  style: GoogleFonts.inter(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),

          // Right: Department Pill Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF), // Very soft lavender-indigo
              borderRadius: BorderRadius.circular(24),
            ),
            child: Text(
              'INFORMATION\nTECHNOLOGY',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                height: 1.25,
                letterSpacing: 0.5,
                color: const Color(0xFF4F46E5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
